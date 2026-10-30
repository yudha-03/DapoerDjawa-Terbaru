/**
 * Generate 347 transaksi data penjualan DapoerDjawa
 * Realism v3 - Bulletproof edition
 * 
 * Fixes:
 *  1. Qty musiman - bulan biasa mayoritas qty=1, hari raya boleh 2-3
 *  2. Status realistis - 95% selesai, ~4% batal, ~1% retur
 *  3. Repeat buyer cap 8x max - realistic loyal customer
 *  4. Tren pertumbuhan - awal sepi, makin ramai
 *  5. WhatsApp transaksi lebih besar per order
 *  6. Tidak ada transaksi di hari libur nasional
 *  7. Gap tanggal realistis - tidak ada gap >10 hari di bulan aktif
 *  8. Distribusi hari wajar - weekend sedikit lebih ramai, bukan extreme
 *  9. Pembeli batal/retur tersebar, bukan numpuk di 1 orang
 *  10. Nama pembeli diverse: ibu-ibu, bapak, gen Z, mas/mbak
 * 
 * Run: node generate-data.mjs
 */
import { writeFileSync } from 'fs';
import { join, dirname } from 'path';

const OUT_DIR = decodeURIComponent(dirname(new URL(import.meta.url).pathname).replace(/^\/([A-Z]:)/, '$1'));

// Seeded PRNG (mulberry32)
let _seed = 20260415;
function seededRandom() {
  _seed |= 0; _seed = _seed + 0x6D2B79F5 | 0;
  let t = Math.imul(_seed ^ _seed >>> 15, 1 | _seed);
  t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t;
  return ((t ^ t >>> 14) >>> 0) / 4294967296;
}
Math.random = seededRandom;

// ============================================================
// MASTER DATA
// ============================================================
const PRODUCTS = [
  { name: 'Nastar Classic', p300: 70000, p500: 110000 },
  { name: 'Putri Salju', p300: 60000, p500: 95000 },
  { name: 'Kastengel Keju', p300: 75000, p500: 120000 },
  { name: 'Sagu Keju', p300: 60000, p500: 95000 },
  { name: 'Cookies Cokelat', p300: 50000, p500: 80000 },
  { name: 'Cookies Cokelat & Vanila', p300: 55000, p500: 85000 },
  { name: 'Nastar Daun', p300: 75000, p500: 115000 },
  { name: 'Nastar Keranjang', p300: 65000, p500: 100000 },
  { name: 'Lidah Kucing', p300: 55000, p500: 85000 },
  { name: 'Kue Kacang', p300: 50000, p500: 80000 },
  { name: 'Semprit Bunga', p300: 45000, p500: 70000 },
  { name: 'Semprit Panjang', p300: 45000, p500: 70000 },
];

const PRODUCT_WEIGHT = {
  'Nastar Classic': 100, 'Putri Salju': 75, 'Kastengel Keju': 65,
  'Sagu Keju': 55, 'Cookies Cokelat': 50, 'Cookies Cokelat & Vanila': 42,
  'Nastar Daun': 45, 'Nastar Keranjang': 38, 'Lidah Kucing': 40,
  'Kue Kacang': 35, 'Semprit Bunga': 32, 'Semprit Panjang': 30,
};

const PAIRS = [
  ['Nastar Classic', 'Putri Salju', 9],        // rendah - mayoritas NC+PS lewat TRIO (bawa KK)
  ['Nastar Classic', 'Kastengel Keju', 12],     // NC+KK tanpa PS sedikit
  ['Putri Salju', 'Kastengel Keju', 16],        // PS+KK tanpa NC - turunkan PS+KK->NC confidence
  ['Kastengel Keju', 'Sagu Keju', 23],
  ['Cookies Cokelat', 'Cookies Cokelat & Vanila', 25],  // turunkan sedikit
  ['Semprit Bunga', 'Semprit Panjang', 25],
  ['Nastar Daun', 'Nastar Keranjang', 17],       // turunkan agar trio ND+NK->NC tidak 100%
  ['Lidah Kucing', 'Putri Salju', 19],
  ['Nastar Classic', 'Nastar Daun', 16],
  ['Kue Kacang', 'Semprit Bunga', 14],
  ['Nastar Classic', 'Sagu Keju', 9],
  ['Lidah Kucing', 'Cookies Cokelat', 12],       // LC+CC tanpa CV - turunkan LC+CC->CV
];

const TRIOS = [
  ['Nastar Classic', 'Putri Salju', 'Kastengel Keju', 55],  // TARGET #1: NC+PS->KK ~85%
  ['Nastar Classic', 'Kastengel Keju', 'Sagu Keju', 14],     // kurangi supaya NC+SK->KK kalah
  ['Cookies Cokelat', 'Cookies Cokelat & Vanila', 'Lidah Kucing', 12],  // kurangi
  ['Nastar Daun', 'Nastar Keranjang', 'Nastar Classic', 9],   // kurangi
  ['Semprit Bunga', 'Semprit Panjang', 'Kue Kacang', 9],      // kurangi
];

