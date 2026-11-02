-- Atomic stock reservation: decrement stock only if sufficient
CREATE OR REPLACE FUNCTION reserve_stock(p_variant_id UUID, p_qty INT)
RETURNS BOOLEAN
LANGUAGE plpgsql
AS $$
DECLARE
  rows_affected INT;
BEGIN
  UPDATE produk_varian
  SET stok = stok - p_qty
  WHERE id = p_variant_id AND stok >= p_qty;

  GET DIAGNOSTICS rows_affected = ROW_COUNT;
  RETURN rows_affected > 0;
END;
$$;

-- Restore stock (rollback reservation)
CREATE OR REPLACE FUNCTION restore_stock(p_variant_id UUID, p_qty INT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
BEGIN
  UPDATE produk_varian
  SET stok = stok + p_qty
  WHERE id = p_variant_id;
END;
$$;
