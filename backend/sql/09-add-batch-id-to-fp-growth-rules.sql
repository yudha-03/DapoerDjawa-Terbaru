-- Tambah kolom batch_id ke fp_growth_rules
-- Digunakan untuk atomic swap: insert new rules dulu, lalu delete old rules
-- Jalankan di Supabase SQL Editor

ALTER TABLE fp_growth_rules
ADD COLUMN IF NOT EXISTS batch_id TEXT;