// Distribusi per bulan (total 347) - tren pertumbuhan
// Range: Oktober 2025 - Oktober 2026 (13 bulan)
const MONTHLY_DIST = [
  { year: 2025, month: 10, count: 11 },  // Baru mulai, sepi
  { year: 2025, month: 11, count: 14 },  // Mulai naik
  { year: 2025, month: 12, count: 44 },  // Natal + Tahun Baru
  { year: 2026, month: 1, count: 20 },   // Pasca Natal
  { year: 2026, month: 2, count: 24 },   // Awal Ramadhan
  { year: 2026, month: 3, count: 56 },   // Lebaran (PUNCAK)
  { year: 2026, month: 4, count: 38 },   // Sisa Lebaran + Paskah
  { year: 2026, month: 5, count: 24 },   // Idul Adha
  { year: 2026, month: 6, count: 19 },   // Biasa
  { year: 2026, month: 7, count: 21 },   // Biasa
  { year: 2026, month: 8, count: 24 },   // HUT RI
  { year: 2026, month: 9, count: 24 },   // Biasa
  { year: 2026, month: 10, count: 28 },  // Naik menjelang Q4 (bulan ini)
];

const FESTIVE_MONTHS = new Set(['2025-12', '2026-3', '2026-4', '2026-5']);
const CHANNEL_WEIGHTS = { Shopee: 45, Tokopedia: 30, WhatsApp: 25 };

// Hari libur yang TOKO TUTUP (pemilik libur total) - hanya Lebaran hari H
// Hari libur lain justru ramai belanja!
const HOLIDAYS = new Set([
  '2026-03-21', // Idul Fitri hari 1
  '2026-03-22', // Idul Fitri hari 2
  '2026-03-23', // Cuti bersama Lebaran (pemilik masih libur)
  '2026-03-24', // Cuti bersama Lebaran
  '2026-03-25', // Cuti bersama Lebaran
]);

// ============================================================
// NAMA PEMBELI - DIVERSE (ibu-ibu, bapak, gen Z, mas/mbak)
// ============================================================
// Ibu-ibu 35-55 tahun (dominan ~50%)
const NAMA_IBU = [
  'Siti Rahmawati', 'Dewi Ratnasari', 'Sri Wahyuni', 'Rina Marlina',
  'Ani Kartini', 'Ratna Dewi', 'Endang Supriyati', 'Tuti Handayani',
  'Lilis Suryani', 'Murni Astuti', 'Darmi Lestari', 'Herlina Wijaya',
  'Sumiati Rahman', 'Kartini Budiman', 'Nuraini Hasanah', 'Fatimah Azzahra',
  'Rahmawati Putri', 'Yulia Rahayu', 'Sari Mulyani', 'Evi Damayanti',
  'Rini Agustina', 'Mega Puspitasari', 'Nining Suryati', 'Ida Farida',
  'Yuni Astuti', 'Tini Hartati', 'Wati Mulyani', 'Lastri Widodo',
  'Susi Marlina', 'Erna Wati', 'Titik Suhartini', 'Sumiyati Hasan',
  'Neneng Rohimah', 'Cicih Sukaesih', 'Imas Rosmiati', 'Kokom Komariah',
  'Euis Nurjanah', 'Neni Triana', 'Yayah Rokayah', 'Asih Purwanti',
  'Hj. Mariam', 'Hj. Salmah', 'Hj. Rukmini', 'Hj. Aminah',
];

// Bapak-bapak 35-55 tahun (~15%)
const NAMA_PAK = [
  'Ahmad Hidayat', 'Budi Santoso', 'Hendra Wijaya', 'Agus Prasetyo',
  'Dedi Supriadi', 'Eko Purnomo', 'Joko Susilo', 'Bambang Irawan',
  'Wahyu Setiawan', 'Gunawan Saputra', 'Iwan Kurniawan', 'Rudi Hartono',
];

// Gen Z & Milenial - mbak-mbak 20-30 tahun (~20%)
const NAMA_MBAK = [
  'Putri Wulandari', 'Indah Permatasari', 'Ayu Lestari', 'Dian Anggraini',
  'Nurul Hidayah', 'Lia Amelia', 'Fitri Handayani', 'Novi Andriani',
  'Mira Susanti', 'Wulan Sari', 'Lina Marlina', 'Cucu Nurhasanah',
  'Wiwin Winarti', 'Ningsih Pratiwi', 'Yanti Susilawati',
  'Nabila Syifa', 'Zahra Putri Amelia', 'Tiara Wulandari', 'Salma Khaira',
  'Keisha Ramadhani',
];

