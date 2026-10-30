'use client';

import { useState } from 'react';
import Link from 'next/link';
import { ArrowLeft, ChevronDown } from 'lucide-react';

const faqData = [
  {
    category: 'Produk',
    items: [
      {
        q: 'Produk DapoerDjawa terbuat dari bahan apa?',
        a: 'Semua produk DapoerDjawa dibuat dari bahan baku lokal berkualitas tinggi. Kami menggunakan bahan alami tanpa pengawet buatan untuk menjaga cita rasa autentik kue kering tradisional.',
      },
      {
        q: 'Berapa lama masa simpan produk?',
        a: 'Produk kue kering kami memiliki masa simpan sekitar 2-3 bulan dalam kemasan tertutup rapat. Pastikan menyimpan di tempat yang sejuk, kering, dan terhindar dari sinar matahari langsung.',
      },
      {
        q: 'Apakah produk tersedia dalam berbagai ukuran?',
        a: 'Ya, setiap produk tersedia dalam dua varian ukuran: 300 gram dan 500 gram. Anda bisa memilih sesuai kebutuhan saat checkout.',
      },
    ],
  },
  {
    category: 'Pemesanan',
    items: [
      {
        q: 'Bagaimana cara memesan produk?',
        a: 'Pilih produk yang diinginkan, tambahkan ke keranjang, lalu lanjutkan ke checkout. Isi data pengiriman, pilih kurir, dan lakukan pembayaran melalui metode yang tersedia.',
      },
      {
        q: 'Apakah bisa membatalkan pesanan?',
        a: 'Pesanan yang belum dibayar (status Draft/Pending) bisa langsung dibatalkan dari halaman Riwayat Belanja. Apabila pesanan sudah dibayar, Anda bisa mengajukan permintaan pembatalan yang akan ditinjau oleh admin kami.',
      },
      {
        q: 'Apakah ada kode promo?',
        a: 'Ya, kami sesekali memberikan kode promo melalui media sosial resmi kami. Masukkan kode promo saat checkout untuk mendapatkan potongan harga.',
      },
    ],
  },
  {
    category: 'Pengiriman',
    items: [
      {
        q: 'Berapa lama estimasi pengiriman?',
        a: 'Estimasi pengiriman tergantung lokasi tujuan dan kurir yang dipilih. Umumnya pengiriman memakan waktu 2-5 hari kerja untuk wilayah Pulau Jawa dan 5-10 hari kerja untuk luar Pulau Jawa.',
      },
      {
        q: 'Bagaimana cara melacak pesanan?',
        a: 'Setelah pesanan dikirim, Anda bisa melacak paket melalui halaman Detail Pesanan di Riwayat Belanja. Klik tombol "Lacak Paket" untuk melihat status pengiriman secara real-time.',
      },
      {
        q: 'Apakah bisa memilih kurir pengiriman?',
        a: 'Ya, saat checkout kami menampilkan beberapa pilihan kurir beserta estimasi biaya dan waktu pengiriman. Anda bebas memilih kurir yang paling sesuai.',
      },
    ],
  },
  {
    category: 'Pembayaran',
    items: [
      {
        q: 'Metode pembayaran apa saja yang tersedia?',
        a: 'Kami menerima pembayaran melalui berbagai metode yang disediakan oleh Midtrans, termasuk transfer bank (BCA, BNI, BRI, Mandiri), e-wallet (GoPay, ShopeePay, DANA), kartu kredit/debit, dan gerai retail (Alfamart, Indomaret).',
      },
      {
        q: 'Apakah pembayaran saya aman?',
        a: 'Sangat aman. Pembayaran diproses melalui Midtrans yang telah tersertifikasi PCI-DSS. DapoerDjawa tidak menyimpan data kartu kredit atau debit Anda.',
      },
      {
        q: 'Bagaimana apabila pembayaran gagal?',
        a: 'Apabila pembayaran gagal, pesanan Anda tetap tersimpan dengan status Pending. Anda bisa mencoba kembali melalui tombol "Bayar" di halaman Riwayat Belanja.',
      },
    ],
  },
  {
    category: 'Akun',
    items: [
      {
        q: 'Bagaimana cara mendaftar akun?',
        a: 'Anda bisa mendaftar menggunakan email dan password, atau langsung login dengan akun Google. Apabila menggunakan email, Anda perlu memverifikasi melalui kode OTP yang dikirimkan ke email.',
      },
      {
        q: 'Bagaimana cara mengubah kata sandi?',
        a: 'Buka halaman Profil, lalu klik tombol "Ubah Kata Sandi". Masukkan kata sandi baru minimal 8 karakter, lalu simpan perubahan.',
      },
      {
        q: 'Apakah data pribadi saya aman?',
        a: 'Kami sangat menjaga privasi data Anda sesuai dengan Undang-Undang Perlindungan Data Pribadi (UU PDP) Nomor 27 Tahun 2022. Selengkapnya bisa dibaca di halaman Kebijakan Privasi kami.',
      },
    ],
  },
];

export default function FAQ() {
  const [openIndex, setOpenIndex] = useState<string | null>(null);

  const toggleItem = (key: string) => {
    setOpenIndex((prev) => (prev === key ? null : key));
  };

  return (
    <section className="work-sans min-h-screen w-full bg-gray-50 pb-16 text-base leading-normal tracking-normal text-gray-800 selection:bg-[#111111] selection:text-white">
      <style>{`
        @import url('https://fonts.googleapis.com/css?family=Work+Sans:200,400,600&display=swap');
        .work-sans { font-family: 'Work Sans', sans-serif; }
      `}</style>
      <main className="container mx-auto w-full max-w-3xl px-6 pt-24">
        <Link
          href="/"
          className="mb-8 inline-flex items-center gap-2 text-sm text-gray-500 transition-colors hover:text-black"
        >
          <ArrowLeft className="h-4 w-4" /> Kembali ke Beranda
        </Link>
        <div className="rounded-3xl border border-gray-100 bg-white p-8 shadow-sm md:p-12">
          <h1 className="mb-2 text-3xl font-bold text-gray-900">Pertanyaan Umum (FAQ)</h1>
          <p className="mb-8 border-b border-gray-100 pb-8 text-sm text-gray-500">
            Temukan jawaban atas pertanyaan yang sering diajukan seputar DapoerDjawa.
          </p>
          <div className="space-y-8">
            {faqData.map((category) => (
              <div key={category.category}>
                <h2 className="mb-4 text-lg font-bold text-gray-900">{category.category}</h2>
                <div className="space-y-2">
                  {category.items.map((item, idx) => {
                    const key = `${category.category}-${idx}`;
                    const isOpen = openIndex === key;
                    return (
                      <div key={key} className="rounded-xl border border-gray-100 bg-gray-50 overflow-hidden transition-all">
                        <button
                          onClick={() => toggleItem(key)}
                          className="flex w-full items-center justify-between gap-4 px-5 py-4 text-left text-sm font-semibold text-gray-800 transition hover:bg-gray-100"
                        >
                          <span>{item.q}</span>
                          <ChevronDown className={`h-4 w-4 shrink-0 text-gray-400 transition-transform duration-200 ${isOpen ? 'rotate-180' : ''}`} />
                        </button>
                        <div className={`overflow-hidden transition-all duration-200 ${isOpen ? 'max-h-96 opacity-100' : 'max-h-0 opacity-0'}`}>
                          <p className="px-5 pb-4 text-sm leading-relaxed text-gray-600">{item.a}</p>
                        </div>
                      </div>
                    );
                  })}
                </div>
              </div>
            ))}
          </div>
        </div>
      </main>
    </section>
  );
}
