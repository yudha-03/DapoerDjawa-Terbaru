import * as crypto from 'crypto';

import { BadRequestException, Injectable, Logger, OnModuleDestroy, OnModuleInit, Optional } from '@nestjs/common';

import { SupabaseService } from '../../config/supabase.config';
import { ShippingRate } from '../../types';
import { restorePromoUsage } from '../../common/utils/promo.util';
import { PaymentService } from '../payment/payment.service';
import { ShippingService } from '../shipping/shipping.service';
import { FinalizeOrderDto } from './dto/finalize-order.dto';

/** Shape returned by Supabase join on cart_items → produk_varian */
interface CartVariantJoin {
  price: number;
  ukuran: string | null;
  img: string | null;
  stok: number;
  produk?: {
    nama_produk: string;
  };
}

/** Shape returned by Supabase join on order_items → produk_varian */
interface OrderVariantJoin {
  berat: number;
  tinggi: number;
  diameter: number;
}

// --- Packaging dimension constants ---
const TOPLES_DIAMETER = 9;      // cm
const GAP = 1;                  // cm between jars
const PADDING = 4;              // cm kardus padding per axis
const BASE_KARDUS_GR = 100;     // grams base box weight
const BUBBLE_PER_TOPLES_GR = 30; // grams bubble wrap per jar
const MAX_LAYERS = 2;           // max stacking layers
const STACK_THRESHOLD = 4;      // jars before stacking

const DRAFT_ORDER_TTL_MINUTES = 30;
const DRAFT_CLEANUP_INTERVAL_MS = 5 * 60 * 1000;

@Injectable()
export class OrdersService implements OnModuleInit, OnModuleDestroy {
  private readonly logger = new Logger(OrdersService.name);
  private cleanupTimer: ReturnType<typeof setInterval> | null = null;
  private bootCleanupTimer: ReturnType<typeof setTimeout> | null = null;

  constructor(
    private supabaseService: SupabaseService,
    private shippingService: ShippingService,
    @Optional() private paymentService?: PaymentService,
  ) {}

  onModuleInit(): void {
    this.bootCleanupTimer = setTimeout(() => {
      void this.cleanupExpiredDraftOrders().catch((err) => {
        this.logger.warn(`Initial draft cleanup failed: ${err instanceof Error ? err.message : String(err)}`);
      });
    }, 5000);
    this.bootCleanupTimer.unref?.();

    this.cleanupTimer = setInterval(() => {
      void this.cleanupExpiredDraftOrders().catch((err) => {
        this.logger.warn(`Periodic draft cleanup failed: ${err instanceof Error ? err.message : String(err)}`);
      });
    }, DRAFT_CLEANUP_INTERVAL_MS);
    this.cleanupTimer.unref?.();
  }

  onModuleDestroy(): void {
    if (this.bootCleanupTimer) {
      clearTimeout(this.bootCleanupTimer);
      this.bootCleanupTimer = null;
    }
    if (this.cleanupTimer) {
      clearInterval(this.cleanupTimer);
      this.cleanupTimer = null;
    }
  }

  async cleanupExpiredDraftOrders(ttlMinutes = DRAFT_ORDER_TTL_MINUTES): Promise<{ cleaned: number }> {
    const supabase = this.supabaseService.adminClient;
    const cutoffIso = new Date(Date.now() - ttlMinutes * 60 * 1000).toISOString();

    const { data: expiredDrafts, error } = await supabase
      .from('orders')
      .select('id, promo_code, discount')
      .eq('status', 'draft')
      .lt('created_at', cutoffIso)
      .limit(50);

    if (error || !expiredDrafts?.length) {
      return { cleaned: 0 };
    }

    let cleaned = 0;
    for (const draft of expiredDrafts) {
      const { data: cancelled, error: cancelErr } = await supabase
        .from('orders')
        .update({ status: 'cancelled' })
        .eq('id', draft.id)
        .eq('status', 'draft')
        .select('id')
        .single();

      if (cancelErr || !cancelled) continue;

      const { data: items } = await supabase
        .from('order_items')
        .select('variant_id, qty')
        .eq('order_id', draft.id);

      if (items?.length) {
        for (const item of items) {
          if (!item.variant_id || !item.qty) continue;
          const { error: restoreErr } = await supabase.rpc('restore_stock', {
            p_variant_id: item.variant_id,
            p_qty: Number(item.qty),
          });
          if (restoreErr) {
            this.logger.error(`Draft TTL cleanup failed to restore stock for variant ${item.variant_id}: ${restoreErr.message}`);
          }
        }
      }

      if (draft.promo_code && Number(draft.discount) > 0) {
        await restorePromoUsage(supabase, draft.promo_code);
      }

      cleaned++;
    }

    if (cleaned > 0) {
      this.logger.log(`Cleaned up ${cleaned} expired draft order(s) older than ${ttlMinutes}m`);
    }

    return { cleaned };
  }

