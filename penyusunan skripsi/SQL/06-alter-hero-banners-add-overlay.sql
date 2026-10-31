-- Migration: Tambah kolom overlay CTA di hero_banners
-- Jalankan di Supabase SQL Editor

ALTER TABLE hero_banners
  ADD COLUMN IF NOT EXISTS subtitle TEXT DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS promo_code TEXT DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS cta_text TEXT DEFAULT 'Belanja Sekarang';

COMMENT ON COLUMN hero_banners.subtitle IS 'Teks deskripsi di bawah judul banner, misal: Diskon 15% untuk semua kue kering';
COMMENT ON COLUMN hero_banners.promo_code IS 'Kode promo yang ditampilkan di banner, misal: LEBARAN26';
COMMENT ON COLUMN hero_banners.cta_text IS 'Teks tombol CTA, misal: Belanja Sekarang';
