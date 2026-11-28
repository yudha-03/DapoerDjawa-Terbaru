# DapoerDjawa

**Implementasi Algoritma FP-Growth untuk Rekomendasi Bundling Produk pada Sistem Single-Merchant E-Commerce UMKM DapoerDjawa**

Skripsi oleh **Rahmat RohmatDoni** (NIM: 2413006) - Sistem Informasi Bisnis 5A, Fakultas Ilmu Komputer

**Website:** [www.dapoerdjawa.my.id](https://www.dapoerdjawa.my.id)

---

## Deskripsi

Sistem e-commerce single-merchant untuk UMKM DapoerDjawa yang menjual **12 jenis kue kering** khas hari raya, masing-masing tersedia dalam **2 varian** (300gr dan 500gr). Sistem mengimplementasikan **algoritma FP-Growth** untuk menganalisis pola pembelian dan menghasilkan **rekomendasi bundling produk** berdasarkan association rules (support, confidence, lift).

---

## Tech Stack

| Layer | Teknologi |
|---|---|
| Frontend | Next.js 16, React 19, TypeScript, Tailwind CSS 4, shadcn/ui |
| Backend | NestJS 11, TypeScript, Supabase (PostgreSQL) |
| Payment | Midtrans Snap |
| Shipping | Biteship API |
| Deployment | Vercel (frontend), Render (backend), Supabase (database), Cloudflare (DNS) |

---

## Fitur Utama

- Katalog produk, keranjang, checkout, pembayaran online, tracking pengiriman
- Rekomendasi bundling FP-Growth (halaman produk, keranjang, dashboard owner)
- Dashboard admin (pesanan, produk) dan owner (analitik, FP-Growth, pengaturan toko, audit log)
- Google OAuth + email/password, 3 role (customer, admin, owner)
- SEO (JSON-LD, sitemap, robots.txt, llms.txt, FAQ schema, OG image)

---

## FP-Growth

Algoritma berjalan di backend (`backend/src/modules/analytics/`):

| Parameter | Default |
|---|---|
| minSupport | 0.05 (5%) |
| minConfidence | 0.4 (40%) |
| maxRules | 10 |

Mendukung 2-itemset dan 3-itemset. Rekomendasi ditampilkan di halaman produk, keranjang, dan dashboard owner.

---

## Testing

- **198 unit tests** across **13 test suites** - backend (Jest)
- SEO regression check - frontend
- CI/CD via GitHub Actions (Node.js 22, SHA-pinned actions)

---

## Setup

```bash
git clone https://github.com/RahmatRohmatDoni/DapoerDjawa.git
cd DapoerDjawa

# Backend
cd backend
npm install
cp .env.example .env    # isi environment variables
npm run start:dev

# Frontend (terminal baru)
cd frontend
npm install
cp .env.example .env.local    # isi environment variables
npm run dev
```

---

## Lisensi

Proyek ini dibuat untuk keperluan skripsi dan tidak tersedia untuk distribusi komersial.

© 2026 Rahmat RohmatDoni - Fakultas Ilmu Komputer, Prodi Sistem Informasi Bisnis
