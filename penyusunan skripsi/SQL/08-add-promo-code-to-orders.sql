-- Add promo_code column to orders table for tracking which promo was used
-- Jalankan di Supabase SQL Editor

ALTER TABLE orders ADD COLUMN IF NOT EXISTS promo_code TEXT DEFAULT NULL;
