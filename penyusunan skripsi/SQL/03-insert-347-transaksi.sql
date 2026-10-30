-- ============================================================
-- INSERT 347 TRANSAKSI DATA PENJUALAN DapoerDjawa
-- ke tabel orders + order_items
-- Run di Supabase SQL Editor
-- 
-- PENTING: Jalankan SETELAH 02-insert-12-produk-24-varian.sql
-- ============================================================

-- TRX-001
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251002-001', 'delivered', 595000, 595000, 'Budi Santoso', 0, 0, '2025-10-02T08:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-002
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251002-002', 'delivered', 435000, 435000, 'Hj. Mariam', 0, 0, '2025-10-02T08:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-003
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251003-003', 'delivered', 265000, 265000, 'Wahyu Setiawan', 0, 0, '2025-10-03T08:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-004
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251004-004', 'delivered', 540000, 540000, 'Raka Aditya', 0, 0, '2025-10-04T08:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '500gr', 2, 95000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-005
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251004-005', 'delivered', 1015000, 1015000, 'Tuti Handayani', 0, 0, '2025-10-04T08:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 3, 70000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Nastar Keranjang', '500gr', 3, 100000),
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-006
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251008-006', 'delivered', 75000, 75000, 'Hj. Mariam', 0, 0, '2025-10-08T08:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-007
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251009-007', 'delivered', 350000, 350000, 'Dewi Ratnasari', 0, 0, '2025-10-09T08:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-008
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251011-008', 'delivered', 110000, 110000, 'Evi Damayanti', 0, 0, '2025-10-11T08:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-009
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251018-009', 'delivered', 85000, 85000, 'Wati Mulyani', 0, 0, '2025-10-18T08:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-010
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251019-010', 'delivered', 290000, 290000, 'Ahmad Hidayat', 0, 0, '2025-10-19T08:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-011
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251027-011', 'delivered', 575000, 575000, 'Hj. Aminah', 0, 0, '2025-10-27T08:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-012
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251101-012', 'delivered', 260000, 260000, 'Nabila Syifa', 0, 0, '2025-11-01T08:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-013
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251101-013', 'delivered', 865000, 865000, 'Mira Susanti', 0, 0, '2025-11-01T08:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-014
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251103-014', 'delivered', 190000, 190000, 'Rini Agustina', 0, 0, '2025-11-03T08:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-015
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251110-015', 'delivered', 145000, 145000, 'Indah Permatasari', 0, 0, '2025-11-10T08:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-016
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251115-016', 'delivered', 250000, 250000, 'Rudi Hartono', 0, 0, '2025-11-15T08:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-017
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251121-017', 'delivered', 320000, 320000, 'Dewi Ratnasari', 0, 0, '2025-11-21T08:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-018
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251123-018', 'delivered', 310000, 310000, 'Joko Susilo', 0, 0, '2025-11-23T08:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-019
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251124-019', 'delivered', 555000, 555000, 'Nining Suryati', 0, 0, '2025-11-24T08:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-020
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251125-020', 'delivered', 285000, 285000, 'Yuni Astuti', 0, 0, '2025-11-25T08:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-021
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251126-021', 'delivered', 120000, 120000, 'Fitri Handayani', 0, 0, '2025-11-26T08:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-022
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251126-022', 'delivered', 215000, 215000, 'Dedi Supriadi', 0, 0, '2025-11-26T08:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-023
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251128-023', 'delivered', 120000, 120000, 'Salma Khaira', 0, 0, '2025-11-28T08:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-024
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251128-024', 'delivered', 490000, 490000, 'Gunawan Saputra', 0, 0, '2025-11-28T08:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-025
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251129-025', 'delivered', 75000, 75000, 'Ida Farida', 0, 0, '2025-11-29T08:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-026
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251203-026', 'delivered', 680000, 680000, 'Murni Astuti', 0, 0, '2025-12-03T08:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 4, 75000),
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-027
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251206-027', 'delivered', 690000, 690000, 'Ningsih Pratiwi', 0, 0, '2025-12-06T08:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 3, 110000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-028
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251209-028', 'delivered', 1045000, 1045000, 'Fitri Handayani', 0, 0, '2025-12-09T08:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 4, 70000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '500gr', 4, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-029
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-029', 'delivered', 215000, 215000, 'Ahmad Hidayat', 0, 0, '2025-12-11T08:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-030
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-030', 'delivered', 420000, 420000, 'Hj. Rukmini', 0, 0, '2025-12-11T09:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Sagu Keju', '300gr', 3, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-031
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-031', 'delivered', 470000, 470000, 'Indah Permatasari', 0, 0, '2025-12-11T09:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '300gr', 4, 60000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-032
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251212-032', 'delivered', 310000, 310000, 'Lilis Suryani', 0, 0, '2025-12-12T09:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-033
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251212-033', 'delivered', 330000, 330000, 'Ani Kartini', 0, 0, '2025-12-12T09:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 3, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-034
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-034', 'delivered', 790000, 790000, 'Hj. Salmah', 0, 0, '2025-12-13T09:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 4, 110000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Semprit Panjang', '300gr', 3, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-035
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-035', 'delivered', 210000, 210000, 'Arif Rahman', 0, 0, '2025-12-13T09:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-036
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-036', 'delivered', 360000, 360000, 'Hj. Salmah', 0, 0, '2025-12-13T09:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 4, 75000),
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-037
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251214-037', 'delivered', 95000, 95000, 'Herlina Wijaya', 0, 0, '2025-12-14T09:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-038
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251214-038', 'delivered', 190000, 190000, 'Agus Prasetyo', 0, 0, '2025-12-14T09:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-039
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251215-039', 'delivered', 655000, 655000, 'Tuti Handayani', 0, 0, '2025-12-15T09:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 4, 110000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-040
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251215-040', 'delivered', 335000, 335000, 'Yanti Susilawati', 0, 0, '2025-12-15T09:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-041
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-041', 'delivered', 585000, 585000, 'Lastri Widodo', 0, 0, '2025-12-16T09:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 4, 75000),
  ('Sagu Keju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-042
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-042', 'refunded', 790000, 790000, 'Ayu Lestari', 0, 0, '2025-12-16T09:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 4, 70000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-043
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-043', 'delivered', 980000, 980000, 'Rudi Hartono', 0, 0, '2025-12-16T09:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 4, 70000),
  ('Putri Salju', '300gr', 4, 60000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-044
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-044', 'delivered', 240000, 240000, 'Imas Rosmiati', 0, 0, '2025-12-16T09:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-045
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-045', 'delivered', 680000, 680000, 'Hj. Salmah', 0, 0, '2025-12-17T09:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 4, 75000),
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-046
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-046', 'delivered', 480000, 480000, 'Rizky Firmansyah', 0, 0, '2025-12-17T09:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-047
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-047', 'delivered', 80000, 80000, 'Lia Amelia', 0, 0, '2025-12-17T09:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-048
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-048', 'delivered', 500000, 500000, 'Farel Ananda', 0, 0, '2025-12-18T09:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-049
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-049', 'delivered', 650000, 650000, 'Raka Aditya', 0, 0, '2025-12-18T09:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Putri Salju', '300gr', 3, 60000),
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-050
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-050', 'delivered', 325000, 325000, 'Fatimah Azzahra', 0, 0, '2025-12-18T09:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-051
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251219-051', 'delivered', 405000, 405000, 'Dian Anggraini', 0, 0, '2025-12-19T09:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-052
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251219-052', 'delivered', 360000, 360000, 'Ani Kartini', 0, 0, '2025-12-19T09:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Sagu Keju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-053
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-053', 'delivered', 265000, 265000, 'Ratna Dewi', 0, 0, '2025-12-20T09:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-054
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-054', 'delivered', 190000, 190000, 'Kartini Budiman', 0, 0, '2025-12-20T09:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-055
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-055', 'delivered', 575000, 575000, 'Hendra Wijaya', 0, 0, '2025-12-20T09:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-056
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251221-056', 'delivered', 500000, 500000, 'Fitri Handayani', 0, 0, '2025-12-21T09:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-057
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251222-057', 'delivered', 645000, 645000, 'Neneng Rohimah', 0, 0, '2025-12-22T09:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Sagu Keju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-058
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251222-058', 'delivered', 500000, 500000, 'Ahmad Hidayat', 0, 0, '2025-12-22T09:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-059
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251223-059', 'delivered', 240000, 240000, 'Kartini Budiman', 0, 0, '2025-12-23T09:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-060
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251223-060', 'delivered', 430000, 430000, 'Fatimah Azzahra', 0, 0, '2025-12-23T10:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-061
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251223-061', 'delivered', 140000, 140000, 'Dian Anggraini', 0, 0, '2025-12-23T10:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-062
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251223-062', 'delivered', 380000, 380000, 'Budi Santoso', 0, 0, '2025-12-23T10:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-063
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-063', 'delivered', 530000, 530000, 'Hj. Mariam', 0, 0, '2025-12-24T10:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '300gr', 4, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-064
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-064', 'delivered', 215000, 215000, 'Imas Rosmiati', 0, 0, '2025-12-24T10:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-065
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-065', 'delivered', 215000, 215000, 'Hj. Rukmini', 0, 0, '2025-12-24T10:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-066
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251225-066', 'delivered', 735000, 735000, 'Lilis Suryani', 0, 0, '2025-12-25T10:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 3, 110000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-067
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251227-067', 'delivered', 50000, 50000, 'Kokom Komariah', 0, 0, '2025-12-27T10:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-068
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251230-068', 'delivered', 335000, 335000, 'Indah Permatasari', 0, 0, '2025-12-30T10:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-069
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251231-069', 'cancelled', 1205000, 1205000, 'Yanti Susilawati', 0, 0, '2025-12-31T10:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 4, 110000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '500gr', 4, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-070
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260101-070', 'delivered', 100000, 100000, 'Sri Wahyuni', 0, 0, '2026-01-01T10:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-071
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260102-071', 'delivered', 470000, 470000, 'Hj. Mariam', 0, 0, '2026-01-02T10:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-072
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260102-072', 'refunded', 355000, 355000, 'Ani Kartini', 0, 0, '2026-01-02T10:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-073
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260103-073', 'delivered', 750000, 750000, 'Fitri Handayani', 0, 0, '2026-01-03T10:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 3, 110000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-074
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260104-074', 'delivered', 240000, 240000, 'Hendra Wijaya', 0, 0, '2026-01-04T10:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-075
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260105-075', 'delivered', 695000, 695000, 'Nabila Syifa', 0, 0, '2026-01-05T10:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 3, 110000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '300gr', 3, 75000),
  ('Semprit Bunga', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-076
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260106-076', 'delivered', 75000, 75000, 'Yuni Astuti', 0, 0, '2026-01-06T10:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-077
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260107-077', 'delivered', 520000, 520000, 'Dedi Supriadi', 0, 0, '2026-01-07T10:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-078
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260109-078', 'delivered', 450000, 450000, 'Wati Mulyani', 0, 0, '2026-01-09T10:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Sagu Keju', '500gr', 1, 95000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-079
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260111-079', 'delivered', 580000, 580000, 'Galih Setiawan', 0, 0, '2026-01-11T10:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Putri Salju', '500gr', 2, 95000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Nastar Daun', '300gr', 1, 75000),
  ('Lidah Kucing', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-080
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260112-080', 'delivered', 220000, 220000, 'Hj. Salmah', 0, 0, '2026-01-12T10:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-081
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260117-081', 'delivered', 110000, 110000, 'Fitri Handayani', 0, 0, '2026-01-17T10:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-082
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260118-082', 'cancelled', 215000, 215000, 'Asih Purwanti', 0, 0, '2026-01-18T10:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-083
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260121-083', 'delivered', 215000, 215000, 'Galih Setiawan', 0, 0, '2026-01-21T10:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-084
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260125-084', 'delivered', 95000, 95000, 'Nining Suryati', 0, 0, '2026-01-25T10:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-085
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260127-085', 'delivered', 135000, 135000, 'Imas Rosmiati', 0, 0, '2026-01-27T10:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-086
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260129-086', 'delivered', 575000, 575000, 'Dewi Ratnasari', 0, 0, '2026-01-29T10:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Sagu Keju', '500gr', 1, 95000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-087
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260129-087', 'delivered', 220000, 220000, 'Rudi Hartono', 0, 0, '2026-01-29T10:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-088
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260130-088', 'delivered', 265000, 265000, 'Ahmad Hidayat', 0, 0, '2026-01-30T10:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-089
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260131-089', 'delivered', 220000, 220000, 'Cucu Nurhasanah', 0, 0, '2026-01-31T10:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-090
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260204-090', 'delivered', 70000, 70000, 'Lilis Suryani', 0, 0, '2026-02-04T11:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-091
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260210-091', 'delivered', 120000, 120000, 'Asih Purwanti', 0, 0, '2026-02-10T11:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-092
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260213-092', 'delivered', 530000, 530000, 'Hj. Mariam', 0, 0, '2026-02-13T11:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '300gr', 3, 60000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-093
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260215-093', 'delivered', 120000, 120000, 'Yulia Rahayu', 0, 0, '2026-02-15T11:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-094
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260216-094', 'delivered', 650000, 650000, 'Dian Anggraini', 0, 0, '2026-02-16T11:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Putri Salju', '500gr', 2, 95000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-095
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260217-095', 'delivered', 220000, 220000, 'Fitri Handayani', 0, 0, '2026-02-17T11:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-096
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260218-096', 'delivered', 460000, 460000, 'Cucu Nurhasanah', 0, 0, '2026-02-18T11:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-097
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260218-097', 'delivered', 165000, 165000, 'Asih Purwanti', 0, 0, '2026-02-18T11:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-098
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260218-098', 'delivered', 250000, 250000, 'Dian Anggraini', 0, 0, '2026-02-18T11:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-099
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260219-099', 'delivered', 460000, 460000, 'Gunawan Saputra', 0, 0, '2026-02-19T11:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 1, 95000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-100
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260220-100', 'delivered', 135000, 135000, 'Yanti Susilawati', 0, 0, '2026-02-20T11:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-101
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260220-101', 'delivered', 375000, 375000, 'Gunawan Saputra', 0, 0, '2026-02-20T11:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '500gr', 2, 95000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-102
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260222-102', 'delivered', 280000, 280000, 'Erna Wati', 0, 0, '2026-02-22T11:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-103
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260222-103', 'delivered', 510000, 510000, 'Asih Purwanti', 0, 0, '2026-02-22T11:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 3, 70000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-104
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260224-104', 'delivered', 275000, 275000, 'Bayu Anggara', 0, 0, '2026-02-24T11:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-105
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260224-105', 'delivered', 245000, 245000, 'Ani Kartini', 0, 0, '2026-02-24T11:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 2, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-106
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260224-106', 'delivered', 155000, 155000, 'Hj. Mariam', 0, 0, '2026-02-24T11:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 2, 50000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-107
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260224-107', 'delivered', 515000, 515000, 'Nabila Syifa', 0, 0, '2026-02-24T11:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-108
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260225-108', 'delivered', 735000, 735000, 'Imas Rosmiati', 0, 0, '2026-02-25T11:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 3, 110000),
  ('Putri Salju', '300gr', 3, 60000),
  ('Kastengel Keju', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-109
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260226-109', 'delivered', 185000, 185000, 'Ahmad Hidayat', 0, 0, '2026-02-26T11:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 2, 50000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-110
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260226-110', 'delivered', 60000, 60000, 'Tuti Handayani', 0, 0, '2026-02-26T11:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-111
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260227-111', 'delivered', 185000, 185000, 'Fitri Handayani', 0, 0, '2026-02-27T11:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 2, 50000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-112
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260227-112', 'delivered', 240000, 240000, 'Kartini Budiman', 0, 0, '2026-02-27T11:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-113
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260228-113', 'delivered', 190000, 190000, 'Fajar Nugroho', 0, 0, '2026-02-28T11:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '300gr', 2, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-114
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260301-114', 'cancelled', 140000, 140000, 'Darmi Lestari', 0, 0, '2026-03-01T11:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-115
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260301-115', 'delivered', 255000, 255000, 'Titik Suhartini', 0, 0, '2026-03-01T11:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-116
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260301-116', 'delivered', 55000, 55000, 'Ani Kartini', 0, 0, '2026-03-01T11:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-117
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260301-117', 'delivered', 270000, 270000, 'Joko Susilo', 0, 0, '2026-03-01T11:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Cookies Cokelat & Vanila', '300gr', 4, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-118
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260302-118', 'delivered', 250000, 250000, 'Ani Kartini', 0, 0, '2026-03-02T11:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-119
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260302-119', 'delivered', 490000, 490000, 'Hj. Rukmini', 0, 0, '2026-03-02T11:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 4, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-120
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-120', 'delivered', 80000, 80000, 'Indah Permatasari', 0, 0, '2026-03-03T12:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-121
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-121', 'delivered', 160000, 160000, 'Hj. Salmah', 0, 0, '2026-03-03T12:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-122
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-122', 'delivered', 210000, 210000, 'Galih Setiawan', 0, 0, '2026-03-03T12:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-123
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-123', 'delivered', 335000, 335000, 'Wati Mulyani', 0, 0, '2026-03-04T12:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-124
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-124', 'delivered', 160000, 160000, 'Murni Astuti', 0, 0, '2026-03-04T12:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-125
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-125', 'delivered', 235000, 235000, 'Hj. Salmah', 0, 0, '2026-03-04T12:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 3, 50000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-126
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-126', 'delivered', 190000, 190000, 'Tuti Handayani', 0, 0, '2026-03-04T12:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '300gr', 2, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-127
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-127', 'delivered', 840000, 840000, 'Wiwin Winarti', 0, 0, '2026-03-05T12:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 3, 70000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '300gr', 4, 75000),
  ('Lidah Kucing', '500gr', 2, 85000),
  ('Nastar Keranjang', '300gr', 1, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-128
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260306-128', 'delivered', 680000, 680000, 'Endang Supriyati', 0, 0, '2026-03-06T12:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 3, 110000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-129
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260306-129', 'delivered', 290000, 290000, 'Ahmad Hidayat', 0, 0, '2026-03-06T12:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-130
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260306-130', 'delivered', 420000, 420000, 'Nabila Syifa', 0, 0, '2026-03-06T12:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-131
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260307-131', 'delivered', 135000, 135000, 'Wahyu Setiawan', 0, 0, '2026-03-07T12:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-132
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260307-132', 'cancelled', 420000, 420000, 'Cucu Nurhasanah', 0, 0, '2026-03-07T12:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '500gr', 2, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-133
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-133', 'delivered', 650000, 650000, 'Nining Suryati', 0, 0, '2026-03-08T12:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Putri Salju', '500gr', 2, 95000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-134
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-134', 'delivered', 380000, 380000, 'Hendra Wijaya', 0, 0, '2026-03-08T12:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-135
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-135', 'cancelled', 495000, 495000, 'Indah Permatasari', 0, 0, '2026-03-08T12:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 3, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-136
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-136', 'delivered', 95000, 95000, 'Imas Rosmiati', 0, 0, '2026-03-08T12:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-137
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-137', 'delivered', 480000, 480000, 'Darmi Lestari', 0, 0, '2026-03-08T12:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 4, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-138
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260309-138', 'delivered', 135000, 135000, 'Lilis Suryani', 0, 0, '2026-03-09T12:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 3, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-139
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260310-139', 'delivered', 965000, 965000, 'Kevin Saputra', 0, 0, '2026-03-10T12:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-140
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260310-140', 'delivered', 60000, 60000, 'Putri Wulandari', 0, 0, '2026-03-10T12:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-141
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260311-141', 'delivered', 95000, 95000, 'Novi Andriani', 0, 0, '2026-03-11T12:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-142
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-142', 'delivered', 740000, 740000, 'Susi Marlina', 0, 0, '2026-03-12T12:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '300gr', 4, 60000),
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-143
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-143', 'cancelled', 75000, 75000, 'Asih Purwanti', 0, 0, '2026-03-12T12:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-144
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-144', 'delivered', 580000, 580000, 'Zahra Putri Amelia', 0, 0, '2026-03-12T12:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-145
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-145', 'delivered', 170000, 170000, 'Sumiati Rahman', 0, 0, '2026-03-12T12:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-146
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-146', 'delivered', 565000, 565000, 'Indah Permatasari', 0, 0, '2026-03-12T12:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-147
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-147', 'delivered', 785000, 785000, 'Asih Purwanti', 0, 0, '2026-03-12T12:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 3, 70000),
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-148
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-148', 'delivered', 405000, 405000, 'Rini Agustina', 0, 0, '2026-03-13T12:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 4, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-149
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-149', 'delivered', 630000, 630000, 'Nurul Hidayah', 0, 0, '2026-03-13T12:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Sagu Keju', '300gr', 1, 60000),
  ('Kue Kacang', '500gr', 2, 80000),
  ('Nastar Daun', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-150
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-150', 'delivered', 205000, 205000, 'Fajar Nugroho', 0, 0, '2026-03-13T13:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 3, 50000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-151
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260314-151', 'delivered', 235000, 235000, 'Rina Marlina', 0, 0, '2026-03-14T13:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 3, 50000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-152
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260315-152', 'delivered', 200000, 200000, 'Agus Prasetyo', 0, 0, '2026-03-15T13:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 4, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-153
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260315-153', 'delivered', 430000, 430000, 'Lia Amelia', 0, 0, '2026-03-15T13:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Kastengel Keju', '300gr', 4, 75000),
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-154
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260315-154', 'cancelled', 105000, 105000, 'Bambang Irawan', 0, 0, '2026-03-15T13:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-155
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-155', 'delivered', 250000, 250000, 'Hj. Salmah', 0, 0, '2026-03-16T13:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '300gr', 4, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-156
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-156', 'delivered', 280000, 280000, 'Imas Rosmiati', 0, 0, '2026-03-16T13:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '500gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-157
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260317-157', 'delivered', 835000, 835000, 'Nurul Hidayah', 0, 0, '2026-03-17T13:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 4, 110000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 2, 95000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-158
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-158', 'delivered', 115000, 115000, 'Cucu Nurhasanah', 0, 0, '2026-03-18T13:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-159
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-159', 'delivered', 350000, 350000, 'Raka Aditya', 0, 0, '2026-03-18T13:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 4, 70000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-160
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-160', 'delivered', 135000, 135000, 'Ningsih Pratiwi', 0, 0, '2026-03-26T13:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 2, 45000),
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-161
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-161', 'cancelled', 100000, 100000, 'Farel Ananda', 0, 0, '2026-03-27T13:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-162
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-162', 'delivered', 95000, 95000, 'Rina Marlina', 0, 0, '2026-03-27T13:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-163
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-163', 'delivered', 530000, 530000, 'Yuni Astuti', 0, 0, '2026-03-27T13:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-164
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-164', 'delivered', 350000, 350000, 'Galih Setiawan', 0, 0, '2026-03-27T13:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '500gr', 4, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-165
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260328-165', 'delivered', 840000, 840000, 'Rizky Firmansyah', 0, 0, '2026-03-28T13:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 3, 110000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Sagu Keju', '500gr', 2, 95000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Cookies Cokelat', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-166
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260329-166', 'delivered', 85000, 85000, 'Wiwin Winarti', 0, 0, '2026-03-29T13:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-167
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260330-167', 'delivered', 60000, 60000, 'Bambang Irawan', 0, 0, '2026-03-30T13:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-168
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260330-168', 'delivered', 290000, 290000, 'Hj. Salmah', 0, 0, '2026-03-30T13:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-169
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260331-169', 'delivered', 900000, 900000, 'Tuti Handayani', 0, 0, '2026-03-31T13:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 4, 70000),
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-170
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260401-170', 'delivered', 135000, 135000, 'Hj. Rukmini', 0, 0, '2026-04-01T13:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 2, 45000),
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-171
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260401-171', 'delivered', 420000, 420000, 'Tuti Handayani', 0, 0, '2026-04-01T13:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 3, 70000),
  ('Semprit Panjang', '500gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-172
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-172', 'delivered', 690000, 690000, 'Titik Suhartini', 0, 0, '2026-04-02T13:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-173
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-173', 'delivered', 275000, 275000, 'Erna Wati', 0, 0, '2026-04-02T13:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 3, 45000),
  ('Semprit Panjang', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-174
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-174', 'delivered', 790000, 790000, 'Susi Marlina', 0, 0, '2026-04-03T13:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-175
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-175', 'delivered', 440000, 440000, 'Titik Suhartini', 0, 0, '2026-04-03T13:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 1, 95000),
  ('Semprit Panjang', '300gr', 1, 45000),
  ('Lidah Kucing', '300gr', 2, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-176
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-176', 'delivered', 280000, 280000, 'Sumiati Rahman', 0, 0, '2026-04-03T13:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 4, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-177
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-177', 'delivered', 1105000, 1105000, 'Lilis Suryani', 0, 0, '2026-04-03T13:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Sagu Keju', '500gr', 3, 95000),
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-178
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260404-178', 'delivered', 180000, 180000, 'Farel Ananda', 0, 0, '2026-04-04T13:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 3, 45000),
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-179
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260404-179', 'refunded', 675000, 675000, 'Kartini Budiman', 0, 0, '2026-04-04T13:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000),
  ('Lidah Kucing', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-180
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260404-180', 'delivered', 770000, 770000, 'Tiara Wulandari', 0, 0, '2026-04-04T14:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000),
  ('Lidah Kucing', '300gr', 4, 55000),
  ('Sagu Keju', '300gr', 1, 60000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-181
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-181', 'delivered', 115000, 115000, 'Bayu Anggara', 0, 0, '2026-04-05T14:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-182
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-182', 'delivered', 325000, 325000, 'Ratna Dewi', 0, 0, '2026-04-05T14:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Semprit Panjang', '500gr', 4, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-183
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-183', 'delivered', 280000, 280000, 'Tuti Handayani', 0, 0, '2026-04-05T14:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 3, 70000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-184
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-184', 'delivered', 1080000, 1080000, 'Endang Supriyati', 0, 0, '2026-04-06T14:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 2, 50000),
  ('Cookies Cokelat & Vanila', '300gr', 3, 55000),
  ('Lidah Kucing', '300gr', 3, 55000),
  ('Kue Kacang', '500gr', 4, 80000),
  ('Nastar Classic', '500gr', 3, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-185
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-185', 'delivered', 725000, 725000, 'Endang Supriyati', 0, 0, '2026-04-06T14:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 3, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000),
  ('Lidah Kucing', '500gr', 2, 85000),
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-186
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-186', 'delivered', 115000, 115000, 'Euis Nurjanah', 0, 0, '2026-04-06T14:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-187
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-187', 'delivered', 210000, 210000, 'Susi Marlina', 0, 0, '2026-04-06T14:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-188
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-188', 'delivered', 520000, 520000, 'Rina Marlina', 0, 0, '2026-04-07T14:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 2, 50000),
  ('Cookies Cokelat & Vanila', '300gr', 3, 55000),
  ('Lidah Kucing', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-189
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-189', 'delivered', 1305000, 1305000, 'Sri Wahyuni', 0, 0, '2026-04-07T14:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 3, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000),
  ('Lidah Kucing', '500gr', 4, 85000),
  ('Nastar Classic', '500gr', 1, 110000),
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-190
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260408-190', 'delivered', 280000, 280000, 'Siti Rahmawati', 0, 0, '2026-04-08T14:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '500gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-191
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-191', 'refunded', 525000, 525000, 'Dedi Supriadi', 0, 0, '2026-04-09T14:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 2, 80000),
  ('Cookies Cokelat & Vanila', '300gr', 2, 55000),
  ('Lidah Kucing', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-192
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-192', 'delivered', 150000, 150000, 'Joko Susilo', 0, 0, '2026-04-09T14:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '300gr', 3, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-193
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-193', 'delivered', 660000, 660000, 'Rini Agustina', 0, 0, '2026-04-09T14:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 2, 50000),
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000),
  ('Lidah Kucing', '300gr', 4, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-194
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260410-194', 'delivered', 320000, 320000, 'Wahyu Setiawan', 0, 0, '2026-04-10T14:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 4, 45000),
  ('Semprit Panjang', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-195
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260410-195', 'delivered', 70000, 70000, 'Tuti Handayani', 0, 0, '2026-04-10T14:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-196
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260410-196', 'delivered', 280000, 280000, 'Nabila Syifa', 0, 0, '2026-04-10T14:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '500gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-197
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260410-197', 'delivered', 330000, 330000, 'Herlina Wijaya', 0, 0, '2026-04-10T14:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 2, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-198
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260411-198', 'delivered', 345000, 345000, 'Tiara Wulandari', 0, 0, '2026-04-11T14:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 3, 70000),
  ('Semprit Panjang', '300gr', 3, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-199
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260412-199', 'delivered', 160000, 160000, 'Galih Setiawan', 0, 0, '2026-04-12T14:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 2, 45000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-200
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260412-200', 'delivered', 330000, 330000, 'Endang Supriyati', 0, 0, '2026-04-12T14:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Lidah Kucing', '300gr', 3, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-201
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260414-201', 'delivered', 1075000, 1075000, 'Wulan Sari', 0, 0, '2026-04-14T14:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 4, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Lidah Kucing', '500gr', 2, 85000),
  ('Kue Kacang', '300gr', 4, 50000),
  ('Nastar Keranjang', '500gr', 3, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-202
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260416-202', 'delivered', 280000, 280000, 'Dimas Pratama', 0, 0, '2026-04-16T14:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '500gr', 4, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-203
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260417-203', 'delivered', 210000, 210000, 'Yayah Rokayah', 0, 0, '2026-04-17T14:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-204
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260422-204', 'delivered', 210000, 210000, 'Galih Setiawan', 0, 0, '2026-04-22T14:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-205
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260423-205', 'delivered', 650000, 650000, 'Tini Hartati', 0, 0, '2026-04-23T14:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 4, 80000),
  ('Cookies Cokelat & Vanila', '300gr', 4, 55000),
  ('Lidah Kucing', '300gr', 2, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-206
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260425-206', 'cancelled', 180000, 180000, 'Herlina Wijaya', 0, 0, '2026-04-25T14:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 3, 45000),
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-207
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260429-207', 'delivered', 210000, 210000, 'Ahmad Hidayat', 0, 0, '2026-04-29T14:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-208
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260505-208', 'delivered', 345000, 345000, 'Joko Susilo', 0, 0, '2026-05-05T14:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 3, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-209
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260505-209', 'delivered', 280000, 280000, 'Rizky Firmansyah', 0, 0, '2026-05-05T14:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '500gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-210
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260506-210', 'delivered', 545000, 545000, 'Keisha Ramadhani', 0, 0, '2026-05-06T15:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 1, 115000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Nastar Classic', '500gr', 3, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-211
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260511-211', 'delivered', 205000, 205000, 'Siti Rahmawati', 0, 0, '2026-05-11T15:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 3, 45000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-212
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260511-212', 'delivered', 510000, 510000, 'Iwan Kurniawan', 0, 0, '2026-05-11T15:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 1, 115000),
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Nastar Classic', '500gr', 3, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-213
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260511-213', 'delivered', 120000, 120000, 'Wiwin Winarti', 0, 0, '2026-05-11T15:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-214
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260513-214', 'delivered', 350000, 350000, 'Eko Purnomo', 0, 0, '2026-05-13T15:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 4, 70000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-215
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260516-215', 'delivered', 520000, 520000, 'Cicih Sukaesih', 0, 0, '2026-05-16T15:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 3, 115000),
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-216
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260518-216', 'delivered', 185000, 185000, 'Tini Hartati', 0, 0, '2026-05-18T15:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Semprit Panjang', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-217
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260519-217', 'delivered', 555000, 555000, 'Salma Khaira', 0, 0, '2026-05-19T15:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 3, 115000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-218
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260519-218', 'delivered', 760000, 760000, 'Nabila Syifa', 0, 0, '2026-05-19T15:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 4, 115000),
  ('Nastar Keranjang', '500gr', 3, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-219
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260519-219', 'delivered', 220000, 220000, 'Rizky Firmansyah', 0, 0, '2026-05-19T15:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-220
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260520-220', 'delivered', 525000, 525000, 'Indah Permatasari', 0, 0, '2026-05-20T15:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 1, 115000),
  ('Nastar Keranjang', '500gr', 3, 100000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-221
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260521-221', 'delivered', 375000, 375000, 'Sumiati Rahman', 0, 0, '2026-05-21T15:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 1, 75000),
  ('Nastar Keranjang', '500gr', 3, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-222
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260522-222', 'delivered', 330000, 330000, 'Siti Rahmawati', 0, 0, '2026-05-22T15:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 2, 115000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-223
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260522-223', 'delivered', 110000, 110000, 'Wahyu Setiawan', 0, 0, '2026-05-22T15:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-224
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260522-224', 'delivered', 1435000, 1435000, 'Rina Marlina', 0, 0, '2026-05-22T15:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 3, 115000),
  ('Nastar Keranjang', '500gr', 4, 100000),
  ('Nastar Classic', '500gr', 4, 110000),
  ('Semprit Bunga', '300gr', 2, 45000),
  ('Cookies Cokelat', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-225
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260523-225', 'delivered', 480000, 480000, 'Ratna Dewi', 0, 0, '2026-05-23T15:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 4, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-226
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260524-226', 'delivered', 890000, 890000, 'Tiara Wulandari', 0, 0, '2026-05-24T15:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 4, 115000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Nastar Classic', '500gr', 3, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-227
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-227', 'delivered', 715000, 715000, 'Putri Wulandari', 0, 0, '2026-05-25T15:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 1, 75000),
  ('Nastar Keranjang', '500gr', 2, 100000),
  ('Nastar Classic', '500gr', 4, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-228
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-228', 'delivered', 1135000, 1135000, 'Endang Supriyati', 0, 0, '2026-05-25T15:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 1, 75000),
  ('Nastar Keranjang', '500gr', 4, 100000),
  ('Nastar Classic', '500gr', 4, 110000),
  ('Cookies Cokelat & Vanila', '300gr', 4, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-229
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-229', 'delivered', 200000, 200000, 'Cucu Nurhasanah', 0, 0, '2026-05-25T15:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 4, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-230
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260528-230', 'delivered', 255000, 255000, 'Hendra Wijaya', 0, 0, '2026-05-28T15:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-231
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260531-231', 'delivered', 190000, 190000, 'Siti Rahmawati', 0, 0, '2026-05-31T15:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-232
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260602-232', 'delivered', 400000, 400000, 'Neneng Rohimah', 0, 0, '2026-06-02T15:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 2, 45000),
  ('Semprit Panjang', '300gr', 1, 45000),
  ('Kue Kacang', '500gr', 1, 80000),
  ('Nastar Classic', '500gr', 1, 110000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-233
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260602-233', 'delivered', 285000, 285000, 'Bambang Irawan', 0, 0, '2026-06-02T15:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 3, 45000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-234
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260603-234', 'delivered', 180000, 180000, 'Herlina Wijaya', 0, 0, '2026-06-03T15:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 1, 115000),
  ('Nastar Keranjang', '300gr', 1, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-235
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260605-235', 'delivered', 240000, 240000, 'Dewi Ratnasari', 0, 0, '2026-06-05T15:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-236
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260605-236', 'delivered', 100000, 100000, 'Novi Andriani', 0, 0, '2026-06-05T15:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-237
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260606-237', 'delivered', 315000, 315000, 'Sumiyati Hasan', 0, 0, '2026-06-06T15:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '300gr', 2, 45000),
  ('Kue Kacang', '500gr', 1, 80000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-238
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260609-238', 'delivered', 165000, 165000, 'Rahmawati Putri', 0, 0, '2026-06-09T15:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Semprit Panjang', '300gr', 1, 45000),
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-239
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260611-239', 'delivered', 150000, 150000, 'Zahra Putri Amelia', 0, 0, '2026-06-11T15:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-240
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260612-240', 'delivered', 265000, 265000, 'Darmi Lestari', 0, 0, '2026-06-12T16:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Semprit Panjang', '500gr', 2, 70000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-241
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260613-241', 'cancelled', 175000, 175000, 'Susi Marlina', 0, 0, '2026-06-13T16:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 1, 75000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-242
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260618-242', 'delivered', 385000, 385000, 'Ayu Lestari', 0, 0, '2026-06-18T16:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 3, 45000),
  ('Semprit Panjang', '300gr', 2, 45000),
  ('Kue Kacang', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-243
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260622-243', 'delivered', 215000, 215000, 'Nuraini Hasanah', 0, 0, '2026-06-22T16:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 1, 115000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-244
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260626-244', 'delivered', 680000, 680000, 'Zahra Putri Amelia', 0, 0, '2026-06-26T16:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 3, 70000),
  ('Semprit Panjang', '500gr', 2, 70000),
  ('Kue Kacang', '500gr', 1, 80000),
  ('Sagu Keju', '300gr', 3, 60000),
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-245
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260626-245', 'delivered', 70000, 70000, 'Tini Hartati', 0, 0, '2026-06-26T16:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-246
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260627-246', 'delivered', 245000, 245000, 'Zahra Putri Amelia', 0, 0, '2026-06-27T16:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 1, 115000),
  ('Nastar Keranjang', '300gr', 2, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-247
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260627-247', 'delivered', 215000, 215000, 'Dewi Ratnasari', 0, 0, '2026-06-27T16:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 1, 115000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-248
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260627-248', 'delivered', 180000, 180000, 'Sri Wahyuni', 0, 0, '2026-06-27T16:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-249
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260629-249', 'delivered', 45000, 45000, 'Sumiati Rahman', 0, 0, '2026-06-29T16:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-250
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260630-250', 'delivered', 265000, 265000, 'Ayu Lestari', 0, 0, '2026-06-30T16:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 2, 85000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-251
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260701-251', 'delivered', 350000, 350000, 'Nuraini Hasanah', 0, 0, '2026-07-01T16:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 3, 85000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-252
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260701-252', 'delivered', 195000, 195000, 'Lia Amelia', 0, 0, '2026-07-01T16:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-253
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260702-253', 'delivered', 130000, 130000, 'Lia Amelia', 0, 0, '2026-07-02T16:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '300gr', 2, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-254
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260702-254', 'delivered', 115000, 115000, 'Fatimah Azzahra', 0, 0, '2026-07-02T16:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-255
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260704-255', 'delivered', 265000, 265000, 'Rahmawati Putri', 0, 0, '2026-07-04T16:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 2, 85000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-256
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260704-256', 'delivered', 255000, 255000, 'Yulia Rahayu', 0, 0, '2026-07-04T16:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 2, 55000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-257
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260704-257', 'delivered', 245000, 245000, 'Arif Rahman', 0, 0, '2026-07-04T16:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 1, 55000),
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-258
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260705-258', 'delivered', 115000, 115000, 'Neni Triana', 0, 0, '2026-07-05T16:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 1, 55000),
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-259
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260705-259', 'delivered', 325000, 325000, 'Murni Astuti', 0, 0, '2026-07-05T16:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 1, 55000),
  ('Putri Salju', '300gr', 3, 60000),
  ('Semprit Bunga', '300gr', 2, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-260
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260705-260', 'delivered', 180000, 180000, 'Lilis Suryani', 0, 0, '2026-07-05T16:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-261
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260705-261', 'delivered', 205000, 205000, 'Eko Purnomo', 0, 0, '2026-07-05T16:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Putri Salju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-262
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260708-262', 'delivered', 215000, 215000, 'Sumiati Rahman', 0, 0, '2026-07-08T16:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-263
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260711-263', 'delivered', 290000, 290000, 'Iwan Kurniawan', 0, 0, '2026-07-11T16:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 2, 55000),
  ('Putri Salju', '300gr', 3, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-264
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260715-264', 'delivered', 115000, 115000, 'Ida Farida', 0, 0, '2026-07-15T16:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 1, 55000),
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-265
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260716-265', 'delivered', 255000, 255000, 'Bambang Irawan', 0, 0, '2026-07-16T16:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 2, 55000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-266
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260718-266', 'delivered', 415000, 415000, 'Wiwin Winarti', 0, 0, '2026-07-18T16:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Nastar Daun', '300gr', 1, 75000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-267
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260719-267', 'delivered', 515000, 515000, 'Raka Aditya', 0, 0, '2026-07-19T16:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 2, 85000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Nastar Keranjang', '500gr', 2, 100000),
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-268
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260721-268', 'delivered', 445000, 445000, 'Nurul Hidayah', 0, 0, '2026-07-21T16:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Putri Salju', '500gr', 2, 95000),
  ('Nastar Classic', '500gr', 1, 110000),
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-269
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260727-269', 'delivered', 295000, 295000, 'Sari Mulyani', 0, 0, '2026-07-27T16:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 1, 55000),
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-270
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260727-270', 'delivered', 180000, 180000, 'Erna Wati', 0, 0, '2026-07-27T17:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-271
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260728-271', 'delivered', 405000, 405000, 'Sri Wahyuni', 0, 0, '2026-07-28T17:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Nastar Daun', '300gr', 2, 75000),
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-272
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260801-272', 'delivered', 625000, 625000, 'Fatimah Azzahra', 0, 0, '2026-08-01T17:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Nastar Daun', '500gr', 2, 115000),
  ('Lidah Kucing', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-273
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260801-273', 'delivered', 415000, 415000, 'Dewi Ratnasari', 0, 0, '2026-08-01T17:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 2, 70000),
  ('Nastar Daun', '300gr', 2, 75000),
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-274
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260801-274', 'delivered', 410000, 410000, 'Murni Astuti', 0, 0, '2026-08-01T17:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Nastar Daun', '500gr', 1, 115000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-275
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260802-275', 'delivered', 300000, 300000, 'Arif Rahman', 0, 0, '2026-08-02T17:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Nastar Daun', '500gr', 2, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-276
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260803-276', 'delivered', 185000, 185000, 'Yuni Astuti', 0, 0, '2026-08-03T17:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-277
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260803-277', 'delivered', 70000, 70000, 'Lastri Widodo', 0, 0, '2026-08-03T17:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-278
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260804-278', 'delivered', 275000, 275000, 'Yayah Rokayah', 0, 0, '2026-08-04T17:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Nastar Daun', '500gr', 1, 115000),
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-279
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260804-279', 'delivered', 95000, 95000, 'Ratna Dewi', 0, 0, '2026-08-04T17:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '300gr', 1, 50000),
  ('Semprit Bunga', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-280
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260804-280', 'delivered', 575000, 575000, 'Hj. Aminah', 0, 0, '2026-08-04T17:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '300gr', 2, 50000),
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Cookies Cokelat', '300gr', 2, 50000),
  ('Nastar Classic', '500gr', 3, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-281
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260805-281', 'cancelled', 95000, 95000, 'Ida Farida', 0, 0, '2026-08-05T17:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-282
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260805-282', 'delivered', 150000, 150000, 'Neneng Rohimah', 0, 0, '2026-08-05T17:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '500gr', 1, 80000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-283
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260805-283', 'delivered', 150000, 150000, 'Evi Damayanti', 0, 0, '2026-08-05T17:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '500gr', 1, 80000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-284
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260807-284', 'delivered', 120000, 120000, 'Cicih Sukaesih', 0, 0, '2026-08-07T17:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '300gr', 1, 50000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-285
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260809-285', 'delivered', 130000, 130000, 'Bayu Anggara', 0, 0, '2026-08-09T17:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '300gr', 1, 60000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-286
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260811-286', 'delivered', 160000, 160000, 'Mira Susanti', 0, 0, '2026-08-11T17:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-287
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260814-287', 'delivered', 360000, 360000, 'Euis Nurjanah', 0, 0, '2026-08-14T17:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Nastar Daun', '300gr', 2, 75000),
  ('Cookies Cokelat', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-288
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260820-288', 'delivered', 410000, 410000, 'Murni Astuti', 0, 0, '2026-08-20T17:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 3, 75000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Lidah Kucing', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-289
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260820-289', 'delivered', 150000, 150000, 'Dewi Ratnasari', 0, 0, '2026-08-20T17:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 1, 95000),
  ('Lidah Kucing', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-290
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260822-290', 'delivered', 550000, 550000, 'Tini Hartati', 0, 0, '2026-08-22T17:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Nastar Daun', '500gr', 2, 115000),
  ('Nastar Classic', '500gr', 2, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-291
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260826-291', 'delivered', 55000, 55000, 'Yuni Astuti', 0, 0, '2026-08-26T17:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-292
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260827-292', 'delivered', 155000, 155000, 'Kokom Komariah', 0, 0, '2026-08-27T17:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-293
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260827-293', 'delivered', 235000, 235000, 'Nuraini Hasanah', 0, 0, '2026-08-27T17:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-294
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260828-294', 'delivered', 65000, 65000, 'Yulia Rahayu', 0, 0, '2026-08-28T17:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '300gr', 1, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-295
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260830-295', 'delivered', 145000, 145000, 'Sumiyati Hasan', 0, 0, '2026-08-30T17:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 1, 95000),
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-296
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260901-296', 'delivered', 315000, 315000, 'Agus Prasetyo', 0, 0, '2026-09-01T17:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 2, 80000),
  ('Nastar Classic', '300gr', 1, 70000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-297
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260902-297', 'delivered', 120000, 120000, 'Zahra Putri Amelia', 0, 0, '2026-09-02T17:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-298
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260902-298', 'delivered', 255000, 255000, 'Ratna Dewi', 0, 0, '2026-09-02T17:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-299
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260902-299', 'delivered', 205000, 205000, 'Mira Susanti', 0, 0, '2026-09-02T17:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 1, 95000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-300
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260902-300', 'delivered', 50000, 50000, 'Dimas Pratama', 0, 0, '2026-09-02T18:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-301
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260903-301', 'delivered', 465000, 465000, 'Budi Santoso', 0, 0, '2026-09-03T18:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 3, 95000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-302
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260904-302', 'delivered', 270000, 270000, 'Siti Rahmawati', 0, 0, '2026-09-04T18:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-303
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260904-303', 'delivered', 230000, 230000, 'Tiara Wulandari', 0, 0, '2026-09-04T18:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-304
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260905-304', 'delivered', 75000, 75000, 'Ningsih Pratiwi', 0, 0, '2026-09-05T18:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-305
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260905-305', 'cancelled', 220000, 220000, 'Lia Amelia', 0, 0, '2026-09-05T18:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-306
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260905-306', 'delivered', 175000, 175000, 'Nuraini Hasanah', 0, 0, '2026-09-05T18:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Lidah Kucing', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-307
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260907-307', 'delivered', 705000, 705000, 'Budi Santoso', 0, 0, '2026-09-07T18:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000),
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Semprit Panjang', '300gr', 3, 45000),
  ('Nastar Daun', '500gr', 3, 115000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-308
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260909-308', 'delivered', 635000, 635000, 'Euis Nurjanah', 0, 0, '2026-09-09T18:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 3, 70000),
  ('Nastar Keranjang', '300gr', 3, 65000),
  ('Nastar Daun', '500gr', 2, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-309
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260911-309', 'delivered', 150000, 150000, 'Cicih Sukaesih', 0, 0, '2026-09-11T18:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 3, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-310
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260919-310', 'delivered', 265000, 265000, 'Nuraini Hasanah', 0, 0, '2026-09-19T18:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '300gr', 2, 60000),
  ('Nastar Classic', '300gr', 1, 70000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-311
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260920-311', 'delivered', 170000, 170000, 'Tini Hartati', 0, 0, '2026-09-20T18:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-312
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260921-312', 'delivered', 370000, 370000, 'Bayu Anggara', 0, 0, '2026-09-21T18:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Sagu Keju', '500gr', 1, 95000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-313
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260924-313', 'delivered', 140000, 140000, 'Wiwin Winarti', 0, 0, '2026-09-24T18:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-314
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260924-314', 'delivered', 70000, 70000, 'Putri Wulandari', 0, 0, '2026-09-24T18:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-315
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260925-315', 'delivered', 70000, 70000, 'Nurul Hidayah', 0, 0, '2026-09-25T18:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-316
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260927-316', 'delivered', 315000, 315000, 'Novi Andriani', 0, 0, '2026-09-27T18:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 2, 110000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-317
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260928-317', 'delivered', 95000, 95000, 'Dedi Supriadi', 0, 0, '2026-09-28T18:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-318
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260928-318', 'delivered', 415000, 415000, 'Keisha Ramadhani', 0, 0, '2026-09-28T18:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 1, 55000),
  ('Cookies Cokelat', '500gr', 2, 80000),
  ('Putri Salju', '300gr', 2, 60000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-319
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260930-319', 'delivered', 60000, 60000, 'Kokom Komariah', 0, 0, '2026-09-30T18:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-320
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261001-320', 'delivered', 190000, 190000, 'Lastri Widodo', 0, 0, '2026-10-01T18:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-321
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261002-321', 'delivered', 215000, 215000, 'Salma Khaira', 0, 0, '2026-10-02T18:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Nastar Classic', '300gr', 1, 70000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-322
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261003-322', 'delivered', 210000, 210000, 'Cucu Nurhasanah', 0, 0, '2026-10-03T18:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-323
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261003-323', 'cancelled', 120000, 120000, 'Kevin Saputra', 0, 0, '2026-10-03T18:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-324
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261004-324', 'delivered', 545000, 545000, 'Siti Rahmawati', 0, 0, '2026-10-04T18:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000),
  ('Nastar Daun', '300gr', 1, 75000),
  ('Putri Salju', '300gr', 3, 60000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-325
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261004-325', 'delivered', 190000, 190000, 'Dedi Supriadi', 0, 0, '2026-10-04T18:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-326
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261005-326', 'cancelled', 220000, 220000, 'Rahmawati Putri', 0, 0, '2026-10-05T18:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Cookies Cokelat', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-327
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261005-327', 'delivered', 215000, 215000, 'Arif Rahman', 0, 0, '2026-10-05T18:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 1, 55000),
  ('Cookies Cokelat', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-328
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261008-328', 'delivered', 290000, 290000, 'Nabila Syifa', 0, 0, '2026-10-08T18:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 1, 95000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Kue Kacang', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-329
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261008-329', 'delivered', 150000, 150000, 'Cicih Sukaesih', 0, 0, '2026-10-08T18:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-330
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261012-330', 'delivered', 95000, 95000, 'Mira Susanti', 0, 0, '2026-10-12T19:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-331
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261012-331', 'delivered', 220000, 220000, 'Herlina Wijaya', 0, 0, '2026-10-12T19:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 2, 50000),
  ('Kue Kacang', '300gr', 1, 50000),
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-332
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261012-332', 'delivered', 215000, 215000, 'Budi Santoso', 0, 0, '2026-10-12T19:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 1, 95000),
  ('Putri Salju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-333
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261013-333', 'delivered', 195000, 195000, 'Putri Wulandari', 0, 0, '2026-10-13T19:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '300gr', 1, 60000),
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Lidah Kucing', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-334
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261014-334', 'delivered', 270000, 270000, 'Susi Marlina', 0, 0, '2026-10-14T19:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Kue Kacang', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-335
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261014-335', 'delivered', 505000, 505000, 'Neneng Rohimah', 0, 0, '2026-10-14T19:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 3, 70000),
  ('Cookies Cokelat', '500gr', 2, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-336
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261015-336', 'delivered', 295000, 295000, 'Rangga Dwi Putra', 0, 0, '2026-10-15T19:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 1, 115000),
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Nastar Keranjang', '300gr', 2, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-337
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261015-337', 'delivered', 85000, 85000, 'Dedi Supriadi', 0, 0, '2026-10-15T19:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-338
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261016-338', 'delivered', 150000, 150000, 'Ida Farida', 0, 0, '2026-10-16T19:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 1, 95000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-339
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261019-339', 'delivered', 70000, 70000, 'Mira Susanti', 0, 0, '2026-10-19T19:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-340
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261023-340', 'delivered', 265000, 265000, 'Murni Astuti', 0, 0, '2026-10-23T19:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 1, 95000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-341
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261023-341', 'delivered', 360000, 360000, 'Wulan Sari', 0, 0, '2026-10-23T19:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '300gr', 2, 60000),
  ('Cookies Cokelat', '500gr', 3, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-342
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261023-342', 'delivered', 110000, 110000, 'Neni Triana', 0, 0, '2026-10-23T19:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-343
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261025-343', 'delivered', 50000, 50000, 'Nuraini Hasanah', 0, 0, '2026-10-25T19:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-344
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261025-344', 'delivered', 110000, 110000, 'Sumiyati Hasan', 0, 0, '2026-10-25T19:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-345
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261025-345', 'delivered', 370000, 370000, 'Bayu Anggara', 0, 0, '2026-10-25T19:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-346
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261028-346', 'delivered', 285000, 285000, 'Yayah Rokayah', 0, 0, '2026-10-28T19:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 2, 95000),
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-347
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261030-347', 'delivered', 290000, 290000, 'Yuni Astuti', 0, 0, '2026-10-30T19:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '300gr', 1, 70000),
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- ============================================================
-- VERIFIKASI
-- ============================================================
-- SELECT COUNT(*) AS total_orders FROM orders;
-- SELECT status, COUNT(*) FROM orders GROUP BY status ORDER BY status;
-- SELECT COUNT(*) AS total_items FROM order_items;