  async validatePromo(code: string, subtotal: number) {
    if (!code?.trim()) throw new BadRequestException('Kode promo harus diisi.');
    const supabase = this.supabaseService.adminClient;
    const { data: promo, error } = await supabase
      .from('promo_codes')
      .select('code, discount_type, discount_value, max_discount, min_order_value, usage_limit, used_count, is_active, start_date, end_date')
      .eq('code', code.toUpperCase().trim())
      .maybeSingle();

    if (error) {
      this.logger.error('Promo validation error:', error.message);
      throw new BadRequestException('Gagal memvalidasi promo.');
    }
    if (!promo) throw new BadRequestException('Kode promo tidak ditemukan.');
    if (!promo.is_active) throw new BadRequestException('Kode promo sudah tidak aktif.');

    const now = new Date();
    if (promo.start_date && new Date(promo.start_date) > now)
      throw new BadRequestException('Kode promo belum bisa digunakan saat ini.');
    if (promo.end_date && new Date(promo.end_date) < now)
      throw new BadRequestException('Kode promo sudah kadaluarsa.');
    if (promo.usage_limit !== null && (promo.used_count || 0) >= promo.usage_limit)
      throw new BadRequestException('Kuota promo sudah habis.');
    if (promo.min_order_value && subtotal < promo.min_order_value)
      throw new BadRequestException(`Minimal belanja untuk promo ini adalah Rp${new Intl.NumberFormat('id-ID').format(promo.min_order_value)}`);

    let discountAmount: number;
    if (promo.discount_type === 'nominal') {
      discountAmount = promo.discount_value;
    } else {
      discountAmount = subtotal * (promo.discount_value / 100);
      if (promo.max_discount && discountAmount > promo.max_discount) {
        discountAmount = promo.max_discount;
      }
    }

    return {
      valid: true,
      code: promo.code,
      discount_type: promo.discount_type,
      discount_value: promo.discount_value,
      max_discount: promo.max_discount,
      discount_amount: discountAmount,
    };
  }

