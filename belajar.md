# DapoerDjawa — Instruksi untuk AI Assistant

## Identitas Proyek

- **Judul Skripsi:** Implementasi Algoritma FP-Growth untuk Rekomendasi Bundling Produk pada Sistem Single-Merchant E-Commerce UMKM DapoerDjawa
- **Penulis:** Rahmat RohmatDoni (NIM: 2413006, Kelas: SIB5A)
- **Fakultas:** Ilmu Komputer
- **Program Studi:** Sistem Informasi
- **Konsentrasi:** Business Intelligence
- **Website:** https://dapoerdjawa.my.id

---

## Aturan Utama

1. **JANGAN langsung menjawab tugas** di folder `penyusunan skripsi/Tugas Yang Harus Diselesaikan/`. Tunggu sampai pengguna meminta secara eksplisit untuk menjawab tugas tertentu.
2. Ketika diminta menjawab, jawaban harus **berbasis data dari codebase dan dokumen skripsi** yang sudah dipelajari, bukan jawaban generik.
3. Jawaban harus **konsisten** dengan STEP 1-3, Tugas 1-3, dan 10 jurnal referensi.
4. **Pendekatan penelitian: Kualitatif** (wawancara semi-terstruktur, bukan kuesioner).
5. Pemilik DapoerDjawa adalah **perempuan** — gunakan "Ibu", bukan "Ibu/Bapak".
6. FP-Growth **hanya di backend** (`analytics.service.ts`). Frontend hanya menampilkan hasil via dashboard. Tidak ada "dual-layer", "fallback", atau "cadangan".
7. Sistem masih tahap **prototyping/development** — Midtrans dan Biteship masih sandbox.
8. Role "Customer" di dokumen skripsi = "user" di codebase database — disengaja, bukan bug.
9. **Bahasa:** Gunakan bahasa Indonesia formal mahasiswa. Tidak kaku, mudah dipahami. Hindari "kalau" (gunakan "apabila"), "feeling" (gunakan "intuisi"), "di mana-mana" (gunakan "di berbagai tempat").
10. **Jangan gunakan** tanda em dash "—" dalam tulisan — terkesan AI-generated.
11. **Jangan gunakan** titik koma ";" di dalam sel tabel — gunakan kalimat penuh.

---

## Yang Harus Dipelajari (Baca Seluruhnya)

Pelajari **keseluruhan codebase** dan **dokumen penyusunan skripsi** dengan urutan berikut:

### 1. Root Files
- `.gitignore`
- `README.md`
- `belajar.md` (file ini)

### 2. Config
- `.vscode/settings.json`

### 3. Backend (`backend/`)
Baca **semua** file source TypeScript di `backend/src/` secara rekursif:
- `main.ts`, `app.module.ts`
- `config/supabase.config.ts`
- `types/index.ts`
- `common/` — guards, filters, decorators
- `modules/admin/` — controller, service, DTO
- `modules/analytics/` — **PENTING: ini satu-satunya implementasi algoritma FP-Growth** — baca `analytics.service.ts` (termasuk perhitungan support, confidence, dan lift), `analytics.controller.ts`, dan semua DTO (`fp-growth.dto.ts`, `batch-recommendation.dto.ts`)
- `modules/biteship/` — shipping integration
- `modules/orders/` — order management
- `modules/payment/` — Midtrans payment gateway
- `modules/settings/` — store settings (banner, promo)
- `modules/shipping/` — shipping rates

Baca juga config: `package.json`, `tsconfig.json`, `nest-cli.json`, `.env.example`, `.gitignore`

