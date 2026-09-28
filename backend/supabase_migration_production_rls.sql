-- ============================================================
-- Supabase SQL Migration: PRODUCTION Security Fixes
-- Date: 2026-09-28
-- Source: Production Pentest Report (PENTEST_REPORT_PRODUCTION.md)
-- ============================================================
-- ⚠️ RUN THIS IN SUPABASE SQL EDITOR IMMEDIATELY
-- ⚠️ VULN-PROD-001 & 002: Tables are currently OPEN to anon DELETE/INSERT
-- ============================================================

-- ============================================================
-- STEP 1: Enable RLS on ALL tables
-- ============================================================

ALTER TABLE IF EXISTS promo_codes ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS reviews ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS users ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS cart_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS order_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS produk ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS produk_varian ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS hero_banners ENABLE ROW LEVEL SECURITY;

-- ============================================================
-- STEP 2: Drop existing overly-permissive policies (if any)
-- Run these — they will silently succeed even if policy doesn't exist
-- ============================================================

DO $$
DECLARE
    pol RECORD;
BEGIN
    FOR pol IN
        SELECT policyname, tablename
        FROM pg_policies
        WHERE schemaname = 'public'
    LOOP
        EXECUTE format('DROP POLICY IF EXISTS %I ON %I', pol.policyname, pol.tablename);
    END LOOP;
END;
$$;

-- ============================================================
-- STEP 3: Create proper RLS policies
-- ============================================================

-- -----------------------------------------------
-- Helper: Check if user is admin/owner
-- -----------------------------------------------
CREATE OR REPLACE FUNCTION is_admin_or_owner()
RETURNS BOOLEAN AS $$
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM users
    WHERE id_user = auth.uid()
    AND role IN ('admin', 'owner')
  );
END;
$$ LANGUAGE plpgsql SECURITY DEFINER STABLE;

-- -----------------------------------------------
-- PROMO_CODES: No public access. Admin/owner only.
-- Validation done via server-side RPC (claim_promo_if_available)
-- -----------------------------------------------

CREATE POLICY "promo_admin_select" ON promo_codes
  FOR SELECT USING (is_admin_or_owner());

CREATE POLICY "promo_admin_insert" ON promo_codes
  FOR INSERT WITH CHECK (is_admin_or_owner());

CREATE POLICY "promo_admin_update" ON promo_codes
  FOR UPDATE USING (is_admin_or_owner());

CREATE POLICY "promo_admin_delete" ON promo_codes
  FOR DELETE USING (is_admin_or_owner());

-- Allow the claim_promo_if_available function (SECURITY DEFINER) to bypass RLS
-- The function already runs as definer, so it bypasses RLS automatically.

-- -----------------------------------------------
-- USERS: Read own profile. Admin reads all. 
-- Update own profile EXCEPT role column.
-- -----------------------------------------------

CREATE POLICY "users_select_own" ON users
  FOR SELECT USING (
    auth.uid() = id_user OR is_admin_or_owner()
  );

CREATE POLICY "users_insert" ON users
  FOR INSERT WITH CHECK (auth.uid() = id_user);

CREATE POLICY "users_update_own" ON users
  FOR UPDATE USING (auth.uid() = id_user)
  WITH CHECK (
    auth.uid() = id_user
    AND role = (SELECT role FROM users WHERE id_user = auth.uid())
  );

CREATE POLICY "users_admin_update" ON users
  FOR UPDATE USING (is_admin_or_owner());

CREATE POLICY "users_admin_delete" ON users
  FOR DELETE USING (is_admin_or_owner());

-- -----------------------------------------------
-- ORDERS: Own orders only. Admin sees all.
-- -----------------------------------------------

CREATE POLICY "orders_select_own" ON orders
  FOR SELECT USING (
    auth.uid() = user_id OR is_admin_or_owner()
  );

CREATE POLICY "orders_insert_own" ON orders
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "orders_update_admin" ON orders
  FOR UPDATE USING (is_admin_or_owner());

-- Allow service_role to update (for webhooks/backend)
-- service_role bypasses RLS by default, so no policy needed.

-- -----------------------------------------------
-- ORDER_ITEMS: Via order ownership. Admin sees all.
-- -----------------------------------------------

CREATE POLICY "order_items_select" ON order_items
  FOR SELECT USING (
    order_id IN (SELECT id FROM orders WHERE user_id = auth.uid())
    OR is_admin_or_owner()
  );

