import { Metadata } from 'next';

import MainPageClient from '@/components/home/MainPageClient';
import { STORE_DOMAIN, STORE_NAME, STORE_TAGLINE } from '@/lib/store-defaults';

export const metadata: Metadata = {
  title: `${STORE_NAME} | ${STORE_TAGLINE}`,
  description: `Nikmati aneka kue kering premium khas rumahan dari ${STORE_NAME} Balikpapan. Tersedia Nastar, Kastengel, Putri Salju, dan varian cookies lezat lainnya.`,
  keywords: ['kue kering balikpapan', 'nastar premium', STORE_NAME.toLowerCase(), 'toko kue balikpapan', 'kue lebaran'],
  openGraph: {
    title: `${STORE_NAME} - Toko Kue Kering Premium`,
    description: `Aneka kue kering premium khas rumahan dari ${STORE_NAME} Balikpapan.`,
    url: STORE_DOMAIN,
    siteName: STORE_NAME,
    images: [{ url: '/logo.png', width: 800, height: 600 }],
    locale: 'id_ID',
    type: 'website',
  },
};

export default function MainPage() {
  return <MainPageClient />;
}

