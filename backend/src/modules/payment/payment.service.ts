import * as crypto from 'crypto';

import { BadGatewayException, BadRequestException, ForbiddenException, Injectable, Logger, NotFoundException } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';

import { SupabaseService } from '../../config/supabase.config';
import { MidtransSnapResponse, MidtransVaNumber, MidtransWebhookPayload, PAYMENT_TERMINAL_STATUSES } from '../../types';
import { restorePromoUsage } from '../../common/utils/promo.util';

function resolvePaymentMethod(paymentType: string, vaNumbers: MidtransVaNumber[] | undefined): string {
  if (paymentType === 'bank_transfer' && Array.isArray(vaNumbers) && vaNumbers[0]?.bank) {
    return `${String(vaNumbers[0].bank).toUpperCase()} Virtual Account`;
  }
  return paymentType === 'echannel' ? 'Mandiri Bill Payment' : (paymentType || 'unknown');
}

function resolveOrderStatus(transactionStatus: string, fraudStatus: string): string {
  if (transactionStatus === 'settlement' || (transactionStatus === 'capture' && fraudStatus === 'accept')) return 'paid';
  if (['cancel', 'deny', 'expire'].includes(transactionStatus)) return 'cancelled';
  if (transactionStatus === 'capture' && fraudStatus === 'challenge') return 'pending';
  if (transactionStatus === 'refund') return 'refunded';
  return 'pending';
}

@Injectable()
export class PaymentService {
  private readonly logger = new Logger(PaymentService.name);

  constructor(
    private supabaseService: SupabaseService,
    private configService: ConfigService,
  ) {}

  private getMidtransBaseUrl(): string {
    return this.configService.get<string>('MIDTRANS_IS_PRODUCTION') === 'true'
      ? 'https://app.midtrans.com/snap/v1/transactions'
      : 'https://app.sandbox.midtrans.com/snap/v1/transactions';
  }

  async createSnapToken(orderId: string, userId: string) {
    const serverKey = this.configService.getOrThrow<string>('MIDTRANS_SERVER_KEY');
    const supabase = this.supabaseService.adminClient;

    const { data: order, error: orderError } = await supabase
      .from('orders')
      .select('id, grand_total, user_id, customer_name, customer_phone, status')
      .eq('id', orderId)
      .single();

    if (orderError || !order) throw new NotFoundException('Order tidak ditemukan');
    if (order.user_id !== userId) throw new ForbiddenException('Anda tidak memiliki akses ke order ini');
    if (order.status !== 'pending') {
      throw new BadRequestException('Order harus berstatus pending untuk pembayaran');
    }

    const grossAmount = Math.round(Number(order.grand_total));
    if (!grossAmount || grossAmount <= 0) throw new BadRequestException('Total order tidak valid');

    const requestSnapToken = async (midtransOrderId: string) => {
      let response: Response;
      try {
        response = await fetch(this.getMidtransBaseUrl(), {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
            Accept: 'application/json',
            Authorization: `Basic ${Buffer.from(`${serverKey}:`).toString('base64')}`,
          },
          body: JSON.stringify({
            transaction_details: { order_id: midtransOrderId, gross_amount: grossAmount },
            customer_details: {
              first_name: order.customer_name ? String(order.customer_name) : undefined,
              phone: order.customer_phone ? String(order.customer_phone) : undefined,
            },
            callbacks: {
              finish: `${this.configService.get<string>('FRONTEND_URL', 'https://www.dapoerdjawa.my.id')}/order-success?order_id=${orderId}`,
            },
          }),
          signal: AbortSignal.timeout(15000),
        });
      } catch (err) {
        if (err instanceof DOMException && err.name === 'AbortError') {
          throw new BadGatewayException('Layanan pembayaran tidak merespons, coba lagi nanti');
        }
        throw new BadGatewayException('Gagal menghubungi layanan pembayaran');
      }

      const data = (await response.json()) as MidtransSnapResponse;
      return { ok: response.ok, data };
    };

    let { ok, data } = await requestSnapToken(String(orderId));
    if (!ok) {
      const errMsg = data.error_messages?.[0] || '';
      if (/already been used|sudah digunakan/i.test(errMsg)) {
        const retryOrderId = `${orderId}-${Date.now().toString(36)}`;
        ({ ok, data } = await requestSnapToken(retryOrderId));
      }
    }

    if (!ok) {
      this.logger.error('Midtrans API Error:', data.error_messages?.[0] || data);
      throw new BadRequestException('Gagal membuat transaksi');
    }

