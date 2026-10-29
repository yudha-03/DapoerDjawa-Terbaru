# Research Framework

**Nama:** Rahmat RohmatDoni
**NIM:** 2413006
**Kelas:** SIB5A

---

## Diagram Kerangka Penelitian

Buat flowchart vertikal di Word menggunakan SmartArt (Insert → SmartArt → Process → Basic Block List) atau shapes manual dengan panah ke bawah. Susun 8 kotak seperti berikut:

```
┌─────────────────────────────────────────────┐
│  1. Identifikasi Masalah                    │
│  Wawancara pemilik, observasi proses bisnis │
└──────────────────────┬──────────────────────┘
                       ▼
┌─────────────────────────────────────────────┐
│  2. Studi Literatur                         │
│  Kajian FP-Growth, association rule mining, │
│  arsitektur web modern, penelitian terdahulu│
└──────────────────────┬──────────────────────┘
                       ▼
┌─────────────────────────────────────────────┐
│  3. Pengumpulan Data                        │
│  Data histori transaksi dari marketplace    │
│  dan WhatsApp, data produk                  │
└──────────────────────┬──────────────────────┘
                       ▼
┌─────────────────────────────────────────────┐
│  4. Analisis Kebutuhan dan Perancangan      │
│  Kebutuhan fungsional dan non-fungsional    │
│  untuk 3 role (Customer, Admin, Owner)      │
│  Desain arsitektur, database, UI/UX,        │
│  alur FP-Growth                             │
└──────────────────────┬──────────────────────┘
                       ▼
┌─────────────────────────────────────────────┐
│  5. Pengembangan dengan Agile               │
│  Iterasi modul e-commerce, pesanan,         │
│  pembayaran (Midtrans), pengiriman          │
│  (Biteship), analitik FP-Growth,            │
│  BI Dashboard                               │
└──────────────────────┬──────────────────────┘
                       ▼
┌─────────────────────────────────────────────┐
│  6. Implementasi FP-Growth                  │
│  FP-Tree → frequent itemset → association   │
│  rule → support, confidence, lift →         │
│  simpan ke fp_growth_rules                  │
└──────────────────────┬──────────────────────┘
                       ▼
┌─────────────────────────────────────────────┐
│  7. Pengujian                               │
│  Black-box testing, validasi output         │
│  FP-Growth, uji alur end-to-end            │
└──────────────────────┬──────────────────────┘
                       ▼
┌─────────────────────────────────────────────┐
│  8. Hasil dan Kesimpulan                    │
│  Evaluasi research questions,               │
│  dokumentasi temuan                         │
└─────────────────────────────────────────────┘
```

---

## Narasi Kerangka Penelitian

Penelitian ini dilaksanakan melalui delapan tahap yang saling berkesinambungan.

Tahap pertama adalah identifikasi masalah. Pada tahap ini dilakukan wawancara semi-terstruktur dengan pemilik DapoerDjawa dan observasi langsung terhadap proses penjualan yang berjalan saat ini. Dari kegiatan tersebut diperoleh tiga masalah utama, yaitu ketergantungan pada marketplace, pencatatan transaksi yang masih manual, dan penyusunan bundling yang belum berbasis data.

Tahap kedua adalah studi literatur. Pada tahap ini dilakukan kajian terhadap konsep FP-Growth, association rule mining, arsitektur web modern, serta penelaahan terhadap 10 penelitian terdahulu yang relevan untuk menemukan celah penelitian (research gap).

Tahap ketiga adalah pengumpulan data. Data yang dikumpulkan meliputi histori transaksi penjualan dari Shopee, Tokopedia, dan WhatsApp serta data produk kue kering DapoerDjawa. Data tersebut menjadi bahan utama untuk analisis FP-Growth.

Tahap keempat adalah analisis kebutuhan dan perancangan. Berdasarkan hasil wawancara dan observasi, disusun kebutuhan fungsional dan non-fungsional untuk tiga peran pengguna, yaitu Customer, Admin, dan Owner. Kemudian dirancang arsitektur sistem (Next.js + NestJS + PostgreSQL), desain database, desain antarmuka, dan desain alur FP-Growth.

Tahap kelima adalah pengembangan sistem menggunakan metode Agile. Sistem dibangun secara iteratif meliputi modul e-commerce, manajemen pesanan, pembayaran melalui Midtrans, pengiriman melalui Biteship, analitik FP-Growth, dan Business Intelligence Dashboard. Setiap iterasi diuji dan diperbaiki berdasarkan masukan pemilik.

Tahap keenam adalah implementasi FP-Growth. Algoritma FP-Growth diterapkan sebagai embedded service di backend NestJS. Prosesnya dimulai dari pembangunan FP-Tree berdasarkan data transaksi, penambangan frequent itemset berdasarkan minimum support, pembentukan association rule berdasarkan minimum confidence, perhitungan lift ratio, hingga penyimpanan hasil ke tabel fp_growth_rules di database.

Tahap ketujuh adalah pengujian. Pengujian dilakukan menggunakan metode black-box testing untuk memastikan setiap fitur berjalan sesuai kebutuhan. Selain itu, dilakukan validasi output FP-Growth untuk memastikan nilai support, confidence, dan lift terukur dengan benar, serta uji alur end-to-end dari proses pembelian hingga rekomendasi muncul di dashboard.

Tahap kedelapan adalah hasil dan kesimpulan. Pada tahap ini dilakukan evaluasi apakah ketiga research questions telah terjawab melalui sistem yang dibangun dan analisis yang dihasilkan. Temuan penelitian didokumentasikan sebagai kontribusi praktis dan akademis.
