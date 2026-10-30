/**
 * Generate SQL INSERT statements - versi DO block (tanpa function)
 * Compatible dengan Supabase SQL Editor
 */
import { readFileSync, writeFileSync } from 'fs';
import { join, dirname } from 'path';

const DIR = decodeURIComponent(dirname(new URL(import.meta.url).pathname).replace(/^\/([A-Z]:)/, '$1'));

const csv = readFileSync(join(DIR, 'data_penjualan_dapoerdjawa.csv'), 'utf-8');
const lines = csv.split(/\r\n|\n/).slice(1).filter(l => l.trim());

// Group by transaction ID
const trxMap = new Map();
lines.forEach(l => {
  const c = l.split(',');
  const id = c[0];
  const tanggal = c[1];
  const nama = c[2];
  const status = c[9]?.trim();
  const produk = c[4];
  const ukuran = c[5];
  const qty = parseInt(c[6]);
  
  if (!trxMap.has(id)) {
    trxMap.set(id, { date: tanggal, customer: nama, status, items: [] });
  }
  trxMap.get(id).items.push({ product_name: produk, ukuran, qty });
});

const STATUS_MAP = {
  'Selesai': 'delivered',
  'Dibatalkan': 'cancelled',
  'Dikembalikan': 'refunded'
};

// Price lookup
const PRICES = {
  'Nastar Classic|300gr': 70000, 'Nastar Classic|500gr': 110000,
  'Putri Salju|300gr': 60000, 'Putri Salju|500gr': 95000,
  'Kastengel Keju|300gr': 75000, 'Kastengel Keju|500gr': 120000,
  'Sagu Keju|300gr': 60000, 'Sagu Keju|500gr': 95000,
  'Cookies Cokelat|300gr': 50000, 'Cookies Cokelat|500gr': 80000,
  'Cookies Cokelat & Vanila|300gr': 55000, 'Cookies Cokelat & Vanila|500gr': 85000,
  'Nastar Daun|300gr': 75000, 'Nastar Daun|500gr': 115000,
  'Nastar Keranjang|300gr': 65000, 'Nastar Keranjang|500gr': 100000,
  'Lidah Kucing|300gr': 55000, 'Lidah Kucing|500gr': 85000,
  'Kue Kacang|300gr': 50000, 'Kue Kacang|500gr': 80000,
  'Semprit Bunga|300gr': 45000, 'Semprit Bunga|500gr': 70000,
  'Semprit Panjang|300gr': 45000, 'Semprit Panjang|500gr': 70000,
};

let sql = '';

sql += `-- ============================================================\n`;
sql += `-- INSERT 347 TRANSAKSI DATA PENJUALAN DapoerDjawa\n`;
sql += `-- ke tabel orders + order_items\n`;
sql += `-- Run di Supabase SQL Editor\n`;
sql += `-- \n`;
sql += `-- PENTING: Jalankan SETELAH 02-insert-12-produk-24-varian.sql\n`;
sql += `-- ============================================================\n\n`;

let count = 0;
for (const [id, trx] of trxMap) {
  count++;
  const dbStatus = STATUS_MAP[trx.status] || 'delivered';
  const customerEsc = trx.customer.replace(/'/g, "''");
  
  // Calculate subtotal
  let subtotal = 0;
  trx.items.forEach(item => {
    const price = PRICES[`${item.product_name}|${item.ukuran}`];
    subtotal += price * item.qty;
  });
  
  // Timestamp with varied hours
  const hh = String(8 + Math.floor(count / 30)).padStart(2, '0');
  const mm = String((count * 7) % 60).padStart(2, '0');
  const ts = `${trx.date}T${hh}:${mm}:00+08`;
  
  // Generate order_id variable name
  const varName = `v_oid_${count}`;
  
  // Generate invoice number: INV-YYYYMMDD-XXX
  const invDate = trx.date.replace(/-/g, '');
  const invNo = `INV-${invDate}-${String(count).padStart(3, '0')}`;
  
  sql += `-- ${id}\n`;
  sql += `WITH new_order AS (\n`;
  sql += `  INSERT INTO orders (id, invoice_number, status, subtotal, grand_total, customer_name, shipping_cost, discount, created_at)\n`;
  sql += `  VALUES (gen_random_uuid(), '${invNo}', '${dbStatus}', ${subtotal}, ${subtotal}, '${customerEsc}', 0, 0, '${ts}'::timestamptz)\n`;
  sql += `  RETURNING id\n`;
  sql += `)\n`;
  sql += `INSERT INTO order_items (id, order_id, variant_id, qty, price, product_name, product_image, ukuran)\n`;
  sql += `SELECT\n`;
  sql += `  gen_random_uuid(),\n`;
  sql += `  new_order.id,\n`;
  sql += `  pv.id,\n`;
  sql += `  v.qty,\n`;
  sql += `  v.price,\n`;
  sql += `  v.product_name,\n`;
  sql += `  COALESCE(pv.img, ''),\n`;
  sql += `  v.ukuran\n`;
  sql += `FROM new_order,\n`;
  sql += `(VALUES\n`;
  
  trx.items.forEach((item, idx) => {
    const price = PRICES[`${item.product_name}|${item.ukuran}`];
    const nameEsc = item.product_name.replace(/'/g, "''");
    const comma = idx < trx.items.length - 1 ? ',' : '';
    sql += `  ('${nameEsc}', '${item.ukuran}', ${item.qty}, ${price})${comma}\n`;
  });
  
  sql += `) AS v(product_name, ukuran, qty, price)\n`;
  sql += `JOIN produk p ON p.nama_produk = v.product_name\n`;
  sql += `JOIN produk_varian pv ON pv.produk_id = p.id AND pv.ukuran = v.ukuran;\n\n`;
}

sql += `-- ============================================================\n`;
sql += `-- VERIFIKASI\n`;
sql += `-- ============================================================\n`;
sql += `-- SELECT COUNT(*) AS total_orders FROM orders;\n`;
sql += `-- SELECT status, COUNT(*) FROM orders GROUP BY status ORDER BY status;\n`;
sql += `-- SELECT COUNT(*) AS total_items FROM order_items;\n`;

const outFile = join(DIR, '..', 'SQL', '03-insert-347-transaksi.sql');
writeFileSync(outFile, sql, 'utf-8');
console.log(`Generated ${count} transactions (CTE approach, no functions)`);
console.log(`Output: ${outFile}`);