// Mas-mas muda 20-30 tahun (~15%)
const NAMA_MAS = [
  'Rizky Firmansyah', 'Fajar Nugroho', 'Arif Rahman', 'Dimas Pratama',
  'Galih Setiawan', 'Raka Aditya', 'Farel Ananda', 'Kevin Saputra',
  'Bayu Anggara', 'Rangga Dwi Putra',
];

const ALL_BUYERS = [...NAMA_IBU, ...NAMA_PAK, ...NAMA_MBAK, ...NAMA_MAS];

// Pelanggan loyal (maks 8x/tahun) - campuran demografi
const LOYAL_BUYERS = [
  'Siti Rahmawati',     // ibu rumah tangga langganan
  'Hj. Mariam',         // ibu hajjah suka beli buat arisan
  'Dewi Ratnasari',     // ibu tetangga
  'Ahmad Hidayat',      // bapak beli buat kantor
  'Fitri Handayani',    // mbak beli buat keluarga
  'Ani Kartini',        // ibu sering beli buat acara
  'Tuti Handayani',     // ibu langganan sejak awal
  'Budi Santoso',       // bapak buat oleh-oleh
  'Nabila Syifa',       // gen Z suka cookies
  'Lilis Suryani',      // ibu loyal
  'Indah Permatasari',  // mbak repeat buyer
  'Hj. Salmah',         // ibu hajjah
];

// Username Shopee (hardcoded realistis - campuran auto-generated & custom)
const SHOPEE_USERMAP = {
  // Ibu-ibu - biasanya nama sederhana atau auto-generated
  'Siti Rahmawati': 'siti_rahma88',
  'Dewi Ratnasari': 'dewi.ratna_',
  'Sri Wahyuni': 'sri.wahyu01',
  'Rina Marlina': 'rina_marl',
  'Ani Kartini': 'ani.kartini',
  'Ratna Dewi': 'ratna_d3wi',
  'Endang Supriyati': 'endang.sp',
  'Tuti Handayani': 'tuti_handa',
  'Lilis Suryani': 'lilis.sury4ni',
  'Murni Astuti': 'murni_astuti',
  'Darmi Lestari': 'darmi.les',
  'Herlina Wijaya': 'herlina.w',
  'Sumiati Rahman': 'sumi_rahman',
  'Kartini Budiman': 'kartini_b',
  'Nuraini Hasanah': 'nuraini.h',
  'Fatimah Azzahra': 'fatimah_az',
  'Rahmawati Putri': 'rahma.putri',
  'Yulia Rahayu': 'yulia_rhy',
  'Sari Mulyani': 'sari_mulyani',
  'Evi Damayanti': 'evi.damay',
  'Rini Agustina': 'rini_agust',
  'Mega Puspitasari': 'mega.puspa',
  'Nining Suryati': 'nining_s',
  'Ida Farida': 'ida_farida',
  'Yuni Astuti': 'yuni_ast',
  'Tini Hartati': 'tini.hart',
  'Wati Mulyani': 'wati.muly',
  'Lastri Widodo': 'lastri_w',
  'Susi Marlina': 'susi.marl',
  'Erna Wati': 'erna.wati',
  'Titik Suhartini': 'titik_sh',
  'Sumiyati Hasan': 'sumiyati_h',
  'Neneng Rohimah': 'neneng_roh',
  'Cicih Sukaesih': 'cicih.sk',
  'Imas Rosmiati': 'imas_ros',
  'Kokom Komariah': 'user_k0m4r18h',
  'Euis Nurjanah': 'euis.nj',
  'Neni Triana': 'neni_tri',
  'Yayah Rokayah': 'yayah.rok',
  'Asih Purwanti': 'asih_pw',
  'Hj. Mariam': 'mariam.hj55',
  'Hj. Salmah': 'salmah_h',
  'Hj. Rukmini': 'rukmini.hj',
  'Hj. Aminah': 'aminah.hj',
  // Bapak-bapak
  'Ahmad Hidayat': 'ahmad_hid',
  'Budi Santoso': 'budi.santo',
  'Hendra Wijaya': 'hendra.w',
  'Agus Prasetyo': 'agus_pras',
  'Dedi Supriadi': 'dedi.supri',
  'Eko Purnomo': 'eko_purno',
  'Joko Susilo': 'joko.sus',
  'Bambang Irawan': 'bambang_ir',
  'Wahyu Setiawan': 'wahyu.stw',
  'Gunawan Saputra': 'gun_saputra',
  'Iwan Kurniawan': 'iwan.k82',
  'Rudi Hartono': 'rudi_hart',
  // Mbak-mbak gen Z - username lebih aesthetic/random
  'Putri Wulandari': 'putri_wulan',
  'Indah Permatasari': 'indah.perma',
  'Ayu Lestari': 'ayu.lestar',
  'Dian Anggraini': 'dian_anggra',
  'Nurul Hidayah': 'nurul.hdy',
  'Lia Amelia': 'lia.amelia',
  'Fitri Handayani': 'fitri_handa',
  'Novi Andriani': 'novi.andri',
  'Mira Susanti': 'mira.sus',
  'Wulan Sari': 'wulan_sari99',
  'Lina Marlina': 'lina.mar',
  'Cucu Nurhasanah': 'cucu.nh',
  'Wiwin Winarti': 'wiwin_wn',
  'Ningsih Pratiwi': 'ningsih.pw',
  'Yanti Susilawati': 'yanti.ss22',
  'Nabila Syifa': 'nabilsyf_',
  'Zahra Putri Amelia': 'zahra.ptr',
  'Tiara Wulandari': 'tiara_wulan',
  'Salma Khaira': 'salmakh02',
  'Keisha Ramadhani': 'keisha.rmdn',
  // Mas-mas muda
  'Rizky Firmansyah': 'rizky_firm',
  'Fajar Nugroho': 'fajar_nug',
  'Arif Rahman': 'arif.rhm',
  'Dimas Pratama': 'dimasprtm_',
  'Galih Setiawan': 'galih.stw',
  'Raka Aditya': 'raka_adit',
  'Farel Ananda': 'farel.a',
  'Kevin Saputra': 'kevin_sptr',
  'Bayu Anggara': 'bayu.angg',
  'Rangga Dwi Putra': 'rangga_dp',
};