### 4. Frontend (`frontend/`)
Baca **semua** file source di `frontend/` (kecuali `node_modules/` dan `.next/`):
- `lib/` — API client, Supabase config, utilities
- `types/` — TypeScript type definitions
- `components/` — reusable components (Navbar, UI, home)
- `app/layout.tsx`, `app/page.tsx`, `app/globals.css`
- `app/dashboard/` — **PENTING: dashboard owner yang menampilkan hasil FP-Growth dari backend**
  - `components/tabs/FpGrowthVisualization.tsx` — **visualisasi 8 langkah FP-Growth** (menampilkan hasil, bukan menghitung)
  - `components/tabs/OverviewTab.tsx` — analitik bisnis + kartu bundling dengan support, confidence, dan lift
  - `components/tabs/OrdersTab.tsx`, `ProductsTab.tsx`, `SettingsTab.tsx`
- `app/(auth)/` — login, register, profile, password management
- `app/(legal)/` — terms & conditions, return policy
- `app/(shop)/cart/` — **PENTING: `CartBundlingSuggestion.tsx` menggunakan rekomendasi FP-Growth**
- `app/(shop)/checkout/` — checkout flow dengan Midtrans + Biteship
- `app/(shop)/orders/` — order history + tracking
- `app/(shop)/product/[id]/` — **PENTING: `RelatedProducts.tsx` menampilkan rekomendasi FP-Growth**
- `app/invite/` — admin invitation

Baca juga config: `package.json`, `tsconfig.json`, `next.config.ts`, `vercel.json`

### 5. Penyusunan Skripsi (`penyusunan skripsi/`)

#### a. Jurnal (`Jurnal/`)
Baca semua **10 jurnal** PDF — ini referensi akademis penelitian:

| No | Penulis | Tahun | Topik | Mendukung RQ |
|----|---------|-------|-------|--------------|
| 1 | Azzahra, Fa'rifah & Lathifah | 2025 | Dashboard analitik penjualan UMKM (mobile, Android + Firebase) | RQ3 (Dashboard) |
| 2 | Fariz, Wahyuni & Sugata | 2025 | FP-Growth bundling toko retail (Flask) | RQ2 (FP-Growth) |
| 3 | Herlambang & Susanto | 2026 | FP-Growth terintegrasi e-commerce sembako (Laravel + Python) | RQ2 (FP-Growth) |
| 4 | Ihalauw & Putra | 2025 | Website e-commerce UMKM makanan (Next.js + Midtrans) | RQ1 (Arsitektur) |
| 5 | Rafly, Insani & Dzulkarnain | 2024 | FP-Growth bundling coffee shop (Python + Tableau) | RQ2 (FP-Growth) |
| 6 | Ramadhan et al. | 2026 | FP-Growth cross-selling UMKM kuliner (RapidMiner) | RQ2 (FP-Growth) |
| 7 | Picessa et al. | 2025 | FP-Growth bundling bengkel skuter (Python) | RQ2 (FP-Growth) |
| 8 | Christy & Maryati | 2026 | FP-Growth bundling toko bangunan (Python mlxtend) | RQ2 (FP-Growth) |
| 9 | Wahyuningsih & Prasetyaningrum | 2023 | FP-Growth pola pembelian coffee shop (RapidMiner) | RQ2 (FP-Growth) |
| 10 | Pratama, Susanti & Hermawan | 2025 | FP-Growth rekomendasi menu kedai kopi (Python) | RQ2 (FP-Growth) |

Komposisi: 8 jurnal FP-Growth (RQ2) + 1 jurnal dashboard UMKM (RQ3) + 1 jurnal arsitektur Next.js (RQ1). Semua SINTA 2-4, tahun 2023-2026.

#### b. Materi PPT (`Materi PPT/`)
Baca semua **9 file** presentasi — panduan metodologi penyusunan skripsi:
- Materi 01: Finding Your Research Direction
- Materi 02: Discovering the Real Research Problem
- Materi 03: Building Evidence for Your Problem
- Materi 04: Mapping the Research Landscape
- Materi 05: Finding the Research Gap
- Materi 06: Positioning Your Research
- Materi 07: Formulating Research Questions
- Materi 08: Building the Research Framework
- Panduan Strategis Skripsi SI

#### c. Template (`Template/`)
Baca template jurnal dan proposal skripsi (DOCX + PDF) — format acuan penulisan.

