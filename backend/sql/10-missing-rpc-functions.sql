-- 3 RPC functions yang sudah ada di Supabase tapi belum punya migration file
-- Jalankan di Supabase SQL Editor (idempotent - aman dijalankan ulang)

-- 1. decrement_stock: dipanggil oleh payment webhook saat status = paid
DROP FUNCTION IF EXISTS decrement_stock(UUID, INTEGER);
CREATE OR REPLACE FUNCTION decrement_stock(p_variant_id UUID, p_qty INTEGER)
RETURNS VOID AS $$
BEGIN
  UPDATE produk_varian
  SET stok = GREATEST(0, stok - p_qty)
  WHERE id = p_variant_id;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- 2. claim_promo_if_available: dipanggil saat checkout untuk validasi + claim promo atomik
-- Returns table dengan discount_amount agar checkout tahu berapa diskonnya
CREATE OR REPLACE FUNCTION claim_promo_if_available(p_promo_code TEXT, p_subtotal NUMERIC)
RETURNS TABLE(discount_amount NUMERIC) AS $$
DECLARE
  v_promo promo_codes%ROWTYPE;
  v_discount NUMERIC := 0;
BEGIN
  SELECT * INTO v_promo
  FROM promo_codes
  WHERE UPPER(code) = UPPER(p_promo_code)
    AND is_active = true
    AND (start_date IS NULL OR start_date <= NOW())
    AND (end_date IS NULL OR end_date >= NOW())
    AND (usage_limit IS NULL OR used_count < usage_limit)
    AND (min_order_value IS NULL OR p_subtotal >= min_order_value)
  FOR UPDATE;

  IF NOT FOUND THEN
    RETURN;
  END IF;

  -- Hitung diskon berdasarkan tipe
  IF v_promo.discount_type = 'percentage' THEN
    v_discount := p_subtotal * (v_promo.discount_value / 100);
    IF v_promo.max_discount IS NOT NULL THEN
      v_discount := LEAST(v_discount, v_promo.max_discount);
    END IF;
  ELSE
    v_discount := v_promo.discount_value;
  END IF;

  -- Increment usage count
  UPDATE promo_codes
  SET used_count = used_count + 1
  WHERE id = v_promo.id;

  RETURN QUERY SELECT v_discount;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- 3. claim_order_shipment: dipanggil saat request pickup ke Biteship
-- Atomic lock agar tidak double-request pickup
CREATE OR REPLACE FUNCTION claim_order_shipment(p_order_id UUID)
RETURNS BOOLEAN AS $$
DECLARE
  v_claimed BOOLEAN := false;
BEGIN
  UPDATE orders
  SET shipment_requested_at = NOW()
  WHERE id = p_order_id
    AND shipment_requested_at IS NULL
    AND status = 'paid';

  IF FOUND THEN
    v_claimed := true;
  END IF;

  RETURN v_claimed;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
