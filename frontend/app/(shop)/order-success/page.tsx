import { Metadata } from 'next';
import Link from 'next/link';
import { CheckCircle, ShoppingBag, ArrowRight } from 'lucide-react';

import { createClient } from '@/lib/server';
import { STORE_NAME } from '@/lib/store-defaults';
import { Footer } from '@/components/layout/Footer';

export const metadata: Metadata = {
  title: `Pesanan Berhasil | ${STORE_NAME}`,
  description: 'Terima kasih! Pesanan Anda telah berhasil dibuat dan sedang diproses.',
  robots: { index: false, follow: false },
  alternates: { canonical: '/order-success' },
};

export default async function OrderSuccessPage({
  searchParams,
}: {
  searchParams: Promise<{ [key: string]: string | string[] | undefined }>;
}) {
  const { order_id } = await searchParams;
  const orderId = typeof order_id === 'string' ? order_id : undefined;

  let invoiceNumber: string | null = null;

  if (orderId) {
    const supabase = await createClient();
    const { data } = await supabase
      .from('orders')
      .select('invoice_number')
      .eq('id', orderId)
      .single();

    invoiceNumber =
      data?.invoice_number ||
      `INV-${orderId.substring(0, 6).toUpperCase()}`;
  }

  return (
    <section className="bg-gray-50 text-gray-800 min-h-screen flex flex-col">
      <main className="container mx-auto max-w-lg px-4 sm:px-6 pt-28 md:pt-36 pb-16 flex-1 flex items-start justify-center">
        <div className="bg-white rounded-2xl shadow-sm border border-gray-100 p-8 md:p-12 w-full text-center">
          <div className="flex justify-center mb-6 animate-[scale-in_0.5s_ease-out_both]">
            <div className="w-20 h-20 rounded-full bg-green-50 flex items-center justify-center">
              <CheckCircle className="w-12 h-12 text-green-500" strokeWidth={1.5} />
            </div>
          </div>

          <h1 className="text-2xl md:text-3xl font-extrabold text-gray-900 tracking-tight mb-2 animate-[fade-in-up_0.5s_ease-out_0.2s_both]">
            Pesanan Berhasil!
          </h1>

          {invoiceNumber && (
            <p className="text-sm text-gray-600 font-medium mb-4 animate-[fade-in-up_0.5s_ease-out_0.25s_both]">
              No. Invoice:{' '}
              <span className="font-mono font-bold text-gray-800">
                {invoiceNumber}
              </span>
            </p>
          )}

          <p className="text-gray-600 text-sm md:text-base leading-relaxed mb-8 max-w-sm mx-auto animate-[fade-in-up_0.5s_ease-out_0.3s_both]">
            Terima kasih telah berbelanja di {STORE_NAME}. Pesanan Anda sedang
            diproses.
          </p>

          <div className="flex flex-col sm:flex-row gap-3 justify-center animate-[fade-in-up_0.5s_ease-out_0.4s_both]">
            <Link
              href="/orders"
              className="inline-flex items-center justify-center gap-2 bg-black text-white font-bold py-3 px-6 rounded-xl hover:bg-gray-800 transition shadow-md text-sm"
            >
              <ShoppingBag className="w-4 h-4" />
              Lihat Pesanan
            </Link>
            <Link
              href="/"
              className="inline-flex items-center justify-center gap-2 bg-white text-gray-800 font-bold py-3 px-6 rounded-xl border border-gray-200 hover:bg-gray-50 transition text-sm"
            >
              Lanjut Belanja
              <ArrowRight className="w-4 h-4" />
            </Link>
          </div>
        </div>
      </main>
      <Footer />
    </section>
  );
}
