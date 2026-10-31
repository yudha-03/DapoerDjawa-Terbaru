-- RPC untuk adjust promo usage count
-- Digunakan saat cancel order dan rollback checkout failure
-- Jalankan di Supabase SQL Editor

-- Decrement promo usage (untuk cancel order / rollback checkout)
CREATE OR REPLACE FUNCTION decrement_promo_usage(p_promo_code TEXT)
RETURNS VOID AS $$
BEGIN
  UPDATE promo_codes
  SET used_count = GREATEST(0, used_count - 1)
  WHERE UPPER(code) = UPPER(p_promo_code)
    AND used_count > 0;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
