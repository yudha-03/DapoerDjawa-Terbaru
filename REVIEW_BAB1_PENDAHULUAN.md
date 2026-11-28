# REVIEW BAB I — PENDAHULUAN
## Skripsi: Implementasi Algoritma FP-Growth untuk Rekomendasi Bundling Produk pada Sistem Single-Merchant E-Commerce UMKM DapoerDjawa

**Reviewer:** AI Academic Reviewer (PhD-level rigor, adapted untuk konvensi skripsi S1 Indonesia)
**Tanggal:** 26 November 2026
**Paradigma:** STEM / Teknis (Sistem Informasi — pengembangan sistem + penerapan algoritma)

---

## Ringkasan

| Severity | Jumlah |
|----------|--------|
| CRITICAL | 1 |
| MAJOR    | 7 |
| MINOR    | 9 |

### Top 3 Perbaikan Prioritas

1. **[CRITICAL]** Paragraf 8 Latar Belakang (311 kata, 13 kalimat) harus dipecah menjadi 2–3 paragraf agar kajian pustaka, gap, dan solusi tidak tercampur dalam satu blok besar yang sulit diikuti pembaca.
2. **[MAJOR]** Tujuan 1 menambahkan cakupan UI/UX ("menyajikan tampilan yang memudahkan pembeli") yang tidak ada dalam Rumusan Masalah 1 — alignment RQ↔Tujuan wajib simetris.
3. **[MAJOR]** Gap statement terlalu sempit karena menumpuk 5+ kondisi spesifik (arsitektur + tech stack + payment + shipping + dashboard) — reviewer akan menilai ini sebagai "gap buatan" (*fabricated gap*), bukan gap penelitian yang substantif.

---

## Dimensi 1: Macro Logic (Alur Logika Makro)

**Alur yang diharapkan:** Konteks Usaha → Kondisi Ideal → Kondisi Nyata → Bukti → Kesenjangan → Dampak → Kajian Pustaka & Gap → Solusi

| No | Temuan | Kutipan | Severity | Saran Perbaikan |
|----|--------|---------|----------|-----------------|
| 1.1 | Paragraf 8 (kajian pustaka + gap + solusi) terlalu panjang: 311 kata, ~13 kalimat. Menggabungkan penjelasan algoritma, 10 referensi, dan gap statement dalam satu paragraf membuat pembaca kehilangan alur. | "Berdasarkan permasalahan tersebut, diperlukan sebuah sistem … Dari kesepuluh penelitian tersebut, belum ada yang membangun …" | **CRITICAL** | Pecah menjadi 3 paragraf: (a) pengantar FP-Growth + perbandingan Apriori, (b) rangkuman 10 penelitian terdahulu + gap statement, (c) solusi yang ditawarkan. |
| 1.2 | Gap statement menumpuk 5+ syarat konjungtif: (1) UMKM makanan olahan, (2) FP-Growth embedded di backend, (3) arsitektur modern Next.js + NestJS, (4) BI Dashboard, (5) Midtrans, (6) Biteship. Reviewer akan berargumen: "Tentu saja belum ada yang menggabungkan persis semua komponen ini — itu bukan gap, itu resep spesifik." | "belum ada yang membangun sistem single-merchant e-commerce untuk UMKM makanan olahan yang mengintegrasikan FP-Growth langsung di dalam backend dengan arsitektur modern (Next.js dan NestJS), dilengkapi Business Intelligence Dashboard … serta menggunakan Midtrans dan Biteship … dalam satu platform terpadu." | **MAJOR** | Fokuskan gap pada 2 dimensi utama yang benar-benar substantif: (1) FP-Growth masih dijalankan di luar sistem penjualan (gap arsitektural), (2) belum ada yang menerapkannya pada UMKM makanan olahan kue kering. Midtrans dan Biteship adalah fitur implementasi, bukan gap penelitian — cukup sebut di paragraf solusi. |
| 1.3 | Bukti triangulasi ketiga ("dari sisi biaya, setiap transaksi di marketplace dikenakan berbagai potongan …") bukan sumber bukti terpisah, melainkan klaim umum tentang ekonomi marketplace. Tidak menyebut sumber data spesifik (rincian fee, bukti potongan, kebijakan resmi platform). | "Ketiga, dari sisi biaya, setiap transaksi di marketplace dikenakan berbagai potongan berupa komisi platform, biaya layanan, dan biaya promosi, ditambah lagi Pajak Pertambahan Nilai sebesar sebelas persen." | **MAJOR** | Perkuat dengan bukti konkret: (a) tampilan rincian biaya dari dashboard Shopee Seller Centre, atau (b) kutip kebijakan resmi tarif Shopee/Tokopedia (dengan URL/tahun), atau (c) tunjukkan perhitungan perbandingan harga jual vs harga bersih yang diterima DapoerDjawa. Jika memungkinkan, sertakan lampiran bukti potongan. |
| 1.4 | Klaim "PPN sebesar sebelas persen" tidak disertai sitasi. Meskipun umum diketahui, dalam konteks akademis klaim kebijakan fiskal memerlukan rujukan ke regulasi (UU HPP 2021 atau Peraturan Menteri Keuangan terkait). | "Pajak Pertambahan Nilai sebesar sebelas persen" | **MINOR** | Tambahkan sitasi: "(UU No. 7 Tahun 2021 tentang HPP)" atau sebutkan "sesuai ketentuan perpajakan yang berlaku per 1 April 2022." |
| 1.5 | Alur logika Latar Belakang secara keseluruhan sudah lengkap: Konteks → Ideal → Realita → Bukti → Kesenjangan → Dampak → Kajian Pustaka → Solusi. Ini *flowchart* yang baik dan jarang ditemukan pada draft skripsi pertama. | — | ✅ Baik | Pertahankan. |

