# 🍪 DapoerDjawa

**Implementasi Algoritma FP-Growth untuk Rekomendasi Bundling Produk pada Sistem Single-Merchant E-Commerce UMKM DapoerDjawa**

Skripsi oleh **Rahmat RohmatDoni** (NIM: 2413006) - Sistem Informasi Bisnis 5A, Fakultas Ilmu Komputer

**Website:** [www.dapoerdjawa.my.id](https://www.dapoerdjawa.my.id)

![CI](https://github.com/RahmatRohmatDoni/DapoerDjawa/actions/workflows/ci.yml/badge.svg)

---

## 📖 Deskripsi

Sistem penjualan online single-merchant untuk UMKM DapoerDjawa yang menjual **12 jenis kue kering** khas hari raya: Nastar Classic, Putri Salju, Cookies Cokelat, Kastengel Keju, Cookies Cokelat & Vanila, Nastar Daun, Nastar Keranjang, Kue Kacang, Sagu Keju, Lidah Kucing, Semprit Bunga, dan Semprit Panjang - masing-masing tersedia dalam **2 varian** (300gr dan 500gr).

Sistem ini mengimplementasikan **algoritma FP-Growth** untuk menganalisis pola pembelian pelanggan dan menghasilkan **rekomendasi bundling produk** secara otomatis berdasarkan association rules dengan metrik **support**, **confidence**, dan **lift**.

---

## 🧠 Implementasi Algoritma FP-Growth

### Alur Kerja Algoritma (8 Langkah)

1. **Scan 1 - Hitung Frekuensi Item:** Menghitung kemunculan setiap produk dari seluruh transaksi yang berstatus `delivered`
2. **Filter Item Frequent:** Menyaring item yang memenuhi threshold `minSupport`
3. **Scan 2 - Urutkan Transaksi:** Setiap transaksi difilter dan diurutkan berdasarkan frekuensi (descending)
4. **Bangun FP-Tree:** Menyisipkan setiap transaksi sebagai path dari root, prefix yang sama digabung (count bertambah)
5. **Header Table:** Memetakan setiap item frequent ke linked list node-nya di FP-Tree
6. **Mining - Conditional Pattern Base:** Untuk setiap item, kumpulkan prefix path dan hitung frekuensi conditional
7. **Generate Frequent Itemset:** Membentuk frequent 2-itemset dan 3-itemset dari conditional pattern base
8. **Generate Association Rules:** Untuk setiap pasangan `(A, B)`:
   - `support = jumlah_pasangan / total_transaksi`
   - `confidence(A->B) = jumlah_pasangan / frekuensi(A)`
   - `lift(A->B) = confidence(A->B) / support(B)`
   - Rule disimpan apabila confidence >= threshold `minConfidence`

### Parameter

| Parameter | Default | Range | Keterangan |
|---|---|---|---|
| `minSupport` | 0.05 (5%) | 1% - 50% | Minimum frekuensi kemunculan item |
| `minConfidence` | 0.4 (40%) | 10% - 100% | Minimum tingkat kepercayaan rule |
| `maxRules` | 10 | - | Maksimal jumlah rule yang dihasilkan |

### Penerapan Rekomendasi

| Lokasi | Cara Kerja |
|---|---|
| **Halaman Produk** | Menampilkan "Sering Dibeli Bersamaan" berdasarkan rules produk tersebut, diurutkan confidence tertinggi |
| **Halaman Keranjang** | Menampilkan saran bundling dari seluruh produk di keranjang, filter stok, deduplikasi, top 6 rekomendasi |
| **Dashboard Owner** | Visualisasi interaktif 8 langkah FP-Growth, kartu bundling rules, dan ekspor PDF laporan |

### Lokasi Kode FP-Growth

FP-Growth hanya berjalan di **backend** - frontend hanya menampilkan hasil:

```
backend/src/modules/analytics/
├── fp-growth.engine.ts          # Algoritma FP-Growth (331 baris)
├── fp-growth.engine.spec.ts     # 17 unit tests
├── analytics.service.ts         # Service layer (487 baris)
├── analytics.service.spec.ts    # 11 unit tests
└── analytics.controller.ts      # REST API endpoints
```

---

## ✨ Fitur Sistem

### 🛍️ Customer
- Katalog produk kue kering dengan pencarian & filter
- Keranjang belanja dengan saran bundling otomatis (FP-Growth)
- Sistem kode promo
- Pembayaran online via Midtrans Snap
- Pilih kurir & ongkir real-time via Biteship (JNE, SiCepat, J&T, dll.)
- Tracking resi pengiriman
- Review & rating produk
- Riwayat pesanan
- Profil akun

### 🛠️ Admin
- Dashboard manajemen pesanan (lihat, update status)
- Manajemen katalog produk (CRUD)
- Buat order pengiriman via Biteship
- Moderasi review (balas & hapus)

### 👑 Owner
- Semua fitur admin, ditambah:
- Dashboard analitik bisnis (pendapatan, grafik, top produk)
- Panel FP-Growth dengan parameter yang dapat disesuaikan (minSupport & minConfidence)
- Visualisasi interaktif proses FP-Growth (8 langkah)
- Kartu rekomendasi bundling produk (2-itemset dan 3-itemset)
- Ekspor laporan PDF (termasuk section bundling FP-Growth)
- Pengaturan toko (banner, promo)
- Manajemen akun admin (invite, edit, demote)

### 🔐 Autentikasi
- Login & register (email/password + Google OAuth via Supabase)
- Reset & update password
- Sistem invite admin (owner-only)
- 3 role: `customer`, `admin`, `owner`
- Domain enforcement: hanya akun `@gmail.com` yang diperbolehkan

### 🔒 Keamanan
- Penetration test lokal dan production (34 findings, semua ditangani)
- CSP headers dengan `base-uri`, `form-action`, `object-src`, `frame-ancestors`
- Supabase RLS policies per-role (storage + tabel)
- Role escalation prevention via database trigger
- Webhook signature verification (SHA-512 + timingSafeEqual)
- Input validation dengan class-validator DTOs (`@MaxLength`, `@IsNotEmpty`)
- Rate limiting 30 req/60s global, endpoint-specific throttle
- DMARC `p=reject`, CAA records, HSTS preload
- CI actions pinned to SHA, minimal permissions

### 🔍 SEO / AIO / AEO / GEO
- Slug URL deskriptif (`/product/nastar-classic` bukan UUID)
- Single `@graph` JSON-LD (Organization + Bakery + WebSite + Product + FAQPage)
- OG image generated per halaman (1200x630 PNG)
- 22 FAQ terstruktur (UI + schema + Google Business Profile)
- 11 halaman konten SEO (kue-kering, hampers, panduan, tentang, dll.)
- `robots.txt` dengan rules untuk 7 AI crawler (ChatGPT, Perplexity, Claude, dll.)
- Sitemap 29 URL dengan image entries
- `llms.txt` untuk AI retrieval
- RSS feed untuk konten panduan
- IndexNow endpoint untuk percepatan indexing Bing
- Cloudflare Web Analytics (cookieless, tanpa consent banner)

---

## 🛠️ Tech Stack

### Frontend
| Teknologi | Keterangan |
|---|---|
| Next.js 16 | App Router, React Server Components, Turbopack |
| React 19 | UI library |
| TypeScript 5 | Type safety |
| Tailwind CSS 4 | Styling |
| shadcn/ui (base-nova) | UI components berbasis Base UI |
| Framer Motion | Animasi & transisi |
| Lucide React | Ikon |
| TanStack React Query 5 | Data fetching & caching |
| React Hook Form + Zod 4 | Form handling & validasi |
| Recharts 3 | Grafik dashboard |
| jsPDF + jspdf-autotable | Generate laporan PDF |
| Supabase Auth | Autentikasi (email/password + Google OAuth) |

### Backend
| Teknologi | Keterangan |
|---|---|
| NestJS 11 | Framework REST API (Express) |
| TypeScript 5 | Type safety |
| Supabase JS | Database (PostgreSQL) & auth server-side |
| Midtrans | Payment gateway (sandbox) |
| Biteship | Shipping & logistics API (sandbox) |
| Helmet | HTTP security headers |
| @nestjs/throttler | Rate limiting |
| class-validator | Request validation |
| Jest 30 | Unit testing |

### Deployment
| Layer | Platform |
|---|---|
| Frontend | Vercel (free tier) |
| Backend | Render (free tier) |
| Database | Supabase (PostgreSQL, free tier) |
| DNS | Cloudflare |
| Domain | `dapoerdjawa.my.id` |

---

## 🏗️ Struktur Project

```
DapoerDjawa/
├── .github/workflows/
│   └── ci.yml                         # GitHub Actions CI (SHA-pinned)
│
├── frontend/                          # Next.js 16 (App Router)
│   ├── app/
│   │   ├── (auth)/                    # Login, register, profile, reset password
│   │   ├── (shop)/
│   │   │   ├── cart/                  # Keranjang + saran bundling FP-Growth
│   │   │   ├── checkout/              # Checkout + pilih kurir + pembayaran
│   │   │   ├── product/[id]/          # Detail produk + rekomendasi FP-Growth
│   │   │   ├── orders/                # Riwayat pesanan + tracking
│   │   │   └── order-success/         # Halaman konfirmasi order
│   │   ├── (content)/                 # 11 halaman konten SEO
│   │   │   ├── kue-kering/
│   │   │   ├── hampers/
│   │   │   ├── hampers-lebaran/
│   │   │   ├── hampers-natal/
│   │   │   ├── hampers-imlek/
│   │   │   ├── delivery-balikpapan/
│   │   │   ├── tentang/
│   │   │   └── panduan/               # 4 artikel panduan
│   │   │       ├── cara-menyimpan-kue-kering/
│   │   │       ├── kue-kering-tahan-berapa-lama/
│   │   │       ├── kue-kering-untuk-hajatan/
│   │   │       └── kue-kering-khas-kalimantan-timur/
│   │   ├── (legal)/                   # FAQ, kontak, syarat, kebijakan
│   │   ├── api/indexnow/              # IndexNow submission endpoint
│   │   ├── dashboard/                 # Dashboard owner/admin
│   │   └── invite/                    # Halaman invite admin
│   ├── components/
│   │   ├── layout/                    # Navbar, Footer
│   │   └── seo/                       # StructuredData, JSON-LD
│   ├── lib/
│   │   ├── questions.ts               # 22 FAQ (single source of truth)
│   │   ├── sanitize.ts                # XSS sanitizer + JSON-LD escaper
│   │   └── store-defaults.ts          # Konstanta toko
│   ├── public/
│   │   ├── llms.txt                   # AI retrieval summary
│   │   └── ...                        # Icons, logo, verifikasi GSC
│   └── scripts/
│       └── seo-check.mjs             # SEO regression harness
│
├── backend/                           # NestJS 11 (REST API)
│   └── src/
│       ├── modules/
│       │   ├── analytics/             # FP-Growth engine & rekomendasi
│       │   ├── auth/                  # OAuth domain enforcement
│       │   ├── admin/                 # Manajemen pesanan & user
│       │   ├── orders/                # Checkout & order lifecycle
│       │   ├── payment/               # Midtrans payment & webhook
│       │   ├── biteship/              # Shipping order & webhook
│       │   ├── shipping/              # Ongkir & area lookup
│       │   └── settings/              # Banner & promo CRUD
│       └── common/
│           ├── guards/                # Auth guard (JWT + role-based)
│           ├── filters/               # HTTP exception filter
│           └── utils/                 # Cache, promo utilities
│
└── README.md
```

---

## 🧪 Testing

### Backend - 13 Test Suites, 198 Unit Tests

```bash
cd backend
npm test              # Jalankan semua test
npm run test:cov      # Dengan coverage report
```

| Modul | Tests | Coverage |
|---|---|---|
| FP-Growth Engine | 17 | Frekuensi, FP-Tree, mining, 3-itemset, determinism |
| Analytics Service | 11 | Recommendations, batch, dashboard, rule generation |
| Orders Service | 16 | Checkout, finalize, cancel, promo, stock |
| Payment Service | 13 | Snap token, webhook, signature, retry |
| Biteship Service | 14 | Create order, webhook, tracking, rollback |
| Admin Service | 14 | Pesanan, status transition, role management |
| Settings Service | 14 | Banner CRUD, promo CRUD, validasi |
| Shipping Service | 11 | Rates, area search, caching |
| Auth Service | 5 | Gmail guard, delete, edge cases |
| Auth Guard | 7 | Token, role, permission |
| HTTP Exception Filter | 7 | Status codes, sanitization |
| Cache Utility | 6 | Store, expire, TTL |
| Promo Utility | 3 | Restore usage, error handling |

Coverage threshold: 50% branches, 70% functions/lines/statements.

### SEO Regression

```bash
cd frontend
npm run seo:check     # Cek robots, sitemap, schema, assets
```

---

## 🔄 CI/CD Pipeline

GitHub Actions otomatis berjalan pada setiap push/PR ke `main`:

| Job | Steps |
|---|---|
| **Backend** | `npm ci` -> `tsc --noEmit` -> `npm test --ci --coverage` |
| **Frontend** | `npm ci` -> `npm run lint` -> `npm run build` -> `npm run seo:check` |

Runtime: Node.js 22, Ubuntu latest. Actions pinned to SHA, `permissions: contents: read`.

---

## 📚 Referensi Akademis

Implementasi sistem ini mengadaptasi metode dari:

**Tjandra, E., & Liliana. (2025).** _Product bundling and substitution recommendation system: Facilitating marketing improvement strategy of retail business_. AITI: Jurnal Teknologi Informasi, **22**(1), 29-45.

**Link:** [https://ejournal.uksw.edu/aiti/article/view/12908](https://ejournal.uksw.edu/aiti/article/view/12908)

Penelitian tersebut mengimplementasikan algoritma **Apriori** untuk menentukan pasangan produk yang sering dibeli bersamaan dan metode **TOPSIS** untuk rekomendasi produk substitusi. Sistem DapoerDjawa mengadaptasi pendekatan tersebut dengan menggunakan **FP-Growth** sebagai alternatif yang lebih efisien dalam membangun FP-Tree untuk dataset transaksi besar, serta fokus pada rekomendasi bundling tanpa fitur substitusi produk.

---

## 🚀 Setup & Instalasi

### Prasyarat
- Node.js v22+
- npm

### 1. Clone repo
```bash
git clone https://github.com/RahmatRohmatDoni/DapoerDjawa.git
cd DapoerDjawa
```

### 2. Install dependencies
```bash
# Frontend
cd frontend
npm install

# Backend
cd ../backend
npm install
```

### 3. Environment Variables

**Backend** - buat `backend/.env` dari template:
```bash
cp backend/.env.example backend/.env
```

| Variable | Keterangan |
|---|---|
| `SUPABASE_URL` | URL project Supabase |
| `SUPABASE_ANON_KEY` | Supabase anonymous key |
| `SUPABASE_SERVICE_ROLE_KEY` | Supabase service role key |
| `MIDTRANS_SERVER_KEY` | Server key Midtrans |
| `MIDTRANS_IS_PRODUCTION` | `true` untuk production (default: sandbox) |
| `BITESHIP_API_KEY` | API key Biteship |
| `BITESHIP_WEBHOOK_SECRET` | Webhook signature secret (opsional) |
| `BITESHIP_ORIGIN_AREA_ID` | Area ID origin pengiriman |
| `BITESHIP_ORIGIN_ADDRESS` | Alamat origin pengiriman (opsional) |
| `BITESHIP_ORIGIN_PHONE` | Nomor telepon origin (opsional) |
| `BITESHIP_ORIGIN_EMAIL` | Email origin (opsional) |
| `FRONTEND_URL` | URL frontend (default: `http://localhost:3000`) |
| `PORT` | Port backend (default: `3001`) |

**Frontend** - buat `frontend/.env.local`:
```bash
cp frontend/.env.example frontend/.env.local
```

| Variable | Keterangan |
|---|---|
| `NEXT_PUBLIC_SUPABASE_URL` | URL project Supabase |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Supabase anonymous key |
| `SUPABASE_SERVICE_ROLE_KEY` | Service role key untuk server-side (opsional) |
| `NEXT_PUBLIC_API_URL` | URL backend API (default: `http://localhost:3001`) |
| `NEXT_PUBLIC_MIDTRANS_CLIENT_KEY` | Client key Midtrans untuk Snap |
| `NEXT_PUBLIC_MIDTRANS_ENV` | `sandbox` atau `production` |
| `NEXT_PUBLIC_CF_BEACON_TOKEN` | Cloudflare Web Analytics token (opsional) |
| `INDEXNOW_KEY` | IndexNow API key (opsional) |
| `INDEXNOW_SECRET` | Secret untuk proteksi endpoint IndexNow (opsional) |

### 4. Jalankan
```bash
# Terminal 1 - Backend (port 3001)
cd backend
npm run start:dev

# Terminal 2 - Frontend (port 3000)
cd frontend
npm run dev
```

### 5. Build Production
```bash
# Frontend
cd frontend
npm run build
npm start

# Backend
cd backend
npm run build
npm run start:prod
```

---

## 📄 Lisensi

Proyek ini dibuat untuk keperluan skripsi dan tidak tersedia untuk distribusi komersial.

© 2026 Rahmat RohmatDoni - Fakultas Ilmu Komputer, Prodi Sistem Informasi Bisnis