  /**
   * Create a draft order from the user's cart, validate stock, apply promo, and clear cart.
   * @param userId - Authenticated user ID
   * @param promoCode - Optional promo code to apply for discount
   * @returns Object with success flag and new order_id
   */
  async checkout(userId: string, promoCode?: string) {
    const supabase = this.supabaseService.adminClient;

    const { data: cartItems, error: cartError } = await supabase
      .from('cart_items')
      .select('id, qty, variant_id, produk_varian(price, ukuran, img, stok, produk(nama_produk))')
      .eq('user_id', userId);

    if (cartError) throw new BadRequestException('Gagal memuat keranjang.');
    if (!cartItems?.length) throw new BadRequestException('Keranjang Anda kosong.');

    // B-1: Validate stock (preliminary check - final atomic reservation below)
    for (const item of cartItems) {
      const variant = item.produk_varian as unknown as CartVariantJoin;
      if (!variant) throw new BadRequestException('Varian produk tidak ditemukan');
      const productName = variant.produk?.nama_produk || 'Produk';
      const availableStock = Number(variant.stok ?? 0);
      const requestedQty = Number(item.qty || 1);
      if (availableStock < requestedQty) {
        throw new BadRequestException(
          `Stok "${productName}" (${variant.ukuran || 'Reguler'}) tidak mencukupi. Tersedia: ${availableStock}, diminta: ${requestedQty}.`,
        );
      }
    }

    // Atomic stock reservation: decrement stock at DB level to prevent TOCTOU race
    const reservedItems: Array<{ variant_id: string; qty: number }> = [];
    const rollbackReservedStock = async () => {
      for (const reservedItem of reservedItems) {
        const { error: restoreErr } = await supabase.rpc('restore_stock', {
          p_variant_id: reservedItem.variant_id,
          p_qty: reservedItem.qty,
        });
        if (restoreErr) {
          this.logger.error(`Failed to rollback stock for variant ${reservedItem.variant_id}: ${restoreErr.message}`);
        }
      }
    };

    for (const item of cartItems) {
      const variant = item.produk_varian as unknown as CartVariantJoin;
      const qty = Number(item.qty || 1);
      const productName = variant?.produk?.nama_produk || 'Produk';
      const { data: reserved, error: reserveErr } = await supabase.rpc(
        'reserve_stock',
        { p_variant_id: item.variant_id, p_qty: qty },
      );
      if (reserveErr || !reserved) {
        await rollbackReservedStock();
        throw new BadRequestException(
          `Stok "${productName}" (${variant?.ukuran || 'Reguler'}) habis saat proses checkout. Silakan coba lagi.`,
        );
      }
      reservedItems.push({ variant_id: item.variant_id, qty });
    }

    let subtotal = 0;
    const itemsToInsert = cartItems.map((item) => {
      const variant = item.produk_varian as unknown as CartVariantJoin;
      if (!variant) throw new BadRequestException('Varian produk tidak ditemukan');
      const price = Number(variant.price || 0);
      const qty = Number(item.qty || 1);
      subtotal += price * qty;
      return {
        variant_id: item.variant_id,
        qty,
        price,
        ukuran: variant.ukuran || 'Reguler',
        product_name: variant.produk?.nama_produk || 'Produk',
        product_image: variant.img || '/placeholder.png',
      };
    });

    let discountAmount = 0;
    if (promoCode) {
      const { data: claimed, error: claimError } = await supabase.rpc(
        'claim_promo_if_available',
        { p_promo_code: promoCode.toUpperCase(), p_subtotal: subtotal },
      );

      if (claimError) {
        this.logger.error('Promo claim RPC error:', claimError.message);
        await rollbackReservedStock();
        throw new BadRequestException('Gagal memvalidasi promo.');
      }
      if (!claimed?.length) {
        await rollbackReservedStock();
        throw new BadRequestException('Kode promo tidak valid atau sudah habis.');
      }

      discountAmount = Number(claimed[0].discount_amount) || 0;
    }

    const grandTotal = Math.max(0, subtotal - discountAmount);
    const invoiceNumber = `INV-${Date.now()}-${crypto.randomBytes(4).toString('hex')}`;

    const { data: orderData, error: orderError } = await supabase
      .from('orders')
      .insert({
        user_id: userId,
        subtotal,
        grand_total: grandTotal,
        shipping_cost: 0,
        discount: discountAmount,
        status: 'draft',
        invoice_number: invoiceNumber,
        ...(promoCode ? { promo_code: promoCode.toUpperCase().trim() } : {}),
      })
      .select('id')
      .single();

    if (orderError) {
      this.logger.error('Failed to create order', orderError);
      await rollbackReservedStock();
      if (promoCode) {
        await restorePromoUsage(supabase, promoCode.toUpperCase().trim());
      }
      throw new BadRequestException('Gagal membuat pesanan.');
    }

    const { error: itemsError } = await supabase
      .from('order_items')
      .insert(itemsToInsert.map((item) => ({ order_id: orderData.id, ...item })));

    if (itemsError) {
      this.logger.error('Failed to insert order items', itemsError);
      await supabase.from('orders').delete().eq('id', orderData.id);
      await rollbackReservedStock();
      // Rollback promo usage if claimed
      if (promoCode) {
        await restorePromoUsage(supabase, promoCode.toUpperCase().trim());
      }
      throw new BadRequestException('Gagal memproses item pesanan.');
    }

    const { error: clearCartError } = await supabase
      .from('cart_items')
      .delete()
      .eq('user_id', userId);

    if (clearCartError) this.logger.warn(`Gagal menghapus cart_items untuk user ${userId}`);

    // Promo usage already incremented atomically in claim_promo_if_available

    return { success: true, order_id: orderData.id };
  }