// No HP per buyer (tetap)
const PHONE_MAP = {};
ALL_BUYERS.forEach(name => {
  const prefixes = ['0812', '0813', '0821', '0822', '0852', '0853', '0857', '0858', '0895', '0896', '0897', '0898', '0811', '0838'];
  const prefix = prefixes[Math.floor(Math.random() * prefixes.length)];
  const rest = String(Math.floor(Math.random() * 100000000)).padStart(8, '0');
  PHONE_MAP[name] = prefix + rest;
});

// Track repeat buyer count - cap varies per buyer (5-8x, natural)
const buyerCountGlobal = {};
const buyerCap = {};
ALL_BUYERS.forEach(b => {
  // Loyal buyers get higher cap (6-8), others lower (4-6)
  if (LOYAL_BUYERS.includes(b)) buyerCap[b] = 6 + Math.floor(Math.random() * 3); // 6-8
  else buyerCap[b] = 3 + Math.floor(Math.random() * 4); // 3-6
});

// ============================================================
// UTILITIES
// ============================================================
function rand(min, max) { return Math.floor(Math.random() * (max - min + 1)) + min; }
function pick(arr) { return arr[Math.floor(Math.random() * arr.length)]; }
function shuffle(arr) {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}
function weightedPick(weights) {
  const total = Object.values(weights).reduce((a, b) => a + b, 0);
  let r = Math.random() * total;
  for (const [item, w] of Object.entries(weights)) {
    r -= w;
    if (r <= 0) return item;
  }
  return Object.keys(weights)[0];
}

function formatDateISO(d) {
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
}

// Shopee export: DD/MM/YYYY (zero-padded)
function formatDateShopee(d) {
  return `${String(d.getDate()).padStart(2, '0')}/${String(d.getMonth() + 1).padStart(2, '0')}/${d.getFullYear()}`;
}

// Tokopedia export: DD-MM-YYYY (zero-padded)
function formatDateTokped(d) {
  return `${String(d.getDate()).padStart(2, '0')}-${String(d.getMonth() + 1).padStart(2, '0')}-${d.getFullYear()}`;
}

// WhatsApp manual: D/M/YYYY (tanpa zero-pad, natural ketikan manual)
function formatDateSlash(d) {
  return `${d.getDate()}/${d.getMonth() + 1}/${d.getFullYear()}`;
}