#### d. Langkah Langkah Penyusunan Skripsi (`Langkah Langkah Penyusunan Skripsi/`)
Baca **semua** file STEP 1-3 (DOCX + PDF):
- **STEP-1:** Soal & Jawaban kelayakan judul + Result nilai (skor 92/100)
- **STEP-2:** Pengajuan formal setelah judul dianggap layak (A-M: judul, masalah, litrev, gap, kontribusi, RQ, tujuan, kerangka, desain, data, analisis, matriks, daftar pustaka). Berisi 10 jurnal lengkap di daftar pustaka.
- **STEP-3:** BAB 1 Pendahuluan (1.1 Latar Belakang, 1.2 Rumusan Masalah, 1.3 Batasan Masalah, 1.4 Tujuan Penelitian, 1.5 Manfaat Penelitian). Identik dengan Tugas 2.

Ketiga STEP sudah 100% konsisten satu sama lain dan sesuai judul baru.

#### e. Tugas Yang Harus Diselesaikan (`Tugas Yang Harus Diselesaikan/`)
**Baca saja, JANGAN jawab tanpa diminta.** Ada 5 tugas:

| No | Tugas | Status | Keterangan |
|----|-------|--------|------------|
| 1 | Matriks Tinjauan Pustaka | ✅ Selesai | 10 jurnal, tabel sintesis 11 kolom, research gap 2 paragraf |
| 2 | Penyusunan BAB 1 | ✅ Selesai | 1.1-1.5, identik dengan STEP-3 |
| 3 | Desain Instrumen & Operasionalisasi Variabel | ✅ Selesai | 28 indikator, 32 pertanyaan wawancara, tabel keterkaitan |
| 4 | Praktikum Pengolahan & Analisis Data | ⏳ Belum | Butuh data penjualan dari wawancara dan pencatatan |
| 5 | Draf Artikel Jurnal siap submit | ⏳ Belum | Butuh hasil Tugas 4 |

#### f. Panduan Tambahan (`Tugas Yang Harus Diselesaikan/`)
- **Panduan_Mahasiswa_UTS_Research_Concept_Gate.docx** — Format pengumpulan UTS, presentasi 8 slide, checklist kelayakan judul. Status review: REWORK / MAJOR REVISION / MINOR REVISION / PROCEED.
- **Proposal_Defense_Kit.docx** — Panduan sesi defense proposal (7 menit presentasi, 8 menit tanya jawab, 3 menit keputusan). Format 8 slide. Reviewer quick check: Problem, Literature & Gap, RQ & Objective, Framework, Method, Feasibility.

---

## Konteks Teknis yang Harus Dipahami

### Arsitektur Sistem
- **Frontend:** Next.js 16 (App Router, React 19, TypeScript 5, Tailwind CSS 4, shadcn/ui)
- **Backend:** NestJS 11 (REST API, TypeScript 5)
- **Database:** PostgreSQL via Supabase
- **Payment:** Midtrans Snap (sandbox)
- **Shipping:** Biteship API (sandbox)
- **Deployment:** Frontend di Vercel, Backend di Render

Arsitektur **terpisah** (bukan monolitik). Frontend dan backend berkomunikasi via REST API. Ini jadi pembeda dari penelitian sebelumnya yang umumnya monolitik (Laravel, Flask).

### Algoritma FP-Growth (Inti Skripsi)
FP-Growth diimplementasikan **hanya di backend** (`backend/src/modules/analytics/analytics.service.ts`). Frontend **hanya menampilkan hasil** yang dikirim backend via API.

**8 Langkah FP-Growth yang divisualisasikan di dashboard:**
1. Tabel frekuensi item
2. Filter item frequent (berdasarkan minSupport)
3. Ordered transactions
4. Bangun FP-Tree
5. Header table
6. Conditional pattern base
7. Frequent itemset (2-itemset dan 3-itemset)
8. Association rules (support, confidence, dan lift)