---

## Dimensi 2: Writing Details (Detail Penulisan)

| No | Temuan | Kutipan | Severity | Saran Perbaikan |
|----|--------|---------|----------|-----------------|
| 2.1 | Kata "menggerus" dipakai dua kali di paragraf yang berdekatan (paragraf 4 dan paragraf 4 bagian akhir), membuat kesan *copy-paste* atau keterbatasan kosakata. | "biaya berjualan di marketplace semakin **menggerus** keuntungan" … "semakin **menggerus** margin keuntungan usaha rumahan" | **MINOR** | Ganti salah satu: "memangkas margin keuntungan" atau "mengurangi keuntungan bersih". |
| 2.2 | Kata "berbagai" digunakan minimal 7 kali di seluruh BAB 1 (berbagai varian, berbagai momen, berbagai tempat, berbagai potongan, berbagai platform, berbagai bidang, berbagai tempat). Frekuensi ini berlebihan dan terasa monoton. | Multiple instances throughout | **MINOR** | Variasikan: "bermacam-macam", "beragam", "sejumlah", "beberapa", atau hapus jika konteks sudah jelas tanpanya. |
| 2.3 | Paragraf penutup Latar Belakang (paragraf 9) merupakan paragraf terpanjang kedua (~154 kata) dan mengulang informasi yang sudah disebut di paragraf sebelumnya: tech stack, cara kerja FP-Growth, komponen sistem. | "FP-Growth ditanamkan langsung di sisi backend menggunakan NestJS untuk memproses data transaksi … kemudian hasilnya ditampilkan melalui Business Intelligence Dashboard di sisi frontend menggunakan Next.js" — informasi ini sudah ada di paragraf 8. | **MAJOR** | Ringkas paragraf penutup menjadi pernyataan solusi tanpa mengulang detail teknis. Cukup: "Oleh karena itu, penelitian ini mengembangkan website single-merchant e-commerce untuk DapoerDjawa yang mengintegrasikan FP-Growth di dalam backend untuk menghasilkan rekomendasi bundling, dengan hasil analisis ditampilkan melalui BI Dashboard." Detail tech stack sudah cukup di paragraf sebelumnya dan di Batasan Masalah. |
| 2.4 | Tujuan 1 terlalu panjang — satu kalimat dengan 42 kata. Sulit dipahami dalam satu kali baca. | "Membangun website penjualan single-merchant e-commerce untuk DapoerDjawa yang mampu menyimpan data pesanan secara digital dan terstruktur serta menyajikan tampilan yang memudahkan pembeli dalam memilih produk dan menyelesaikan proses belanja." | **MINOR** | Pecah menjadi dua komponen yang lebih ringkas, atau hapus bagian UI/UX yang tidak ada di RQ1. |
| 2.5 | Manfaat Penelitian butir "b. Bagi Sistem yang Dibangun" bukan kategori penerima manfaat yang lazim dalam konvensi skripsi Indonesia. Sistem bukan subjek yang "menerima manfaat" — ini antropomorfisasi. | "b. Bagi Sistem yang Dibangun — Sistem yang dihasilkan mampu mencatat pesanan secara digital …" | **MAJOR** | Ganti dengan kategori yang lazim: "b. Bagi Pihak Pengelola" atau "b. Secara Praktis", dan framing-nya berupa apa yang bisa dilakukan oleh pemilik/admin berkat sistem ini. Atau gabungkan isinya ke butir (c). |
| 2.6 | Transisi antar-paragraf sudah menggunakan penanda yang baik: "Idealnya", "Pada kenyataannya", "Bukti mengenai", "Dari uraian di atas", "Permasalahan ini berdampak", "Berdasarkan permasalahan tersebut", "Oleh karena itu". | — | ✅ Baik | Pertahankan pola ini. |

