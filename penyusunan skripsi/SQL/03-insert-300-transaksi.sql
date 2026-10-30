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
  VALUES (gen_random_uuid(), 'INV-20251001-001', 'delivered', 675000, 675000, 'Indah Permatasari', 0, 0, '2025-10-01T08:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000),
  ('Lidah Kucing', '300gr', 3, 55000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-002
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251002-002', 'delivered', 355000, 355000, 'Indah Permatasari', 0, 0, '2025-10-02T08:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 3, 75000)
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
  VALUES (gen_random_uuid(), 'INV-20251008-005', 'delivered', 405000, 405000, 'Hj. Mariam', 0, 0, '2025-10-08T08:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20251009-006', 'delivered', 285000, 285000, 'Sumiyati Hasan', 0, 0, '2025-10-09T08:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20251012-008', 'delivered', 130000, 130000, 'Wulan Sari', 0, 0, '2025-10-12T08:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20251018-009', 'delivered', 350000, 350000, 'Kevin Saputra', 0, 0, '2025-10-18T08:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-010
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251025-010', 'delivered', 190000, 190000, 'Lilis Suryani', 0, 0, '2025-10-25T08:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20251027-011', 'delivered', 310000, 310000, 'Nining Suryati', 0, 0, '2025-10-27T08:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20251030-012', 'delivered', 360000, 360000, 'Arif Rahman', 0, 0, '2025-10-30T08:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20251101-013', 'delivered', 410000, 410000, 'Evi Damayanti', 0, 0, '2025-11-01T08:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-014
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251101-014', 'delivered', 485000, 485000, 'Sari Mulyani', 0, 0, '2025-11-01T08:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Kue Kacang', '300gr', 3, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-015
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251102-015', 'delivered', 135000, 135000, 'Nuraini Hasanah', 0, 0, '2025-11-02T08:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-016
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251102-016', 'delivered', 170000, 170000, 'Fitri Handayani', 0, 0, '2025-11-02T08:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-017
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251102-017', 'delivered', 110000, 110000, 'Lina Marlina', 0, 0, '2025-11-02T08:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-018
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251103-018', 'delivered', 540000, 540000, 'Nabila Syifa', 0, 0, '2025-11-03T08:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-019
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251104-019', 'cancelled', 120000, 120000, 'Nurul Hidayah', 0, 0, '2025-11-04T08:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-020
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251104-020', 'delivered', 190000, 190000, 'Ahmad Hidayat', 0, 0, '2025-11-04T08:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-021
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251105-021', 'delivered', 305000, 305000, 'Lastri Widodo', 0, 0, '2025-11-05T08:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-022
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251107-022', 'delivered', 180000, 180000, 'Rina Marlina', 0, 0, '2025-11-07T08:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-023
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251108-023', 'delivered', 200000, 200000, 'Rahmawati Putri', 0, 0, '2025-11-08T08:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-024
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251116-024', 'delivered', 230000, 230000, 'Susi Marlina', 0, 0, '2025-11-16T08:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-025
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251120-025', 'delivered', 265000, 265000, 'Ratna Dewi', 0, 0, '2025-11-20T08:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-026
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251125-026', 'delivered', 430000, 430000, 'Dimas Pratama', 0, 0, '2025-11-25T08:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 3, 95000),
  ('Kastengel Keju', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-027
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251126-027', 'delivered', 740000, 740000, 'Keisha Ramadhani', 0, 0, '2025-11-26T08:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Kue Kacang', '500gr', 1, 80000),
  ('Lidah Kucing', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-028
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251203-028', 'delivered', 1020000, 1020000, 'Ani Kartini', 0, 0, '2025-12-03T08:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 4, 95000),
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-029
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251205-029', 'delivered', 115000, 115000, 'Kevin Saputra', 0, 0, '2025-12-05T08:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-030
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251208-030', 'delivered', 765000, 765000, 'Sumiyati Hasan', 0, 0, '2025-12-08T09:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-031
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251209-031', 'delivered', 330000, 330000, 'Hj. Mariam', 0, 0, '2025-12-09T09:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-032
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251210-032', 'delivered', 945000, 945000, 'Eko Purnomo', 0, 0, '2025-12-10T09:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 2, 75000),
  ('Nastar Keranjang', '300gr', 3, 65000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-033
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251210-033', 'delivered', 170000, 170000, 'Herlina Wijaya', 0, 0, '2025-12-10T09:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-034
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251211-034', 'delivered', 525000, 525000, 'Tuti Handayani', 0, 0, '2025-12-11T09:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-035
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251212-035', 'delivered', 320000, 320000, 'Tini Hartati', 0, 0, '2025-12-12T09:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-036
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-036', 'delivered', 1130000, 1130000, 'Putri Wulandari', 0, 0, '2025-12-13T09:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-037
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251213-037', 'delivered', 765000, 765000, 'Salma Khaira', 0, 0, '2025-12-13T09:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-038
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251215-038', 'delivered', 460000, 460000, 'Yanti Susilawati', 0, 0, '2025-12-15T09:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20251215-039', 'delivered', 460000, 460000, 'Novi Andriani', 0, 0, '2025-12-15T09:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-040
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251215-040', 'delivered', 380000, 380000, 'Fajar Nugroho', 0, 0, '2025-12-15T09:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-041
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251216-041', 'delivered', 545000, 545000, 'Kartini Budiman', 0, 0, '2025-12-16T09:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-042
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251217-042', 'delivered', 335000, 335000, 'Lia Amelia', 0, 0, '2025-12-17T09:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-043
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-043', 'delivered', 320000, 320000, 'Kevin Saputra', 0, 0, '2025-12-18T09:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-044
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-044', 'delivered', 405000, 405000, 'Arif Rahman', 0, 0, '2025-12-18T09:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-045
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251218-045', 'delivered', 645000, 645000, 'Eko Purnomo', 0, 0, '2025-12-18T09:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-046
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251219-046', 'delivered', 965000, 965000, 'Susi Marlina', 0, 0, '2025-12-19T09:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-047
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251219-047', 'delivered', 380000, 380000, 'Tuti Handayani', 0, 0, '2025-12-19T09:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-048
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251219-048', 'delivered', 1070000, 1070000, 'Fitri Handayani', 0, 0, '2025-12-19T09:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-049
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-049', 'delivered', 430000, 430000, 'Fatimah Azzahra', 0, 0, '2025-12-20T09:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-050
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-050', 'delivered', 335000, 335000, 'Tuti Handayani', 0, 0, '2025-12-20T09:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-051
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251220-051', 'delivered', 575000, 575000, 'Salma Khaira', 0, 0, '2025-12-20T09:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-052
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251221-052', 'delivered', 525000, 525000, 'Nuraini Hasanah', 0, 0, '2025-12-21T09:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-053
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251221-053', 'delivered', 530000, 530000, 'Fitri Handayani', 0, 0, '2025-12-21T09:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-054
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251222-054', 'delivered', 170000, 170000, 'Nuraini Hasanah', 0, 0, '2025-12-22T09:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-055
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251222-055', 'delivered', 400000, 400000, 'Dimas Pratama', 0, 0, '2025-12-22T09:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-056
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251223-056', 'delivered', 1100000, 1100000, 'Zahra Putri Amelia', 0, 0, '2025-12-23T09:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-057
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251223-057', 'delivered', 455000, 455000, 'Hj. Salmah', 0, 0, '2025-12-23T09:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-058
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251223-058', 'cancelled', 120000, 120000, 'Tini Hartati', 0, 0, '2025-12-23T09:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-059
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-059', 'delivered', 80000, 80000, 'Darmi Lestari', 0, 0, '2025-12-24T09:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-060
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-060', 'delivered', 240000, 240000, 'Hj. Mariam', 0, 0, '2025-12-24T10:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-061
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-061', 'delivered', 545000, 545000, 'Yayah Rokayah', 0, 0, '2025-12-24T10:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-062
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251224-062', 'delivered', 500000, 500000, 'Ahmad Hidayat', 0, 0, '2025-12-24T10:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-063
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251225-063', 'delivered', 305000, 305000, 'Sumiyati Hasan', 0, 0, '2025-12-25T10:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-064
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251227-064', 'delivered', 520000, 520000, 'Ani Kartini', 0, 0, '2025-12-27T10:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-065
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251230-065', 'delivered', 580000, 580000, 'Novi Andriani', 0, 0, '2025-12-30T10:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-066
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251230-066', 'delivered', 765000, 765000, 'Fitri Handayani', 0, 0, '2025-12-30T10:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-067
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20251231-067', 'delivered', 830000, 830000, 'Kevin Saputra', 0, 0, '2025-12-31T10:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-068
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260101-068', 'delivered', 110000, 110000, 'Mega Puspitasari', 0, 0, '2026-01-01T10:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-069
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260102-069', 'delivered', 380000, 380000, 'Neni Triana', 0, 0, '2026-01-02T10:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-070
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260103-070', 'cancelled', 470000, 470000, 'Mega Puspitasari', 0, 0, '2026-01-03T10:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260104-071', 'delivered', 65000, 65000, 'Cicih Sukaesih', 0, 0, '2026-01-04T10:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260104-072', 'delivered', 340000, 340000, 'Joko Susilo', 0, 0, '2026-01-04T10:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260104-073', 'delivered', 420000, 420000, 'Bambang Irawan', 0, 0, '2026-01-04T10:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260105-074', 'delivered', 80000, 80000, 'Yanti Susilawati', 0, 0, '2026-01-05T10:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260112-075', 'delivered', 550000, 550000, 'Tiara Wulandari', 0, 0, '2026-01-12T10:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260113-076', 'delivered', 170000, 170000, 'Galih Setiawan', 0, 0, '2026-01-13T10:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260113-077', 'delivered', 215000, 215000, 'Rangga Dwi Putra', 0, 0, '2026-01-13T10:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260113-078', 'delivered', 240000, 240000, 'Darmi Lestari', 0, 0, '2026-01-13T10:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260116-079', 'delivered', 275000, 275000, 'Keisha Ramadhani', 0, 0, '2026-01-16T10:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260118-080', 'cancelled', 880000, 880000, 'Mira Susanti', 0, 0, '2026-01-18T10:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260125-081', 'delivered', 70000, 70000, 'Mega Puspitasari', 0, 0, '2026-01-25T10:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260126-082', 'delivered', 305000, 305000, 'Kokom Komariah', 0, 0, '2026-01-26T10:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-083
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260126-083', 'delivered', 45000, 45000, 'Wulan Sari', 0, 0, '2026-01-26T10:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-084
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260127-084', 'delivered', 310000, 310000, 'Yayah Rokayah', 0, 0, '2026-01-27T10:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  VALUES (gen_random_uuid(), 'INV-20260130-085', 'delivered', 415000, 415000, 'Hj. Mariam', 0, 0, '2026-01-30T10:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-086
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260212-086', 'delivered', 165000, 165000, 'Kokom Komariah', 0, 0, '2026-02-12T10:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-087
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260216-087', 'delivered', 265000, 265000, 'Rizky Firmansyah', 0, 0, '2026-02-16T10:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-088
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260216-088', 'cancelled', 440000, 440000, 'Fitri Handayani', 0, 0, '2026-02-16T10:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-089
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260217-089', 'delivered', 325000, 325000, 'Budi Santoso', 0, 0, '2026-02-17T10:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-090
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260218-090', 'delivered', 275000, 275000, 'Lilis Suryani', 0, 0, '2026-02-18T11:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-091
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260219-091', 'delivered', 185000, 185000, 'Hj. Salmah', 0, 0, '2026-02-19T11:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-092
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260219-092', 'delivered', 150000, 150000, 'Nabila Syifa', 0, 0, '2026-02-19T11:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-093
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260220-093', 'delivered', 135000, 135000, 'Tiara Wulandari', 0, 0, '2026-02-20T11:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-094
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260220-094', 'cancelled', 80000, 80000, 'Lia Amelia', 0, 0, '2026-02-20T11:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-095
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260220-095', 'delivered', 235000, 235000, 'Euis Nurjanah', 0, 0, '2026-02-20T11:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-096
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260221-096', 'delivered', 165000, 165000, 'Eko Purnomo', 0, 0, '2026-02-21T11:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-097
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260221-097', 'delivered', 360000, 360000, 'Hj. Mariam', 0, 0, '2026-02-21T11:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-098
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260222-098', 'delivered', 135000, 135000, 'Mira Susanti', 0, 0, '2026-02-22T11:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-099
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260222-099', 'delivered', 65000, 65000, 'Kartini Budiman', 0, 0, '2026-02-22T11:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-100
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260224-100', 'delivered', 400000, 400000, 'Bayu Anggara', 0, 0, '2026-02-24T11:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-101
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260224-101', 'delivered', 320000, 320000, 'Rini Agustina', 0, 0, '2026-02-24T11:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-102
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260226-102', 'delivered', 540000, 540000, 'Hj. Salmah', 0, 0, '2026-02-26T11:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-103
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260227-103', 'delivered', 245000, 245000, 'Dewi Ratnasari', 0, 0, '2026-02-27T11:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-104
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260227-104', 'delivered', 95000, 95000, 'Yayah Rokayah', 0, 0, '2026-02-27T11:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-105
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260228-105', 'delivered', 275000, 275000, 'Yulia Rahayu', 0, 0, '2026-02-28T11:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-106
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260228-106', 'delivered', 325000, 325000, 'Yanti Susilawati', 0, 0, '2026-02-28T11:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-107
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260228-107', 'delivered', 190000, 190000, 'Fitri Handayani', 0, 0, '2026-02-28T11:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-108
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260302-108', 'delivered', 490000, 490000, 'Dewi Ratnasari', 0, 0, '2026-03-02T11:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 4, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-109
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260302-109', 'delivered', 610000, 610000, 'Dewi Ratnasari', 0, 0, '2026-03-02T11:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-110
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-110', 'delivered', 1085000, 1085000, 'Rangga Dwi Putra', 0, 0, '2026-03-03T11:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-111
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-111', 'delivered', 945000, 945000, 'Rini Agustina', 0, 0, '2026-03-03T11:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 3, 95000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-112
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-112', 'delivered', 960000, 960000, 'Nuraini Hasanah', 0, 0, '2026-03-03T11:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 4, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-113
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260303-113', 'cancelled', 360000, 360000, 'Siti Rahmawati', 0, 0, '2026-03-03T11:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-114
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-114', 'delivered', 190000, 190000, 'Hj. Salmah', 0, 0, '2026-03-04T11:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-115
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260304-115', 'delivered', 745000, 745000, 'Dewi Ratnasari', 0, 0, '2026-03-04T11:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 3, 75000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-116
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260306-116', 'delivered', 690000, 690000, 'Hendra Wijaya', 0, 0, '2026-03-06T11:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-117
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260306-117', 'delivered', 895000, 895000, 'Lilis Suryani', 0, 0, '2026-03-06T11:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 3, 120000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-118
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260306-118', 'delivered', 160000, 160000, 'Keisha Ramadhani', 0, 0, '2026-03-06T11:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-119
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260307-119', 'delivered', 300000, 300000, 'Fitri Handayani', 0, 0, '2026-03-07T11:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-120
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260307-120', 'delivered', 95000, 95000, 'Tuti Handayani', 0, 0, '2026-03-07T12:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-121
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260307-121', 'delivered', 70000, 70000, 'Sumiyati Hasan', 0, 0, '2026-03-07T12:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-122
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260307-122', 'delivered', 540000, 540000, 'Dimas Pratama', 0, 0, '2026-03-07T12:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-123
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260307-123', 'delivered', 750000, 750000, 'Mira Susanti', 0, 0, '2026-03-07T12:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-124
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-124', 'delivered', 240000, 240000, 'Susi Marlina', 0, 0, '2026-03-08T12:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-125
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260308-125', 'delivered', 70000, 70000, 'Tiara Wulandari', 0, 0, '2026-03-08T12:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-126
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260310-126', 'delivered', 1015000, 1015000, 'Dedi Supriadi', 0, 0, '2026-03-10T12:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-127
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260310-127', 'delivered', 1050000, 1050000, 'Hj. Mariam', 0, 0, '2026-03-10T12:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-128
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260311-128', 'refunded', 1070000, 1070000, 'Kevin Saputra', 0, 0, '2026-03-11T12:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-129
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-129', 'delivered', 285000, 285000, 'Rahmawati Putri', 0, 0, '2026-03-12T12:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-130
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-130', 'delivered', 325000, 325000, 'Hj. Salmah', 0, 0, '2026-03-12T12:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-131
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-131', 'delivered', 565000, 565000, 'Yayah Rokayah', 0, 0, '2026-03-12T12:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-132
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-132', 'delivered', 390000, 390000, 'Lilis Suryani', 0, 0, '2026-03-12T12:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-133
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-133', 'delivered', 180000, 180000, 'Dewi Ratnasari', 0, 0, '2026-03-12T12:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-134
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260312-134', 'delivered', 1060000, 1060000, 'Joko Susilo', 0, 0, '2026-03-12T12:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-135
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-135', 'delivered', 850000, 850000, 'Ahmad Hidayat', 0, 0, '2026-03-13T12:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-136
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-136', 'delivered', 485000, 485000, 'Nining Suryati', 0, 0, '2026-03-13T12:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-137
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260313-137', 'delivered', 80000, 80000, 'Hj. Mariam', 0, 0, '2026-03-13T12:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-138
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260314-138', 'delivered', 255000, 255000, 'Mira Susanti', 0, 0, '2026-03-14T12:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-139
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260314-139', 'delivered', 325000, 325000, 'Tiara Wulandari', 0, 0, '2026-03-14T12:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-140
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260315-140', 'delivered', 270000, 270000, 'Wati Mulyani', 0, 0, '2026-03-15T12:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-141
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260315-141', 'delivered', 660000, 660000, 'Rini Agustina', 0, 0, '2026-03-15T12:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000),
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Putri Salju', '300gr', 1, 60000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-142
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-142', 'delivered', 675000, 675000, 'Ani Kartini', 0, 0, '2026-03-16T12:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-143
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260316-143', 'delivered', 95000, 95000, 'Tini Hartati', 0, 0, '2026-03-16T12:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-144
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-144', 'delivered', 245000, 245000, 'Ida Farida', 0, 0, '2026-03-18T12:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-145
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-145', 'delivered', 420000, 420000, 'Neneng Rohimah', 0, 0, '2026-03-18T12:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-146
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260318-146', 'delivered', 100000, 100000, 'Putri Wulandari', 0, 0, '2026-03-18T12:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-147
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-147', 'delivered', 485000, 485000, 'Neni Triana', 0, 0, '2026-03-26T12:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '300gr', 4, 55000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-148
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-148', 'delivered', 90000, 90000, 'Bayu Anggara', 0, 0, '2026-03-26T12:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-149
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-149', 'delivered', 135000, 135000, 'Herlina Wijaya', 0, 0, '2026-03-26T12:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-150
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260326-150', 'delivered', 280000, 280000, 'Lilis Suryani', 0, 0, '2026-03-26T13:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-151
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-151', 'delivered', 405000, 405000, 'Tuti Handayani', 0, 0, '2026-03-27T13:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Lidah Kucing', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-152
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-152', 'delivered', 240000, 240000, 'Rahmawati Putri', 0, 0, '2026-03-27T13:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-153
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-153', 'delivered', 420000, 420000, 'Yayah Rokayah', 0, 0, '2026-03-27T13:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 4, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-154
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-154', 'delivered', 760000, 760000, 'Nabila Syifa', 0, 0, '2026-03-27T13:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Semprit Panjang', '500gr', 4, 70000),
  ('Nastar Daun', '500gr', 2, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-155
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-155', 'delivered', 85000, 85000, 'Dewi Ratnasari', 0, 0, '2026-03-27T13:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-156
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260327-156', 'delivered', 420000, 420000, 'Hj. Salmah', 0, 0, '2026-03-27T13:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-157
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260328-157', 'delivered', 850000, 850000, 'Asih Purwanti', 0, 0, '2026-03-28T13:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000),
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Kue Kacang', '500gr', 4, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-158
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260329-158', 'delivered', 305000, 305000, 'Lilis Suryani', 0, 0, '2026-03-29T13:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000),
  ('Lidah Kucing', '500gr', 2, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-159
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260330-159', 'delivered', 300000, 300000, 'Sumiati Rahman', 0, 0, '2026-03-30T13:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 2, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-160
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260401-160', 'delivered', 210000, 210000, 'Hj. Salmah', 0, 0, '2026-04-01T13:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-161
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-161', 'refunded', 280000, 280000, 'Hj. Rukmini', 0, 0, '2026-04-02T13:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-162
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260402-162', 'delivered', 160000, 160000, 'Ani Kartini', 0, 0, '2026-04-02T13:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-163
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-163', 'delivered', 585000, 585000, 'Arif Rahman', 0, 0, '2026-04-03T13:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Nastar Classic', '500gr', 1, 110000),
  ('Nastar Daun', '300gr', 3, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-164
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260403-164', 'delivered', 410000, 410000, 'Lilis Suryani', 0, 0, '2026-04-03T13:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000),
  ('Lidah Kucing', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-165
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260404-165', 'delivered', 610000, 610000, 'Rina Marlina', 0, 0, '2026-04-04T13:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '300gr', 1, 55000),
  ('Nastar Classic', '500gr', 1, 110000),
  ('Kue Kacang', '300gr', 4, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-166
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260404-166', 'delivered', 460000, 460000, 'Nabila Syifa', 0, 0, '2026-04-04T13:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 4, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-167
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-167', 'delivered', 180000, 180000, 'Ani Kartini', 0, 0, '2026-04-05T13:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-168
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-168', 'cancelled', 815000, 815000, 'Susi Marlina', 0, 0, '2026-04-05T13:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 4, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-169
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260405-169', 'delivered', 275000, 275000, 'Arif Rahman', 0, 0, '2026-04-05T13:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-170
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-170', 'delivered', 655000, 655000, 'Hj. Salmah', 0, 0, '2026-04-06T13:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 2, 100000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-171
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260406-171', 'delivered', 835000, 835000, 'Wati Mulyani', 0, 0, '2026-04-06T13:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 2, 110000),
  ('Lidah Kucing', '300gr', 2, 55000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-172
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-172', 'delivered', 985000, 985000, 'Ani Kartini', 0, 0, '2026-04-07T13:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 2, 100000),
  ('Nastar Classic', '500gr', 4, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-173
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-173', 'delivered', 560000, 560000, 'Hj. Aminah', 0, 0, '2026-04-07T13:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-174
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-174', 'delivered', 970000, 970000, 'Titik Suhartini', 0, 0, '2026-04-07T13:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 4, 100000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-175
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-175', 'delivered', 330000, 330000, 'Ayu Lestari', 0, 0, '2026-04-07T13:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-176
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260407-176', 'delivered', 1080000, 1080000, 'Wulan Sari', 0, 0, '2026-04-07T13:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 4, 100000),
  ('Nastar Classic', '500gr', 2, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-177
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260408-177', 'delivered', 210000, 210000, 'Wiwin Winarti', 0, 0, '2026-04-08T13:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-178
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260408-178', 'delivered', 220000, 220000, 'Farel Ananda', 0, 0, '2026-04-08T13:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-179
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-179', 'delivered', 180000, 180000, 'Tuti Handayani', 0, 0, '2026-04-09T13:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-180
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-180', 'delivered', 350000, 350000, 'Tuti Handayani', 0, 0, '2026-04-09T14:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-181
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-181', 'delivered', 285000, 285000, 'Fajar Nugroho', 0, 0, '2026-04-09T14:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-182
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260409-182', 'delivered', 140000, 140000, 'Nining Suryati', 0, 0, '2026-04-09T14:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-183
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260410-183', 'delivered', 130000, 130000, 'Galih Setiawan', 0, 0, '2026-04-10T14:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-184
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260415-184', 'delivered', 1040000, 1040000, 'Ahmad Hidayat', 0, 0, '2026-04-15T14:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Daun', '300gr', 4, 75000),
  ('Nastar Keranjang', '500gr', 3, 100000),
  ('Nastar Classic', '500gr', 4, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-185
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260416-185', 'delivered', 640000, 640000, 'Wulan Sari', 0, 0, '2026-04-16T14:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 3, 100000),
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-186
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260419-186', 'delivered', 960000, 960000, 'Novi Andriani', 0, 0, '2026-04-19T14:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 4, 70000),
  ('Kue Kacang', '500gr', 2, 80000),
  ('Putri Salju', '500gr', 2, 95000),
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-187
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260419-187', 'delivered', 505000, 505000, 'Fatimah Azzahra', 0, 0, '2026-04-19T14:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 3, 45000),
  ('Kue Kacang', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-188
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260422-188', 'delivered', 560000, 560000, 'Putri Wulandari', 0, 0, '2026-04-22T14:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-189
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260423-189', 'delivered', 265000, 265000, 'Sumiati Rahman', 0, 0, '2026-04-23T14:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-190
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260425-190', 'delivered', 260000, 260000, 'Indah Permatasari', 0, 0, '2026-04-25T14:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-191
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260427-191', 'delivered', 420000, 420000, 'Keisha Ramadhani', 0, 0, '2026-04-27T14:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 3, 45000),
  ('Kue Kacang', '500gr', 3, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-192
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260428-192', 'delivered', 790000, 790000, 'Endang Supriyati', 0, 0, '2026-04-28T14:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000),
  ('Kue Kacang', '500gr', 3, 80000),
  ('Nastar Classic', '500gr', 2, 110000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-193
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260428-193', 'delivered', 100000, 100000, 'Kokom Komariah', 0, 0, '2026-04-28T14:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-194
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260428-194', 'delivered', 740000, 740000, 'Ida Farida', 0, 0, '2026-04-28T14:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 4, 70000),
  ('Kue Kacang', '500gr', 1, 80000),
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-195
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260503-195', 'delivered', 295000, 295000, 'Dewi Ratnasari', 0, 0, '2026-05-03T14:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '500gr', 2, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-196
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260509-196', 'cancelled', 410000, 410000, 'Dian Anggraini', 0, 0, '2026-05-09T14:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 1, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-197
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260511-197', 'delivered', 175000, 175000, 'Ida Farida', 0, 0, '2026-05-11T14:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-198
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260512-198', 'delivered', 215000, 215000, 'Yulia Rahayu', 0, 0, '2026-05-12T14:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 1, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-199
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260517-199', 'cancelled', 200000, 200000, 'Nining Suryati', 0, 0, '2026-05-17T14:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-200
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260518-200', 'delivered', 485000, 485000, 'Nuraini Hasanah', 0, 0, '2026-05-18T14:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-201
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260518-201', 'delivered', 320000, 320000, 'Ahmad Hidayat', 0, 0, '2026-05-18T14:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-202
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260520-202', 'delivered', 215000, 215000, 'Ayu Lestari', 0, 0, '2026-05-20T14:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-203
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260520-203', 'delivered', 740000, 740000, 'Tiara Wulandari', 0, 0, '2026-05-20T14:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 4, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-204
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260521-204', 'delivered', 110000, 110000, 'Keisha Ramadhani', 0, 0, '2026-05-21T14:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-205
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260521-205', 'delivered', 560000, 560000, 'Rahmawati Putri', 0, 0, '2026-05-21T14:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 1, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-206
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260523-206', 'delivered', 435000, 435000, 'Rina Marlina', 0, 0, '2026-05-23T14:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-207
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260523-207', 'cancelled', 680000, 680000, 'Rina Marlina', 0, 0, '2026-05-23T14:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 4, 60000),
  ('Kue Kacang', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-208
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260524-208', 'delivered', 150000, 150000, 'Dedi Supriadi', 0, 0, '2026-05-24T14:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-209
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260524-209', 'delivered', 70000, 70000, 'Dedi Supriadi', 0, 0, '2026-05-24T14:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-210
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-210', 'delivered', 445000, 445000, 'Rangga Dwi Putra', 0, 0, '2026-05-25T15:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-211
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260525-211', 'delivered', 285000, 285000, 'Dian Anggraini', 0, 0, '2026-05-25T15:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-212
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260526-212', 'delivered', 80000, 80000, 'Euis Nurjanah', 0, 0, '2026-05-26T15:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-213
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260526-213', 'delivered', 295000, 295000, 'Dewi Ratnasari', 0, 0, '2026-05-26T15:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-214
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260527-214', 'delivered', 315000, 315000, 'Galih Setiawan', 0, 0, '2026-05-27T15:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-215
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260528-215', 'delivered', 445000, 445000, 'Mira Susanti', 0, 0, '2026-05-28T15:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-216
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260531-216', 'delivered', 315000, 315000, 'Nuraini Hasanah', 0, 0, '2026-05-31T15:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-217
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260602-217', 'refunded', 70000, 70000, 'Sumiyati Hasan', 0, 0, '2026-06-02T15:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-218
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260603-218', 'delivered', 145000, 145000, 'Iwan Kurniawan', 0, 0, '2026-06-03T15:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-219
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260603-219', 'delivered', 315000, 315000, 'Dian Anggraini', 0, 0, '2026-06-03T15:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '500gr', 2, 100000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-220
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260605-220', 'delivered', 160000, 160000, 'Yulia Rahayu', 0, 0, '2026-06-05T15:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-221
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260607-221', 'delivered', 200000, 200000, 'Salma Khaira', 0, 0, '2026-06-07T15:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-222
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260611-222', 'delivered', 60000, 60000, 'Nining Suryati', 0, 0, '2026-06-11T15:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-223
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260612-223', 'delivered', 275000, 275000, 'Hj. Aminah', 0, 0, '2026-06-12T15:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-224
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260617-224', 'delivered', 140000, 140000, 'Ningsih Pratiwi', 0, 0, '2026-06-17T15:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-225
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260619-225', 'delivered', 165000, 165000, 'Lia Amelia', 0, 0, '2026-06-19T15:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kue Kacang', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-226
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260624-226', 'delivered', 350000, 350000, 'Nurul Hidayah', 0, 0, '2026-06-24T15:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-227
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260625-227', 'delivered', 170000, 170000, 'Hj. Rukmini', 0, 0, '2026-06-25T15:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-228
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260626-228', 'delivered', 315000, 315000, 'Galih Setiawan', 0, 0, '2026-06-26T15:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 2, 95000),
  ('Semprit Panjang', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-229
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260627-229', 'delivered', 505000, 505000, 'Siti Rahmawati', 0, 0, '2026-06-27T15:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 2, 95000),
  ('Nastar Classic', '300gr', 1, 70000),
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-230
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260628-230', 'delivered', 475000, 475000, 'Dian Anggraini', 0, 0, '2026-06-28T15:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000),
  ('Cookies Cokelat', '300gr', 1, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-231
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260629-231', 'delivered', 185000, 185000, 'Wati Mulyani', 0, 0, '2026-06-29T15:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-232
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260629-232', 'delivered', 450000, 450000, 'Budi Santoso', 0, 0, '2026-06-29T15:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '300gr', 2, 75000),
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-233
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260630-233', 'delivered', 150000, 150000, 'Hj. Rukmini', 0, 0, '2026-06-30T15:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-234
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260630-234', 'delivered', 375000, 375000, 'Putri Wulandari', 0, 0, '2026-06-30T15:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '300gr', 1, 75000),
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-235
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260702-235', 'delivered', 185000, 185000, 'Siti Rahmawati', 0, 0, '2026-07-02T15:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-236
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260703-236', 'delivered', 455000, 455000, 'Rahmawati Putri', 0, 0, '2026-07-03T15:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 3, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-237
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260703-237', 'delivered', 95000, 95000, 'Kartini Budiman', 0, 0, '2026-07-03T15:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-238
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260704-238', 'delivered', 95000, 95000, 'Rina Marlina', 0, 0, '2026-07-04T15:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-239
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260705-239', 'delivered', 120000, 120000, 'Wiwin Winarti', 0, 0, '2026-07-05T15:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-240
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260706-240', 'delivered', 140000, 140000, 'Wati Mulyani', 0, 0, '2026-07-06T16:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '300gr', 2, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-241
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260707-241', 'delivered', 125000, 125000, 'Nining Suryati', 0, 0, '2026-07-07T16:07:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-242
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260707-242', 'delivered', 45000, 45000, 'Nurul Hidayah', 0, 0, '2026-07-07T16:14:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-243
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260710-243', 'delivered', 155000, 155000, 'Tini Hartati', 0, 0, '2026-07-10T16:21:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-244
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260714-244', 'delivered', 135000, 135000, 'Neni Triana', 0, 0, '2026-07-14T16:28:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 1, 65000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-245
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260715-245', 'delivered', 510000, 510000, 'Neneng Rohimah', 0, 0, '2026-07-15T16:35:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Nastar Keranjang', '500gr', 2, 100000),
  ('Putri Salju', '300gr', 3, 60000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-246
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260716-246', 'delivered', 305000, 305000, 'Sumiyati Hasan', 0, 0, '2026-07-16T16:42:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 2, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-247
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260716-247', 'delivered', 225000, 225000, 'Herlina Wijaya', 0, 0, '2026-07-16T16:49:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '300gr', 1, 45000),
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-248
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260719-248', 'delivered', 315000, 315000, 'Evi Damayanti', 0, 0, '2026-07-19T16:56:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 2, 70000),
  ('Cookies Cokelat', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-249
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260726-249', 'delivered', 75000, 75000, 'Raka Aditya', 0, 0, '2026-07-26T16:03:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-250
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260728-250', 'cancelled', 175000, 175000, 'Ratna Dewi', 0, 0, '2026-07-28T16:10:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-251
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260729-251', 'delivered', 370000, 370000, 'Iwan Kurniawan', 0, 0, '2026-07-29T16:17:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Bunga', '500gr', 2, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-252
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260729-252', 'delivered', 100000, 100000, 'Neneng Rohimah', 0, 0, '2026-07-29T16:24:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-253
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260731-253', 'delivered', 190000, 190000, 'Kokom Komariah', 0, 0, '2026-07-31T16:31:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000),
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-254
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260731-254', 'delivered', 415000, 415000, 'Indah Permatasari', 0, 0, '2026-07-31T16:38:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '300gr', 2, 75000),
  ('Nastar Classic', '500gr', 1, 110000),
  ('Semprit Bunga', '300gr', 1, 45000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-255
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260801-255', 'delivered', 465000, 465000, 'Yanti Susilawati', 0, 0, '2026-08-01T16:45:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 3, 95000),
  ('Semprit Bunga', '500gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-256
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260802-256', 'delivered', 690000, 690000, 'Neneng Rohimah', 0, 0, '2026-08-02T16:52:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 2, 120000),
  ('Lidah Kucing', '300gr', 3, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-257
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260804-257', 'delivered', 260000, 260000, 'Nurul Hidayah', 0, 0, '2026-08-04T16:59:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 1, 110000),
  ('Kue Kacang', '300gr', 2, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-258
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260805-258', 'delivered', 425000, 425000, 'Fatimah Azzahra', 0, 0, '2026-08-05T16:06:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 2, 110000),
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-259
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260805-259', 'delivered', 60000, 60000, 'Ningsih Pratiwi', 0, 0, '2026-08-05T16:13:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-260
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260806-260', 'delivered', 160000, 160000, 'Darmi Lestari', 0, 0, '2026-08-06T16:20:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-261
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260810-261', 'delivered', 95000, 95000, 'Iwan Kurniawan', 0, 0, '2026-08-10T16:27:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-262
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260810-262', 'delivered', 320000, 320000, 'Wahyu Setiawan', 0, 0, '2026-08-10T16:34:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 2, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-263
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260812-263', 'delivered', 405000, 405000, 'Nabila Syifa', 0, 0, '2026-08-12T16:41:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Cookies Cokelat & Vanila', '300gr', 3, 55000),
  ('Kastengel Keju', '500gr', 2, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-264
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260814-264', 'delivered', 210000, 210000, 'Indah Permatasari', 0, 0, '2026-08-14T16:48:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '300gr', 3, 45000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-265
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260817-265', 'delivered', 235000, 235000, 'Euis Nurjanah', 0, 0, '2026-08-17T16:55:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat', '300gr', 3, 50000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-266
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260819-266', 'delivered', 120000, 120000, 'Ayu Lestari', 0, 0, '2026-08-19T16:02:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-267
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260822-267', 'delivered', 295000, 295000, 'Siti Rahmawati', 0, 0, '2026-08-22T16:09:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '300gr', 1, 55000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Nastar Daun', '300gr', 1, 75000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-268
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260825-268', 'delivered', 170000, 170000, 'Ahmad Hidayat', 0, 0, '2026-08-25T16:16:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-269
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260825-269', 'delivered', 105000, 105000, 'Fajar Nugroho', 0, 0, '2026-08-25T16:23:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-270
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260827-270', 'delivered', 280000, 280000, 'Darmi Lestari', 0, 0, '2026-08-27T17:30:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000),
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-271
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260827-271', 'delivered', 260000, 260000, 'Ahmad Hidayat', 0, 0, '2026-08-27T17:37:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-272
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260828-272', 'delivered', 210000, 210000, 'Lastri Widodo', 0, 0, '2026-08-28T17:44:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Kue Kacang', '500gr', 1, 80000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-273
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260828-273', 'delivered', 325000, 325000, 'Endang Supriyati', 0, 0, '2026-08-28T17:51:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 3, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-274
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260828-274', 'delivered', 120000, 120000, 'Siti Rahmawati', 0, 0, '2026-08-28T17:58:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-275
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260829-275', 'delivered', 45000, 45000, 'Rizky Firmansyah', 0, 0, '2026-08-29T17:05:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-276
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260829-276', 'delivered', 285000, 285000, 'Sri Wahyuni', 0, 0, '2026-08-29T17:12:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Putri Salju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-277
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260901-277', 'delivered', 415000, 415000, 'Titik Suhartini', 0, 0, '2026-09-01T17:19:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-278
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260902-278', 'delivered', 70000, 70000, 'Cucu Nurhasanah', 0, 0, '2026-09-02T17:26:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-279
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260902-279', 'delivered', 50000, 50000, 'Asih Purwanti', 0, 0, '2026-09-02T17:33:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-280
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260903-280', 'delivered', 225000, 225000, 'Cicih Sukaesih', 0, 0, '2026-09-03T17:40:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Cookies Cokelat & Vanila', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-281
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260903-281', 'delivered', 250000, 250000, 'Imas Rosmiati', 0, 0, '2026-09-03T17:47:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '300gr', 1, 75000),
  ('Putri Salju', '300gr', 1, 60000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-282
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260903-282', 'delivered', 120000, 120000, 'Dedi Supriadi', 0, 0, '2026-09-03T17:54:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '300gr', 1, 70000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-283
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260904-283', 'delivered', 245000, 245000, 'Siti Rahmawati', 0, 0, '2026-09-04T17:01:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-284
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260905-284', 'delivered', 265000, 265000, 'Cucu Nurhasanah', 0, 0, '2026-09-05T17:08:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-285
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260908-285', 'delivered', 130000, 130000, 'Cicih Sukaesih', 0, 0, '2026-09-08T17:15:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-286
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260913-286', 'delivered', 210000, 210000, 'Rudi Hartono', 0, 0, '2026-09-13T17:22:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Classic', '500gr', 1, 110000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-287
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260914-287', 'delivered', 165000, 165000, 'Mira Susanti', 0, 0, '2026-09-14T17:29:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Kastengel Keju', '500gr', 1, 120000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-288
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260918-288', 'delivered', 310000, 310000, 'Rizky Firmansyah', 0, 0, '2026-09-18T17:36:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-289
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260920-289', 'delivered', 85000, 85000, 'Tini Hartati', 0, 0, '2026-09-20T17:43:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-290
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260921-290', 'delivered', 375000, 375000, 'Evi Damayanti', 0, 0, '2026-09-21T17:50:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Nastar Keranjang', '300gr', 1, 65000),
  ('Nastar Classic', '300gr', 2, 70000),
  ('Lidah Kucing', '300gr', 2, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-291
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260924-291', 'delivered', 435000, 435000, 'Yanti Susilawati', 0, 0, '2026-09-24T17:57:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
  new_order.id,
  pv.id,
  v.qty,
  v.price,
  v.product_name,
  COALESCE(pv.img, ''),
  v.ukuran
FROM new_order,
(VALUES
  ('Semprit Panjang', '300gr', 3, 45000),
  ('Putri Salju', '500gr', 1, 95000),
  ('Cookies Cokelat & Vanila', '300gr', 2, 55000),
  ('Sagu Keju', '500gr', 1, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-292
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260924-292', 'delivered', 190000, 190000, 'Nurul Hidayah', 0, 0, '2026-09-24T17:04:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '300gr', 1, 60000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-293
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260926-293', 'delivered', 190000, 190000, 'Imas Rosmiati', 0, 0, '2026-09-26T17:11:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-294
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260926-294', 'delivered', 195000, 195000, 'Erna Wati', 0, 0, '2026-09-26T17:18:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Semprit Panjang', '500gr', 1, 70000),
  ('Cookies Cokelat & Vanila', '300gr', 1, 55000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-295
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260928-295', 'delivered', 180000, 180000, 'Lia Amelia', 0, 0, '2026-09-28T17:25:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 1, 85000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-296
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260928-296', 'delivered', 110000, 110000, 'Bayu Anggara', 0, 0, '2026-09-28T17:32:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-297
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260929-297', 'delivered', 370000, 370000, 'Asih Purwanti', 0, 0, '2026-09-29T17:39:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-298
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260929-298', 'delivered', 55000, 55000, 'Erna Wati', 0, 0, '2026-09-29T17:46:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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

-- TRX-299
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260930-299', 'delivered', 320000, 320000, 'Iwan Kurniawan', 0, 0, '2026-09-30T17:53:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Lidah Kucing', '500gr', 1, 85000),
  ('Nastar Daun', '500gr', 1, 115000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- TRX-300
WITH new_order AS (
  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)
  VALUES (gen_random_uuid(), 'INV-20260930-300', 'delivered', 275000, 275000, 'Iwan Kurniawan', 0, 0, '2026-09-30T18:00:00+08'::timestamptz)
  RETURNING id
)
INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)
SELECT
  gen_random_uuid(),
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
  ('Sagu Keju', '500gr', 2, 95000)
) AS v(product_name, ukuran, qty, price)
JOIN produk p ON p.nama_produk = v.product_name
JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;

-- ============================================================
-- VERIFIKASI
-- ============================================================
-- SELECT COUNT(*) AS total_orders FROM orders;
-- SELECT status, COUNT(*) FROM orders GROUP BY status ORDER BY status;
-- SELECT COUNT(*) AS total_items FROM order_items;
