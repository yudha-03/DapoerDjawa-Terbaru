import Link from 'next/link';

import { Footer } from '@/components/layout/Navbar';
import { STORE_NAME } from '@/lib/store-defaults';

export default function NotFound() {
  return (
    <div className="flex min-h-screen flex-col bg-gray-50 work-sans">
      <main className="flex flex-1 flex-col items-center justify-center px-4 text-center">
        <p className="text-8xl font-black text-gray-200 select-none md:text-[10rem]">404</p>
        <h1 className="mt-2 text-xl font-bold text-gray-900 md:text-2xl">Halaman Tidak Ditemukan</h1>
        <p className="mt-2 max-w-md text-sm text-gray-500">
          Maaf, halaman yang kamu cari tidak tersedia di {STORE_NAME}. Mungkin sudah dipindahkan atau URL-nya salah.
        </p>
        <div className="mt-8 flex items-center gap-3">
          <Link
            href="/"
            className="rounded-xl bg-black px-6 py-2.5 text-sm font-semibold text-white transition-colors hover:bg-gray-800"
          >
            Kembali ke Beranda
          </Link>
          <Link
            href="/#shop"
            className="rounded-xl border border-gray-300 px-6 py-2.5 text-sm font-semibold text-gray-700 transition-colors hover:bg-gray-100"
          >
            Lihat Produk
          </Link>
        </div>
      </main>
      <Footer />
    </div>
  );
}
