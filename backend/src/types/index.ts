export type Role = 'admin' | 'owner';
export type Tab = 'overview' | 'products' | 'orders' | 'settings';

export interface CurrentUserPayload {
  id: string;
  email: string;
  role: string;
}

export interface UserProfile {
  id_user: string;
  email: string;
  role: Role;
  nama_user?: string;
}

export interface ProductVariant {
  id: string;
  produk_id: string;
  raw_name: string;
  name: string;
  description: string;
  price: number;
  stock: number;
  weight: number;
  tinggi: number;
  diameter: number;
  image_url: string | null;
  foto_2: string | null;
  size: string;
}

export interface OrderItem {
  id: string;
  qty: number;
  price: number;
  product_name?: string;
  ukuran?: string;
  produk_varian?: {
    img?: string;
  };
}

export interface Order {
  id: string;
  invoice_number?: string;
  created_at: string;
  customer_name: string;
  customer_phone: string;
  shipping_address: string;
  shipping_city: string;
  shipping_courier: string;
  shipping_cost: number;
  subtotal?: number;
  discount?: number;
  grand_total: number;
  status: 'draft' | 'pending' | 'paid' | 'shipped' | 'delivered' | 'cancelled' | 'cancel_requested' | 'refunded' | 'returned';
  tracking_number: string | null;
  biteship_order_id: string | null;
  order_items?: OrderItem[];
}

export interface PromoCode {
  id: string;
  code: string;
  discount_type: 'nominal' | 'percentage';
  discount_value: number;
  max_discount?: number | null;
  min_order_value?: number | null;
  start_date?: string | null;
  end_date?: string | null;
  usage_limit?: number | null;
  used_count: number;
  is_active: boolean;
  created_at?: string;
  updated_at?: string;
}

export interface HeroBanner {
  id: string;
  title: string;
  subtitle?: string | null;
  promo_code?: string | null;
  cta_text?: string | null;
  image_url: string;
  link_url?: string | null;
  is_active: boolean;
  sort_order: number;
  created_at?: string;
}

/** Terminal statuses shared across services — union of all service-specific sets */
export const TERMINAL_STATUSES = ['paid', 'shipped', 'delivered', 'cancelled', 'refunded', 'returned'] as const;
/** Subset used by admin service to block status transitions */
export const ADMIN_TERMINAL_STATUSES = ['delivered', 'cancelled', 'refunded', 'returned'] as const;
/** Subset used by biteship webhooks to skip already-terminal orders */
export const BITESHIP_TERMINAL_STATUSES = ['delivered', 'cancelled', 'returned'] as const;
/** Subset used by payment webhooks — only truly final states where no further payment transitions make sense */
export const PAYMENT_TERMINAL_STATUSES = ['delivered', 'cancelled', 'refunded', 'returned'] as const;

// ── Shipping rate shape returned by ShippingService.getRates() ──
export interface ShippingRate {
  id: string;
  code: string;
  name: string;
  cost: number;
  estimation: string;
}

// ── Midtrans types ──
export interface MidtransVaNumber {
  bank: string;
  va_number: string;
}

export interface MidtransWebhookPayload {
  order_id: string;
  status_code: string;
  gross_amount: string;
  signature_key: string;
  transaction_status: string;
  payment_type: string;
  fraud_status?: string;
  va_numbers?: MidtransVaNumber[];
}

export interface MidtransSnapResponse {
  token: string;
  redirect_url: string;
  error_messages?: string[];
}

// ── Biteship types ──
export interface BiteshipTrackingResponse {
  success: boolean;
  error?: string;
  history?: Array<{
    note: string;
    status: string;
    updated_at: string;
  }>;
}

export interface BiteshipWebhookPayload {
  order_id?: string;
  status?: string;
  waybill_id?: string;
  courier?: {
    waybill_id?: string;
  };
}

/** Shape of order row with joined order_items(qty) from Supabase */
export interface OrderRowWithItems extends OrderRow {
  order_items?: Array<{ qty: number }>;
}

export interface OrderRow {
  id: string;
  invoice_number: string | null;
  user_id: string | null;
  status: string | null;
  subtotal: number | string | null;
  discount: number | string | null;
  shipping_cost: number | string | null;
  grand_total: number | string | null;
  shipping_courier: string | null;
  shipping_address: string | null;
  customer_name: string | null;
  customer_phone: string | null;
  shipping_city: string | null;
  shipping_postal_code: string | null;
  biteship_order_id: string | null;
  shipment_requested_at: string | null;
  total_weight: number | null;
  total_length: number | null;
  total_width: number | null;
  total_height: number | null;
  shipping_area_id: string | null;
  promo_code?: string | null;
}
