# 🍪 DapoerDjawa

**Implementasi Algoritma FP-Growth Untuk Rekomendasi Bundling Produk Kue Kering Pada Sistem Single-Merchant UMKM DapoerDjawa**

Skripsi oleh **Rahmat RohmatDoni**

**Website:** [www.dapoerdjawa.my.id](https://www.dapoerdjawa.my.id)

---

## 📖 Deskripsi

Sistem penjualan online single-merchant untuk UMKM DapoerDjawa yang menjual 12 jenis kue kering khas hari raya: **Nastar Classic**, **Putri Salju**, **Cookies Cokelat**, **Kastengel Keju**, **Cookies Cokelat & Vanila**, **Nastar Daun**, **Nastar Keranjang**, **Kue Kacang**, **Sagu Keju**, **Lidah Kucing**, **Semprit Bunga**, dan **Semprit Panjang** - yang biasa hadir di momen spesial seperti Lebaran, Imlek, Natal, dan acara perayaan lainnya. Sistem ini mengimplementasikan **algoritma FP-Growth** untuk menganalisis pola pembelian pelanggan dan menghasilkan **rekomendasi bundling produk** secara otomatis berdasarkan association rules.

## 🧠 Implementasi Algoritma FP-Growth

### Alur Kerja Algoritma

1. **Scan 1 — Hitung Frekuensi Item:** Menghitung kemunculan setiap produk dari seluruh transaksi yang berstatus `delivered`
2. **Filter Item Frequent:** Menyaring item yang memenuhi threshold `minSupport`
3. **Scan 2 — Urutkan Transaksi:** Setiap transaksi difilter dan diurutkan berdasarkan frekuensi (descending)
4. **Bangun FP-Tree:** Menyisipkan setiap transaksi sebagai path dari root, prefix yang sama digabung (count bertambah)
5. **Header Table:** Memetakan setiap item frequent ke linked list node-nya di FP-Tree
6. **Mining — Conditional Pattern Base:** Untuk setiap item, kumpulkan prefix path dan hitung frekuensi conditional untuk membentuk frequent 2-itemset
7. **Deduplikasi Frequent 2-Itemset:** Pasangan item diurutkan dan deduplikasi
8. **Generate Association Rules:** Untuk setiap pasangan `(A, B)`:
   - `support = jumlah_pasangan / total_transaksi`
   - `confidence(A→B) = jumlah_pasangan / frekuensi(A)`
   - Rule disimpan jika confidence ≥ threshold `minConfidence`

### Parameter

| Parameter | Default | Range | Keterangan |
|---|---|---|---|
| `minSupport` | 0.05 (5%) | 1% - 50% | Minimum frekuensi kemunculan item |
| `minConfidence` | 0.3 (30%) | 10% - 100% | Minimum tingkat kepercayaan rule |

### Penerapan Rekomendasi

| Lokasi | Cara Kerja |
|---|---|
| **Halaman Produk** | Menampilkan "Sering Dibeli Bersamaan" berdasarkan rules produk tersebut, diurutkan confidence tertinggi |
| **Halaman Keranjang** | Menampilkan saran bundling dari seluruh produk di keranjang, filter stok, deduplikasi, top 6 rekomendasi |
| **Dashboard Owner** | Visualisasi interaktif 8 langkah FP-Growth, kartu bundling rules, dan ekspor PDF laporan |

### Visualisasi FP-Growth (Dashboard)

Dashboard owner menyediakan visualisasi interaktif 8 tahap proses FP-Growth:
- 📊 Tabel frekuensi item & item frequent
- 📋 Ordered transactions
- 🌳 Struktur FP-Tree (tree viewer)
- 📑 Header table
- 🔍 Conditional pattern base
- 🔗 Frequent 2-itemset
- 📐 Association rules dengan nilai support & confidence

---

## ✨ Fitur Sistem

### 🛍️ Customer
- 🏪 Katalog produk kue kering dengan pencarian & filter
- 🛒 Keranjang belanja dengan saran bundling otomatis (FP-Growth)
- 🎟️ Sistem kode promo
- 💳 Pembayaran online via Midtrans Snap
- 🚚 Pilih kurir & ongkir real-time via Biteship (JNE, SiCepat, J&T, dll.)
- 📦 Tracking resi pengiriman
- ⭐ Review & rating produk
- 📋 Riwayat pesanan
- 👤 Profil akun

### 🛠️ Admin
- 📝 Dashboard manajemen pesanan (lihat, update status)
- 📦 Manajemen katalog produk (CRUD)
- 🚛 Buat order pengiriman via Biteship
- 🛡️ Moderasi review (balas & hapus)

### 👑 Owner
- 🔄 Semua fitur admin, ditambah:
- 📊 Dashboard analitik bisnis (pendapatan, grafik, top produk)
- 🧠 Panel FP-Growth dengan parameter yang dapat disesuaikan (minSupport & minConfidence)
- 📈 Visualisasi interaktif proses FP-Growth (8 langkah)
- 🎯 Kartu rekomendasi bundling produk
- 📄 Ekspor laporan PDF (termasuk section bundling FP-Growth)
- ⚙️ Pengaturan toko (banner, promo)
- 👥 Manajemen akun admin (invite, edit, demote)

### 🔐 Autentikasi
- 🔑 Login & register (email/password + Google OAuth via Supabase)
- 🔄 Reset & update password
- ✉️ Sistem invite admin (owner-only)
- 🏷️ 3 role: `user` (customer), `admin`, `owner`

---

## 🛠️ Tech Stack

### Frontend
| Teknologi | Keterangan |
|---|---|
| Next.js 16 | App Router, React Server Components |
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
| browser-image-compression | Kompresi gambar upload |
| Sonner & React Hot Toast | Notifikasi |

### Backend
| Teknologi | Keterangan |
|---|---|
| NestJS 11 | Framework REST API (Express) |
| TypeScript 5 | Type safety |
| Supabase JS | Database (PostgreSQL) & auth server-side |
| Midtrans | Payment gateway |
| Biteship | Shipping & logistics API |
| Helmet | HTTP security headers |
| @nestjs/throttler | Rate limiting |
| class-validator | Request validation |

### Deployment
| Layer | Platform |
|---|---|
| Frontend | Vercel |
| Backend | Render |
| Database | Supabase (PostgreSQL) |

---

## 🏗️ Struktur Project

```
DapoerDjawa/
├── frontend/                          # Next.js 16 (App Router)
│   ├── app/
│   │   ├── (auth)/                    # Login, register, profile, reset password
│   │   ├── (shop)/
│   │   │   ├── cart/                  # Keranjang + saran bundling FP-Growth
│   │   │   ├── checkout/              # Checkout + pilih kurir + pembayaran
│   │   │   ├── product/[id]/          # Detail produk + rekomendasi FP-Growth
│   │   │   └── orders/               # Riwayat pesanan + tracking
│   │   ├── (legal)/                   # Syarat ketentuan, kebijakan retur
│   │   ├── dashboard/                 # Dashboard owner/admin
│   │   │   └── components/
│   │   │       ├── fp-growth.ts       # Algoritma FP-Growth
│   │   │       ├── tabs/
│   │   │       │   ├── OverviewTab.tsx              # Analitik + panel FP-Growth
│   │   │       │   ├── FpGrowthVisualization.tsx     # Visualisasi 8 langkah
│   │   │       │   ├── OrdersTab.tsx                # Manajemen pesanan
│   │   │       │   ├── ProductsTab.tsx              # Manajemen produk
│   │   │       │   └── SettingsTab.tsx              # Pengaturan toko
│   │   │       └── ...
│   │   └── invite/                    # Halaman invite admin
│   ├── components/                    # Komponen reusable (Navbar, UI, dll.)
│   └── lib/                           # Supabase client, utils
│
├── backend/                           # NestJS 11 (REST API)
│   └── src/
│       └── modules/
│           ├── analytics/             # FP-Growth algorithm & rekomendasi
│           ├── biteship/              # Shipping & webhook handler
│           ├── payment/               # Midtrans payment & webhook
│           ├── shipping/              # Ongkir & area lookup
│           └── ...
│
└── README.md
```

---

---

## 📚 Referensi Akademis

Implementasi sistem ini mengadaptasi metode dari:

**Tjandra, E., & Liliana. (2025).** _Product bundling and substitution recommendation system: Facilitating marketing improvement strategy of retail business_. AITI: Jurnal Teknologi Informasi, **22**(1), 29–45.

**Link:** [https://ejournal.uksw.edu/aiti/article/view/12908](https://ejournal.uksw.edu/aiti/article/view/12908)

Penelitian tersebut mengimplementasikan algoritma **Apriori** untuk menentukan pasangan produk yang sering dibeli bersamaan dan metode **TOPSIS** untuk rekomendasi produk substitusi. Sistem DapoerDjawa mengadaptasi pendekatan tersebut dengan menggunakan **FP-Growth** sebagai alternatif yang lebih efisien dalam membangun FP-Tree untuk dataset transaksi besar, serta fokus pada rekomendasi bundling tanpa fitur substitusi produk.

---

## 🚀 Setup & Instalasi

### Prasyarat
- Node.js v20+
- npm atau pnpm

### 1. Clone repo
```bash
git clone https://github.com/user/DapoerDjawa.git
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

**Backend** — buat `backend/.env` dari template:
```bash
cp backend/.env.example backend/.env
```

| Variable | Keterangan |
|---|---|
| `SUPABASE_URL` | URL project Supabase |
| `SUPABASE_ANON_KEY` | Supabase anonymous key |
| `SUPABASE_SERVICE_ROLE_KEY` | Supabase service role key |
| `MIDTRANS_SERVER_KEY` | Server key Midtrans |
| `MIDTRANS_IS_PRODUCTION` | Set `true` untuk production Midtrans (opsional, default: sandbox) |
| `BITESHIP_API_KEY` | API key Biteship |
| `BITESHIP_WEBHOOK_SECRET` | Webhook signature secret (opsional) |
| `BITESHIP_ORIGIN_AREA_ID` | Area ID origin pengiriman |
| `BITESHIP_ORIGIN_ADDRESS` | Alamat origin pengiriman (opsional, default: `DapoerDjawa`) |
| `BITESHIP_ORIGIN_PHONE` | Nomor telepon origin (opsional) |
| `BITESHIP_ORIGIN_EMAIL` | Email origin (opsional) |
| `FRONTEND_URL` | URL frontend (opsional, default: `http://localhost:3000`) |
| `PORT` | Port backend (opsional, default: `3001`) |

**Frontend** — buat `frontend/.env.local`:
```env
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
NEXT_PUBLIC_API_URL=http://localhost:3001
NEXT_PUBLIC_MIDTRANS_CLIENT_KEY=your-midtrans-client-key
NEXT_PUBLIC_MIDTRANS_ENV=sandbox
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key
```

| Variable | Keterangan |
|---|---|
| `NEXT_PUBLIC_SUPABASE_URL` | URL project Supabase |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Supabase anonymous key |
| `NEXT_PUBLIC_API_URL` | URL backend API (default: `http://localhost:3001`) |
| `NEXT_PUBLIC_MIDTRANS_CLIENT_KEY` | Client key Midtrans untuk Snap |
| `NEXT_PUBLIC_MIDTRANS_ENV` | `sandbox` atau `production` |
| `SUPABASE_SERVICE_ROLE_KEY` | Service role key untuk server-side dashboard (opsional, fallback ke anon key) |

### 4. Jalankan
```bash
# Terminal 1 — Backend (port 3001)
cd backend
npm run start:dev

# Terminal 2 — Frontend (port 3000)
cd frontend
npm run dev
```

## 📦 Build Production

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
