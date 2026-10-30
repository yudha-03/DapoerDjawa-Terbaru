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
  VALUES (gen_random_uuid(), 'INV-20251101-001', 'delivered', 60000, 60000, 'Cucu Nurhasanah', 0, 0, '2025-11-01T08:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-002
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251103-002', 'delivered', 100000, 100000, 'Dewi Ratnasari', 0, 0, '2025-11-03T08:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-003
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251104-003', 'delivered', 240000, 240000, 'Imas Rosmiati', 0, 0, '2025-11-04T08:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-004
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251104-004', 'delivered', 250000, 250000, 'Arif Rahman', 0, 0, '2025-11-04T08:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-005
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251105-005', 'delivered', 280000, 280000, 'Rahmawati Putri', 0, 0, '2025-11-05T08:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-006
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251105-006', 'delivered', 405000, 405000, 'Hj. Mariam', 0, 0, '2025-11-05T08:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-007
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251107-007', 'delivered', 285000, 285000, 'Sumiyati Hasan', 0, 0, '2025-11-07T08:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-008
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251109-008', 'delivered', 440000, 440000, 'Siti Rahmawati', 0, 0, '2025-11-09T08:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-009
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251111-009', 'delivered', 130000, 130000, 'Wulan Sari', 0, 0, '2025-11-11T08:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-010
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251111-010', 'delivered', 300000, 300000, 'Kevin Saputra', 0, 0, '2025-11-11T08:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-011
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251112-011', 'delivered', 165000, 165000, 'Lilis Suryani', 0, 0, '2025-11-12T08:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-012
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251118-012', 'delivered', 310000, 310000, 'Nining Suryati', 0, 0, '2025-11-18T08:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-013
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251125-013', 'delivered', 360000, 360000, 'Arif Rahman', 0, 0, '2025-11-25T08:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-014
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251129-014', 'delivered', 500000, 500000, 'Ani Kartini', 0, 0, '2025-11-29T08:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-015
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251205-015', 'delivered', 350000, 350000, 'Rahmawati Putri', 0, 0, '2025-12-05T08:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-016
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251207-016', 'delivered', 110000, 110000, 'Lastri Widodo', 0, 0, '2025-12-07T08:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-017
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251210-017', 'delivered', 430000, 430000, 'Yuni Astuti', 0, 0, '2025-12-10T08:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-018
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251210-018', 'delivered', 230000, 230000, 'Iwan Kurniawan', 0, 0, '2025-12-10T08:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-019
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251210-019', 'delivered', 220000, 220000, 'Neni Triana', 0, 0, '2025-12-10T08:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-020
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251210-020', 'delivered', 80000, 80000, 'Lilis Suryani', 0, 0, '2025-12-10T08:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-021
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-021', 'delivered', 910000, 910000, 'Galih Setiawan', 0, 0, '2025-12-11T08:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Nastar Daun', '300gr', 4, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-022
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-022', 'delivered', 405000, 405000, 'Iwan Kurniawan', 0, 0, '2025-12-11T08:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-023
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251212-023', 'delivered', 755000, 755000, 'Yuni Astuti', 0, 0, '2025-12-12T08:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Nastar Daun', '300gr', 1, 75000),
  ('Nastar Keranjang', '300gr', 4, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-024
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251212-024', 'delivered', 360000, 360000, 'Nuraini Hasanah', 0, 0, '2025-12-12T08:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Putri Salju', '300gr', 2, 60000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-025
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251212-025', 'delivered', 360000, 360000, 'Joko Susilo', 0, 0, '2025-12-12T08:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 4, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-026
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251212-026', 'delivered', 240000, 240000, 'Arif Rahman', 0, 0, '2025-12-12T08:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-027
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-027', 'delivered', 1025000, 1025000, 'Dedi Supriadi', 0, 0, '2025-12-13T08:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 4, 95000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-028
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-028', 'delivered', 645000, 645000, 'Darmi Lestari', 0, 0, '2025-12-13T08:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-029
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251214-029', 'delivered', 625000, 625000, 'Putri Wulandari', 0, 0, '2025-12-14T08:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-030
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251215-030', 'delivered', 950000, 950000, 'Sumiyati Hasan', 0, 0, '2025-12-15T09:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-031
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251215-031', 'delivered', 500000, 500000, 'Wiwin Winarti', 0, 0, '2025-12-15T09:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-032
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251215-032', 'delivered', 310000, 310000, 'Hj. Mariam', 0, 0, '2025-12-15T09:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20251216-033', 'delivered', 550000, 550000, 'Wulan Sari', 0, 0, '2025-12-16T09:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-034
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-034', 'delivered', 320000, 320000, 'Tini Hartati', 0, 0, '2025-12-16T09:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-035
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-035', 'delivered', 1130000, 1130000, 'Putri Wulandari', 0, 0, '2025-12-17T09:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 4, 75000),
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Lidah Kucing', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-036
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-036', 'delivered', 765000, 765000, 'Salma Khaira', 0, 0, '2025-12-17T09:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Lidah Kucing', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-037
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-037', 'delivered', 460000, 460000, 'Yanti Susilawati', 0, 0, '2025-12-17T09:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 4, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-038
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-038', 'delivered', 460000, 460000, 'Novi Andriani', 0, 0, '2025-12-18T09:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 4, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-039
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-039', 'delivered', 380000, 380000, 'Fajar Nugroho', 0, 0, '2025-12-18T09:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-040
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-040', 'delivered', 545000, 545000, 'Kartini Budiman', 0, 0, '2025-12-18T09:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-041
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-041', 'delivered', 335000, 335000, 'Lia Amelia', 0, 0, '2025-12-20T09:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-042
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-042', 'delivered', 320000, 320000, 'Kevin Saputra', 0, 0, '2025-12-20T09:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-043
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-043', 'delivered', 405000, 405000, 'Arif Rahman', 0, 0, '2025-12-20T09:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 3, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-044
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-044', 'delivered', 645000, 645000, 'Eko Purnomo', 0, 0, '2025-12-20T09:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-045
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-045', 'delivered', 965000, 965000, 'Susi Marlina', 0, 0, '2025-12-20T09:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-046
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-046', 'delivered', 380000, 380000, 'Tuti Handayani', 0, 0, '2025-12-20T09:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-047
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251221-047', 'cancelled', 1070000, 1070000, 'Fitri Handayani', 0, 0, '2025-12-21T09:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-048
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251222-048', 'delivered', 430000, 430000, 'Fatimah Azzahra', 0, 0, '2025-12-22T09:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-049
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251222-049', 'delivered', 335000, 335000, 'Tuti Handayani', 0, 0, '2025-12-22T09:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-050
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251223-050', 'cancelled', 575000, 575000, 'Salma Khaira', 0, 0, '2025-12-23T09:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-051
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-051', 'delivered', 525000, 525000, 'Nuraini Hasanah', 0, 0, '2025-12-24T09:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-052
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-052', 'delivered', 530000, 530000, 'Fitri Handayani', 0, 0, '2025-12-24T09:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-053
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-053', 'delivered', 170000, 170000, 'Nuraini Hasanah', 0, 0, '2025-12-24T09:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-054
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-054', 'delivered', 400000, 400000, 'Dimas Pratama', 0, 0, '2025-12-24T09:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-055
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-055', 'delivered', 1100000, 1100000, 'Zahra Putri Amelia', 0, 0, '2025-12-24T09:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-056
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-056', 'delivered', 455000, 455000, 'Hj. Salmah', 0, 0, '2025-12-24T09:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-057
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-057', 'delivered', 120000, 120000, 'Tini Hartati', 0, 0, '2025-12-24T09:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-058
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251225-058', 'delivered', 80000, 80000, 'Darmi Lestari', 0, 0, '2025-12-25T09:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-059
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251229-059', 'delivered', 240000, 240000, 'Hj. Mariam', 0, 0, '2025-12-29T09:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-060
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251230-060', 'delivered', 545000, 545000, 'Yayah Rokayah', 0, 0, '2025-12-30T10:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-061
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260101-061', 'delivered', 265000, 265000, 'Yayah Rokayah', 0, 0, '2026-01-01T10:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-062
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260102-062', 'delivered', 900000, 900000, 'Sari Mulyani', 0, 0, '2026-01-02T10:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Kue Kacang', '500gr', 1, 80000),
  ('Sagu Keju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-063
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260102-063', 'delivered', 300000, 300000, 'Dimas Pratama', 0, 0, '2026-01-02T10:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-064
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260102-064', 'delivered', 415000, 415000, 'Asih Purwanti', 0, 0, '2026-01-02T10:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-065
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260102-065', 'cancelled', 180000, 180000, 'Galih Setiawan', 0, 0, '2026-01-02T10:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-066
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260103-066', 'delivered', 70000, 70000, 'Iwan Kurniawan', 0, 0, '2026-01-03T10:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-067
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260104-067', 'delivered', 95000, 95000, 'Fitri Handayani', 0, 0, '2026-01-04T10:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-068
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260106-068', 'delivered', 70000, 70000, 'Nuraini Hasanah', 0, 0, '2026-01-06T10:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-069
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260107-069', 'delivered', 325000, 325000, 'Herlina Wijaya', 0, 0, '2026-01-07T10:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-070
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260108-070', 'delivered', 470000, 470000, 'Mega Puspitasari', 0, 0, '2026-01-08T10:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 3, 60000),
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Cookies Cokelat', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-071
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260113-071', 'delivered', 65000, 65000, 'Cicih Sukaesih', 0, 0, '2026-01-13T10:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-072
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260116-072', 'delivered', 340000, 340000, 'Joko Susilo', 0, 0, '2026-01-16T10:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-073
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260121-073', 'cancelled', 420000, 420000, 'Bambang Irawan', 0, 0, '2026-01-21T10:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-074
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260124-074', 'delivered', 80000, 80000, 'Yanti Susilawati', 0, 0, '2026-01-24T10:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-075
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260125-075', 'delivered', 550000, 550000, 'Tiara Wulandari', 0, 0, '2026-01-25T10:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-076
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260127-076', 'delivered', 170000, 170000, 'Galih Setiawan', 0, 0, '2026-01-27T10:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-077
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260129-077', 'delivered', 215000, 215000, 'Rangga Dwi Putra', 0, 0, '2026-01-29T10:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-078
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260129-078', 'delivered', 240000, 240000, 'Darmi Lestari', 0, 0, '2026-01-29T10:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-079
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260130-079', 'delivered', 275000, 275000, 'Keisha Ramadhani', 0, 0, '2026-01-30T10:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-080
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260130-080', 'delivered', 880000, 880000, 'Mira Susanti', 0, 0, '2026-01-30T10:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Semprit Panjang', '300gr', 3, 45000),
  ('Nastar Daun', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-081
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260131-081', 'delivered', 70000, 70000, 'Mega Puspitasari', 0, 0, '2026-01-31T10:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-082
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260203-082', 'delivered', 415000, 415000, 'Hj. Mariam', 0, 0, '2026-02-03T10:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-083
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260205-083', 'delivered', 325000, 325000, 'Cicih Sukaesih', 0, 0, '2026-02-05T10:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-084
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260206-084', 'delivered', 310000, 310000, 'Gunawan Saputra', 0, 0, '2026-02-06T10:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-085
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260210-085', 'delivered', 140000, 140000, 'Keisha Ramadhani', 0, 0, '2026-02-10T10:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-086
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260215-086', 'delivered', 310000, 310000, 'Darmi Lestari', 0, 0, '2026-02-15T10:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-087
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260215-087', 'cancelled', 215000, 215000, 'Lilis Suryani', 0, 0, '2026-02-15T10:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-088
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260216-088', 'delivered', 265000, 265000, 'Rizky Firmansyah', 0, 0, '2026-02-16T10:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260217-089', 'delivered', 440000, 440000, 'Fitri Handayani', 0, 0, '2026-02-17T10:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-090
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260218-090', 'delivered', 325000, 325000, 'Budi Santoso', 0, 0, '2026-02-18T11:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-091
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260219-091', 'delivered', 275000, 275000, 'Lilis Suryani', 0, 0, '2026-02-19T11:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-092
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260219-092', 'delivered', 245000, 245000, 'Hj. Salmah', 0, 0, '2026-02-19T11:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-093
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260219-093', 'delivered', 150000, 150000, 'Nabila Syifa', 0, 0, '2026-02-19T11:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-094
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260220-094', 'delivered', 170000, 170000, 'Tiara Wulandari', 0, 0, '2026-02-20T11:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-095
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260220-095', 'delivered', 80000, 80000, 'Lia Amelia', 0, 0, '2026-02-20T11:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-096
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260220-096', 'delivered', 320000, 320000, 'Euis Nurjanah', 0, 0, '2026-02-20T11:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-097
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260221-097', 'delivered', 215000, 215000, 'Eko Purnomo', 0, 0, '2026-02-21T11:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-098
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260221-098', 'delivered', 360000, 360000, 'Hj. Mariam', 0, 0, '2026-02-21T11:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-099
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260222-099', 'delivered', 170000, 170000, 'Mega Puspitasari', 0, 0, '2026-02-22T11:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-100
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260222-100', 'delivered', 165000, 165000, 'Dewi Ratnasari', 0, 0, '2026-02-22T11:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-101
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260223-101', 'delivered', 250000, 250000, 'Yayah Rokayah', 0, 0, '2026-02-23T11:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-102
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260223-102', 'delivered', 165000, 165000, 'Cicih Sukaesih', 0, 0, '2026-02-23T11:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-103
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260224-103', 'delivered', 80000, 80000, 'Tiara Wulandari', 0, 0, '2026-02-24T11:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-104
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260224-104', 'delivered', 540000, 540000, 'Hj. Salmah', 0, 0, '2026-02-24T11:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-105
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260226-105', 'delivered', 245000, 245000, 'Dewi Ratnasari', 0, 0, '2026-02-26T11:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260226-106', 'delivered', 95000, 95000, 'Yayah Rokayah', 0, 0, '2026-02-26T11:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-107
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260301-107', 'delivered', 495000, 495000, 'Murni Astuti', 0, 0, '2026-03-01T11:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-108
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260301-108', 'delivered', 420000, 420000, 'Susi Marlina', 0, 0, '2026-03-01T11:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-109
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260301-109', 'delivered', 840000, 840000, 'Gunawan Saputra', 0, 0, '2026-03-01T11:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-110
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260302-110', 'delivered', 360000, 360000, 'Fatimah Azzahra', 0, 0, '2026-03-02T11:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-111
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260302-111', 'delivered', 250000, 250000, 'Lia Amelia', 0, 0, '2026-03-02T11:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-112
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-112', 'delivered', 420000, 420000, 'Sari Mulyani', 0, 0, '2026-03-03T11:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-113
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-113', 'delivered', 320000, 320000, 'Cucu Nurhasanah', 0, 0, '2026-03-03T11:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '500gr', 4, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-114
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-114', 'delivered', 300000, 300000, 'Lilis Suryani', 0, 0, '2026-03-04T11:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 4, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-115
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-115', 'refunded', 135000, 135000, 'Yayah Rokayah', 0, 0, '2026-03-04T11:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-116
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-116', 'delivered', 285000, 285000, 'Nuraini Hasanah', 0, 0, '2026-03-04T11:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-117
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-117', 'delivered', 95000, 95000, 'Nining Suryati', 0, 0, '2026-03-04T11:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-118
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-118', 'delivered', 70000, 70000, 'Sumiyati Hasan', 0, 0, '2026-03-04T11:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-119
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-119', 'delivered', 540000, 540000, 'Dimas Pratama', 0, 0, '2026-03-05T11:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-120
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-120', 'delivered', 775000, 775000, 'Mira Susanti', 0, 0, '2026-03-05T12:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-121
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-121', 'delivered', 240000, 240000, 'Susi Marlina', 0, 0, '2026-03-05T12:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-122
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-122', 'delivered', 70000, 70000, 'Tiara Wulandari', 0, 0, '2026-03-05T12:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-123
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-123', 'delivered', 940000, 940000, 'Dedi Supriadi', 0, 0, '2026-03-05T12:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 4, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-124
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260305-124', 'delivered', 1010000, 1010000, 'Hj. Mariam', 0, 0, '2026-03-05T12:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 4, 95000),
  ('Kastengel Keju', '300gr', 4, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-125
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260306-125', 'delivered', 1095000, 1095000, 'Kevin Saputra', 0, 0, '2026-03-06T12:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 4, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-126
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260307-126', 'delivered', 285000, 285000, 'Rahmawati Putri', 0, 0, '2026-03-07T12:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260308-127', 'delivered', 325000, 325000, 'Hj. Salmah', 0, 0, '2026-03-08T12:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260308-128', 'delivered', 480000, 480000, 'Galih Setiawan', 0, 0, '2026-03-08T12:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-129
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-129', 'delivered', 510000, 510000, 'Nabila Syifa', 0, 0, '2026-03-08T12:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-130
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-130', 'cancelled', 250000, 250000, 'Tini Hartati', 0, 0, '2026-03-08T12:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-131
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260309-131', 'delivered', 255000, 255000, 'Rini Agustina', 0, 0, '2026-03-09T12:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-132
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260310-132', 'delivered', 720000, 720000, 'Lilis Suryani', 0, 0, '2026-03-10T12:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 4, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-133
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260310-133', 'delivered', 1000000, 1000000, 'Wati Mulyani', 0, 0, '2026-03-10T12:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 4, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-134
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260311-134', 'delivered', 240000, 240000, 'Eko Purnomo', 0, 0, '2026-03-11T12:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-135
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260311-135', 'delivered', 885000, 885000, 'Siti Rahmawati', 0, 0, '2026-03-11T12:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 4, 60000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Cookies Cokelat', '500gr', 3, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-136
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-136', 'delivered', 325000, 325000, 'Tiara Wulandari', 0, 0, '2026-03-12T12:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260312-137', 'delivered', 270000, 270000, 'Wati Mulyani', 0, 0, '2026-03-12T12:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260312-138', 'delivered', 720000, 720000, 'Rini Agustina', 0, 0, '2026-03-12T12:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Nastar Keranjang', '300gr', 1, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-139
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-139', 'delivered', 680000, 680000, 'Kartini Budiman', 0, 0, '2026-03-13T12:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 3, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-140
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-140', 'delivered', 675000, 675000, 'Dewi Ratnasari', 0, 0, '2026-03-13T12:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-141
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260314-141', 'delivered', 135000, 135000, 'Keisha Ramadhani', 0, 0, '2026-03-14T12:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-142
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260314-142', 'delivered', 300000, 300000, 'Bayu Anggara', 0, 0, '2026-03-14T12:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 4, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-143
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260314-143', 'delivered', 285000, 285000, 'Kartini Budiman', 0, 0, '2026-03-14T12:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-144
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260314-144', 'delivered', 245000, 245000, 'Rangga Dwi Putra', 0, 0, '2026-03-14T12:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 3, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-145
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260315-145', 'delivered', 300000, 300000, 'Hj. Salmah', 0, 0, '2026-03-15T12:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '500gr', 3, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-146
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260315-146', 'cancelled', 240000, 240000, 'Rahmawati Putri', 0, 0, '2026-03-15T12:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-147
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-147', 'delivered', 410000, 410000, 'Fitri Handayani', 0, 0, '2026-03-16T12:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-148
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-148', 'delivered', 1030000, 1030000, 'Wati Mulyani', 0, 0, '2026-03-16T12:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Sagu Keju', '300gr', 4, 60000),
  ('Nastar Keranjang', '500gr', 2, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-149
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-149', 'delivered', 320000, 320000, 'Lilis Suryani', 0, 0, '2026-03-16T12:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '500gr', 4, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-150
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-150', 'delivered', 285000, 285000, 'Keisha Ramadhani', 0, 0, '2026-03-16T13:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-151
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-151', 'delivered', 110000, 110000, 'Sumiyati Hasan', 0, 0, '2026-03-16T13:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-152
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260317-152', 'delivered', 1010000, 1010000, 'Asih Purwanti', 0, 0, '2026-03-17T13:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 4, 75000),
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-153
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260317-153', 'delivered', 930000, 930000, 'Ani Kartini', 0, 0, '2026-03-17T13:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 4, 75000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-154
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-154', 'delivered', 265000, 265000, 'Sumiyati Hasan', 0, 0, '2026-03-18T13:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 3, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-155
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-155', 'delivered', 1255000, 1255000, 'Lastri Widodo', 0, 0, '2026-03-18T13:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Sagu Keju', '500gr', 3, 95000),
  ('Putri Salju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-156
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-156', 'delivered', 530000, 530000, 'Indah Permatasari', 0, 0, '2026-03-18T13:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-157
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-157', 'delivered', 250000, 250000, 'Ani Kartini', 0, 0, '2026-03-18T13:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-158
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-158', 'delivered', 940000, 940000, 'Dedi Supriadi', 0, 0, '2026-03-18T13:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-159
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-159', 'delivered', 335000, 335000, 'Iwan Kurniawan', 0, 0, '2026-03-18T13:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-160
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-160', 'delivered', 140000, 140000, 'Ayu Lestari', 0, 0, '2026-03-26T13:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-161
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-161', 'delivered', 325000, 325000, 'Keisha Ramadhani', 0, 0, '2026-03-26T13:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-162
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260328-162', 'delivered', 280000, 280000, 'Hj. Rukmini', 0, 0, '2026-03-28T13:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-163
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260329-163', 'delivered', 185000, 185000, 'Ani Kartini', 0, 0, '2026-03-29T13:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-164
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260331-164', 'refunded', 630000, 630000, 'Herlina Wijaya', 0, 0, '2026-03-31T13:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '300gr', 3, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-165
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260331-165', 'delivered', 110000, 110000, 'Gunawan Saputra', 0, 0, '2026-03-31T13:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-166
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260401-166', 'cancelled', 135000, 135000, 'Wulan Sari', 0, 0, '2026-04-01T13:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-167
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-167', 'delivered', 70000, 70000, 'Rahmawati Putri', 0, 0, '2026-04-02T13:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-168
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-168', 'delivered', 780000, 780000, 'Titik Suhartini', 0, 0, '2026-04-02T13:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-169
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-169', 'delivered', 45000, 45000, 'Rina Marlina', 0, 0, '2026-04-02T13:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-170
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-170', 'cancelled', 215000, 215000, 'Tuti Handayani', 0, 0, '2026-04-02T13:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-171
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-171', 'delivered', 1110000, 1110000, 'Wulan Sari', 0, 0, '2026-04-03T13:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 4, 120000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-172
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-172', 'delivered', 210000, 210000, 'Wiwin Winarti', 0, 0, '2026-04-03T13:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-173
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-173', 'delivered', 220000, 220000, 'Farel Ananda', 0, 0, '2026-04-03T13:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-174
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260404-174', 'refunded', 580000, 580000, 'Hj. Mariam', 0, 0, '2026-04-04T13:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 3, 75000),
  ('Sagu Keju', '500gr', 3, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-175
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260404-175', 'delivered', 880000, 880000, 'Nabila Syifa', 0, 0, '2026-04-04T13:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Sagu Keju', '500gr', 2, 95000),
  ('Cookies Cokelat', '500gr', 3, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-176
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-176', 'delivered', 575000, 575000, 'Neneng Rohimah', 0, 0, '2026-04-05T13:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 4, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-177
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-177', 'delivered', 225000, 225000, 'Yanti Susilawati', 0, 0, '2026-04-05T13:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-178
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-178', 'delivered', 160000, 160000, 'Hj. Aminah', 0, 0, '2026-04-05T13:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 2, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-179
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-179', 'delivered', 285000, 285000, 'Yuni Astuti', 0, 0, '2026-04-06T13:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-180
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-180', 'delivered', 490000, 490000, 'Fajar Nugroho', 0, 0, '2026-04-06T14:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 4, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-181
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-181', 'delivered', 300000, 300000, 'Siti Rahmawati', 0, 0, '2026-04-06T14:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-182
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-182', 'delivered', 85000, 85000, 'Dewi Ratnasari', 0, 0, '2026-04-07T14:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-183
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-183', 'delivered', 540000, 540000, 'Budi Santoso', 0, 0, '2026-04-07T14:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000),
  ('Lidah Kucing', '300gr', 4, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-184
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260408-184', 'delivered', 75000, 75000, 'Rini Agustina', 0, 0, '2026-04-08T14:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-185
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260408-185', 'delivered', 350000, 350000, 'Nabila Syifa', 0, 0, '2026-04-08T14:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-186
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260408-186', 'delivered', 360000, 360000, 'Indah Permatasari', 0, 0, '2026-04-08T14:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 2, 55000),
  ('Lidah Kucing', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-187
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260408-187', 'delivered', 110000, 110000, 'Hj. Salmah', 0, 0, '2026-04-08T14:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-188
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260408-188', 'delivered', 90000, 90000, 'Sri Wahyuni', 0, 0, '2026-04-08T14:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-189
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260408-189', 'delivered', 660000, 660000, 'Indah Permatasari', 0, 0, '2026-04-08T14:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000),
  ('Lidah Kucing', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-190
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-190', 'delivered', 90000, 90000, 'Hj. Rukmini', 0, 0, '2026-04-09T14:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-191
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-191', 'delivered', 75000, 75000, 'Titik Suhartini', 0, 0, '2026-04-09T14:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-192
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-192', 'delivered', 100000, 100000, 'Kokom Komariah', 0, 0, '2026-04-09T14:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-193
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260410-193', 'delivered', 845000, 845000, 'Ida Farida', 0, 0, '2026-04-10T14:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-194
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260410-194', 'delivered', 135000, 135000, 'Asih Purwanti', 0, 0, '2026-04-10T14:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-195
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260410-195', 'cancelled', 210000, 210000, 'Erna Wati', 0, 0, '2026-04-10T14:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-196
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260410-196', 'delivered', 560000, 560000, 'Iwan Kurniawan', 0, 0, '2026-04-10T14:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Kastengel Keju', '300gr', 3, 75000),
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-197
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260412-197', 'delivered', 255000, 255000, 'Dian Anggraini', 0, 0, '2026-04-12T14:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-198
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260415-198', 'delivered', 115000, 115000, 'Ida Farida', 0, 0, '2026-04-15T14:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-199
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260418-199', 'delivered', 135000, 135000, 'Yulia Rahayu', 0, 0, '2026-04-18T14:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-200
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260423-200', 'delivered', 200000, 200000, 'Nining Suryati', 0, 0, '2026-04-23T14:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-201
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260424-201', 'delivered', 420000, 420000, 'Nuraini Hasanah', 0, 0, '2026-04-24T14:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-202
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260425-202', 'delivered', 140000, 140000, 'Ayu Lestari', 0, 0, '2026-04-25T14:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-203
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260427-203', 'delivered', 475000, 475000, 'Fitri Handayani', 0, 0, '2026-04-27T14:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 4, 55000),
  ('Lidah Kucing', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-204
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260427-204', 'delivered', 350000, 350000, 'Titik Suhartini', 0, 0, '2026-04-27T14:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-205
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260427-205', 'delivered', 475000, 475000, 'Siti Rahmawati', 0, 0, '2026-04-27T14:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-206
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260430-206', 'delivered', 80000, 80000, 'Herlina Wijaya', 0, 0, '2026-04-30T14:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-207
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260503-207', 'delivered', 80000, 80000, 'Euis Nurjanah', 0, 0, '2026-05-03T14:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-208
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260507-208', 'delivered', 330000, 330000, 'Dewi Ratnasari', 0, 0, '2026-05-07T14:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-209
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260512-209', 'delivered', 575000, 575000, 'Mira Susanti', 0, 0, '2026-05-12T14:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-210
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260516-210', 'delivered', 85000, 85000, 'Hj. Rukmini', 0, 0, '2026-05-16T15:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-211
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260518-211', 'delivered', 390000, 390000, 'Ani Kartini', 0, 0, '2026-05-18T15:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-212
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260518-212', 'delivered', 350000, 350000, 'Rahmawati Putri', 0, 0, '2026-05-18T15:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-213
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260520-213', 'delivered', 740000, 740000, 'Ayu Lestari', 0, 0, '2026-05-20T15:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-214
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260520-214', 'delivered', 455000, 455000, 'Tini Hartati', 0, 0, '2026-05-20T15:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 1, 110000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-215
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260520-215', 'delivered', 525000, 525000, 'Salma Khaira', 0, 0, '2026-05-20T15:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-216
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260520-216', 'delivered', 685000, 685000, 'Yulia Rahayu', 0, 0, '2026-05-20T15:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 2, 65000),
  ('Nastar Classic', '500gr', 4, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-217
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260520-217', 'delivered', 210000, 210000, 'Fitri Handayani', 0, 0, '2026-05-20T15:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-218
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260521-218', 'delivered', 560000, 560000, 'Tuti Handayani', 0, 0, '2026-05-21T15:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-219
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260521-219', 'delivered', 1070000, 1070000, 'Raka Aditya', 0, 0, '2026-05-21T15:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 4, 65000),
  ('Nastar Classic', '500gr', 4, 110000),
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-220
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260522-220', 'delivered', 345000, 345000, 'Nabila Syifa', 0, 0, '2026-05-22T15:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-221
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260523-221', 'delivered', 455000, 455000, 'Nabila Syifa', 0, 0, '2026-05-23T15:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 2, 65000),
  ('Nastar Classic', '300gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-222
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260524-222', 'delivered', 285000, 285000, 'Ani Kartini', 0, 0, '2026-05-24T15:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-223
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260524-223', 'delivered', 330000, 330000, 'Nabila Syifa', 0, 0, '2026-05-24T15:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-224
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260524-224', 'delivered', 210000, 210000, 'Putri Wulandari', 0, 0, '2026-05-24T15:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-225
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-225', 'delivered', 340000, 340000, 'Budi Santoso', 0, 0, '2026-05-25T15:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-226
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260526-226', 'delivered', 240000, 240000, 'Imas Rosmiati', 0, 0, '2026-05-26T15:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-227
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260526-227', 'delivered', 210000, 210000, 'Neni Triana', 0, 0, '2026-05-26T15:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-228
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260527-228', 'delivered', 180000, 180000, 'Joko Susilo', 0, 0, '2026-05-27T15:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 3, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-229
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260527-229', 'delivered', 255000, 255000, 'Nurul Hidayah', 0, 0, '2026-05-27T15:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 3, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-230
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260528-230', 'delivered', 95000, 95000, 'Evi Damayanti', 0, 0, '2026-05-28T15:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-231
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260529-231', 'delivered', 320000, 320000, 'Fajar Nugroho', 0, 0, '2026-05-29T15:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-232
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260530-232', 'delivered', 1000000, 1000000, 'Joko Susilo', 0, 0, '2026-05-30T15:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 4, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-233
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260601-233', 'delivered', 400000, 400000, 'Asih Purwanti', 0, 0, '2026-06-01T15:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 1, 100000),
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-234
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260601-234', 'delivered', 210000, 210000, 'Hj. Aminah', 0, 0, '2026-06-01T15:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-235
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260602-235', 'delivered', 225000, 225000, 'Indah Permatasari', 0, 0, '2026-06-02T15:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 2, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-236
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260602-236', 'delivered', 385000, 385000, 'Ratna Dewi', 0, 0, '2026-06-02T15:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '500gr', 1, 80000),
  ('Cookies Cokelat', '300gr', 1, 50000),
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-237
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260603-237', 'delivered', 90000, 90000, 'Rina Marlina', 0, 0, '2026-06-03T15:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-238
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260603-238', 'delivered', 115000, 115000, 'Kevin Saputra', 0, 0, '2026-06-03T15:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-239
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260603-239', 'cancelled', 75000, 75000, 'Joko Susilo', 0, 0, '2026-06-03T15:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-240
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260604-240', 'delivered', 115000, 115000, 'Nining Suryati', 0, 0, '2026-06-04T16:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-241
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260605-241', 'delivered', 45000, 45000, 'Nurul Hidayah', 0, 0, '2026-06-05T16:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-242
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260606-242', 'delivered', 180000, 180000, 'Tini Hartati', 0, 0, '2026-06-06T16:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-243
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260607-243', 'delivered', 45000, 45000, 'Siti Rahmawati', 0, 0, '2026-06-07T16:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-244
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260612-244', 'delivered', 475000, 475000, 'Nabila Syifa', 0, 0, '2026-06-12T16:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 2, 45000),
  ('Kue Kacang', '300gr', 1, 50000),
  ('Nastar Keranjang', '300gr', 3, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-245
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260613-245', 'delivered', 265000, 265000, 'Endang Supriyati', 0, 0, '2026-06-13T16:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-246
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260616-246', 'delivered', 215000, 215000, 'Neneng Rohimah', 0, 0, '2026-06-16T16:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-247
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260618-247', 'delivered', 45000, 45000, 'Evi Damayanti', 0, 0, '2026-06-18T16:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-248
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260624-248', 'refunded', 80000, 80000, 'Mira Susanti', 0, 0, '2026-06-24T16:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-249
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260626-249', 'delivered', 330000, 330000, 'Yulia Rahayu', 0, 0, '2026-06-26T16:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-250
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260629-250', 'delivered', 180000, 180000, 'Nining Suryati', 0, 0, '2026-06-29T16:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-251
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260629-251', 'delivered', 75000, 75000, 'Dewi Ratnasari', 0, 0, '2026-06-29T16:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-252
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260630-252', 'delivered', 350000, 350000, 'Budi Santoso', 0, 0, '2026-06-30T16:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 2, 45000),
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-253
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260630-253', 'delivered', 645000, 645000, 'Neneng Rohimah', 0, 0, '2026-06-30T16:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 3, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-254
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260701-254', 'delivered', 140000, 140000, 'Indah Permatasari', 0, 0, '2026-07-01T16:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 1, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-255
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260703-255', 'delivered', 495000, 495000, 'Yanti Susilawati', 0, 0, '2026-07-03T16:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000),
  ('Kue Kacang', '500gr', 3, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-256
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260703-256', 'delivered', 310000, 310000, 'Neneng Rohimah', 0, 0, '2026-07-03T16:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-257
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260703-257', 'delivered', 240000, 240000, 'Nurul Hidayah', 0, 0, '2026-07-03T16:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-258
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260704-258', 'delivered', 95000, 95000, 'Dewi Ratnasari', 0, 0, '2026-07-04T16:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-259
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260704-259', 'delivered', 175000, 175000, 'Lastri Widodo', 0, 0, '2026-07-04T16:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-260
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260705-260', 'delivered', 455000, 455000, 'Nining Suryati', 0, 0, '2026-07-05T16:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 2, 85000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-261
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260705-261', 'delivered', 215000, 215000, 'Hj. Aminah', 0, 0, '2026-07-05T16:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-262
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260706-262', 'delivered', 535000, 535000, 'Indah Permatasari', 0, 0, '2026-07-06T16:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-263
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260706-263', 'delivered', 120000, 120000, 'Joko Susilo', 0, 0, '2026-07-06T16:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-264
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260706-264', 'delivered', 145000, 145000, 'Tuti Handayani', 0, 0, '2026-07-06T16:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-265
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260713-265', 'delivered', 115000, 115000, 'Fatimah Azzahra', 0, 0, '2026-07-13T16:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-266
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260713-266', 'delivered', 280000, 280000, 'Ahmad Hidayat', 0, 0, '2026-07-13T16:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-267
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260716-267', 'delivered', 150000, 150000, 'Rizky Firmansyah', 0, 0, '2026-07-16T16:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-268
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260716-268', 'delivered', 175000, 175000, 'Neni Triana', 0, 0, '2026-07-16T16:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-269
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260717-269', 'cancelled', 70000, 70000, 'Kevin Saputra', 0, 0, '2026-07-17T16:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-270
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260719-270', 'delivered', 425000, 425000, 'Dedi Supriadi', 0, 0, '2026-07-19T17:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 3, 95000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-271
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260725-271', 'delivered', 245000, 245000, 'Bayu Anggara', 0, 0, '2026-07-25T17:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-272
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260725-272', 'cancelled', 75000, 75000, 'Putri Wulandari', 0, 0, '2026-07-25T17:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-273
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260727-273', 'delivered', 145000, 145000, 'Mira Susanti', 0, 0, '2026-07-27T17:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-274
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260729-274', 'delivered', 85000, 85000, 'Neni Triana', 0, 0, '2026-07-29T17:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-275
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260730-275', 'delivered', 220000, 220000, 'Siti Rahmawati', 0, 0, '2026-07-30T17:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-276
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260731-276', 'delivered', 55000, 55000, 'Rina Marlina', 0, 0, '2026-07-31T17:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-277
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260801-277', 'delivered', 230000, 230000, 'Sumiyati Hasan', 0, 0, '2026-08-01T17:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '500gr', 2, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-278
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260801-278', 'delivered', 480000, 480000, 'Cucu Nurhasanah', 0, 0, '2026-08-01T17:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000),
  ('Nastar Classic', '500gr', 2, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-279
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260801-279', 'delivered', 45000, 45000, 'Hj. Salmah', 0, 0, '2026-08-01T17:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-280
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260801-280', 'delivered', 230000, 230000, 'Hj. Salmah', 0, 0, '2026-08-01T17:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-281
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260802-281', 'delivered', 150000, 150000, 'Tuti Handayani', 0, 0, '2026-08-02T17:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-282
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260803-282', 'delivered', 190000, 190000, 'Lia Amelia', 0, 0, '2026-08-03T17:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-283
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260803-283', 'delivered', 385000, 385000, 'Mira Susanti', 0, 0, '2026-08-03T17:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-284
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260804-284', 'delivered', 175000, 175000, 'Rizky Firmansyah', 0, 0, '2026-08-04T17:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-285
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260804-285', 'delivered', 250000, 250000, 'Sumiati Rahman', 0, 0, '2026-08-04T17:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-286
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260805-286', 'delivered', 265000, 265000, 'Bambang Irawan', 0, 0, '2026-08-05T17:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-287
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260805-287', 'delivered', 670000, 670000, 'Sari Mulyani', 0, 0, '2026-08-05T17:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 3, 110000),
  ('Nastar Keranjang', '300gr', 1, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-288
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260806-288', 'delivered', 420000, 420000, 'Salma Khaira', 0, 0, '2026-08-06T17:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000),
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-289
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260808-289', 'delivered', 70000, 70000, 'Cucu Nurhasanah', 0, 0, '2026-08-08T17:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-290
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260809-290', 'delivered', 50000, 50000, 'Asih Purwanti', 0, 0, '2026-08-09T17:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-291
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260810-291', 'delivered', 150000, 150000, 'Wati Mulyani', 0, 0, '2026-08-10T17:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-292
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260812-292', 'delivered', 300000, 300000, 'Euis Nurjanah', 0, 0, '2026-08-12T17:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-293
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260814-293', 'delivered', 80000, 80000, 'Imas Rosmiati', 0, 0, '2026-08-14T17:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-294
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260815-294', 'delivered', 255000, 255000, 'Siti Rahmawati', 0, 0, '2026-08-15T17:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-295
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260816-295', 'delivered', 245000, 245000, 'Cucu Nurhasanah', 0, 0, '2026-08-16T17:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-296
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260816-296', 'delivered', 145000, 145000, 'Wiwin Winarti', 0, 0, '2026-08-16T17:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-297
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260820-297', 'delivered', 255000, 255000, 'Fajar Nugroho', 0, 0, '2026-08-20T17:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-298
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260825-298', 'delivered', 370000, 370000, 'Ningsih Pratiwi', 0, 0, '2026-08-25T17:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 2, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-299
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260827-299', 'delivered', 60000, 60000, 'Tuti Handayani', 0, 0, '2026-08-27T17:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-300
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260829-300', 'delivered', 450000, 450000, 'Evi Damayanti', 0, 0, '2026-08-29T18:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000),
  ('Nastar Keranjang', '300gr', 2, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-301
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260829-301', 'delivered', 485000, 485000, 'Yanti Susilawati', 0, 0, '2026-08-29T18:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '300gr', 3, 75000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Putri Salju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-302
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260830-302', 'delivered', 95000, 95000, 'Erna Wati', 0, 0, '2026-08-30T18:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-303
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260901-303', 'delivered', 60000, 60000, 'Dedi Supriadi', 0, 0, '2026-09-01T18:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-304
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260901-304', 'delivered', 125000, 125000, 'Evi Damayanti', 0, 0, '2026-09-01T18:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-305
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260903-305', 'delivered', 375000, 375000, 'Hendra Wijaya', 0, 0, '2026-09-03T18:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-306
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260903-306', 'delivered', 85000, 85000, 'Indah Permatasari', 0, 0, '2026-09-03T18:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-307
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260904-307', 'delivered', 225000, 225000, 'Endang Supriyati', 0, 0, '2026-09-04T18:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-308
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260905-308', 'delivered', 170000, 170000, 'Asih Purwanti', 0, 0, '2026-09-05T18:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '300gr', 2, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-309
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260905-309', 'delivered', 260000, 260000, 'Kokom Komariah', 0, 0, '2026-09-05T18:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-310
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260912-310', 'delivered', 245000, 245000, 'Raka Aditya', 0, 0, '2026-09-12T18:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-311
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260919-311', 'delivered', 300000, 300000, 'Fajar Nugroho', 0, 0, '2026-09-19T18:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-312
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260920-312', 'delivered', 480000, 480000, 'Rina Marlina', 0, 0, '2026-09-20T18:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '500gr', 2, 70000),
  ('Nastar Keranjang', '500gr', 2, 100000),
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-313
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260920-313', 'delivered', 295000, 295000, 'Kokom Komariah', 0, 0, '2026-09-20T18:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '300gr', 1, 50000),
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-314
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260922-314', 'delivered', 120000, 120000, 'Ahmad Hidayat', 0, 0, '2026-09-22T18:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-315
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260924-315', 'delivered', 80000, 80000, 'Lina Marlina', 0, 0, '2026-09-24T18:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-316
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260924-316', 'delivered', 660000, 660000, 'Indah Permatasari', 0, 0, '2026-09-24T18:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-317
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260925-317', 'cancelled', 335000, 335000, 'Fajar Nugroho', 0, 0, '2026-09-25T18:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-318
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260926-318', 'delivered', 305000, 305000, 'Dian Anggraini', 0, 0, '2026-09-26T18:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-319
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260928-319', 'delivered', 145000, 145000, 'Novi Andriani', 0, 0, '2026-09-28T18:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-320
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261003-320', 'delivered', 55000, 55000, 'Hj. Aminah', 0, 0, '2026-10-03T18:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-321
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261004-321', 'delivered', 310000, 310000, 'Budi Santoso', 0, 0, '2026-10-04T18:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '500gr', 3, 80000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-322
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261004-322', 'delivered', 365000, 365000, 'Susi Marlina', 0, 0, '2026-10-04T18:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '500gr', 2, 80000),
  ('Nastar Classic', '500gr', 1, 110000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-323
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261005-323', 'delivered', 140000, 140000, 'Ahmad Hidayat', 0, 0, '2026-10-05T18:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-324
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261006-324', 'delivered', 140000, 140000, 'Wiwin Winarti', 0, 0, '2026-10-06T18:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-325
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261006-325', 'delivered', 115000, 115000, 'Wahyu Setiawan', 0, 0, '2026-10-06T18:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-326
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261007-326', 'delivered', 205000, 205000, 'Siti Rahmawati', 0, 0, '2026-10-07T18:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-327
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261008-327', 'delivered', 535000, 535000, 'Fatimah Azzahra', 0, 0, '2026-10-08T18:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-328
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261009-328', 'delivered', 265000, 265000, 'Sumiati Rahman', 0, 0, '2026-10-09T18:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-329
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261012-329', 'delivered', 785000, 785000, 'Lia Amelia', 0, 0, '2026-10-12T18:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 3, 75000),
  ('Semprit Bunga', '500gr', 3, 70000),
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-330
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261012-330', 'delivered', 110000, 110000, 'Budi Santoso', 0, 0, '2026-10-12T19:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 2, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-331
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261013-331', 'delivered', 65000, 65000, 'Ahmad Hidayat', 0, 0, '2026-10-13T19:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-332
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261013-332', 'delivered', 45000, 45000, 'Fatimah Azzahra', 0, 0, '2026-10-13T19:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-333
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261014-333', 'delivered', 120000, 120000, 'Sumiati Rahman', 0, 0, '2026-10-14T19:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-334
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261015-334', 'delivered', 745000, 745000, 'Agus Prasetyo', 0, 0, '2026-10-15T19:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-335
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261015-335', 'delivered', 250000, 250000, 'Raka Aditya', 0, 0, '2026-10-15T19:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 2, 65000),
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-336
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261017-336', 'delivered', 60000, 60000, 'Wiwin Winarti', 0, 0, '2026-10-17T19:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-337
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261018-337', 'delivered', 210000, 210000, 'Budi Santoso', 0, 0, '2026-10-18T19:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-338
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261019-338', 'delivered', 330000, 330000, 'Sri Wahyuni', 0, 0, '2026-10-19T19:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-339
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261020-339', 'delivered', 120000, 120000, 'Susi Marlina', 0, 0, '2026-10-20T19:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-340
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261022-340', 'delivered', 210000, 210000, 'Ahmad Hidayat', 0, 0, '2026-10-22T19:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-341
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261024-341', 'delivered', 455000, 455000, 'Budi Santoso', 0, 0, '2026-10-24T19:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Lidah Kucing', '300gr', 3, 55000),
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000),
  ('Putri Salju', '300gr', 2, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-342
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261024-342', 'delivered', 325000, 325000, 'Rangga Dwi Putra', 0, 0, '2026-10-24T19:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 1, 95000),
  ('Nastar Keranjang', '300gr', 2, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-343
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261025-343', 'delivered', 245000, 245000, 'Lia Amelia', 0, 0, '2026-10-25T19:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-344
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261025-344', 'delivered', 80000, 80000, 'Dedi Supriadi', 0, 0, '2026-10-25T19:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-345
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261025-345', 'delivered', 140000, 140000, 'Sumiati Rahman', 0, 0, '2026-10-25T19:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-346
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261026-346', 'delivered', 230000, 230000, 'Dian Anggraini', 0, 0, '2026-10-26T19:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-347
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20261030-347', 'delivered', 245000, 245000, 'Ratna Dewi', 0, 0, '2026-10-30T19:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Kue Kacang', '500gr', 2, 80000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- ============================================================
-- VERIFIKASI
-- ============================================================
-- SELECT COUNT(*) AS total_orders FROM orders;
-- SELECT status, COUNT(*) FROM orders GROUP BY status ORDER BY status;
-- SELECT COUNT(*) AS total_items FROM order_items;
