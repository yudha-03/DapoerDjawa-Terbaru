'use client';

import { useQuery } from '@tanstack/react-query';
import { motion } from 'framer-motion';

import { supabase } from '@/lib/supabase';
import { Footer } from '../layout/Navbar';
import HeroCarousel, { Banner } from './HeroCarousel';
import ProductGrid, { Product } from './ProductGrid';

type Produk = { id: string; nama_produk: string; created_at?: string };
type ProdukVarian = { id: string; produk_id: string; price: number; img: string | null };
type MainPageData = { banners: Banner[]; products: Product[] };

async function fetchMainPageData(): Promise<MainPageData> {
  const [bannerRes, produkRes, variantRes] = await Promise.all([
    supabase.from('hero_banners').select('*').eq('is_active', true).order('sort_order', { ascending: true }),
    supabase.from('produk').select('*').order('created_at', { ascending: true }),
    supabase.from('produk_varian').select('*'),
  ]);
  if (bannerRes.error) throw new Error(`Banner error: ${bannerRes.error.message}`);
  if (produkRes.error) throw new Error(`Produk error: ${produkRes.error.message}`);
  if (variantRes.error) throw new Error(`Varian error: ${variantRes.error.message}`);
  const banners = (bannerRes.data ?? []).map((b) => ({
    id: b.id,
    img: b.image_url,
    alt: b.title || 'Hero Banner Dapoer Djawa',
    link: b.link_url,
    title: b.title || null,
    subtitle: b.subtitle || null,
    promoCode: b.promo_code || null,
    ctaText: b.cta_text || null,
  }));
  const products = ((produkRes.data as Produk[]) ?? []).map((p) => {
    const variants = ((variantRes.data as ProdukVarian[]) ?? []).filter((v) => v.produk_id === p.id);
    const minPrice = variants.length ? Math.min(...variants.map((v) => v.price)) : 0;
    return {
      id: p.id,
      name: p.nama_produk,
      price: minPrice,
      img: variants[0]?.img ?? '/placeholder.png',
      link: `/product/${p.id}`,
    };
  });
  return { banners, products };
}

export default function MainPageClient() {
  const { data, isLoading, isError, error, refetch } = useQuery({
    queryKey: ['mainPageData'],
    queryFn: fetchMainPageData,
    staleTime: 300000,
    refetchOnWindowFocus: false,
    retry: 2,
  });

  if (isLoading) return <MainPageLoading />;

  if (isError) {
    return (
      <main className="min-h-screen bg-gray-50 flex items-center justify-center px-4">
        <div className="text-center max-w-md">
          <div className="text-4xl mb-4">😥</div>
          <h1 className="text-lg font-bold text-gray-900">Gagal Memuat Halaman</h1>
          <button onClick={() => refetch()} className="mt-4 px-5 py-2 bg-gray-900 text-white rounded-lg hover:bg-gray-800 transition">
            Coba Lagi
          </button>
          {error instanceof Error && <p className="mt-4 text-xs text-gray-400">Gagal memuat data. Silakan coba lagi.</p>}
        </div>
      </main>
    );
  }

  const { banners = [], products = [] } = data ?? {};

  const jsonLd = {
    '@context': 'https://schema.org',
    '@type': 'Bakery',
    name: 'DapoerDjawa',
    image: 'https://www.dapoerdjawa.my.id/logo.png',
    '@id': 'https://www.dapoerdjawa.my.id',
    url: 'https://www.dapoerdjawa.my.id',
    telephone: '+6289538327063',
    address: { '@type': 'PostalAddress', streetAddress: 'Perum BDS 2', addressLocality: 'Balikpapan', addressRegion: 'Kalimantan Timur', addressCountry: 'ID' },
    description: 'UMKM rumahan yang menyajikan kue kering premium di Balikpapan.',
    priceRange: '$$',
  };

  return (
    <section className="bg-gray-50 text-gray-800 work-sans pt-24 min-h-screen">
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd).replace(/</g, '\\u003c') }} />
      <HeroCarousel banners={banners} />
      <ProductGrid products={products} />
      <motion.section
        id="about"
        className="bg-white py-12 border-t border-gray-200 scroll-mt-20"
        initial={{ opacity: 0, y: 30 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true, margin: '-80px' }}
        transition={{ duration: 0.6, ease: [0.25, 0.1, 0.25, 1] }}
      >
        <div className="container mx-auto px-5 max-w-4xl text-center md:text-left">
          <motion.h2
            className="uppercase font-bold text-gray-900 text-xl mb-4"
            initial={{ opacity: 0, x: -20 }}
            whileInView={{ opacity: 1, x: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.5, delay: 0.1 }}
          >
            Tentang Kami
          </motion.h2>
          <motion.p
            className="text-gray-600 text-base leading-relaxed mb-4 text-justify"
            initial={{ opacity: 0, y: 10 }}
            whileInView={{ opacity: 1, y: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.5, delay: 0.2 }}
          >
            Dapoer Djawa adalah UMKM rumahan yang bermula di Perum BDS 2, Balikpapan, pada awal 2020. Tanpa pabrik atau mesin canggih, operasional kami jalankan dengan ketekunan dalam menimbang, menguleni, dan memanggang adonan secara manual setiap hari.
          </motion.p>
          <motion.p
            className="text-gray-600 text-base leading-relaxed text-justify"
            initial={{ opacity: 0, y: 10 }}
            whileInView={{ opacity: 1, y: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.5, delay: 0.3 }}
          >
            Kini, pesanan telah meluas menjangkau lebih banyak pelanggan secara online. Pertumbuhan ini mendorong kami untuk terus bertransformasi menjadi lebih profesional dalam melayani Anda.
          </motion.p>
        </div>
      </motion.section>
      <Footer />
    </section>
  );
}

function MainPageLoading() {
  return (
    <div className="min-h-screen pt-24 bg-gray-50 animate-shimmer flex flex-col items-center px-4 md:px-6 lg:px-8">
      <div className="w-full max-w-[1600px] aspect-[3/1] md:aspect-[10/3] lg:aspect-[7/2] bg-gray-200 rounded-2xl mb-10" />
      <div className="w-1/2 h-8 bg-gray-200 rounded" />
    </div>
  );
}
