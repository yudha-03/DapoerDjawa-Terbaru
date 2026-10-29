-- ============================================================
-- INSERT 12 PRODUK + 24 VARIAN DapoerDjawa
-- Run di Supabase SQL Editor
-- Urutan insert = urutan display homepage (created_at asc)
-- ============================================================

-- Urutan display: 1-Nastar Classic, 2-Putri Salju, 3-Cookies Cokelat,
-- 4-Kastengel Keju, 5-Cookies C&V, 6-Nastar Daun, 7-Nastar Keranjang,
-- 8-Kue Kacang, 9-Sagu Keju, 10-Lidah Kucing, 11-Semprit Bunga, 12-Semprit Panjang

-- ============================================================
-- STEP 1: Insert 12 produk (urutan = display order)
-- ============================================================

INSERT INTO produk (nama_produk, deskripsi, created_at) VALUES
('Nastar Classic', 'Nastar lumer dengan isian selai nanas asli yang dimasak sendiri tanpa pengawet. Dibuat dari mentega pilihan, renyah di luar dan lembut di dalam. Setiap gigitan menghadirkan perpaduan gurih adonan mentega dengan manisnya selai nanas homemade. Cocok untuk sajian keluarga, hampers lebaran, atau camilan harian yang bikin nagih. Tahan 3-4 minggu di suhu ruang, lebih lama bila disimpan di kulkas. Sekali coba, pasti ketagihan.', NOW() - INTERVAL '12 minutes'),

('Putri Salju', 'Kue mungil bertaburan gula halus yang lumer di mulut. Dibuat dari mentega pilihan dan tepung maizena berkualitas, menghasilkan tekstur lembut seperti salju yang mencair di lidah. Setiap butir dibentuk tangan satu per satu supaya bentuk dan kualitasnya terjaga. Rasa manisnya pas dan tidak berlebihan, cocok untuk semua usia. Favorit anak-anak dan dewasa, selalu jadi primadona di setiap momen spesial.', NOW() - INTERVAL '11 minutes'),

('Cookies Cokelat', 'Cookies renyah dengan cokelat bubuk pilihan yang kaya rasa. Perpaduan adonan mentega dengan cokelat bubuk menghasilkan cookies yang renyah di luar dan lembut di dalam. Rasa manisnya pas dengan sedikit pahit dari cokelat, bikin nagih dan cocok untuk semua usia. Favorit anak-anak sebagai teman susu atau camilan sekolah. Harga terjangkau, rasa tidak murahan.', NOW() - INTERVAL '10 minutes'),

('Kastengel Keju', 'Kastengel renyah berlapis keju cheddar yang melimpah. Setiap batang dipanggang sempurna hingga kecokelatan dengan taburan keju parut di atasnya. Adonan dibuat dari campuran mentega dan keju cheddar pilihan, menghasilkan rasa gurih yang mantep dan tekstur yang ngeprul saat digigit. Kastengel favorit keluarga yang selalu habis duluan di meja tamu. Sajikan bersama teh atau kopi untuk camilan sore yang sempurna.', NOW() - INTERVAL '9 minutes'),

('Cookies Cokelat & Vanila', 'Perpaduan dua rasa dalam satu toples yang tidak membosankan. Cookies cokelat memberikan rasa cokelat yang mantep, sementara cookies vanila hadir dengan aroma harum dan rasa mentega yang lembut. Dua rasa yang saling melengkapi dalam satu kemasan. Pilihan cerdas buat yang suka variasi tanpa harus beli dua toples terpisah.', NOW() - INTERVAL '8 minutes'),

('Nastar Daun', 'Nastar dengan bentuk daun yang cantik, dibentuk tangan satu per satu oleh tangan terampil dari dapur kami. Isian selai nanas asli yang sama lezatnya dengan Nastar Classic. Bentuk daun yang detail menjadikan kue ini tampil elegan di meja tamu dan cocok sebagai oleh-oleh istimewa. Proses pembuatannya lebih lama karena setiap lembar daun dibentuk manual. Pilihan tepat untuk hampers dan acara spesial keluarga.', NOW() - INTERVAL '7 minutes'),

('Nastar Keranjang', 'Nastar unik berbentuk keranjang mungil dengan isian selai nanas yang terlihat cantik di bagian atas. Bentuknya yang terbuka membuat selai nanas terlihat jelas, menghasilkan tampilan yang menggugah selera. Rasa dan kualitas isian sama dengan Nastar Classic, hanya berbeda di bentuk yang lebih artistik. Cocok untuk yang suka tampilan berbeda dan ingin meja tamunya terlihat istimewa. Perpaduan cantik antara seni dan cita rasa.', NOW() - INTERVAL '6 minutes'),

('Kue Kacang', 'Kue kacang klasik yang renyah dengan rasa gurih kacang tanah pilihan. Resep turun-temurun dari dapur kami yang menghasilkan tekstur halus dan lumer di mulut. Setiap kue dibentuk dengan cetakan tradisional dan dipanggang hingga matang sempurna. Aroma kacangnya harum, rasanya gurih manis, dan teksturnya renyah tanpa keras. Kue nostalgia yang mengingatkan kampung halaman. Harga ramah, rasa juara.', NOW() - INTERVAL '5 minutes'),

