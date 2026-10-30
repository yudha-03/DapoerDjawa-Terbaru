-- ============================================================
-- INSERT 300 TRANSAKSI DATA PENJUALAN DapoerDjawa
-- ke tabel orders + order_items
-- Run di Supabase SQL Editor
-- 
-- PENTING: Jalankan SETELAH 02-insert-12-produk-24-varian.sql
-- ============================================================

-- TRX-001
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251001-001', 'delivered', 340000, 340000, 'Cicih Sukaesih', 0, 0, '2025-10-01T08:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-002
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251002-002', 'delivered', 500000, 500000, 'Rina Marlina', 0, 0, '2025-10-02T08:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-003
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251004-003', 'delivered', 250000, 250000, 'Rina Marlina', 0, 0, '2025-10-04T08:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-004
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251005-004', 'delivered', 280000, 280000, 'Rahmawati Putri', 0, 0, '2025-10-05T08:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-005
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251005-005', 'delivered', 405000, 405000, 'Hj. Mariam', 0, 0, '2025-10-05T08:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-006
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251008-006', 'delivered', 285000, 285000, 'Sumiyati Hasan', 0, 0, '2025-10-08T08:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-007
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251009-007', 'delivered', 440000, 440000, 'Siti Rahmawati', 0, 0, '2025-10-09T08:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Sagu Keju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-008
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251009-008', 'delivered', 130000, 130000, 'Wulan Sari', 0, 0, '2025-10-09T08:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-009
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251012-009', 'delivered', 300000, 300000, 'Kevin Saputra', 0, 0, '2025-10-12T08:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-010
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251018-010', 'delivered', 190000, 190000, 'Lilis Suryani', 0, 0, '2025-10-18T08:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-011
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251025-011', 'delivered', 310000, 310000, 'Nining Suryati', 0, 0, '2025-10-25T08:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-012
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251025-012', 'delivered', 360000, 360000, 'Arif Rahman', 0, 0, '2025-10-25T08:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-013
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251027-013', 'delivered', 500000, 500000, 'Ani Kartini', 0, 0, '2025-10-27T08:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Nastar Keranjang', '500gr', 2, 100000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-014
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251030-014', 'delivered', 50000, 50000, 'Hj. Rukmini', 0, 0, '2025-10-30T08:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-015
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251101-015', 'delivered', 325000, 325000, 'Mega Puspitasari', 0, 0, '2025-11-01T08:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-016
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251101-016', 'delivered', 65000, 65000, 'Hj. Salmah', 0, 0, '2025-11-01T08:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-017
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251101-017', 'delivered', 130000, 130000, 'Sumiyati Hasan', 0, 0, '2025-11-01T08:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-018
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251102-018', 'delivered', 75000, 75000, 'Ahmad Hidayat', 0, 0, '2025-11-02T08:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-019
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251102-019', 'delivered', 85000, 85000, 'Fitri Handayani', 0, 0, '2025-11-02T08:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-020
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251104-020', 'delivered', 260000, 260000, 'Kartini Budiman', 0, 0, '2025-11-04T08:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-021
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251104-021', 'delivered', 180000, 180000, 'Joko Susilo', 0, 0, '2025-11-04T08:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-022
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251109-022', 'delivered', 180000, 180000, 'Wahyu Setiawan', 0, 0, '2025-11-09T08:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-023
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251115-023', 'delivered', 75000, 75000, 'Putri Wulandari', 0, 0, '2025-11-15T08:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-024
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251122-024', 'delivered', 80000, 80000, 'Lilis Suryani', 0, 0, '2025-11-22T08:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-025
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251126-025', 'delivered', 470000, 470000, 'Galih Setiawan', 0, 0, '2025-11-26T08:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Nastar Daun', '500gr', 2, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-026
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251127-026', 'delivered', 695000, 695000, 'Nabila Syifa', 0, 0, '2025-11-27T08:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 3, 75000),
  ('Lidah Kucing', '300gr', 3, 55000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-027
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251127-027', 'delivered', 180000, 180000, 'Nuraini Hasanah', 0, 0, '2025-11-27T08:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-028
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251128-028', 'delivered', 255000, 255000, 'Budi Santoso', 0, 0, '2025-11-28T08:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '300gr', 3, 60000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-029
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251128-029', 'refunded', 240000, 240000, 'Arif Rahman', 0, 0, '2025-11-28T08:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 3, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-030
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251130-030', 'delivered', 600000, 600000, 'Dedi Supriadi', 0, 0, '2025-11-30T09:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-031
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251130-031', 'delivered', 115000, 115000, 'Kevin Saputra', 0, 0, '2025-11-30T09:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-032
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251201-032', 'delivered', 610000, 610000, 'Yayah Rokayah', 0, 0, '2025-12-01T09:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 4, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-033
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251202-033', 'delivered', 605000, 605000, 'Fitri Handayani', 0, 0, '2025-12-02T09:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 4, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-034
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251208-034', 'cancelled', 1230000, 1230000, 'Galih Setiawan', 0, 0, '2025-12-08T09:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 4, 60000),
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-035
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-035', 'delivered', 575000, 575000, 'Tiara Wulandari', 0, 0, '2025-12-11T09:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Cookies Cokelat', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-036
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-036', 'delivered', 610000, 610000, 'Tuti Handayani', 0, 0, '2025-12-11T09:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-037
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-037', 'cancelled', 360000, 360000, 'Hj. Mariam', 0, 0, '2025-12-11T09:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-038
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-038', 'delivered', 245000, 245000, 'Kokom Komariah', 0, 0, '2025-12-11T09:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-039
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-039', 'delivered', 50000, 50000, 'Tiara Wulandari', 0, 0, '2025-12-11T09:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-040
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251212-040', 'delivered', 405000, 405000, 'Wulan Sari', 0, 0, '2025-12-12T09:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-041
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-041', 'delivered', 1015000, 1015000, 'Fatimah Azzahra', 0, 0, '2025-12-13T09:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 4, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-042
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-042', 'delivered', 975000, 975000, 'Farel Ananda', 0, 0, '2025-12-13T09:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-043
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-043', 'delivered', 965000, 965000, 'Susi Marlina', 0, 0, '2025-12-13T09:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '500gr', 4, 80000),
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-044
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-044', 'delivered', 380000, 380000, 'Tuti Handayani', 0, 0, '2025-12-13T09:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-045
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-045', 'delivered', 1070000, 1070000, 'Fitri Handayani', 0, 0, '2025-12-13T09:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 4, 95000),
  ('Kastengel Keju', '500gr', 4, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-046
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251214-046', 'delivered', 430000, 430000, 'Fatimah Azzahra', 0, 0, '2025-12-14T09:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-047
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251215-047', 'delivered', 335000, 335000, 'Tuti Handayani', 0, 0, '2025-12-15T09:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-048
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-048', 'delivered', 575000, 575000, 'Salma Khaira', 0, 0, '2025-12-16T09:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-049
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-049', 'delivered', 525000, 525000, 'Nuraini Hasanah', 0, 0, '2025-12-16T09:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-050
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-050', 'delivered', 530000, 530000, 'Fitri Handayani', 0, 0, '2025-12-16T09:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-051
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-051', 'delivered', 170000, 170000, 'Nuraini Hasanah', 0, 0, '2025-12-16T09:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-052
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-052', 'delivered', 400000, 400000, 'Dimas Pratama', 0, 0, '2025-12-16T09:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-053
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-053', 'delivered', 1100000, 1100000, 'Zahra Putri Amelia', 0, 0, '2025-12-17T09:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-054
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-054', 'delivered', 455000, 455000, 'Hj. Salmah', 0, 0, '2025-12-17T09:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-055
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-055', 'delivered', 120000, 120000, 'Tini Hartati', 0, 0, '2025-12-17T09:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-056
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-056', 'delivered', 80000, 80000, 'Darmi Lestari', 0, 0, '2025-12-17T09:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-057
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-057', 'delivered', 240000, 240000, 'Hj. Mariam', 0, 0, '2025-12-18T09:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-058
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-058', 'delivered', 545000, 545000, 'Yayah Rokayah', 0, 0, '2025-12-18T09:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-059
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-059', 'delivered', 500000, 500000, 'Ahmad Hidayat', 0, 0, '2025-12-18T09:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-060
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251219-060', 'delivered', 305000, 305000, 'Sumiyati Hasan', 0, 0, '2025-12-19T10:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-061
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251219-061', 'delivered', 520000, 520000, 'Ani Kartini', 0, 0, '2025-12-19T10:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-062
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-062', 'delivered', 580000, 580000, 'Novi Andriani', 0, 0, '2025-12-20T10:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-063
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-063', 'delivered', 765000, 765000, 'Fitri Handayani', 0, 0, '2025-12-20T10:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Sagu Keju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-064
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-064', 'delivered', 830000, 830000, 'Kevin Saputra', 0, 0, '2025-12-20T10:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Cookies Cokelat', '500gr', 4, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-065
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-065', 'delivered', 65000, 65000, 'Titik Suhartini', 0, 0, '2025-12-20T10:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-066
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251221-066', 'delivered', 100000, 100000, 'Putri Wulandari', 0, 0, '2025-12-21T10:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-067
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251221-067', 'delivered', 925000, 925000, 'Dimas Pratama', 0, 0, '2025-12-21T10:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 2, 95000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Cookies Cokelat & Vanila', '300gr', 4, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-068
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251221-068', 'delivered', 1320000, 1320000, 'Nuraini Hasanah', 0, 0, '2025-12-21T10:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 2, 95000),
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Kue Kacang', '500gr', 4, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-069
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251222-069', 'delivered', 180000, 180000, 'Galih Setiawan', 0, 0, '2025-12-22T10:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-070
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251222-070', 'delivered', 140000, 140000, 'Iwan Kurniawan', 0, 0, '2025-12-22T10:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-071
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251222-071', 'delivered', 380000, 380000, 'Neni Triana', 0, 0, '2025-12-22T10:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-072
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251223-072', 'delivered', 670000, 670000, 'Mega Puspitasari', 0, 0, '2025-12-23T10:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 4, 95000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Cookies Cokelat', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-073
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251223-073', 'delivered', 195000, 195000, 'Cicih Sukaesih', 0, 0, '2025-12-23T10:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '300gr', 3, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-074
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-074', 'delivered', 360000, 360000, 'Cucu Nurhasanah', 0, 0, '2025-12-24T10:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-075
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251226-075', 'delivered', 360000, 360000, 'Hj. Mariam', 0, 0, '2025-12-26T10:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-076
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251228-076', 'delivered', 1085000, 1085000, 'Tiara Wulandari', 0, 0, '2025-12-28T10:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Nastar Daun', '500gr', 4, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-077
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251231-077', 'delivered', 220000, 220000, 'Fitri Handayani', 0, 0, '2025-12-31T10:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-078
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260101-078', 'delivered', 270000, 270000, 'Keisha Ramadhani', 0, 0, '2026-01-01T10:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Sagu Keju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-079
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260101-079', 'delivered', 70000, 70000, 'Ani Kartini', 0, 0, '2026-01-01T10:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-080
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260101-080', 'delivered', 305000, 305000, 'Kokom Komariah', 0, 0, '2026-01-01T10:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-081
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260104-081', 'delivered', 45000, 45000, 'Wulan Sari', 0, 0, '2026-01-04T10:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-082
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260105-082', 'delivered', 310000, 310000, 'Yayah Rokayah', 0, 0, '2026-01-05T10:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-083
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260105-083', 'delivered', 415000, 415000, 'Hj. Mariam', 0, 0, '2026-01-05T10:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-084
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260106-084', 'delivered', 325000, 325000, 'Cicih Sukaesih', 0, 0, '2026-01-06T10:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-085
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260108-085', 'delivered', 310000, 310000, 'Gunawan Saputra', 0, 0, '2026-01-08T10:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-086
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260108-086', 'delivered', 140000, 140000, 'Keisha Ramadhani', 0, 0, '2026-01-08T10:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-087
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260110-087', 'delivered', 310000, 310000, 'Darmi Lestari', 0, 0, '2026-01-10T10:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-088
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260112-088', 'delivered', 215000, 215000, 'Lilis Suryani', 0, 0, '2026-01-12T10:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-089
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260114-089', 'delivered', 265000, 265000, 'Rizky Firmansyah', 0, 0, '2026-01-14T10:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-090
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260118-090', 'delivered', 440000, 440000, 'Fitri Handayani', 0, 0, '2026-01-18T11:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-091
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260123-091', 'delivered', 325000, 325000, 'Budi Santoso', 0, 0, '2026-01-23T11:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-092
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260126-092', 'delivered', 275000, 275000, 'Lilis Suryani', 0, 0, '2026-01-26T11:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-093
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260126-093', 'delivered', 245000, 245000, 'Hj. Salmah', 0, 0, '2026-01-26T11:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-094
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260126-094', 'delivered', 150000, 150000, 'Nabila Syifa', 0, 0, '2026-01-26T11:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-095
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260129-095', 'delivered', 170000, 170000, 'Tiara Wulandari', 0, 0, '2026-01-29T11:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-096
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260130-096', 'delivered', 80000, 80000, 'Lia Amelia', 0, 0, '2026-01-30T11:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-097
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260130-097', 'delivered', 320000, 320000, 'Euis Nurjanah', 0, 0, '2026-01-30T11:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-098
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260131-098', 'delivered', 215000, 215000, 'Eko Purnomo', 0, 0, '2026-01-31T11:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-099
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260202-099', 'delivered', 135000, 135000, 'Hj. Rukmini', 0, 0, '2026-02-02T11:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-100
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260204-100', 'delivered', 540000, 540000, 'Hj. Salmah', 0, 0, '2026-02-04T11:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 2, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-101
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260210-101', 'delivered', 335000, 335000, 'Dewi Ratnasari', 0, 0, '2026-02-10T11:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-102
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260212-102', 'delivered', 95000, 95000, 'Yayah Rokayah', 0, 0, '2026-02-12T11:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-103
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260215-103', 'delivered', 275000, 275000, 'Yulia Rahayu', 0, 0, '2026-02-15T11:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-104
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260216-104', 'delivered', 325000, 325000, 'Yanti Susilawati', 0, 0, '2026-02-16T11:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-105
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260216-105', 'delivered', 450000, 450000, 'Susi Marlina', 0, 0, '2026-02-16T11:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-106
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260217-106', 'delivered', 170000, 170000, 'Sri Wahyuni', 0, 0, '2026-02-17T11:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-107
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260217-107', 'delivered', 315000, 315000, 'Ratna Dewi', 0, 0, '2026-02-17T11:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-108
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260218-108', 'delivered', 165000, 165000, 'Siti Rahmawati', 0, 0, '2026-02-18T11:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-109
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260218-109', 'delivered', 435000, 435000, 'Ningsih Pratiwi', 0, 0, '2026-02-18T11:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-110
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260219-110', 'delivered', 110000, 110000, 'Dewi Ratnasari', 0, 0, '2026-02-19T11:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '300gr', 2, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-111
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260220-111', 'delivered', 85000, 85000, 'Tuti Handayani', 0, 0, '2026-02-20T11:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-112
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260221-112', 'delivered', 410000, 410000, 'Rizky Firmansyah', 0, 0, '2026-02-21T11:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Kue Kacang', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-113
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260221-113', 'delivered', 285000, 285000, 'Rini Agustina', 0, 0, '2026-02-21T11:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-114
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260222-114', 'delivered', 105000, 105000, 'Kevin Saputra', 0, 0, '2026-02-22T11:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-115
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260222-115', 'delivered', 485000, 485000, 'Tuti Handayani', 0, 0, '2026-02-22T11:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Lidah Kucing', '300gr', 2, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-116
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260225-116', 'delivered', 510000, 510000, 'Budi Santoso', 0, 0, '2026-02-25T11:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-117
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260225-117', 'delivered', 325000, 325000, 'Ani Kartini', 0, 0, '2026-02-25T11:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 3, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-118
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260225-118', 'delivered', 140000, 140000, 'Novi Andriani', 0, 0, '2026-02-25T11:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-119
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260225-119', 'delivered', 450000, 450000, 'Lia Amelia', 0, 0, '2026-02-25T11:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-120
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260225-120', 'delivered', 120000, 120000, 'Ahmad Hidayat', 0, 0, '2026-02-25T12:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-121
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260227-121', 'delivered', 60000, 60000, 'Hj. Salmah', 0, 0, '2026-02-27T12:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-122
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260228-122', 'delivered', 445000, 445000, 'Tuti Handayani', 0, 0, '2026-02-28T12:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-123
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260228-123', 'delivered', 160000, 160000, 'Cucu Nurhasanah', 0, 0, '2026-02-28T12:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-124
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260301-124', 'delivered', 1050000, 1050000, 'Hj. Mariam', 0, 0, '2026-03-01T12:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-125
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260301-125', 'delivered', 1070000, 1070000, 'Kevin Saputra', 0, 0, '2026-03-01T12:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-126
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260302-126', 'delivered', 285000, 285000, 'Rahmawati Putri', 0, 0, '2026-03-02T12:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-127
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260302-127', 'delivered', 325000, 325000, 'Hj. Salmah', 0, 0, '2026-03-02T12:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-128
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260302-128', 'delivered', 565000, 565000, 'Yayah Rokayah', 0, 0, '2026-03-02T12:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-129
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-129', 'delivered', 390000, 390000, 'Lilis Suryani', 0, 0, '2026-03-03T12:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-130
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-130', 'refunded', 180000, 180000, 'Dewi Ratnasari', 0, 0, '2026-03-03T12:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '300gr', 3, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-131
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-131', 'delivered', 1060000, 1060000, 'Joko Susilo', 0, 0, '2026-03-04T12:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-132
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-132', 'delivered', 850000, 850000, 'Ahmad Hidayat', 0, 0, '2026-03-04T12:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-133
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-133', 'delivered', 485000, 485000, 'Nining Suryati', 0, 0, '2026-03-04T12:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 3, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-134
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-134', 'delivered', 80000, 80000, 'Hj. Mariam', 0, 0, '2026-03-05T12:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-135
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-135', 'delivered', 255000, 255000, 'Mira Susanti', 0, 0, '2026-03-05T12:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 4, 50000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-136
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-136', 'delivered', 325000, 325000, 'Tiara Wulandari', 0, 0, '2026-03-05T12:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-137
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-137', 'delivered', 270000, 270000, 'Wati Mulyani', 0, 0, '2026-03-05T12:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 2, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-138
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260306-138', 'delivered', 1015000, 1015000, 'Rini Agustina', 0, 0, '2026-03-06T12:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-139
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260307-139', 'delivered', 535000, 535000, 'Ani Kartini', 0, 0, '2026-03-07T12:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 3, 75000),
  ('Sagu Keju', '300gr', 2, 60000),
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-140
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-140', 'delivered', 85000, 85000, 'Ahmad Hidayat', 0, 0, '2026-03-08T12:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-141
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-141', 'delivered', 80000, 80000, 'Ani Kartini', 0, 0, '2026-03-08T12:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-142
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260309-142', 'delivered', 420000, 420000, 'Neneng Rohimah', 0, 0, '2026-03-09T12:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-143
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260310-143', 'delivered', 100000, 100000, 'Putri Wulandari', 0, 0, '2026-03-10T12:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-144
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260310-144', 'delivered', 570000, 570000, 'Neni Triana', 0, 0, '2026-03-10T12:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 4, 60000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-145
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260310-145', 'delivered', 105000, 105000, 'Bayu Anggara', 0, 0, '2026-03-10T12:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-146
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260311-146', 'cancelled', 135000, 135000, 'Herlina Wijaya', 0, 0, '2026-03-11T12:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-147
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260311-147', 'delivered', 325000, 325000, 'Lilis Suryani', 0, 0, '2026-03-11T12:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-148
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-148', 'delivered', 520000, 520000, 'Tuti Handayani', 0, 0, '2026-03-12T12:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-149
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-149', 'delivered', 240000, 240000, 'Rahmawati Putri', 0, 0, '2026-03-12T12:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-150
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-150', 'delivered', 490000, 490000, 'Bayu Anggara', 0, 0, '2026-03-13T13:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-151
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-151', 'delivered', 165000, 165000, 'Ahmad Hidayat', 0, 0, '2026-03-13T13:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-152
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-152', 'delivered', 120000, 120000, 'Euis Nurjanah', 0, 0, '2026-03-13T13:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-153
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-153', 'delivered', 135000, 135000, 'Novi Andriani', 0, 0, '2026-03-13T13:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-154
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260314-154', 'delivered', 970000, 970000, 'Asih Purwanti', 0, 0, '2026-03-14T13:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Sagu Keju', '300gr', 1, 60000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-155
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260314-155', 'cancelled', 700000, 700000, 'Raka Aditya', 0, 0, '2026-03-14T13:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-156
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260315-156', 'delivered', 625000, 625000, 'Budi Santoso', 0, 0, '2026-03-15T13:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-157
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260315-157', 'delivered', 285000, 285000, 'Dewi Ratnasari', 0, 0, '2026-03-15T13:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '300gr', 4, 50000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-158
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-158', 'delivered', 460000, 460000, 'Rini Agustina', 0, 0, '2026-03-16T13:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-159
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-159', 'delivered', 525000, 525000, 'Agus Prasetyo', 0, 0, '2026-03-16T13:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-160
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260317-160', 'delivered', 505000, 505000, 'Lastri Widodo', 0, 0, '2026-03-17T13:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-161
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260317-161', 'delivered', 140000, 140000, 'Ayu Lestari', 0, 0, '2026-03-17T13:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-162
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260317-162', 'delivered', 325000, 325000, 'Keisha Ramadhani', 0, 0, '2026-03-17T13:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-163
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260317-163', 'delivered', 280000, 280000, 'Hj. Rukmini', 0, 0, '2026-03-17T13:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-164
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260317-164', 'delivered', 440000, 440000, 'Cucu Nurhasanah', 0, 0, '2026-03-17T13:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Classic', '500gr', 4, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-165
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-165', 'delivered', 245000, 245000, 'Budi Santoso', 0, 0, '2026-03-18T13:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-166
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-166', 'delivered', 675000, 675000, 'Wahyu Setiawan', 0, 0, '2026-03-18T13:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000),
  ('Lidah Kucing', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-167
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-167', 'delivered', 140000, 140000, 'Yulia Rahayu', 0, 0, '2026-03-18T13:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-168
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-168', 'delivered', 385000, 385000, 'Indah Permatasari', 0, 0, '2026-03-26T13:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 4, 55000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-169
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-169', 'delivered', 285000, 285000, 'Yuni Astuti', 0, 0, '2026-03-26T13:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-170
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-170', 'delivered', 470000, 470000, 'Dimas Pratama', 0, 0, '2026-03-26T13:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 4, 55000),
  ('Lidah Kucing', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-171
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-171', 'delivered', 675000, 675000, 'Susi Marlina', 0, 0, '2026-03-26T13:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000),
  ('Lidah Kucing', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-172
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-172', 'delivered', 650000, 650000, 'Erna Wati', 0, 0, '2026-03-26T13:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 3, 55000),
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-173
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-173', 'delivered', 245000, 245000, 'Iwan Kurniawan', 0, 0, '2026-03-26T13:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-174
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-174', 'delivered', 690000, 690000, 'Wati Mulyani', 0, 0, '2026-03-27T13:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000),
  ('Lidah Kucing', '500gr', 2, 85000),
  ('Nastar Keranjang', '300gr', 2, 65000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-175
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260328-175', 'delivered', 670000, 670000, 'Eko Purnomo', 0, 0, '2026-03-28T13:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000),
  ('Lidah Kucing', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-176
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260329-176', 'cancelled', 495000, 495000, 'Nabila Syifa', 0, 0, '2026-03-29T13:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000),
  ('Lidah Kucing', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-177
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260329-177', 'delivered', 920000, 920000, 'Gunawan Saputra', 0, 0, '2026-03-29T13:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000),
  ('Lidah Kucing', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-178
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260329-178', 'delivered', 745000, 745000, 'Titik Suhartini', 0, 0, '2026-03-29T13:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-179
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260330-179', 'delivered', 330000, 330000, 'Ayu Lestari', 0, 0, '2026-03-30T13:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-180
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260330-180', 'delivered', 300000, 300000, 'Lilis Suryani', 0, 0, '2026-03-30T14:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 4, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-181
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260330-181', 'delivered', 350000, 350000, 'Bayu Anggara', 0, 0, '2026-03-30T14:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-182
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260331-182', 'delivered', 830000, 830000, 'Wulan Sari', 0, 0, '2026-03-31T14:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000),
  ('Lidah Kucing', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-183
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260401-183', 'cancelled', 370000, 370000, 'Budi Santoso', 0, 0, '2026-04-01T14:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 4, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-184
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260401-184', 'cancelled', 350000, 350000, 'Hj. Aminah', 0, 0, '2026-04-01T14:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-185
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-185', 'delivered', 385000, 385000, 'Ratna Dewi', 0, 0, '2026-04-02T14:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-186
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-186', 'delivered', 85000, 85000, 'Yuni Astuti', 0, 0, '2026-04-02T14:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-187
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-187', 'delivered', 400000, 400000, 'Dewi Ratnasari', 0, 0, '2026-04-02T14:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '500gr', 4, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-188
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-188', 'delivered', 540000, 540000, 'Mega Puspitasari', 0, 0, '2026-04-03T14:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 2, 100000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-189
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-189', 'delivered', 760000, 760000, 'Fatimah Azzahra', 0, 0, '2026-04-03T14:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 3, 65000),
  ('Nastar Classic', '500gr', 2, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-190
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-190', 'delivered', 560000, 560000, 'Putri Wulandari', 0, 0, '2026-04-03T14:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 4, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-191
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-191', 'delivered', 385000, 385000, 'Sumiati Rahman', 0, 0, '2026-04-03T14:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-192
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-192', 'delivered', 385000, 385000, 'Indah Permatasari', 0, 0, '2026-04-03T14:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 2, 100000),
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-193
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-193', 'delivered', 600000, 600000, 'Keisha Ramadhani', 0, 0, '2026-04-03T14:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 3, 65000),
  ('Nastar Classic', '500gr', 3, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-194
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260404-194', 'delivered', 850000, 850000, 'Endang Supriyati', 0, 0, '2026-04-04T14:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Nastar Classic', '500gr', 3, 110000),
  ('Semprit Panjang', '500gr', 2, 70000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-195
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260404-195', 'delivered', 100000, 100000, 'Kokom Komariah', 0, 0, '2026-04-04T14:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-196
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-196', 'delivered', 740000, 740000, 'Ida Farida', 0, 0, '2026-04-05T14:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 2, 75000),
  ('Nastar Keranjang', '300gr', 2, 65000),
  ('Nastar Classic', '500gr', 2, 110000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-197
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-197', 'delivered', 185000, 185000, 'Bambang Irawan', 0, 0, '2026-04-05T14:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-198
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-198', 'delivered', 205000, 205000, 'Fatimah Azzahra', 0, 0, '2026-04-05T14:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 3, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-199
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-199', 'delivered', 255000, 255000, 'Dian Anggraini', 0, 0, '2026-04-05T14:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-200
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-200', 'delivered', 115000, 115000, 'Ida Farida', 0, 0, '2026-04-06T14:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-201
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-201', 'delivered', 135000, 135000, 'Yulia Rahayu', 0, 0, '2026-04-06T14:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-202
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-202', 'delivered', 200000, 200000, 'Nining Suryati', 0, 0, '2026-04-07T14:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '500gr', 2, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-203
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-203', 'delivered', 525000, 525000, 'Nuraini Hasanah', 0, 0, '2026-04-07T14:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-204
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-204', 'delivered', 140000, 140000, 'Ayu Lestari', 0, 0, '2026-04-07T14:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-205
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-205', 'delivered', 450000, 450000, 'Arif Rahman', 0, 0, '2026-04-07T14:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 4, 70000),
  ('Kue Kacang', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-206
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-206', 'delivered', 110000, 110000, 'Keisha Ramadhani', 0, 0, '2026-04-07T14:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-207
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260408-207', 'delivered', 350000, 350000, 'Rahmawati Putri', 0, 0, '2026-04-08T14:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-208
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-208', 'delivered', 350000, 350000, 'Rina Marlina', 0, 0, '2026-04-09T14:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-209
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-209', 'delivered', 525000, 525000, 'Rina Marlina', 0, 0, '2026-04-09T14:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 4, 70000),
  ('Kue Kacang', '300gr', 4, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-210
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260410-210', 'refunded', 150000, 150000, 'Dedi Supriadi', 0, 0, '2026-04-10T15:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-211
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260412-211', 'delivered', 70000, 70000, 'Dedi Supriadi', 0, 0, '2026-04-12T15:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-212
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260412-212', 'delivered', 350000, 350000, 'Rangga Dwi Putra', 0, 0, '2026-04-12T15:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-213
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260413-213', 'delivered', 285000, 285000, 'Dian Anggraini', 0, 0, '2026-04-13T15:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-214
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260414-214', 'delivered', 80000, 80000, 'Euis Nurjanah', 0, 0, '2026-04-14T15:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-215
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260416-215', 'delivered', 290000, 290000, 'Dewi Ratnasari', 0, 0, '2026-04-16T15:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 2, 70000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-216
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260417-216', 'delivered', 255000, 255000, 'Galih Setiawan', 0, 0, '2026-04-17T15:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-217
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260419-217', 'delivered', 510000, 510000, 'Mira Susanti', 0, 0, '2026-04-19T15:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-218
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260419-218', 'delivered', 255000, 255000, 'Nuraini Hasanah', 0, 0, '2026-04-19T15:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-219
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260420-219', 'delivered', 400000, 400000, 'Budi Santoso', 0, 0, '2026-04-20T15:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-220
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260423-220', 'delivered', 95000, 95000, 'Raka Aditya', 0, 0, '2026-04-23T15:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-221
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260425-221', 'delivered', 350000, 350000, 'Rahmawati Putri', 0, 0, '2026-04-25T15:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-222
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260427-222', 'cancelled', 365000, 365000, 'Budi Santoso', 0, 0, '2026-04-27T15:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 2, 70000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '500gr', 1, 80000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-223
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260430-223', 'cancelled', 360000, 360000, 'Salma Khaira', 0, 0, '2026-04-30T15:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 2, 70000),
  ('Kue Kacang', '300gr', 3, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-224
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260502-224', 'delivered', 225000, 225000, 'Hj. Aminah', 0, 0, '2026-05-02T15:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 3, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-225
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260504-225', 'delivered', 195000, 195000, 'Gunawan Saputra', 0, 0, '2026-05-04T15:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-226
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260511-226', 'delivered', 490000, 490000, 'Herlina Wijaya', 0, 0, '2026-05-11T15:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '500gr', 3, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-227
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260514-227', 'delivered', 175000, 175000, 'Bayu Anggara', 0, 0, '2026-05-14T15:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-228
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260514-228', 'delivered', 675000, 675000, 'Siti Rahmawati', 0, 0, '2026-05-14T15:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 2, 75000),
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-229
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260515-229', 'delivered', 585000, 585000, 'Hj. Salmah', 0, 0, '2026-05-15T15:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 4, 100000),
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-230
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260516-230', 'delivered', 285000, 285000, 'Nabila Syifa', 0, 0, '2026-05-16T15:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-231
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260518-231', 'delivered', 330000, 330000, 'Neni Triana', 0, 0, '2026-05-18T15:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-232
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260520-232', 'delivered', 270000, 270000, 'Joko Susilo', 0, 0, '2026-05-20T15:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 3, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-233
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260520-233', 'delivered', 375000, 375000, 'Nurul Hidayah', 0, 0, '2026-05-20T15:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-234
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260522-234', 'delivered', 95000, 95000, 'Evi Damayanti', 0, 0, '2026-05-22T15:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-235
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260522-235', 'delivered', 320000, 320000, 'Fajar Nugroho', 0, 0, '2026-05-22T15:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat', '500gr', 4, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-236
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260522-236', 'delivered', 460000, 460000, 'Joko Susilo', 0, 0, '2026-05-22T15:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 2, 75000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Nastar Classic', '300gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-237
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260522-237', 'delivered', 1070000, 1070000, 'Joko Susilo', 0, 0, '2026-05-22T15:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 4, 55000),
  ('Putri Salju', '500gr', 2, 95000),
  ('Cookies Cokelat', '500gr', 4, 80000),
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-238
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260523-238', 'delivered', 390000, 390000, 'Nabila Syifa', 0, 0, '2026-05-23T15:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '500gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-239
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260523-239', 'delivered', 245000, 245000, 'Ahmad Hidayat', 0, 0, '2026-05-23T15:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-240
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260523-240', 'delivered', 580000, 580000, 'Asih Purwanti', 0, 0, '2026-05-23T16:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-241
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-241', 'delivered', 360000, 360000, 'Hj. Aminah', 0, 0, '2026-05-25T16:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-242
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-242', 'delivered', 400000, 400000, 'Lia Amelia', 0, 0, '2026-05-25T16:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 4, 55000),
  ('Putri Salju', '300gr', 3, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-243
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-243', 'delivered', 350000, 350000, 'Rahmawati Putri', 0, 0, '2026-05-25T16:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 3, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-244
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-244', 'delivered', 360000, 360000, 'Asih Purwanti', 0, 0, '2026-05-25T16:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-245
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-245', 'delivered', 350000, 350000, 'Asih Purwanti', 0, 0, '2026-05-25T16:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-246
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260526-246', 'delivered', 75000, 75000, 'Joko Susilo', 0, 0, '2026-05-26T16:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-247
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260527-247', 'delivered', 720000, 720000, 'Nining Suryati', 0, 0, '2026-05-27T16:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 4, 85000),
  ('Putri Salju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-248
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260530-248', 'delivered', 110000, 110000, 'Lina Marlina', 0, 0, '2026-05-30T16:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-249
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260530-249', 'delivered', 1145000, 1145000, 'Nabila Syifa', 0, 0, '2026-05-30T16:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '500gr', 4, 85000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Nastar Keranjang', '500gr', 3, 100000),
  ('Cookies Cokelat & Vanila', '300gr', 4, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-250
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260601-250', 'cancelled', 45000, 45000, 'Hj. Salmah', 0, 0, '2026-06-01T16:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-251
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260601-251', 'delivered', 60000, 60000, 'Darmi Lestari', 0, 0, '2026-06-01T16:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-252
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260603-252', 'delivered', 60000, 60000, 'Neneng Rohimah', 0, 0, '2026-06-03T16:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-253
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260603-253', 'delivered', 190000, 190000, 'Sumiyati Hasan', 0, 0, '2026-06-03T16:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-254
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260603-254', 'delivered', 280000, 280000, 'Kokom Komariah', 0, 0, '2026-06-03T16:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 2, 60000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-255
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260603-255', 'delivered', 220000, 220000, 'Farel Ananda', 0, 0, '2026-06-03T16:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-256
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260604-256', 'delivered', 285000, 285000, 'Neni Triana', 0, 0, '2026-06-04T16:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-257
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260604-257', 'delivered', 240000, 240000, 'Raka Aditya', 0, 0, '2026-06-04T16:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-258
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260604-258', 'cancelled', 390000, 390000, 'Dian Anggraini', 0, 0, '2026-06-04T16:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Sagu Keju', '500gr', 1, 95000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-259
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260611-259', 'delivered', 190000, 190000, 'Neneng Rohimah', 0, 0, '2026-06-11T16:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-260
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260614-260', 'delivered', 350000, 350000, 'Fajar Nugroho', 0, 0, '2026-06-14T16:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-261
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260622-261', 'delivered', 45000, 45000, 'Sri Wahyuni', 0, 0, '2026-06-22T16:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-262
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260623-262', 'delivered', 60000, 60000, 'Iwan Kurniawan', 0, 0, '2026-06-23T16:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-263
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260623-263', 'delivered', 220000, 220000, 'Rina Marlina', 0, 0, '2026-06-23T16:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-264
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260625-264', 'delivered', 265000, 265000, 'Nining Suryati', 0, 0, '2026-06-25T16:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-265
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260625-265', 'delivered', 180000, 180000, 'Hj. Aminah', 0, 0, '2026-06-25T16:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-266
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260627-266', 'delivered', 560000, 560000, 'Indah Permatasari', 0, 0, '2026-06-27T16:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 2, 115000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-267
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260627-267', 'delivered', 285000, 285000, 'Evi Damayanti', 0, 0, '2026-06-27T16:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-268
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260627-268', 'delivered', 215000, 215000, 'Neneng Rohimah', 0, 0, '2026-06-27T16:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-269
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260628-269', 'delivered', 185000, 185000, 'Rizky Firmansyah', 0, 0, '2026-06-28T16:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-270
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260628-270', 'delivered', 160000, 160000, 'Eko Purnomo', 0, 0, '2026-06-28T17:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-271
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260701-271', 'delivered', 220000, 220000, 'Herlina Wijaya', 0, 0, '2026-07-01T17:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-272
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260702-272', 'delivered', 220000, 220000, 'Siti Rahmawati', 0, 0, '2026-07-02T17:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-273
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260702-273', 'delivered', 245000, 245000, 'Dewi Ratnasari', 0, 0, '2026-07-02T17:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 1, 115000),
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-274
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260703-274', 'delivered', 185000, 185000, 'Siti Rahmawati', 0, 0, '2026-07-03T17:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-275
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260704-275', 'delivered', 245000, 245000, 'Imas Rosmiati', 0, 0, '2026-07-04T17:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-276
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260705-276', 'delivered', 240000, 240000, 'Sri Wahyuni', 0, 0, '2026-07-05T17:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-277
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260705-277', 'delivered', 190000, 190000, 'Agus Prasetyo', 0, 0, '2026-07-05T17:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '300gr', 2, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-278
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260708-278', 'delivered', 110000, 110000, 'Raka Aditya', 0, 0, '2026-07-08T17:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-279
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260709-279', 'delivered', 95000, 95000, 'Sumiyati Hasan', 0, 0, '2026-07-09T17:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260711-280', 'delivered', 285000, 285000, 'Murni Astuti', 0, 0, '2026-07-11T17:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-281
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260712-281', 'delivered', 395000, 395000, 'Wahyu Setiawan', 0, 0, '2026-07-12T17:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Nastar Classic', '300gr', 1, 70000),
  ('Sagu Keju', '300gr', 2, 60000),
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-282
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260713-282', 'delivered', 350000, 350000, 'Dewi Ratnasari', 0, 0, '2026-07-13T17:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '300gr', 1, 75000),
  ('Nastar Classic', '300gr', 1, 70000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-283
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260716-283', 'cancelled', 270000, 270000, 'Ratna Dewi', 0, 0, '2026-07-16T17:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '500gr', 1, 80000),
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-284
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260716-284', 'delivered', 600000, 600000, 'Lia Amelia', 0, 0, '2026-07-16T17:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '500gr', 3, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-285
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260721-285', 'delivered', 280000, 280000, 'Sumiati Rahman', 0, 0, '2026-07-21T17:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '300gr', 2, 45000),
  ('Nastar Classic', '300gr', 1, 70000),
  ('Putri Salju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-286
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260722-286', 'delivered', 415000, 415000, 'Titik Suhartini', 0, 0, '2026-07-22T17:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Nastar Daun', '500gr', 1, 115000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-287
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260725-287', 'delivered', 150000, 150000, 'Sumiyati Hasan', 0, 0, '2026-07-25T17:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-288
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260726-288', 'delivered', 50000, 50000, 'Asih Purwanti', 0, 0, '2026-07-26T17:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-289
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260726-289', 'delivered', 145000, 145000, 'Wati Mulyani', 0, 0, '2026-07-26T17:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-290
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260728-290', 'delivered', 555000, 555000, 'Dedi Supriadi', 0, 0, '2026-07-28T17:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 3, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-291
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260728-291', 'delivered', 350000, 350000, 'Yuni Astuti', 0, 0, '2026-07-28T17:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '500gr', 2, 95000),
  ('Kue Kacang', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-292
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260729-292', 'delivered', 245000, 245000, 'Siti Rahmawati', 0, 0, '2026-07-29T17:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '300gr', 2, 55000),
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-293
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260730-293', 'delivered', 265000, 265000, 'Cucu Nurhasanah', 0, 0, '2026-07-30T17:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-294
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260802-294', 'delivered', 445000, 445000, 'Yanti Susilawati', 0, 0, '2026-08-02T17:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Kue Kacang', '300gr', 3, 50000),
  ('Nastar Classic', '300gr', 2, 70000),
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-295
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260802-295', 'delivered', 115000, 115000, 'Nabila Syifa', 0, 0, '2026-08-02T17:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '300gr', 1, 60000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-296
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260803-296', 'delivered', 75000, 75000, 'Lina Marlina', 0, 0, '2026-08-03T17:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-297
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260803-297', 'delivered', 110000, 110000, 'Wahyu Setiawan', 0, 0, '2026-08-03T17:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-298
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260804-298', 'delivered', 280000, 280000, 'Wati Mulyani', 0, 0, '2026-08-04T17:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-299
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260805-299', 'delivered', 275000, 275000, 'Mira Susanti', 0, 0, '2026-08-05T17:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 1, 70000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-300
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260811-300', 'refunded', 85000, 85000, 'Lastri Widodo', 0, 0, '2026-08-11T18:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-301
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260811-301', 'delivered', 370000, 370000, 'Wahyu Setiawan', 0, 0, '2026-08-11T18:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 1, 115000),
  ('Cookies Cokelat', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-302
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260811-302', 'delivered', 170000, 170000, 'Evi Damayanti', 0, 0, '2026-08-11T18:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-303
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260813-303', 'delivered', 585000, 585000, 'Hendra Wijaya', 0, 0, '2026-08-13T18:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 2, 60000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-304
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260813-304', 'delivered', 60000, 60000, 'Asih Purwanti', 0, 0, '2026-08-13T18:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-305
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260814-305', 'cancelled', 145000, 145000, 'Mira Susanti', 0, 0, '2026-08-14T18:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-306
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260814-306', 'delivered', 165000, 165000, 'Erna Wati', 0, 0, '2026-08-14T18:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '300gr', 1, 45000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-307
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260815-307', 'delivered', 325000, 325000, 'Kokom Komariah', 0, 0, '2026-08-15T18:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 1, 95000),
  ('Putri Salju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-308
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260816-308', 'delivered', 105000, 105000, 'Evi Damayanti', 0, 0, '2026-08-16T18:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-309
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260816-309', 'delivered', 85000, 85000, 'Sumiati Rahman', 0, 0, '2026-08-16T18:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-310
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260821-310', 'delivered', 80000, 80000, 'Siti Rahmawati', 0, 0, '2026-08-21T18:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-311
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260824-311', 'delivered', 50000, 50000, 'Nabila Syifa', 0, 0, '2026-08-24T18:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-312
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260826-312', 'delivered', 300000, 300000, 'Fajar Nugroho', 0, 0, '2026-08-26T18:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '500gr', 1, 80000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-313
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260828-313', 'delivered', 275000, 275000, 'Cucu Nurhasanah', 0, 0, '2026-08-28T18:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-314
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260828-314', 'delivered', 70000, 70000, 'Wahyu Setiawan', 0, 0, '2026-08-28T18:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260829-315', 'delivered', 590000, 590000, 'Bambang Irawan', 0, 0, '2026-08-29T18:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 1, 115000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Cookies Cokelat & Vanila', '300gr', 3, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-316
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260830-316', 'delivered', 170000, 170000, 'Arif Rahman', 0, 0, '2026-08-30T18:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000),
  ('Nastar Keranjang', '300gr', 1, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-317
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260830-317', 'delivered', 225000, 225000, 'Rina Marlina', 0, 0, '2026-08-30T18:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '300gr', 2, 50000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-318
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260830-318', 'delivered', 660000, 660000, 'Indah Permatasari', 0, 0, '2026-08-30T18:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Cookies Cokelat & Vanila', '300gr', 3, 55000),
  ('Nastar Daun', '500gr', 1, 115000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-319
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260831-319', 'delivered', 335000, 335000, 'Fajar Nugroho', 0, 0, '2026-08-31T18:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-320
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260901-320', 'delivered', 355000, 355000, 'Indah Permatasari', 0, 0, '2026-09-01T18:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 2, 55000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-321
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260901-321', 'delivered', 140000, 140000, 'Wiwin Winarti', 0, 0, '2026-09-01T18:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '300gr', 1, 60000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-322
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260902-322', 'delivered', 100000, 100000, 'Kartini Budiman', 0, 0, '2026-09-02T18:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-323
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260902-323', 'delivered', 205000, 205000, 'Siti Rahmawati', 0, 0, '2026-09-02T18:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-324
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260902-324', 'delivered', 535000, 535000, 'Fatimah Azzahra', 0, 0, '2026-09-02T18:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 2, 55000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-325
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260903-325', 'delivered', 265000, 265000, 'Sumiati Rahman', 0, 0, '2026-09-03T18:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-326
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260903-326', 'delivered', 565000, 565000, 'Indah Permatasari', 0, 0, '2026-09-03T18:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Kue Kacang', '500gr', 3, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-327
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260904-327', 'delivered', 55000, 55000, 'Imas Rosmiati', 0, 0, '2026-09-04T18:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-328
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260904-328', 'cancelled', 415000, 415000, 'Kokom Komariah', 0, 0, '2026-09-04T18:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-329
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260905-329', 'delivered', 295000, 295000, 'Rangga Dwi Putra', 0, 0, '2026-09-05T18:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-330
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260905-330', 'delivered', 610000, 610000, 'Nining Suryati', 0, 0, '2026-09-05T19:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '500gr', 1, 70000),
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000),
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-331
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260905-331', 'delivered', 120000, 120000, 'Sumiati Rahman', 0, 0, '2026-09-05T19:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-332
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260905-332', 'delivered', 745000, 745000, 'Agus Prasetyo', 0, 0, '2026-09-05T19:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 3, 75000),
  ('Nastar Classic', '300gr', 2, 70000),
  ('Putri Salju', '500gr', 3, 95000),
  ('Semprit Bunga', '300gr', 1, 45000),
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-333
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260906-333', 'delivered', 80000, 80000, 'Yanti Susilawati', 0, 0, '2026-09-06T19:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-334
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260911-334', 'delivered', 290000, 290000, 'Dedi Supriadi', 0, 0, '2026-09-11T19:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 2, 75000),
  ('Semprit Bunga', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-335
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260912-335', 'delivered', 480000, 480000, 'Indah Permatasari', 0, 0, '2026-09-12T19:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000),
  ('Sagu Keju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-336
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260912-336', 'delivered', 495000, 495000, 'Indah Permatasari', 0, 0, '2026-09-12T19:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 3, 70000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-337
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260914-337', 'delivered', 270000, 270000, 'Ida Farida', 0, 0, '2026-09-14T19:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-338
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260914-338', 'delivered', 215000, 215000, 'Darmi Lestari', 0, 0, '2026-09-14T19:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-339
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260915-339', 'delivered', 215000, 215000, 'Mira Susanti', 0, 0, '2026-09-15T19:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '500gr', 2, 70000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-340
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260919-340', 'delivered', 50000, 50000, 'Mira Susanti', 0, 0, '2026-09-19T19:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-341
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260919-341', 'delivered', 275000, 275000, 'Imas Rosmiati', 0, 0, '2026-09-19T19:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-342
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260920-342', 'delivered', 470000, 470000, 'Rangga Dwi Putra', 0, 0, '2026-09-20T19:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-343
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260925-343', 'delivered', 230000, 230000, 'Yuni Astuti', 0, 0, '2026-09-25T19:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Sagu Keju', '300gr', 1, 60000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-344
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260925-344', 'delivered', 160000, 160000, 'Yuni Astuti', 0, 0, '2026-09-25T19:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-345
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260926-345', 'delivered', 70000, 70000, 'Lastri Widodo', 0, 0, '2026-09-26T19:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-346
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260929-346', 'delivered', 100000, 100000, 'Dian Anggraini', 0, 0, '2026-09-29T19:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-347
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260929-347', 'delivered', 475000, 475000, 'Hendra Wijaya', 0, 0, '2026-09-29T19:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '500gr', 3, 95000),
  ('Cookies Cokelat', '500gr', 1, 80000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- ============================================================
-- VERIFIKASI
-- ============================================================
-- SELECT COUNT(*) AS total_orders FROM orders;
-- SELECT status, COUNT(*) FROM orders GROUP BY status ORDER BY status;
-- SELECT COUNT(*) AS total_items FROM order_items;