  async finalizeOrder(orderId: string, userId: string, payload: FinalizeOrderDto) {
    const supabase = this.supabaseService.adminClient;

    const { data: order, error } = await supabase
      .from('orders')
      .select('id, user_id, status, subtotal, discount')
      .eq('id', orderId)
      .single();

    if (error || !order) throw new BadRequestException('Pesanan tidak ditemukan');
    if (order.user_id !== userId) throw new BadRequestException('Akses ditolak (Bukan pesanan Anda)');
    if (!['draft', 'pending'].includes(order.status)) throw new BadRequestException('Pesanan sudah diproses');

    const { data: orderItems, error: itemsErr } = await supabase
      .from('order_items')
      .select('qty, variant_id, produk_varian(berat, tinggi, diameter)')
      .eq('order_id', orderId);

    if (itemsErr) {
      this.logger.error('Failed to fetch order items for weight calc', itemsErr);
      throw new BadRequestException('Gagal menghitung dimensi paket');
    }
    if (!orderItems?.length) throw new BadRequestException('Pesanan tidak memiliki item');

    // --- Kalkulasi dimensi & berat paket realistis ---
    let baseWeight = 0;
    let maxTinggi = 0;
    let totalToples = 0;

    for (const item of orderItems) {
      const variant = item.produk_varian as unknown as OrderVariantJoin;
      const berat = Number(variant?.berat) || 340;
      const tinggi = Number(variant?.tinggi) || 7;
      const qty = Number(item.qty) || 1;
      baseWeight += berat * qty;
      maxTinggi = Math.max(maxTinggi, tinggi);
      totalToples += qty;
    }

    if (!totalToples) { totalToples = 1; baseWeight = 340; maxTinggi = 7; }

    const layers = totalToples <= STACK_THRESHOLD ? 1 : Math.min(MAX_LAYERS, 2);
    const toplesPerLayer = Math.ceil(totalToples / layers);
    const cols = Math.ceil(Math.sqrt(toplesPerLayer));
    const rows = Math.ceil(toplesPerLayer / cols);
    const cellSize = TOPLES_DIAMETER + GAP;

    const totalWeight = baseWeight + BASE_KARDUS_GR + (BUBBLE_PER_TOPLES_GR * totalToples);
    const totalLength = (cols * cellSize) + PADDING;
    const totalWidth = (rows * cellSize) + PADDING;
    const totalHeight = (maxTinggi * layers) + PADDING;

    const clientCourier = String(payload.shippingCourier || '').trim();
    const clientCost = Number(payload.shippingCost);
    const destinationAreaId = String(payload.shippingAreaId || '').trim();

    if (!clientCourier) throw new BadRequestException('Kurir pengiriman wajib dipilih');
    if (!Number.isFinite(clientCost) || clientCost < 0) throw new BadRequestException('Biaya pengiriman tidak valid');
    if (!destinationAreaId) throw new BadRequestException('Area tujuan pengiriman wajib dipilih');

    const subtotal = Number(order.subtotal || 0);
    const discount = Number(order.discount || 0);

    const ratesResult = await this.shippingService.getRates(
      destinationAreaId,
      totalWeight,
      totalLength,
      totalWidth,
      totalHeight,
      Math.max(0, subtotal - discount),
    );

    if (!ratesResult.data?.length) {
      this.logger.error(`Biteship rates returned empty for destination ${destinationAreaId}`);
      throw new BadRequestException('Gagal memverifikasi ongkos kirim. Coba lagi.');
    }

    const normalizeStr = (s: string) => s.toLowerCase().replace(/[^a-z0-9]/g, '');
    const clientCourierNorm = normalizeStr(clientCourier);

    const matchedRate = ratesResult.data.find((rate: ShippingRate) =>
      normalizeStr(rate.name) === clientCourierNorm || normalizeStr(rate.id) === clientCourierNorm,
    );

    if (!matchedRate) {
      this.logger.warn(`Courier "${clientCourier}" not found in Biteship rates. Available: ${ratesResult.data.map((r: ShippingRate) => r.name).join(', ')}`);
      throw new BadRequestException(`Kurir "${clientCourier}" tidak tersedia untuk tujuan ini. Silakan pilih kurir lain.`);
    }

    const verifiedCost = Number(matchedRate.cost);
    if (Math.abs(clientCost - verifiedCost) > 1) {
      this.logger.warn(`SHIPPING COST MISMATCH: client sent ${clientCost}, Biteship says ${verifiedCost} for courier ${clientCourier} (order ${orderId})`);
      throw new BadRequestException(
        `Harga ongkir tidak sesuai. Harga terbaru: Rp${new Intl.NumberFormat('id-ID').format(verifiedCost)}. Silakan refresh halaman checkout.`,
      );
    }

    const grandTotal = Math.max(0, subtotal - discount + verifiedCost);

    const { data: updatedOrder, error: updateError } = await supabase
      .from('orders')
      .update({
        customer_name: payload.customerName,
        customer_phone: payload.customerPhone,
        shipping_address: payload.shippingAddress,
        shipping_city: payload.shippingCity,
        shipping_postal_code: payload.shippingPostalCode,
        shipping_courier: payload.shippingCourier,
        shipping_cost: verifiedCost,
        grand_total: grandTotal,
        customer_note: payload.customerNote,
        status: 'pending',
        total_weight: Math.ceil(totalWeight),
        total_length: Math.ceil(totalLength),
        total_width: Math.ceil(totalWidth),
        total_height: Math.ceil(totalHeight),
        shipping_area_id: destinationAreaId,
      })
      .eq('id', orderId)
      .select('id, status, grand_total, shipping_cost, shipping_courier')
      .single();

    if (updateError) {
      this.logger.error(`Failed to update order finalization: ${updateError.message}`, updateError);
      throw new BadRequestException(`Gagal menyimpan detail pengiriman: ${updateError.message}`);
    }

    await supabase
      .from('users')
      .update({
        nama_user: payload.customerName,
        no_hp: payload.customerPhone,
        alamat: payload.shippingAddress,
      })
      .eq('id_user', userId);

    return { success: true, order: updatedOrder };
  }

