import { Suspense } from 'react';
import { Metadata } from 'next';

import MainPageClient from '@/components/home/MainPageClient';
import HomepageSkeleton from '@/components/home/HomepageSkeleton';
import { STORE_DOMAIN, STORE_NAME, STORE_TAGLINE } from '@/lib/store-defaults';
import { getServerSupabase } from '@/lib/supabase-server';
import type { Banner } from '@/components/home/HeroCarousel';
import type { Product } from '@/components/home/ProductGrid';

export const revalidate = 300; // ISR: revalidate every 5 minutes

export const metadata: Metadata = {
  title: `${STORE_NAME} | ${STORE_TAGLINE}`,
  description: `Nikmati aneka kue kering premium khas rumahan dari ${STORE_NAME} Balikpapan. Tersedia Nastar, Kastengel, Putri Salju, dan varian cookies lezat lainnya.`,
  keywords: ['kue kering balikpapan', 'nastar premium', STORE_NAME.toLowerCase(), 'toko kue balikpapan', 'kue lebaran'],
  alternates: { canonical: '/' },
  openGraph: {
    title: `${STORE_NAME} - Toko Kue Kering Premium`,
    description: `Aneka kue kering premium khas rumahan dari ${STORE_NAME} Balikpapan.`,
    url: STORE_DOMAIN,
    siteName: STORE_NAME,
    locale: 'id_ID',
    type: 'website',
  },
  twitter: {
    card: 'summary_large_image',
    title: `${STORE_NAME} - Toko Kue Kering Premium`,
    description: `Aneka kue kering premium khas rumahan dari ${STORE_NAME} Balikpapan.`,
  },
};

type Produk = { id: string; nama_produk: string; slug?: string; created_at?: string };
type ProdukVarian = { id: string; produk_id: string; price: number; img: string | null };

/** Server component - fetches data, streams when ready */
async function HomepageContent() {
  let banners: Banner[] = [];
  let products: Product[] = [];

  try {
    const supabase = await getServerSupabase();
    const [bannerRes, produkRes, variantRes] = await Promise.all([
      supabase.from('hero_banners').select('*').eq('is_active', true).order('sort_order', { ascending: true }),
      supabase.from('produk').select('*').order('created_at', { ascending: true }),
      supabase.from('produk_varian').select('*'),
    ]);

    banners = (bannerRes.data ?? []).map((b) => ({
      id: b.id,
      img: b.image_url,
      alt: b.title || 'Hero Banner Dapoer Djawa',
      link: b.link_url,
      title: b.title || null,
      subtitle: b.subtitle || null,
      promoCode: b.promo_code || null,
      ctaText: b.cta_text || null,
    }));

    products = ((produkRes.data as Produk[]) ?? []).map((p) => {
      const variants = ((variantRes.data as ProdukVarian[]) ?? []).filter((v) => v.produk_id === p.id);
      const minPrice = variants.length ? Math.min(...variants.map((v) => v.price)) : 0;
      return {
        id: p.id,
        name: p.nama_produk,
        price: minPrice,
        img: variants[0]?.img ?? '/placeholder.png',
        link: `/product/${p.slug || p.id}`,
      };
    });
  } catch (error) {
    console.error('Failed to fetch homepage data:', error);
  }

  return <MainPageClient banners={banners} products={products} />;
}

export default function MainPage() {
  return (
    <Suspense fallback={<HomepageSkeleton />}>
      <HomepageContent />
    </Suspense>
  );
}

