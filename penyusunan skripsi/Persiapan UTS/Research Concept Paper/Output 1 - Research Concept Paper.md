# Research Concept Paper (Versi Ringkas)

**Nama:** Rahmat RohmatDoni
**NIM:** 2413006
**Kelas:** SIB5A

---

## 1. Candidate Title

Implementasi Algoritma FP-Growth untuk Rekomendasi Bundling Produk pada Sistem Single-Merchant E-Commerce UMKM DapoerDjawa

**Objek Penelitian:** UMKM DapoerDjawa, produsen dan penjual kue kering di Balikpapan yang beroperasi sejak tahun 2020.

**Konteks Penelitian:** Pengembangan sistem penjualan mandiri (single-merchant e-commerce) yang mengintegrasikan algoritma FP-Growth untuk menghasilkan rekomendasi bundling produk, disajikan melalui Business Intelligence Dashboard.

---

## 2. Research Background

<!-- DIUBAH: 3 paragraf panjang + 7 item terpisah (Evidence/Problem/Dampak/Pihak) digabung jadi 2 paragraf padat -->

DapoerDjawa merupakan UMKM yang memproduksi dan menjual kue kering sejak tahun 2020 di Balikpapan. Sampai saat ini, penjualan masih dilakukan melalui Shopee, Tokopedia, dan WhatsApp dengan pencatatan transaksi secara manual. Data pesanan tersebar di berbagai platform dan sulit ditelusuri. Dari sisi biaya, potongan marketplace dapat mencapai enam sampai empat belas persen dari harga jual, dan rencana pemungutan PPh Pasal 22 melalui marketplace mulai 1 November 2026 berpotensi menambah beban operasional. Selain itu, penyusunan paket bundling menjelang Lebaran atau Imlek masih berdasarkan intuisi pemilik, bukan berdasarkan data produk yang sering dibeli bersamaan.

Bukti pendukung masalah diperoleh melalui tiga sumber: (1) wawancara langsung dengan pemilik yang mengonfirmasi bahwa biaya marketplace memberatkan, pencatatan masih manual, dan bundling berdasarkan perkiraan, (2) observasi operasional yang menunjukkan belum adanya platform penjualan mandiri, dan (3) regulasi PPh Pasal 22 yang menjadi ancaman tambahan. Tanpa sistem yang terstruktur, pemilik tidak memiliki dasar data untuk menentukan bundling yang sesuai preferensi pelanggan, sementara margin keuntungan terus tergerus. Pihak yang terdampak meliputi pemilik sebagai pengambil keputusan, pelanggan yang membutuhkan kemudahan pemesanan, dan admin sebagai pengelola operasional.

---

## 3. Previous Research

<!-- DIUBAH: Paragraf panjang 858 char yang sebut angka detail tiap jurnal diringkas jadi pola umum -->

Dari 10 jurnal yang ditelaah, tujuh penelitian (Fariz, 2025; Rafly, 2024; Wahyuningsih, 2023; Ramadhan, 2026; Picessa, 2025; Christy, 2026; Pratama, 2025) menerapkan FP-Growth di berbagai sektor seperti toko retail, coffee shop, bengkel skuter, dan toko bahan bangunan. Seluruh penelitian tersebut masih menjalankan FP-Growth secara terpisah dari sistem penjualan menggunakan tools seperti RapidMiner, Python, atau Tableau, dan hasilnya berupa laporan statis. Satu-satunya yang sudah mengintegrasikan FP-Growth ke platform e-commerce adalah Herlambang & Susanto (2026) dengan Hit Rate 54,35%, namun menggunakan arsitektur monolitik (Laravel + Python) untuk toko sembako. Dari sisi pendukung, Azzahra et al. (2025) membuktikan dashboard analitik membantu UMKM dengan kepuasan 90,625%, dan Ihalauw & Putra (2025) menunjukkan Next.js mampu membangun e-commerce UMKM makanan dengan Midtrans.

**Pola temuan:** Mayoritas FP-Growth dijalankan terpisah dari sistem penjualan, yang sudah terintegrasi menggunakan arsitektur monolitik, dan belum ada yang menyajikan hasil melalui BI Dashboard interaktif dalam satu platform.

---

## 4. Research Gap

<!-- DIUBAH: 2 paragraf (570+442 char) digabung jadi 1 paragraf -->

