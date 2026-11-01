import type { Metadata } from 'next';

import { STORE_NAME } from '@/lib/store-defaults';
import FAQ from './components/FAQ';

export const metadata: Metadata = {
  title: `FAQ - Pertanyaan Umum | ${STORE_NAME}`,
  description: `Temukan jawaban atas pertanyaan yang sering diajukan seputar produk, pemesanan, pengiriman, dan pembayaran di ${STORE_NAME}.`,
  alternates: { canonical: '/faq' },
};

export default function FAQPage() {
  return <FAQ />;
}
