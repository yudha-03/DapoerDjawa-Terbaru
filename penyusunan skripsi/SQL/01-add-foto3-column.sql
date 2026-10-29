-- Task 1 & 3: Tambah kolom di Supabase
-- Run ini di Supabase SQL Editor

-- Foto ke-3 (macro close-up) di produk_varian
ALTER TABLE produk_varian ADD COLUMN IF NOT EXISTS foto_3 text;

-- Lift ratio di fp_growth_rules
ALTER TABLE fp_growth_rules ADD COLUMN IF NOT EXISTS lift double precision;

-- Product C untuk 3-itemset rules
ALTER TABLE fp_growth_rules ADD COLUMN IF NOT EXISTS product_c text;