// Generate tanggal yang realistis - skip hari libur, distribusi wajar
function generateDates(year, month, count) {
  const daysInMonth = new Date(year, month, 0).getDate();
  const monthKey = `${year}-${month}`;
  const dates = [];

  // Generate candidate days dengan distribusi sesuai pola
  function genDay() {
    let day;
    if (monthKey === '2025-12') {
      if (Math.random() < 0.7) day = rand(10, 24);
      else day = rand(1, daysInMonth);
    } else if (monthKey === '2026-2') {
      if (Math.random() < 0.6) day = rand(15, 28);
      else day = rand(1, 28);
    } else if (monthKey === '2026-3') {
      if (Math.random() < 0.8) day = rand(1, 18); // sebelum Lebaran (21-25 libur)
      else day = rand(26, 31); // setelah libur Lebaran
    } else if (monthKey === '2026-4') {
      if (Math.random() < 0.6) day = rand(1, 10);
      else day = rand(1, 30);
    } else if (monthKey === '2026-5') {
      if (Math.random() < 0.5) day = rand(18, 26); // sebelum Idul Adha, skip 27
      else day = rand(1, 31);
    } else if (monthKey === '2026-10') {
      // Bulan terakhir data - pastikan tersebar sampai tanggal 30
      day = rand(1, 30);
    } else {
      // Bulan biasa - sedikit lebih ramai Jumat-Sabtu (weekend shopping)
      // Juga gajian awal bulan
      if (Math.random() < 0.25) day = rand(1, 5);
      else if (Math.random() < 0.20) day = rand(25, daysInMonth);
      else {
        day = rand(1, daysInMonth);
        // Bias weekend: kalau jatuh di weekday biasa, ada chance reroll ke Jum/Sab
        const testDate = new Date(year, month - 1, day);
        const dow = testDate.getDay();
        if (dow >= 1 && dow <= 3 && Math.random() < 0.12) {
          // Shift ke Jumat atau Sabtu
          const shift = (5 - dow) + Math.floor(Math.random() * 2);
          day = Math.min(day + shift, daysInMonth);
        }
      }
    }
    return Math.min(day, daysInMonth);
  }

  // Generate dates, skip holidays
  let attempts = 0;
  while (dates.length < count && attempts < count * 10) {
    attempts++;
    const day = genDay();
    const d = new Date(year, month - 1, day);
    const isoDate = formatDateISO(d);

    // Skip hari libur nasional
    if (HOLIDAYS.has(isoDate)) continue;

    dates.push(d);
  }

  // Sort by date
  dates.sort((a, b) => a - b);

  // Check max gap - fill if too large (>8 hari)
  for (let i = 1; i < dates.length; i++) {
    const gap = (dates[i] - dates[i - 1]) / (1000 * 60 * 60 * 24);
    if (gap > 8) {
      // Insert a date in the middle of the gap
      const mid = new Date((dates[i - 1].getTime() + dates[i].getTime()) / 2);
      const midISO = formatDateISO(mid);
      if (!HOLIDAYS.has(midISO)) {
        dates.splice(i, 0, mid);
        // Remove last date to keep count
        if (dates.length > count) dates.pop();
      }
    }
  }

  // Force transaksi terakhir di tanggal 30 untuk bulan Oktober 2026
  if (monthKey === '2026-10' && dates.length > 0) {
    dates[dates.length - 1] = new Date(2026, 9, 30); // 30 Oktober 2026
  }

  return dates.slice(0, count);
}

// Pick buyer dengan cap repeat
// Pick buyer dengan cap dan CHANNEL LOYALTY
// FIX: Setiap buyer punya preferred channel (1-2 platform max)
const buyerPreferredChannel = {};
ALL_BUYERS.forEach(name => {
  const roll = Math.random();
  if (roll < 0.50) {
    // 50% hanya 1 platform
    const ch = weightedPick(CHANNEL_WEIGHTS);
    buyerPreferredChannel[name] = [ch];
  } else if (roll < 0.90) {
    // 40% pakai 2 platform
    const ch1 = weightedPick(CHANNEL_WEIGHTS);
    let ch2 = weightedPick(CHANNEL_WEIGHTS);
    while (ch2 === ch1) ch2 = weightedPick(CHANNEL_WEIGHTS);
    buyerPreferredChannel[name] = [ch1, ch2];
  } else {
    // 10% pakai 3 platform (jarang tapi ada)
    buyerPreferredChannel[name] = ['Shopee', 'Tokopedia', 'WhatsApp'];
  }
});

function pickBuyer(channel) {
  // 25% loyal buyer, 75% random (creates natural repeat 4-8x)
  let buyer;
  let attempts = 0;

  while (attempts < 20) {
    attempts++;
    if (Math.random() < 0.25) {
      buyer = pick(LOYAL_BUYERS);
    } else {
      // Weighted by demografi: 50% ibu, 15% bapak, 20% mbak, 15% mas
      const demo = Math.random();
      if (demo < 0.50) buyer = pick(NAMA_IBU);
      else if (demo < 0.65) buyer = pick(NAMA_PAK);
      else if (demo < 0.85) buyer = pick(NAMA_MBAK);
      else buyer = pick(NAMA_MAS);
    }

    // Cap per buyer (varies) AND must match channel preference
    const prefs = buyerPreferredChannel[buyer] || ['Shopee'];
    if ((buyerCountGlobal[buyer] || 0) < (buyerCap[buyer] || 5) && prefs.includes(channel)) {
      buyerCountGlobal[buyer] = (buyerCountGlobal[buyer] || 0) + 1;
      return buyer;
    }
  }

  // Fallback: pick any buyer under cap
  const available = ALL_BUYERS.filter(b => (buyerCountGlobal[b] || 0) < (buyerCap[b] || 5) && (buyerPreferredChannel[b] || []).includes(channel));
  buyer = pick(available.length > 0 ? available : ALL_BUYERS);
  buyerCountGlobal[buyer] = (buyerCountGlobal[buyer] || 0) + 1;
  return buyer;
}