Dari seluruh literatur yang ditelaah, belum ditemukan penelitian yang memadukan tiga aspek sekaligus: (1) penerapan FP-Growth pada UMKM makanan olahan dengan integrasi langsung ke sistem single-merchant e-commerce, (2) FP-Growth sebagai embedded service di arsitektur full-stack modern (Next.js + NestJS) bukan tools terpisah, dan (3) penyajian hasil melalui Business Intelligence Dashboard interaktif yang menampilkan visualisasi 8 langkah proses FP-Growth beserta nilai support, confidence, dan lift ratio. Penelitian sebelumnya umumnya masih menggunakan arsitektur monolitik atau script Python tanpa integrasi ke sistem operasional. Celah inilah yang menjadi dasar penelitian ini.

---

## 5. Research Positioning

<!-- TIDAK DIUBAH -->

**Posisi penelitian:** Penelitian ini berada di antara penelitian FP-Growth yang bersifat analisis murni (standalone analysis menggunakan tools terpisah) dan penelitian e-commerce UMKM yang hanya fokus pada fungsi jual-beli. Penelitian ini menggabungkan keduanya, yaitu membangun sistem penjualan mandiri sekaligus menanamkan FP-Growth langsung di dalamnya.

**Kontribusi praktis:**
- Sistem penjualan mandiri (single-merchant e-commerce) yang membebaskan DapoerDjawa dari ketergantungan marketplace
- Pencatatan transaksi terstruktur dan digital menggantikan pencatatan manual
- Rekomendasi bundling berbasis data (data-driven) melalui BI Dashboard untuk pemilik

**Kontribusi akademis:**
- Pendekatan integrasi FP-Growth sebagai embedded service di backend NestJS, bukan analisis terpisah
- Alur data end-to-end dalam satu platform: transaksi masuk, pengolahan FP-Growth, hingga rekomendasi ditampilkan
- Studi kasus penerapan association rule mining pada UMKM dengan konteks penjualan musiman (seasonal sales)

**Perbedaan dari penelitian terdahulu:**

| Aspek | Penelitian Terdahulu | Penelitian Ini |
|-------|---------------------|----------------|
| Posisi FP-Growth | Tools terpisah (RapidMiner, Python, Tableau) atau subprocess | Embedded service di backend NestJS |
| Arsitektur | Monolitik (Laravel, Flask) atau tanpa sistem | Terpisah (Next.js + NestJS + PostgreSQL) |
| Output | Laporan statis | BI Dashboard interaktif dalam sistem |
| Metrik | Support dan confidence | Support, confidence, dan lift ratio |
| Objek | Minimarket, toko retail, kedai kopi | UMKM DapoerDjawa single-merchant |

---

## 6. Research Question

<!-- TIDAK DIUBAH -->

1. Bagaimana membangun website penjualan single-merchant e-commerce yang dapat mencatat setiap pesanan secara terstruktur bagi UMKM DapoerDjawa?
2. Bagaimana memanfaatkan algoritma FP-Growth untuk mengolah riwayat pembelian DapoerDjawa sehingga diperoleh frequent itemset dan association rule yang berguna sebagai acuan rekomendasi bundling?
3. Bagaimana menyajikan rekomendasi bundling tersebut kepada pemilik melalui Business Intelligence Dashboard yang tergabung di dalam sistem?

---

## 7. Research Objective

<!-- TIDAK DIUBAH -->

1. Membangun website penjualan single-merchant e-commerce untuk DapoerDjawa yang mampu menyimpan data pesanan secara digital dan menyajikan tampilan yang memudahkan pembeli dalam memilih produk serta menyelesaikan proses belanja.
2. Menerapkan algoritma FP-Growth pada data penjualan DapoerDjawa guna memperoleh frequent itemset dan menyusun association rule berdasarkan nilai minimum support serta minimum confidence, yang hasilnya dijadikan acuan rekomendasi bundling sesuai pola belanja pelanggan.
3. Menyajikan hasil rekomendasi bundling melalui Business Intelligence Dashboard yang menyatu dengan sistem dan dapat diakses pemilik usaha kapan saja sebagai dasar pengambilan keputusan penyusunan paket bundling.

---

## 8. Research Framework

<!-- DIUBAH: Bagian "Konsep Utama" dihapus karena sudah tersirat di bagian lain. Bagian "Teknologi" diringkas jadi 1 baris -->

**Alur penelitian terdiri dari 8 tahap:**

