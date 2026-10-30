-- RPC function untuk restore stok saat order dibatalkan
-- Jalankan di Supabase SQL Editor

CREATE OR REPLACE FUNCTION increment_stock(p_variant_id UUID, p_qty INTEGER)
RETURNS VOID AS $$
BEGIN
  UPDATE produk_varian
  SET stok = stok + p_qty
  WHERE id = p_variant_id;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