CREATE POLICY "order_items_insert" ON order_items
  FOR INSERT WITH CHECK (
    order_id IN (SELECT id FROM orders WHERE user_id = auth.uid())
    OR is_admin_or_owner()
  );

-- -----------------------------------------------
-- CART_ITEMS: Own items only.
-- -----------------------------------------------

CREATE POLICY "cart_items_select_own" ON cart_items
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "cart_items_insert_own" ON cart_items
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "cart_items_update_own" ON cart_items
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "cart_items_delete_own" ON cart_items
  FOR DELETE USING (auth.uid() = user_id);

-- -----------------------------------------------
-- REVIEWS: Public read. Auth write own only.
-- -----------------------------------------------

CREATE POLICY "reviews_select_public" ON reviews
  FOR SELECT USING (true);

CREATE POLICY "reviews_insert_auth" ON reviews
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "reviews_update_own" ON reviews
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "reviews_delete_own" ON reviews
  FOR DELETE USING (
    auth.uid() = user_id OR is_admin_or_owner()
  );

-- -----------------------------------------------
-- PRODUK: Public read. Admin write.
-- -----------------------------------------------

CREATE POLICY "produk_select_public" ON produk
  FOR SELECT USING (true);

CREATE POLICY "produk_admin_insert" ON produk
  FOR INSERT WITH CHECK (is_admin_or_owner());

CREATE POLICY "produk_admin_update" ON produk
  FOR UPDATE USING (is_admin_or_owner());

CREATE POLICY "produk_admin_delete" ON produk
  FOR DELETE USING (is_admin_or_owner());

-- -----------------------------------------------
-- PRODUK_VARIAN: Public read. Admin write.
-- -----------------------------------------------

CREATE POLICY "produk_varian_select_public" ON produk_varian
  FOR SELECT USING (true);

CREATE POLICY "produk_varian_admin_insert" ON produk_varian
  FOR INSERT WITH CHECK (is_admin_or_owner());

CREATE POLICY "produk_varian_admin_update" ON produk_varian
  FOR UPDATE USING (is_admin_or_owner());

CREATE POLICY "produk_varian_admin_delete" ON produk_varian
  FOR DELETE USING (is_admin_or_owner());

-- -----------------------------------------------
-- HERO_BANNERS: Public read. Admin write.
-- -----------------------------------------------

CREATE POLICY "hero_banners_select_public" ON hero_banners
  FOR SELECT USING (true);

CREATE POLICY "hero_banners_admin_insert" ON hero_banners
  FOR INSERT WITH CHECK (is_admin_or_owner());

CREATE POLICY "hero_banners_admin_update" ON hero_banners
  FOR UPDATE USING (is_admin_or_owner());

CREATE POLICY "hero_banners_admin_delete" ON hero_banners
  FOR DELETE USING (is_admin_or_owner());

-- ============================================================
-- STEP 4: Storage bucket policies
-- Restrict listing to admin only, public read for specific buckets
-- ============================================================

-- Note: Storage policies are managed in Supabase Dashboard → Storage → Policies
-- Run these SQL commands to lock down bucket listing:

-- Remove public listing from all buckets
DELETE FROM storage.policies WHERE name LIKE '%list%' AND bucket_id IN ('banners', 'avatars', 'uploads', 'produk-images', 'products');

-- Allow public SELECT (download) for banners and product images only
INSERT INTO storage.policies (name, bucket_id, operation, definition, check_expression)
VALUES
  ('banners_public_read', 'banners', 'SELECT', 'true', NULL),
  ('produk_images_public_read', 'produk-images', 'SELECT', 'true', NULL)
ON CONFLICT DO NOTHING;

-- ============================================================
-- STEP 5: Disable PostgREST hints (VULN-PROD-010)
-- This needs to be done in Supabase Dashboard → API Settings
-- Or via this config change:
-- ============================================================

-- NOTE: PostgREST hint suppression cannot be done via SQL.
-- Go to Supabase Dashboard → Settings → API → 
-- Look for "Enable pg_net extension" or custom PostgREST config.
-- Set `db-extra-search-path` to limit schema exposure.

-- ============================================================
-- VERIFICATION: Check all policies are applied
-- ============================================================

SELECT tablename, policyname, cmd, permissive, qual
FROM pg_policies
WHERE schemaname = 'public'
ORDER BY tablename, policyname;