1. **Identifikasi masalah (problem identification):** Wawancara pemilik DapoerDjawa, observasi proses bisnis, identifikasi kebutuhan.
2. **Studi literatur (literature review):** Kajian FP-Growth, association rule mining, arsitektur web modern, penelitian terdahulu.
3. **Pengumpulan data (data collection):** Data histori transaksi dari marketplace dan WhatsApp, data produk.
4. **Analisis kebutuhan dan perancangan (requirement analysis & design):** Kebutuhan fungsional dan non-fungsional untuk 3 role (Customer, Admin, Owner). Desain arsitektur Next.js + NestJS + PostgreSQL, desain database, desain UI/UX, desain alur FP-Growth.
5. **Pengembangan (development) dengan Agile:** Iterasi modul e-commerce, manajemen pesanan, pembayaran (Midtrans), pengiriman (Biteship), analitik FP-Growth, dan BI Dashboard.
6. **Implementasi FP-Growth:** Pembuatan FP-Tree dari data transaksi, penambangan frequent itemset berdasarkan minimum support, pembentukan association rule berdasarkan minimum confidence, perhitungan lift ratio, lalu penyimpanan hasil ke tabel fp_growth_rules.
7. **Pengujian (testing):** Black-box testing fungsionalitas, validasi output FP-Growth (support, confidence, dan lift terukur), uji alur end-to-end.
8. **Hasil dan kesimpulan (result & conclusion):** Evaluasi apakah research questions terjawab, dokumentasi temuan.

**Teknologi:** Next.js 16 (frontend), NestJS 11 (backend), PostgreSQL via Supabase (database), Midtrans (payment), Biteship (shipping).

---

## 9. Preliminary References

<!-- DIUBAH: URL dihapus semua, hemat ~10 baris -->

1. Azzahra, Z. F., & Fa'rifah, R. Y. (2025). Empowering MSMEs with Data-Driven Insights: Mobile Sales Dashboard Application for MSMEs. *Jurnal Nasional Teknologi dan Sistem Informasi*, 11(1), 1-8.
2. Fariz, Wahyuni, E. D., & Sugata, T. L. I. (2025). Implementation of the FP-Growth Algorithm for Bundling Strategy and Store Layout Redesign at Toko Kasih Ibu. *Jurnal Teknologi dan Open Source*, 8(2), 44-55.
3. Herlambang, M., & Susanto, S. (2026). Implementasi Algoritma FP-Growth untuk Sistem Rekomendasi Produk Kebutuhan Pokok pada E-Commerce. *Jurnal Teknologi Informasi dan Multimedia*, 8(1), 169-184.
4. Ihalauw, C. A. K., & Putra, P. B. A. A. (2025). Perancangan dan Pengembangan Aplikasi Web UMKM Makanan Tradisional dengan Teknologi Next.js untuk Meningkatkan Interaksi dan Penjualan. *JATI: Jurnal Mahasiswa Teknik Informatika*, 9(1), 786-793.
5. Rafly, D., Insani, R., & Dzulkarnain, A. (2024). Penerapan FP-Growth untuk Menentukan Rekomendasi Produk pada Kogu Coffee Shop Malang. *INTEGER: Journal of Information Technology*, 9(1).
6. Ramadhan, M. F., Sari, B. N., & Dedih. (2026). Implementasi Data Mining Menggunakan Algoritma FP-Growth Untuk Menentukan Paket Bundling Produk. *Journal of Computer Based Design*, 3(1), 1-13.
7. Picessa, D. R., Amriza, R. N. S., & Setiaji, H. (2025). Implementasi Data Mining Menggunakan Algoritma FP-Growth Untuk Rekomendasi Sparepart Bundling. *Journal of Artificial Intelligence and Computing*, 3(1), 29-37.
8. Christy, E. D., & Maryati, I. (2026). Implementasi FP-Growth dan Association Rules Untuk Rekomendasi Produk pada Toko Bahan Bangunan. *Journal of Artificial Intelligence and Computing*, 3(2), 70-78.
9. Wahyuningsih, P., & Prasetyaningrum, P. T. (2023). Penerapan Algoritma FP-Growth Untuk Analisis Pola Pembelian Konsumen Pada Coffee Shop. *Jurnal Ilmiah Sistem Informasi*, 2(2), 135-146.
10. Pratama, A. S., Susanti, E., & Hermawan, L. (2025). Implementasi Algoritma FP-Growth untuk Sistem Rekomendasi Menu pada Kedai Kopi. *Jurnal Teknologi Informasi dan Komunikasi*, 14(1), 45-56.
