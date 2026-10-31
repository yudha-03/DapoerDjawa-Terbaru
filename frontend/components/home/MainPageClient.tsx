'use client';

import { motion } from 'framer-motion';

import { Footer } from '../layout/Navbar';
import HeroCarousel, { Banner } from './HeroCarousel';
import ProductGrid, { Product } from './ProductGrid';

interface MainPageClientProps {
  banners: Banner[];
  products: Product[];
}

export default function MainPageClient({ banners, products }: MainPageClientProps) {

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