('Sagu Keju', 'Kue sagu renyah dengan rasa keju gurih yang mantep di mulut. Dibuat dari tepung sagu pilihan dan keju cheddar parut, menghasilkan tekstur ngeprul yang khas. Ringan, renyah, dan sangat gurih. Sagu Keju DapoerDjawa punya ciri khas lumer begitu masuk mulut. Sekali coba, dijamin langsung ketagihan dan satu toples tidak akan cukup. Camilan sempurna yang cocok dinikmati kapan saja.', NOW() - INTERVAL '4 minutes'),

('Lidah Kucing', 'Kue tipis memanjang yang renyah dan ringan dengan rasa mentega yang harum. Teksturnya renyah sempurna, langsung terasa lumer begitu menyentuh lidah. Dibuat tipis merata sehingga matangnya konsisten dari ujung ke ujung. Rasa manisnya pas dan tidak bikin eneg, cocok dinikmati berkeping-keping tanpa bosan. Teman ngopi atau minum teh yang paling pas. Satu keping tidak akan pernah cukup.', NOW() - INTERVAL '3 minutes'),

('Semprit Bunga', 'Kue semprit berbentuk bunga cantik yang renyah dan manis. Dicetak satu per satu menggunakan cetakan khusus, menghasilkan bentuk bunga yang rapi dan konsisten. Adonan mentega yang lembut menghasilkan tekstur renyah yang langsung hancur di mulut dengan aroma yang harum. Harga paling terjangkau di DapoerDjawa, tapi rasanya tidak kalah mantep. Monggo dicoba, cocok untuk kenalan pertama dengan produk kami.', NOW() - INTERVAL '2 minutes'),

('Semprit Panjang', 'Kue semprit bentuk panjang bergerigi yang renyah dan praktis. Bentuknya yang memanjang membuatnya mudah digenggam dan cocok sebagai teman ngopi. Resep dan rasa sama dengan Semprit Bunga, hanya berbeda bentuk. Bagi yang suka tampilan simpel dan praktis, Semprit Panjang adalah pilihan yang tepat. Harga ramah di kantong, rasa mewah di lidah. Monggo dicoba, kenalan dengan DapoerDjawa dari sini.', NOW() - INTERVAL '1 minute');


-- ============================================================
-- STEP 2: Insert 24 varian (2 per produk: 300gr dan 500gr)
-- Berat: 340gr (300gr+toples) dan 550gr (500gr+toples)
-- Dimensi: diameter 9cm, tinggi 6.5cm (300gr) / 8.5cm (500gr)
-- Stok default: 50
-- Foto: null (upload manual nanti)
-- ============================================================

INSERT INTO produk_varian (produk_id, ukuran, price, stok, berat, tinggi, diameter, img, foto_2, foto_3, created_at)
SELECT id, '300gr', 70000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Nastar Classic'
UNION ALL
SELECT id, '500gr', 110000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Nastar Classic'
UNION ALL
SELECT id, '300gr', 60000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Putri Salju'
UNION ALL
SELECT id, '500gr', 95000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Putri Salju'
UNION ALL
SELECT id, '300gr', 50000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Cookies Cokelat'
UNION ALL
SELECT id, '500gr', 80000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Cookies Cokelat'
UNION ALL
SELECT id, '300gr', 75000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Kastengel Keju'
UNION ALL
SELECT id, '500gr', 120000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Kastengel Keju'
UNION ALL
SELECT id, '300gr', 55000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Cookies Cokelat & Vanila'
UNION ALL
SELECT id, '500gr', 85000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Cookies Cokelat & Vanila'
UNION ALL
SELECT id, '300gr', 75000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Nastar Daun'
UNION ALL
SELECT id, '500gr', 115000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Nastar Daun'
UNION ALL
SELECT id, '300gr', 65000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Nastar Keranjang'
UNION ALL
SELECT id, '500gr', 100000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Nastar Keranjang'
UNION ALL
SELECT id, '300gr', 50000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Kue Kacang'
UNION ALL
SELECT id, '500gr', 80000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Kue Kacang'
UNION ALL
SELECT id, '300gr', 60000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Sagu Keju'
UNION ALL
SELECT id, '500gr', 95000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Sagu Keju'
UNION ALL
SELECT id, '300gr', 55000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Lidah Kucing'
UNION ALL
SELECT id, '500gr', 85000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Lidah Kucing'
UNION ALL
SELECT id, '300gr', 45000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Semprit Bunga'
UNION ALL
SELECT id, '500gr', 70000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Semprit Bunga'
UNION ALL
SELECT id, '300gr', 45000, 50, 340, 6.5, 9, NULL, NULL, NULL, created_at FROM produk WHERE nama_produk = 'Semprit Panjang'
UNION ALL
SELECT id, '500gr', 70000, 50, 550, 8.5, 9, NULL, NULL, NULL, created_at + INTERVAL '1 second' FROM produk WHERE nama_produk = 'Semprit Panjang';


-- ============================================================
-- VERIFIKASI
-- ============================================================
-- Setelah run, cek dengan:
-- SELECT p.nama_produk, v.ukuran, v.price, v.berat, v.tinggi, v.diameter, v.stok
-- FROM produk_varian v JOIN produk p ON v.produk_id = p.id
-- ORDER BY p.created_at ASC, v.ukuran ASC;
