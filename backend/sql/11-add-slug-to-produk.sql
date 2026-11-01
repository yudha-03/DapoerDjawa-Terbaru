-- 11-add-slug-to-produk.sql
-- Tambah kolom slug ke tabel produk untuk SEO-friendly URLs
-- Jalankan di Supabase SQL Editor

-- 1. Tambah kolom
ALTER TABLE produk ADD COLUMN IF NOT EXISTS slug TEXT UNIQUE;

-- 2. Backfill dari nama_produk (lowercase, spasi jadi hyphen)
UPDATE produk SET slug = 'nastar-classic' WHERE nama_produk = 'Nastar Classic';
UPDATE produk SET slug = 'putri-salju' WHERE nama_produk = 'Putri Salju';
UPDATE produk SET slug = 'cookies-cokelat' WHERE nama_produk = 'Cookies Cokelat';
UPDATE produk SET slug = 'kastengel-keju' WHERE nama_produk = 'Kastengel Keju';
UPDATE produk SET slug = 'cookies-cokelat-vanila' WHERE nama_produk = 'Cookies Cokelat & Vanila';
UPDATE produk SET slug = 'nastar-daun' WHERE nama_produk = 'Nastar Daun';
UPDATE produk SET slug = 'nastar-keranjang' WHERE nama_produk = 'Nastar Keranjang';
UPDATE produk SET slug = 'kue-kacang' WHERE nama_produk = 'Kue Kacang';
UPDATE produk SET slug = 'sagu-keju' WHERE nama_produk = 'Sagu Keju';
UPDATE produk SET slug = 'lidah-kucing' WHERE nama_produk = 'Lidah Kucing';
UPDATE produk SET slug = 'semprit-bunga' WHERE nama_produk = 'Semprit Bunga';
UPDATE produk SET slug = 'semprit-panjang' WHERE nama_produk = 'Semprit Panjang';

-- 3. Pastikan semua slug terisi
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM produk WHERE slug IS NULL) THEN
    RAISE EXCEPTION 'Ada produk yang belum punya slug!';
  END IF;
END $$;

-- 4. Set NOT NULL setelah backfill
ALTER TABLE produk ALTER COLUMN slug SET NOT NULL;