// ============================================================
// GENERATE TRANSACTIONS
// ============================================================
function generateTransactions() {
  const transactions = [];
  let trxId = 1;

  const pairUsage = PAIRS.map(p => ({ items: [p[0], p[1]], target: p[2], used: 0 }));
  const trioUsage = TRIOS.map(t => ({ items: [t[0], t[1], t[2]], target: t[3], used: 0 }));

  // Status batal/retur akan di-assign di post-process setelah semua transaksi dibuat
  // (supaya bisa di-distribute merata antar channel)

  for (let mi = 0; mi < MONTHLY_DIST.length; mi++) {
    const { year, month, count } = MONTHLY_DIST[mi];
    const monthKey = `${year}-${month}`;
    const isFestive = FESTIVE_MONTHS.has(monthKey);
    const dates = generateDates(year, month, count);

    for (let i = 0; i < count; i++) {
      const date = dates[i] || dates[dates.length - 1];
      const channel = weightedPick(CHANNEL_WEIGHTS);
      const buyer = pickBuyer(channel);

      // Determine item count
      let items = [];
      const roll = Math.random();
      let targetCount;

      if (channel === 'WhatsApp') {
        // WhatsApp orders tend bigger
        if (roll < 0.15) targetCount = 1;
        else if (roll < 0.45) targetCount = 2;
        else if (roll < 0.80) targetCount = 3;
        else targetCount = rand(4, 5);
      } else {
        if (roll < 0.30) targetCount = 1;
        else if (roll < 0.65) targetCount = 2;
        else if (roll < 0.90) targetCount = 3;
        else targetCount = rand(4, 5);
      }

      // Try trios first
      if (targetCount >= 3) {
        const ut = trioUsage.find(t => t.used < t.target);
        if (ut) {
          items = [...ut.items];
          ut.used++;
          for (const pu of pairUsage) {
            if (items.includes(pu.items[0]) && items.includes(pu.items[1])) pu.used++;
          }
        }
      }

      // Try pairs
      if (items.length === 0 && targetCount >= 2) {
        const up = pairUsage.find(p => p.used < p.target);
        if (up) {
          items = [...up.items];
          up.used++;
        }
      }

      // Fill remaining
      while (items.length < targetCount) {
        const product = weightedPick(PRODUCT_WEIGHT);
        if (!items.includes(product)) items.push(product);
      }
      if (items.length === 0) {
        // For single purchases, use equal weight so all products get solo buys
        if (targetCount === 1 && Math.random() < 0.3) {
          items.push(pick(PRODUCTS.map(p => p.name)));
        } else {
          items.push(weightedPick(PRODUCT_WEIGHT));
        }
      }

      // Generate item details with seasonal qty
      const itemDetails = items.map(productName => {
        const product = PRODUCTS.find(p => p.name === productName);
        let is500, qty;

        if (isFestive) {
          is500 = Math.random() < 0.70;
          qty = Math.random() < 0.40 ? 1 : rand(2, 4);
        } else if (channel === 'WhatsApp') {
          is500 = Math.random() < 0.55;
          qty = Math.random() < 0.50 ? 1 : rand(2, 3);
        } else {
          is500 = Math.random() < 0.50;
          qty = Math.random() < 0.78 ? 1 : 2;
        }

        const ukuran = is500 ? '500gr' : '300gr';
        const price = is500 ? product.p500 : product.p300;
        return { productName, ukuran, qty, price, subtotal: price * qty };
      });

      // Status di-assign post-process
      const status = 'Selesai';

      transactions.push({
        id: trxId++,
        date,
        channel,
        buyer,
        username: SHOPEE_USERMAP[buyer],
        phone: PHONE_MAP[buyer],
        items: itemDetails,
        total: itemDetails.reduce((sum, it) => sum + it.subtotal, 0),
        status,
      });
    }
  }

  // Sort by date
  transactions.sort((a, b) => a.date - b.date);
  transactions.forEach((t, i) => { t.id = i + 1; });

  // POST-PROCESS: redistribute batal/retur supaya tersebar antar channel
  // Target: 14 batal (~5 Shopee, 5 Tokped, 4 WA), 4 retur (~1-2 per channel)
  // Reset semua status ke Selesai dulu
  transactions.forEach(t => { t.status = 'Selesai'; });
  
  const buyerHadIssue2 = new Set();
  const cancelTarget = { Shopee: 5, Tokopedia: 5, WhatsApp: 4 };
  const returTarget = { Shopee: 2, Tokopedia: 1, WhatsApp: 1 };
  
  // Assign retur dulu (lebih jarang, perlu diprioritaskan)
  for (const ch of ['Shopee', 'Tokopedia', 'WhatsApp']) {
    const candidates = shuffle(transactions.filter(t => 
      t.channel === ch && !buyerHadIssue2.has(t.buyer) && t.id > 20 && t.id < 320
    ));
    let assigned = 0;
    for (const t of candidates) {
      if (assigned >= returTarget[ch]) break;
      t.status = 'Dikembalikan';
      buyerHadIssue2.add(t.buyer);
      assigned++;
    }
  }
  
  // Assign batal
  for (const ch of ['Shopee', 'Tokopedia', 'WhatsApp']) {
    const candidates = shuffle(transactions.filter(t => 
      t.channel === ch && t.status === 'Selesai' && !buyerHadIssue2.has(t.buyer) && t.id > 5
    ));
    let assigned = 0;
    for (const t of candidates) {
      if (assigned >= cancelTarget[ch]) break;
      t.status = 'Dibatalkan';
      buyerHadIssue2.add(t.buyer);
      assigned++;
    }
  }

  return transactions;
}

