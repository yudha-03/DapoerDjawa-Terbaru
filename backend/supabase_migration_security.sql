-- ============================================================
-- Supabase SQL Migration: Security Fixes
-- Date: 2026-09-28
-- Fixes: VULN-001 (Promo Race Condition), VULN-005 (Stock Overselling)
-- ============================================================

-- ============================================================
-- FIX VULN-001: Atomic Promo Code Claim
-- Replaces separate check + increment with single atomic operation
-- Prevents race condition / double-spend on promo codes
-- ============================================================

CREATE OR REPLACE FUNCTION claim_promo_if_available(p_promo_code TEXT, p_subtotal NUMERIC)
RETURNS TABLE(discount_amount NUMERIC) AS $$
DECLARE
  v_promo RECORD;
  v_discount NUMERIC;
BEGIN
  -- Atomic: SELECT FOR UPDATE + increment in one transaction
  SELECT * INTO v_promo
  FROM promo_codes
  WHERE code = p_promo_code
    AND is_active = true
    AND (usage_limit IS NULL OR used_count < usage_limit)
    AND (start_date IS NULL OR start_date <= NOW())
    AND (end_date IS NULL OR end_date >= NOW())
    AND (min_order_value IS NULL OR min_order_value <= p_subtotal)
  FOR UPDATE SKIP LOCKED;

  IF NOT FOUND THEN
    RETURN; -- Returns empty set = promo not available
  END IF;

  -- Calculate discount
  IF v_promo.discount_type = 'nominal' THEN
    v_discount := v_promo.discount_value;
  ELSE
    v_discount := p_subtotal * v_promo.discount_value / 100;
    IF v_promo.max_discount IS NOT NULL AND v_discount > v_promo.max_discount THEN
      v_discount := v_promo.max_discount;
    END IF;
  END IF;

  -- Atomically increment usage count
  UPDATE promo_codes
  SET used_count = COALESCE(used_count, 0) + 1
  WHERE id = v_promo.id;

  RETURN QUERY SELECT v_discount;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- FIX VULN-005: Atomic Stock Reservation
-- Prevents overselling by checking stock >= qty before decrement
-- Returns false if insufficient stock
-- ============================================================

CREATE OR REPLACE FUNCTION reserve_stock(p_variant_id UUID, p_qty INT)
RETURNS BOOLEAN AS $$
DECLARE
  v_updated BOOLEAN;
BEGIN
  UPDATE produk_varian
  SET stok = stok - p_qty
  WHERE id = p_variant_id AND stok >= p_qty;

  GET DIAGNOSTICS v_updated = ROW_COUNT;
  RETURN v_updated > 0;
END;
$$ LANGUAGE plpgsql;

-- Function to release reserved stock (on payment failure/expiry)
CREATE OR REPLACE FUNCTION release_stock(p_variant_id UUID, p_qty INT)
RETURNS VOID AS $$
BEGIN
  UPDATE produk_varian
  SET stok = stok + p_qty
  WHERE id = p_variant_id;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- RLS Security: Ensure users cannot update their own role
-- (VULN-012 defense-in-depth)
-- ============================================================

-- Drop existing update policy if any (adjust name as needed)
-- ALTER POLICY "Users can update own profile" ON users
--   USING (auth.uid() = id_user)
--   WITH CHECK (
--     auth.uid() = id_user
--     AND role = (SELECT role FROM users WHERE id_user = auth.uid())
--   );

-- NOTE: Run this in Supabase SQL Editor to verify/fix RLS:
-- SELECT policyname, cmd, qual, with_check FROM pg_policies WHERE tablename = 'users';
-- Ensure no UPDATE policy allows changing the 'role' column for non-service-role clients.