    return { token: data.token };
  }

  /**
   * Process Midtrans payment webhook: verify signature, update order status, and decrement stock on payment.
   * @param body - Raw Midtrans webhook payload with order_id, signature_key, transaction_status, etc.
   * @returns Processing result with order_id, final status, and payment_method
   */
  async handleWebhook(body: Record<string, unknown>) {
    const serverKey = this.configService.getOrThrow<string>('MIDTRANS_SERVER_KEY');
    const supabase = this.supabaseService.adminClient;

    const {
      order_id, status_code, gross_amount, signature_key,
      transaction_status, payment_type, va_numbers, fraud_status,
    } = body as unknown as MidtransWebhookPayload;

    if (!order_id || !status_code || gross_amount === undefined || !signature_key || !transaction_status) {
      throw new BadRequestException('Payload tidak lengkap');
    }

    if (String(order_id).startsWith('payment_notif_test_')) {
      return { success: true, message: 'Test notification acknowledged', order_id };
    }

    const expectedSignature = crypto.createHash('sha512').update(`${order_id}${status_code}${gross_amount}${serverKey}`).digest('hex');
    const keyString = String(signature_key);

    if (expectedSignature.length !== keyString.length || !crypto.timingSafeEqual(Buffer.from(expectedSignature), Buffer.from(keyString))) {
      throw new ForbiddenException('Signature tidak valid');
    }

    const rawOrderId = String(order_id);
    const dbOrderId = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}-/i.test(rawOrderId)
      ? rawOrderId.slice(0, 36)
      : rawOrderId;

    const { data: existingOrder, error: fetchError } = await supabase
      .from('orders')
      .select('id, grand_total, status')
      .eq('id', dbOrderId)
      .single();

    if (fetchError || !existingOrder) throw new NotFoundException({ error: 'Order tidak ditemukan', order_id: dbOrderId });

    const dbGrandTotal = Math.round(Number(existingOrder.grand_total));
    const webhookAmount = Math.round(Number(gross_amount));
    if (dbGrandTotal !== webhookAmount) {
      this.logger.warn(`Amount mismatch! DB: ${dbGrandTotal}, Webhook: ${webhookAmount}, Order: ${order_id}`);
      throw new ForbiddenException('Jumlah pembayaran tidak sesuai dengan order');
    }

    const paymentMethod = resolvePaymentMethod(payment_type, va_numbers);
    const orderStatus = resolveOrderStatus(transaction_status, fraud_status ?? '');

    // Allow refund/cancel transitions from paid/shipped states
    const isAlreadyFinal = (PAYMENT_TERMINAL_STATUSES as readonly string[]).includes(existingOrder.status);
    if (isAlreadyFinal) {
      return { success: true, message: 'Order sudah diproses sebelumnya', order_id: dbOrderId, status: existingOrder.status };
    }

    // For paid/shipped/cancel_requested orders, only allow refund/cancel transitions
    if (['paid', 'shipped', 'cancel_requested'].includes(existingOrder.status)) {
      if (!['refunded', 'cancelled'].includes(orderStatus)) {
        return { success: true, message: 'Order sudah diproses sebelumnya', order_id: dbOrderId, status: existingOrder.status };
      }
    }

    const { data: updatedRows, error: updateError } = await supabase
      .from('orders')
      .update({ status: orderStatus, payment_method: paymentMethod })
      .eq('id', dbOrderId)
      .not('status', 'in', `(${PAYMENT_TERMINAL_STATUSES.join(',')})`)
      .select('id');

    if (updateError) throw updateError;

    if (!updatedRows?.length) {
      return { success: true, message: 'Order sudah diproses sebelumnya', order_id: dbOrderId };
    }

    if (orderStatus === 'paid') {
      const { data: items, error: itemsError } = await supabase
        .from('order_items')
        .select('variant_id, qty')
        .eq('order_id', dbOrderId);

      if (itemsError) {
        this.logger.error('Gagal mengambil order_items:', itemsError);
      } else if (items?.length) {
        const MAX_RETRIES = 3;
        const RETRY_DELAY_MS = 500;

        for (const item of items.filter((i) => i.variant_id && i.qty)) {
          let succeeded = false;
          for (let attempt = 1; attempt <= MAX_RETRIES; attempt++) {
            const { error: rpcError } = await supabase.rpc('decrement_stock', {
              p_variant_id: item.variant_id,
              p_qty: Number(item.qty),
            });
            if (!rpcError) {
              succeeded = true;
              break;
            }
            this.logger.warn(`Stock decrement attempt ${attempt}/${MAX_RETRIES} failed for variant ${item.variant_id}: ${rpcError.message}`);
            if (attempt < MAX_RETRIES) await new Promise((r) => setTimeout(r, RETRY_DELAY_MS * attempt));
          }
          if (!succeeded) {
            this.logger.error(`CRITICAL: Stock decrement FAILED after ${MAX_RETRIES} retries for variant ${item.variant_id}, order ${dbOrderId}. Manual review required.`);
            // Flag order so admin can see stock issues in dashboard
            await supabase
              .from('orders')
              .update({ notes: `[STOCK_ERROR] Gagal decrement stok variant ${item.variant_id}. Review manual diperlukan.` })
              .eq('id', dbOrderId);
          }
        }
      }
    }

    // Restore stock and promo on cancelled/expired/denied payments
    if (orderStatus === 'cancelled') {
      const { data: items } = await supabase
        .from('order_items')
        .select('variant_id, qty')
        .eq('order_id', dbOrderId);
      if (items?.length) {
        for (const item of items.filter((i) => i.variant_id && i.qty)) {
          const { error: restoreErr } = await supabase.rpc('restore_stock', {
            p_variant_id: item.variant_id,
            p_qty: Number(item.qty),
          });
          if (restoreErr) {
            this.logger.error(`Failed to restore stock for variant ${item.variant_id} on payment cancel: ${restoreErr.message}`);
          }
        }
        this.logger.log(`Stock restored for cancelled payment order ${dbOrderId}`);
      }

      // Restore promo usage
      const { data: orderData } = await supabase
        .from('orders')
        .select('promo_code, discount')
        .eq('id', dbOrderId)
        .single();
      if (orderData?.promo_code && Number(orderData.discount) > 0) {
        await restorePromoUsage(supabase, orderData.promo_code);
        this.logger.log(`Promo usage restored for code ${orderData.promo_code} on payment cancel (order ${dbOrderId})`);
      }
    }

    return {
      success: true,
      message: 'Webhook berhasil diproses',
      order_id: dbOrderId,
      status: orderStatus,
      payment_method: paymentMethod,
    };
  }
}