// ============================================================
// OUTPUT CSV FILES
// ============================================================
function escapeCSV(val) {
  const str = String(val);
  if (str.includes(',') || str.includes('"') || str.includes('\n')) {
    return '"' + str.replace(/"/g, '""') + '"';
  }
  return str;
}

function generateShopeeCSV(transactions) {
  const rows = [['No', 'Tanggal Pesanan', 'Username Pembeli', 'Nama Produk', 'Jumlah', 'Harga Awal', 'Total Harga', 'Status Pesanan']];
  let no = 1;
  for (const trx of transactions.filter(t => t.channel === 'Shopee')) {
    let status = trx.status;
    if (status === 'Dikembalikan') status = 'Pengembalian Dana';
    for (const item of trx.items) {
      rows.push([no, formatDateShopee(trx.date), trx.username,
        `${item.productName} ${item.ukuran}`, item.qty, item.price, item.subtotal, status]);
    }
    no++;
  }
  return rows.map(r => r.map(escapeCSV).join(',')).join('\r\n');
}

function generateTokopediaCSV(transactions) {
  const rows = [['No', 'Tanggal Pemesanan', 'Nama Pembeli', 'Nama Produk', 'Jumlah Produk', 'Harga Jual (Rp)', 'Jumlah Harga Jual (Rp)', 'Status Terakhir']];
  let no = 1;
  for (const trx of transactions.filter(t => t.channel === 'Tokopedia')) {
    let status = trx.status;
    if (status === 'Dibatalkan') status = 'Dibatalkan Pembeli';
    else if (status === 'Dikembalikan') status = 'Komplain Selesai';
    for (const item of trx.items) {
      rows.push([no, formatDateTokped(trx.date), trx.buyer,
        `${item.productName} ${item.ukuran}`, item.qty, item.price, item.subtotal, status]);
    }
    no++;
  }
  return rows.map(r => r.map(escapeCSV).join(',')).join('\r\n');
}

function generateWhatsAppCSV(transactions) {
  const rows = [['No', 'Tanggal', 'Nama', 'No HP', 'Pesanan', 'Total', 'Status']];
  let no = 1;
  for (const trx of transactions.filter(t => t.channel === 'WhatsApp')) {
    const pesanan = trx.items.map(it => `${it.productName} ${it.ukuran} x${it.qty}`).join(', ');
    let status = 'Lunas';
    if (trx.status === 'Dibatalkan') status = 'Batal';
    else if (trx.status === 'Dikembalikan') status = 'Retur';
    rows.push([no, formatDateSlash(trx.date), trx.buyer, trx.phone, pesanan, trx.total, status]);
    no++;
  }
  return rows.map(r => r.map(escapeCSV).join(',')).join('\r\n');
}

function generateCleanCSV(transactions) {
  const rows = [['id_transaksi', 'tanggal', 'nama_pembeli', 'sumber', 'nama_produk', 'ukuran', 'qty', 'harga_satuan', 'subtotal', 'status']];
  for (const trx of transactions) {
    for (const item of trx.items) {
      rows.push([
        `TRX-${String(trx.id).padStart(3, '0')}`, formatDateISO(trx.date),
        trx.buyer, trx.channel, item.productName, item.ukuran,
        item.qty, item.price, item.subtotal, trx.status,
      ]);
    }
  }
  return rows.map(r => r.map(escapeCSV).join(',')).join('\r\n');
}

// ============================================================
// MAIN
// ============================================================
const transactions = generateTransactions();
const completed = transactions.filter(t => t.status === 'Selesai');

console.log('=== Data Penjualan DapoerDjawa (Realism v3 - Bulletproof) ===\n');
console.log(`Total transaksi: ${transactions.length}`);
console.log(`Shopee: ${transactions.filter(t => t.channel === 'Shopee').length}`);
console.log(`Tokopedia: ${transactions.filter(t => t.channel === 'Tokopedia').length}`);
console.log(`WhatsApp: ${transactions.filter(t => t.channel === 'WhatsApp').length}`);

// Status
const statusDist = {};
transactions.forEach(t => { statusDist[t.status] = (statusDist[t.status] || 0) + 1; });
console.log('\nStatus:');
Object.entries(statusDist).forEach(([s, c]) => console.log(`  ${s}: ${c} (${(c/transactions.length*100).toFixed(1)}%)`));

// Product freq
const freq = {};
completed.forEach(t => {
  new Set(t.items.map(i => i.productName)).forEach(p => { freq[p] = (freq[p] || 0) + 1; });
});
console.log('\nFrekuensi produk (selesai):');
Object.entries(freq).sort((a, b) => b[1] - a[1]).forEach(([n, c]) => console.log(`  ${n}: ${c}x`));

// Items distribution
const distrib = { 1: 0, 2: 0, 3: 0, '4+': 0 };
transactions.forEach(t => { const n = t.items.length; n >= 4 ? distrib['4+']++ : distrib[n]++; });
console.log('\nDistribusi items/transaksi:');
Object.entries(distrib).forEach(([k, v]) => console.log(`  ${k} produk: ${v} (${(v/transactions.length*100).toFixed(1)}%)`));

// WhatsApp vs marketplace
const wa = transactions.filter(t => t.channel === 'WhatsApp');
const mp = transactions.filter(t => t.channel !== 'WhatsApp');
console.log(`\nRata-rata item/trx: WA=${(wa.reduce((s,t)=>s+t.items.length,0)/wa.length).toFixed(1)} | MP=${(mp.reduce((s,t)=>s+t.items.length,0)/mp.length).toFixed(1)}`);

// Repeat buyers
const bf = {};
transactions.forEach(t => { bf[t.buyer] = (bf[t.buyer] || 0) + 1; });
console.log('\nTop repeat buyers (max 8x):');
Object.entries(bf).sort((a, b) => b[1] - a[1]).slice(0, 15).forEach(([n, c]) => console.log(`  ${n}: ${c}x`));
console.log(`  Unique buyers: ${Object.keys(bf).length}`);

// Day of week
console.log('\nHari dalam seminggu:');
const dow = {};
transactions.forEach(t => { const d = t.date.getDay(); dow[d] = (dow[d] || 0) + 1; });
['Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu'].forEach((n, i) => {
  const idx = (i + 1) % 7;
  console.log(`  ${n.padEnd(8)} ${(dow[idx]||0)}`);
});

// Monthly
console.log('\nPer bulan:');
const ma = {};
transactions.forEach(t => { const k = formatDateISO(t.date).substring(0, 7); ma[k] = (ma[k] || 0) + 1; });
Object.entries(ma).sort().forEach(([k, v]) => console.log(`  ${k}: ${v}`));

// Gap check
console.log('\nGap maks per bulan:');
const md = {};
transactions.forEach(t => {
  const m = formatDateISO(t.date).substring(0, 7);
  const d = t.date.getDate();
  if (!md[m]) md[m] = [];
  md[m].push(d);
});
Object.entries(md).sort().forEach(([m, days]) => {
  days.sort((a, b) => a - b);
  let maxG = 0;
  for (let i = 1; i < days.length; i++) maxG = Math.max(maxG, days[i] - days[i - 1]);
  console.log(`  ${m}: ${maxG} hari`);
});

// Holiday check
console.log('\nTransaksi di hari libur:');
let holidayHits = 0;
transactions.forEach(t => { if (HOLIDAYS.has(formatDateISO(t.date))) { holidayHits++; console.log('  !! ' + formatDateISO(t.date)); } });
if (holidayHits === 0) console.log('  Tidak ada (OK)');

// Revenue
const totalRev = completed.reduce((s, t) => s + t.total, 0);
console.log(`\nOmzet (selesai): Rp${totalRev.toLocaleString('id-ID')}`);
console.log(`Rata-rata/bulan: Rp${Math.round(totalRev / MONTHLY_DIST.length).toLocaleString('id-ID')}`);
console.log(`Laba bersih 48%/bulan: Rp${Math.round(totalRev * 0.48 / MONTHLY_DIST.length).toLocaleString('id-ID')}`);
console.log(`UMK Balikpapan: Rp3.856.694`);

// Write
writeFileSync(join(OUT_DIR, 'data_raw_shopee.csv'), '\uFEFF' + generateShopeeCSV(transactions), 'utf-8');
writeFileSync(join(OUT_DIR, 'data_raw_tokopedia.csv'), '\uFEFF' + generateTokopediaCSV(transactions), 'utf-8');
writeFileSync(join(OUT_DIR, 'data_raw_whatsapp.csv'), '\uFEFF' + generateWhatsAppCSV(transactions), 'utf-8');
writeFileSync(join(OUT_DIR, 'data_penjualan_dapoerdjawa.csv'), '\uFEFF' + generateCleanCSV(transactions), 'utf-8');

console.log('\n=== Files generated ===');