---

## Dimensi 3: Grammar & Style (Tata Bahasa & Gaya Bahasa Indonesia)

| No | Temuan | Kutipan | Severity | Saran Perbaikan |
|----|--------|---------|----------|-----------------|
| 3.1 | Frasa "tanpa perlu mengecek satu per satu semua kemungkinan kombinasi" terlalu informal/colloquial untuk register akademis. | "… lalu menemukan produk-produk yang sering dibeli bersamaan tanpa perlu mengecek satu per satu semua kemungkinan kombinasi." | **MINOR** | Ganti: "tanpa perlu membangkitkan seluruh kandidat kombinasi secara eksplisit" atau "tanpa melakukan enumerasi seluruh kemungkinan kombinasi." |
| 3.2 | Frasa "mencari-cari di berbagai tempat" terlalu informal. | "… dapat dilihat kapan saja tanpa perlu mencari-cari di berbagai tempat." | **MINOR** | Ganti: "tanpa harus menelusuri data di banyak sumber secara terpisah." |
| 3.3 | Kata "tempat" digunakan untuk merujuk pada platform/kanal penjualan ("tiga tempat yang terpisah, yaitu Shopee, Tokopedia, dan WhatsApp"). Secara teknis, Shopee, Tokopedia, dan WhatsApp bukan "tempat" — lebih tepat disebut "kanal penjualan" atau "platform". | "… melalui tiga tempat yang terpisah, yaitu Shopee, Tokopedia, dan WhatsApp" | **MINOR** | Ganti "tempat" dengan "kanal penjualan" atau "platform penjualan." |
| 3.4 | Penggunaan "dibundling" (paragraf 6) tidak sesuai PUEBI — kata serapan asing yang belum baku tidak dapat diberi prefiks di-. | "… termasuk menentukan produk mana yang cocok dibundling" | **MINOR** | Ganti: "dijadikan paket bundling" atau "dipaketkan dalam bundling." |
| 3.5 | Konsistensi istilah: paragraf 2 menyebut "penambangan data", tetapi istilah "data mining" atau "penambangan data" hanya muncul sekali. Jika istilah ini penting (dan memang penting untuk FP-Growth), sebaiknya diperkenalkan lebih awal dan digunakan konsisten. | "FP-Growth merupakan teknik penambangan data yang bekerja …" | **MINOR** | Perkenalkan istilah lengkap saat pertama kali muncul: "teknik penambangan data (*data mining*)" dengan padanan bahasa Inggris di dalam kurung untuk kejelasan. |

---

## Dimensi 4: Banned Patterns (Pola Terlarang)

| No | Temuan | Kutipan | Severity | Saran Perbaikan |
|----|--------|---------|----------|-----------------|
| 4.1 | Tidak ditemukan kata-kata bernada AI (*innovative, transformative, superior, unprecedented*, dsb.) dalam seluruh teks BAB 1. | — | ✅ Bersih | Pertahankan register netral ini. |
| 4.2 | Tidak ditemukan em-dash (—) maupun en-dash (–) yang disalahgunakan. | — | ✅ Bersih | — |
| 4.3 | Tidak ditemukan *overclaim* eksplisit ("pertama kali", "satu-satunya", "terbaik"). Klaim gap menggunakan "belum ada yang" — dikualifikasi oleh konteks 10 jurnal yang ditelaah. | — | ✅ Bersih | Untuk kehati-hatian, ubah "belum ada yang" menjadi "belum ditemukan dalam literatur yang ditelaah" agar tidak menjadi klaim absolut. |