  async cancelOrderByCustomer(orderId: string, userId: string) {
    const supabase = this.supabaseService.adminClient;

    const { data: order, error } = await supabase
      .from('orders')
      .select('id, status, user_id, promo_code, discount')
      .eq('id', orderId)
      .single();

    if (error || !order) throw new BadRequestException('Pesanan tidak ditemukan');
    if (order.user_id !== userId) throw new BadRequestException('Akses ditolak');

    const status = order.status.toLowerCase();

    // Draft/pending → langsung cancel
    if (['draft', 'pending'].includes(status)) {
      const { data: cancelled, error: cancelError } = await supabase
        .from('orders')
        .update({ status: 'cancelled' })
        .eq('id', orderId)
        .eq('status', order.status)
        .select('id, status')
        .single();
      if (cancelError || !cancelled) throw new BadRequestException('Gagal membatalkan pesanan (sudah diproses oleh operasi lain)');

      // Restore reserved stock (reserved during checkout via reserve_stock RPC)
      const { data: items } = await supabase
        .from('order_items')
        .select('variant_id, qty')
        .eq('order_id', orderId);
      if (items?.length) {
        for (const item of items) {
          const { error: restoreErr } = await supabase.rpc('restore_stock', {
            p_variant_id: item.variant_id,
            p_qty: Number(item.qty),
          });
          if (restoreErr) {
            this.logger.error(`Failed to restore stock for variant ${item.variant_id}: ${restoreErr.message}`);
          }
        }
        this.logger.log(`Stock restored for cancelled order ${orderId}`);
      }

      // Restore promo usage count on cancel
      if (order.promo_code && Number(order.discount) > 0) {
        await restorePromoUsage(supabase, order.promo_code);
        this.logger.log(`Promo usage restored for code ${order.promo_code} (order ${orderId})`);
      }

      // Cancel active Midtrans transaction if order was pending payment
      if (status === 'pending') {
        await this.paymentService?.cancelMidtransTransaction(orderId);
      }

      return { success: true, order: cancelled, message: 'Pesanan berhasil dibatalkan.' };
    }

    // Paid → request cancel (perlu persetujuan admin)
    if (status === 'paid') {
      const { data: requested, error: reqError } = await supabase
        .from('orders')
        .update({ status: 'cancel_requested' })
        .eq('id', orderId)
        .eq('status', 'paid')
        .select('id, status')
        .single();
      if (reqError || !requested) throw new BadRequestException('Gagal mengajukan pembatalan (status sudah berubah)');
      return { success: true, order: requested, message: 'Permintaan pembatalan dikirim ke admin. Mohon tunggu persetujuan.' };
    }

    // Status lain tidak bisa cancel
    throw new BadRequestException(
      `Pesanan dengan status "${status}" tidak dapat dibatalkan. Hubungi admin via WhatsApp untuk bantuan.`
    );
  }
}
