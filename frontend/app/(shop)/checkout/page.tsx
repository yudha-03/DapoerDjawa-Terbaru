import type { Metadata } from 'next';
import { Suspense } from 'react';

import CheckoutClient from './components/CheckoutClient';
import Loading from './loading';
import { STORE_NAME } from '@/lib/store-defaults';

export const metadata: Metadata = {
  title: `Pembayaran | ${STORE_NAME}`,
  description: 'Selesaikan pesanan dan pembayaran Anda.',
  robots: { index: false, follow: false },
  alternates: { canonical: '/checkout' },
};

export default function CheckoutPage() {
  return (
    <Suspense fallback={<Loading />}>
      <CheckoutClient />
    </Suspense>
  );
}