---

## Dimensi 5: Section-by-Section (Per Sub-Bab)

### 5.1 Latar Belakang (1.1)

| No | Temuan | Kutipan | Severity | Saran Perbaikan |
|----|--------|---------|----------|-----------------|
| 5.1.1 | Alur narasi sudah mengikuti pola baku skripsi: fenomena → kondisi ideal → kondisi nyata → bukti → kesenjangan → dampak → solusi. Ini sangat baik. | — | ✅ Baik | Pertahankan. |
| 5.1.2 | 10 sitasi jurnal disebut, semuanya di satu paragraf besar (paragraf 8). Penyebutan naratif berbentuk daftar beruntun tanpa pengelompokan ("Fariz et al. (2025) …, Rafly et al. (2024) …, Wahyuningsih dan Prasetyaningrum (2023) …") — terasa seperti *name-dropping* tanpa analisis komparatif. | "Fariz et al. (2025) menemukan 11 aturan … Rafly et al. (2024) menemukan 9 aturan … Wahyuningsih dan Prasetyaningrum (2023) mendapatkan 29 aturan …" | **MAJOR** | Kelompokkan penelitian terdahulu berdasarkan kategori: (a) penelitian FP-Growth yang berdiri sendiri (5 jurnal — Fariz, Rafly, Wahyuningsih, Ramadhan, Christy), (b) penelitian FP-Growth terintegrasi sistem (1 jurnal — Herlambang), (c) penelitian pendukung tech stack (3 jurnal — Azahra, Ihalauw, Septiani). Sebutkan pola temuan, bukan hanya jumlah aturan. |
| 5.1.3 | Semua sitasi jurnal muncul hanya di satu paragraf. Paragraf 1–7 tidak memiliki sitasi sama sekali (selain paragraf 4 yang menyebut "PPN sebelas persen" tanpa sitasi). | Paragraf 1–7 | **MAJOR** | Tambahkan 1–2 sitasi pendukung di bagian awal untuk memperkuat klaim: (a) paragraf 1 bisa merujuk data BPS tentang jumlah UMKM/pertumbuhan e-commerce, (b) paragraf 4 bisa merujuk kebijakan tarif marketplace resmi atau laporan biaya transaksi. |

### 5.2 Rumusan Masalah (1.2)

| No | Temuan | Kutipan | Severity | Saran Perbaikan |
|----|--------|---------|----------|-----------------|
| 5.2.1 | 3 rumusan masalah dengan format "Bagaimana …?" — sesuai konvensi skripsi SI. | — | ✅ Baik | — |
| 5.2.2 | RQ1 menyebut "mencatat setiap pesanan secara terstruktur" tetapi Tujuan 1 memperluas ke "menyajikan tampilan yang memudahkan pembeli dalam memilih produk dan menyelesaikan proses belanja." Cakupan Tujuan lebih luas dari RQ → asymmetry. | RQ1 vs T1 (lihat detail di bawah) | **MAJOR** | Pilih salah satu: (a) tambahkan aspek UI/UX ke RQ1: "… yang dapat mencatat pesanan secara terstruktur dan memudahkan proses belanja bagi pelanggan", ATAU (b) hapus bagian UI/UX dari Tujuan 1 agar simetris. |

### 5.3 Batasan Masalah (1.3)

| No | Temuan | Kutipan | Severity | Saran Perbaikan |
|----|--------|---------|----------|-----------------|
| 5.3.1 | 6 butir batasan — lengkap dan mencakup: objek, data, algoritma + parameter, tech stack, peran pengguna, pengecualian. | — | ✅ Baik | — |
| 5.3.2 | Batasan butir 2 menyebut "876 transaksi" — angka ini harus konsisten di seluruh dokumen (BAB III, BAB IV). Pastikan jumlah ini sudah final. | "Data yang digunakan mencakup transaksi penjualan periode Oktober 2025 sampai dengan Oktober 2026 sebanyak 876 transaksi." | **MINOR** | Verifikasi bahwa 876 adalah jumlah total transaksi (termasuk batal/refund) atau hanya yang completed. Jika 876 total dan FP-Growth hanya memproses yang completed, sebutkan pembedaan ini di batasan atau di BAB III. |
| 5.3.3 | Batasan butir 6 menyebut "tidak membahas perbandingan dengan algoritma lain" — ini defensif tetapi perlu. Namun, tidak menyebutkan batasan pengujian (black-box testing? UAT?). | "Penelitian ini tidak membahas perbandingan dengan algoritma lain …" | **MINOR** | Pertimbangkan menambahkan batasan tentang metode pengujian: "Pengujian sistem menggunakan metode black-box testing" (jika memang itu rencananya). |

