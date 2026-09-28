import * as crypto from 'crypto';

import { BadRequestException, Injectable, Logger } from '@nestjs/common';

import { SupabaseService } from '../../config/supabase.config';
import { ShippingService } from '../shipping/shipping.service';

@Injectable()
export class OrdersService {
  private readonly logger = new Logger(OrdersService.name);

  constructor(
    private supabaseService: SupabaseService,
    private shippingService: ShippingService,
  ) {}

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
      throw new BadRequestException(`Minimal belanja untuk promo ini adalah Rp${promo.min_order_value.toLocaleString('id-ID')}`);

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

  async checkout(userId: string, promoCode?: string) {
    const supabase = this.supabaseService.adminClient;

    const { data: cartItems, error: cartError } = await supabase
      .from('cart_items')
      .select('id, qty, variant_id, produk_varian(price, ukuran, img, produk(nama_produk))')
      .eq('user_id', userId);

    if (cartError) throw new BadRequestException('Gagal memuat keranjang.');
    if (!cartItems?.length) throw new BadRequestException('Keranjang Anda kosong.');

    let subtotal = 0;
    const itemsToInsert = cartItems.map((item) => {
      const variant = item.produk_varian as any;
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
        product_image: variant.img || '/placeholder.jpg',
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
        throw new BadRequestException('Gagal memvalidasi promo.');
      }
      if (!claimed?.length) throw new BadRequestException('Kode promo tidak valid atau sudah habis.');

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
      })
      .select('id')
      .single();

    if (orderError) {
      this.logger.error('Failed to create order', orderError);
      throw new BadRequestException('Gagal membuat pesanan.');
    }

    const { error: itemsError } = await supabase
      .from('order_items')
      .insert(itemsToInsert.map((item) => ({ order_id: orderData.id, ...item })));

    if (itemsError) {
      this.logger.error('Failed to insert order items', itemsError);
      await supabase.from('orders').delete().eq('id', orderData.id);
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

  async finalizeOrder(orderId: string, userId: string, payload: any) {
    const supabase = this.supabaseService.adminClient;

    const { data: order, error } = await supabase
      .from('orders')
      .select('*')
      .eq('id', orderId)
      .single();

    if (error || !order) throw new BadRequestException('Pesanan tidak ditemukan');
    if (order.user_id !== userId) throw new BadRequestException('Akses ditolak (Bukan pesanan Anda)');
    if (order.status !== 'draft') throw new BadRequestException('Pesanan sudah diproses');

    const { data: orderItems, error: itemsErr } = await supabase
      .from('order_items')
      .select('qty, variant_id, produk_varian(berat, tinggi, diameter)')
      .eq('order_id', orderId);

    if (itemsErr) {
      this.logger.error('Failed to fetch order items for weight calc', itemsErr);
      throw new BadRequestException('Gagal menghitung dimensi paket');
    }
    if (!orderItems?.length) throw new BadRequestException('Pesanan tidak memiliki item');

    let baseWeight = 0;
    let maxDiameter = 0;
    let totalItemHeight = 0;

    for (const item of orderItems) {
      const variant = item.produk_varian as any;
      const berat = Number(variant?.berat) || 300;
      const diameter = Number(variant?.diameter) || 12;
      const tinggi = Number(variant?.tinggi) || 5;
      const qty = Number(item.qty) || 1;
      baseWeight += berat * qty;
      maxDiameter = Math.max(maxDiameter, diameter);
      totalItemHeight += tinggi * qty;
    }

    const totalWeight = (baseWeight || 300) + 150;
    const totalLength = (maxDiameter || 12) + 2;
    const totalWidth = (maxDiameter || 12) + 2;
    const totalHeight = (totalItemHeight || 5) + 3;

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

    const matchedRate = ratesResult.data.find((rate: any) =>
      normalizeStr(rate.name) === clientCourierNorm || normalizeStr(rate.id) === clientCourierNorm,
    );

    if (!matchedRate) {
      this.logger.warn(`Courier "${clientCourier}" not found in Biteship rates. Available: ${ratesResult.data.map((r: any) => r.name).join(', ')}`);
      throw new BadRequestException(`Kurir "${clientCourier}" tidak tersedia untuk tujuan ini. Silakan pilih kurir lain.`);
    }

    const verifiedCost = Number(matchedRate.cost);
    if (Math.abs(clientCost - verifiedCost) > 1) {
      this.logger.warn(`SHIPPING COST MISMATCH: client sent ${clientCost}, Biteship says ${verifiedCost} for courier ${clientCourier} (order ${orderId})`);
      throw new BadRequestException(
        `Harga ongkir tidak sesuai. Harga terbaru: Rp${verifiedCost.toLocaleString('id-ID')}. Silakan refresh halaman checkout.`,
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
        total_weight: totalWeight,
        total_length: totalLength,
        total_width: totalWidth,
        total_height: totalHeight,
        shipping_area_id: destinationAreaId,
      })
      .eq('id', orderId)
      .select()
      .single();

    if (updateError) {
      this.logger.error('Failed to update order finalization', updateError);
      throw new BadRequestException('Gagal menyimpan detail pengiriman');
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
}