**Parameter:** minSupport (default 5%, range 1-50%), minConfidence (default 30%, range 10-100%)

**Metrik output:** support, confidence, dan lift ratio. Lift > 1 berarti asosiasi positif (produk memang cenderung dibeli bersamaan). Data disimpan di tabel `fp_growth_rules` (termasuk kolom `lift`).

### Penerapan Rekomendasi FP-Growth
- **Halaman Produk** (`RelatedProducts.tsx`) — "Sering Dibeli Bersamaan"
- **Halaman Keranjang** (`CartBundlingSuggestion.tsx`) — saran bundling dari seluruh isi keranjang
- **Dashboard Owner** (`FpGrowthVisualization.tsx` + `OverviewTab.tsx`) — visualisasi interaktif 8 langkah + kartu bundling dengan support, confidence, dan lift + ekspor PDF

### 3 Role Pengguna
- **Customer** — belanja, bayar, tracking, review (di database disebut "user")
- **Admin** — kelola pesanan, pengiriman, moderasi review
- **Owner** — semua fitur admin + dashboard analitik + FP-Growth + pengaturan toko + manajemen admin

### 3 Research Questions
1. **RQ1:** Bagaimana membangun website penjualan single-merchant e-commerce yang dapat mencatat setiap pesanan secara terstruktur bagi UMKM DapoerDjawa?
2. **RQ2:** Bagaimana memanfaatkan algoritma FP-Growth untuk mengolah riwayat pembelian DapoerDjawa sehingga diperoleh frequent itemset dan association rule yang berguna sebagai acuan rekomendasi bundling?
3. **RQ3:** Bagaimana menyajikan rekomendasi bundling tersebut kepada pemilik melalui Business Intelligence Dashboard yang tergabung di dalam sistem?

### Research Gap
Integrasi FP-Growth sebagai embedded service di backend NestJS (bukan tools terpisah seperti RapidMiner/Python script), diterapkan pada UMKM single-merchant e-commerce, dengan Business Intelligence Dashboard terintegrasi yang menampilkan support, confidence, dan lift ratio. Belum ditemukan di literatur yang ditinjau.

### Batasan Masalah (5 poin)
1. Sistem dikembangkan khusus untuk satu penjual (single-merchant), bukan marketplace.
2. Algoritma yang digunakan hanya FP-Growth, tanpa perbandingan dengan algoritma lain.
3. Frequent itemset dibatasi pada 2-itemset dan 3-itemset.
4. Sistem memiliki tiga peran pengguna: Customer, Admin, dan Owner.
5. Pengujian dilakukan menggunakan metode black-box testing.

### Variabel Penelitian (Tugas 3)
1. **V1: Website Penjualan Single-Merchant E-Commerce (RQ1)** — 12 indikator, teori ISO 25010
2. **V2: Algoritma FP-Growth untuk Rekomendasi Bundling (RQ2)** — 10 indikator, teori Han et al. 2012
3. **V3: Business Intelligence Dashboard (RQ3)** — 6 indikator, teori Few 2009

---

## Cara Menjawab Tugas (Ketika Diminta)

- Gunakan **data dan fakta dari codebase** yang sudah dipelajari, bukan jawaban generik
- Sesuaikan jawaban dengan **konteks skripsi DapoerDjawa** (judul, masalah, metode, gap, kontribusi)
- Pastikan konsisten dengan isi **STEP 1-3** dan **Tugas 1-3** yang sudah final
- Rujuk **10 jurnal** di folder `Jurnal/` sebagai referensi akademis
- Ikuti **format dan kriteria penilaian** yang tertera di masing-masing soal tugas
- Gunakan **template** di folder `Template/` sebagai acuan format penulisan jika relevan
- Ikuti **panduan metodologi** dari materi PPT jika relevan
- Perhatikan **Panduan UTS** dan **Proposal Defense Kit** untuk format presentasi jika diminta
- Semua metrik FP-Growth harus menyebut **support, confidence, dan lift** (bukan hanya support dan confidence)