### 5.4 Tujuan Penelitian (1.4)

| No | Temuan | Kutipan | Severity | Saran Perbaikan |
|----|--------|---------|----------|-----------------|
| 5.4.1 | Jumlah tujuan = 3, sama dengan jumlah RQ. Mapping 1:1 secara garis besar ada. | — | ✅ Baik | — |
| 5.4.2 | Tujuan 2 menyebut "minimum support 3% serta minimum confidence 50%" tetapi tidak menyebut lift > 1,0 — padahal di Batasan Masalah butir 3, lift > 1,0 disebut. Inkonsistensi internal. | T2: "… berdasarkan nilai minimum support 3% serta minimum confidence 50%" vs Batasan 3: "… lift ratio lebih dari 1,0" | **MAJOR** | Tambahkan "serta lift ratio di atas 1,0" di Tujuan 2, ATAU hapus detail parameter dari Tujuan dan cukup merujuk "sesuai parameter yang ditetapkan pada Batasan Masalah." |

### 5.5 Manfaat Penelitian (1.5)

| No | Temuan | Kutipan | Severity | Saran Perbaikan |
|----|--------|---------|----------|-----------------|
| 5.5.1 | Kategori "b. Bagi Sistem yang Dibangun" tidak lazim — sistem bukan entitas penerima manfaat. Konvensi skripsi Indonesia biasanya: (a) Bagi Ilmu Pengetahuan/Akademis, (b) Bagi Pihak Terkait/Praktis, atau (a) Teoritis, (b) Praktis. | "b. Bagi Sistem yang Dibangun" | **MAJOR** (sudah dihitung di Dimensi 2 — 2.5) | Lihat saran 2.5. |
| 5.5.2 | Isi manfaat sudah spesifik dan tidak terlalu *generic*. Poin (c) menyebutkan manfaat konkret bagi pemilik (dashboard, rekomendasi bundling) dan pelanggan (kemudahan belanja, pembayaran, pelacakan). | — | ✅ Baik | Pertahankan. |

---

## Dimensi 6: Konsistensi Istilah Teknis

| No | Temuan | Kutipan | Severity | Saran Perbaikan |
|----|--------|---------|----------|-----------------|
| 6.1 | "single-merchant e-commerce" digunakan 7 kali secara konsisten tanpa variasi. Ini baik untuk konsistensi tetapi sedikit repetitif. | Multiple instances | **MINOR** (tidak perlu diubah, konsistensi lebih penting) | Setelah definisi pertama, sesekali bisa disingkat "platform penjualan mandiri" untuk variasi, lalu kembali ke istilah penuh. |
| 6.2 | Istilah "FP-Growth" digunakan 11 kali — konsisten, selalu dengan huruf kapital dan tanda hubung yang benar. | — | ✅ Baik | — |
| 6.3 | "Frequent Pattern Growth" hanya disebutkan sekali sebagai kepanjangan. Ini sudah cukup. | — | ✅ Baik | — |

---

## Pemeriksaan Tambahan

### RQ–Tujuan Alignment (Detail)

| RQ | Cakupan | Tujuan | Cakupan | Status |
|----|---------|--------|---------|--------|
| RQ1 | Membangun website + mencatat pesanan terstruktur | T1 | Membangun website + menyimpan data terstruktur + **menyajikan tampilan yang memudahkan pembeli** | ⚠️ T1 lebih luas |
| RQ2 | FP-Growth → frequent itemset + association rule → rekomendasi bundling | T2 | FP-Growth → produk sering dibeli bersama + aturan rekomendasi (min support 3%, min confidence 50%) + **tidak menyebut lift > 1,0** | ⚠️ Parameter tidak lengkap |
| RQ3 | Menyajikan rekomendasi melalui BI Dashboard | T3 | Menyajikan rekomendasi melalui BI Dashboard + dasar pengambilan keputusan | ✅ Simetris |

### Sitasi Jurnal Terdahulu — Pola Penyebutan

| Jurnal | Bidang | Jumlah Transaksi | Jumlah Aturan | Tool | Terintegrasi? |
|--------|--------|-----------------|---------------|------|---------------|
| Fariz et al. (2025) | Retail | 468.507 | 11 | — | ❌ |
| Rafly et al. (2024) | Kedai kopi | — | 9 | — | ❌ |
| Wahyuningsih & Prasetyaningrum (2023) | Kedai kopi | 2.336 | 29 | — | ❌ |
| Ramadhan et al. (2026) | UMKM kuliner | — | 2 | — | ❌ |
| Christy & Maryati (2026) | Bahan bangunan | 46.533 | 5 | — | ❌ |
| Herlambang & Susanto (2026) | Kebutuhan pokok | — | — | Laravel+Python | ✅ |
| Azahra et al. (2026) | Dashboard UMKM | — | — | — | Pendukung |
| Ihalauw & Putra (2025) | UMKM makanan | — | — | Next.js | Pendukung |
| Septiani & Susetyo (2026) | E-commerce | — | — | NestJS | Pendukung |
| Dewi et al. (2026) | — | — | — | — | Teori FP-Growth |

**Catatan:** 2 dari 5 jurnal inti FP-Growth ada di bidang kedai kopi — risiko reviewer komentar "redundan." Namun untuk BAB 1 ini sudah cukup. Diversifikasi lebih penting di BAB II (Tinjauan Pustaka).

---

## Skor Akhir

### **7 / 10**

**Justifikasi:** BAB 1 ini memiliki alur logika (flowchart) yang sangat baik — jarang skripsi S1 memiliki narasi selengkap ini dari konteks hingga solusi. Namun, terdapat 1 temuan CRITICAL (paragraf monster yang mencampur kajian pustaka, gap, dan solusi) dan 7 temuan MAJOR (gap statement terlalu sempit, bukti ketiga lemah, pengulangan informasi, alignment RQ-Tujuan tidak simetris, sitasi hanya terkumpul di satu paragraf, inkonsistensi parameter lift ratio, dan kategori manfaat tidak lazim). Semua temuan ini dapat diperbaiki dalam 2–3 hari kerja tanpa perlu menulis ulang keseluruhan bab.

---

## Rekomendasi

### **Butuh revisi moderat sebelum diajukan (2–3 hari kerja)**

**Langkah prioritas:**

1. **Pecah paragraf 8** menjadi 2–3 paragraf: (a) pengenalan FP-Growth + perbandingan Apriori, (b) rangkuman penelitian terdahulu (dikelompokkan per kategori) + gap, (c) posisi penelitian ini.
2. **Simetriskan RQ1 ↔ T1** — hapus cakupan UI/UX dari Tujuan 1 atau tambahkan ke RQ1.
3. **Perbaiki gap statement** — fokuskan pada 2 dimensi substantif (arsitektur embedded + domain UMKM makanan olahan), bukan tumpukan 5+ kondisi.
4. **Tambahkan lift > 1,0** di Tujuan 2 agar konsisten dengan Batasan Masalah butir 3.
5. **Perkuat bukti ketiga** — tambahkan sitasi/data konkret untuk klaim biaya marketplace.
6. **Ganti kategori manfaat "Bagi Sistem yang Dibangun"** menjadi "Bagi Pihak Pengelola" atau "Secara Praktis."
7. **Tambahkan 1–2 sitasi** di paragraf awal Latar Belakang (data BPS/studi e-commerce UMKM).
8. **Kurangi paragraf penutup** — hapus pengulangan detail teknis yang sudah disebut sebelumnya.
9. **Perbaikan minor:** "menggerus" → variasikan, "berbagai" → variasikan, "dibundling" → "dipaketkan", "mencari-cari" → formalkan, "tempat" → "kanal penjualan".

---

*Catatan: Pemeriksaan novelty verification dan citation completeness terhadap database ilmiah tidak dilakukan secara otomatis. Disarankan untuk memverifikasi ulang keberadaan dan akreditasi SINTA setiap jurnal yang dirujuk melalui sinta.kemdiktisaintek.go.id.*
