import { Metadata } from 'next';
import { notFound } from 'next/navigation';

import { Footer } from '@/components/layout/Footer';
import { API_URL } from '@/lib/api';
import { STORE_NAME } from '@/lib/store-defaults';
import { supabaseServer as supabase } from '@/lib/supabase-server';
import DetailClient from './components/DetailClient';

export const revalidate = 300; // Revalidate every 5 minutes

export async function generateMetadata({ params }: { params: Promise<{ id: string }> }): Promise<Metadata> {
  const { id } = await params;
  if (!id) return { title: `URL Tidak Valid | ${STORE_NAME}` };

  const { data } = await supabase.from('produk').select('*').eq('id', id).single();
  if (!data) return { title: `Produk Tidak Ditemukan | ${STORE_NAME}` };

  const title = `${data.nama_produk} | ${STORE_NAME}`;
  const description = data.deskripsi
    ? data.deskripsi.slice(0, data.deskripsi.lastIndexOf(' ', 150) > 80 ? data.deskripsi.lastIndexOf(' ', 150) : 150)
    : `Kue kering premium dari ${STORE_NAME}`;

  return {
    title,
    description,
    openGraph: {
      title,
      description,
      url: `/product/${id}`,
      type: 'website',
    },
    twitter: {
      card: 'summary_large_image',
      title,
      description,
    },
    alternates: { canonical: `/product/${id}` },
  };
}

export default async function DetailPage({ params }: { params: Promise<{ id: string }> }) {
  const { id: productId } = await params;

  const [produkRes, varianRes, reviewsRes] = await Promise.all([
    supabase.from('produk').select('*').eq('id', productId).single(),
    supabase.from('produk_varian').select('*').eq('produk_id', productId),
    supabase.from('reviews').select('*').eq('produk_id', productId).order('created_at', { ascending: false }),
  ]);

  if (!produkRes.data) {
    notFound();
  }

  const product = {
    id: produkRes.data.id,
    nama_produk: produkRes.data.nama_produk,
    deskripsi: produkRes.data.deskripsi,
    foto_2: produkRes.data.foto_2,
    foto_3: (varianRes.data || [])[0]?.foto_3 ?? null,
    variants: varianRes.data || [],
  };

  let fpGrowthProducts: Array<{ id: string; name: string; price: number; image: string; confidence: number; support: number }> = [];
  let recommendationSource = 'none';

  try {
    const recRes = await fetch(
      `${API_URL}/analytics/recommendations?product=${encodeURIComponent(product.nama_produk)}`,
      { next: { revalidate: 300 } }
    );
    const recData = await recRes.json();

    if (recData.success && recData.recommendations?.length > 0) {
      fpGrowthProducts = recData.recommendations;
      recommendationSource = recData.source;
    }
  } catch {}

  let fallbackProducts: Array<{ id: string; name: string; price: number; image: string }> = [];

  {
    const excludeIds = [productId, ...fpGrowthProducts.map(p => p.id)];

    const { data: randomRes } = await supabase
      .from('produk')
      .select('id, nama_produk')
      .not('id', 'in', `(${excludeIds.join(',')})`)
      .limit(5);

    const fallbackIds = (randomRes || []).map(r => r.id);
    const { data: fallbackVariants } = fallbackIds.length > 0
      ? await supabase.from('produk_varian').select('produk_id, price, img').in('produk_id', fallbackIds)
      : { data: [] };

    fallbackProducts = (randomRes || []).map(rp => {
      const variant = fallbackVariants?.find(v => v.produk_id === rp.id);
      return {
        id: rp.id,
        name: rp.nama_produk,
        price: variant?.price || 0,
        image: variant?.img || '/placeholder.png'
      };
    });
  }

  const offers = product.variants.map((v) => ({
    '@type': 'Offer' as const,
    sku: v.id,
    price: v.price,
    priceCurrency: 'IDR',
    availability: v.stok > 0 ? 'https://schema.org/InStock' : 'https://schema.org/OutOfStock',
    itemCondition: 'https://schema.org/NewCondition',
  }));

  const jsonLd = {
    '@context': 'https://schema.org',
    '@type': 'Product',
    name: product.nama_produk,
    image: product.foto_2,
    description: product.deskripsi,
    brand: { '@type': 'Brand', name: 'DapoerDjawa' },
    sku: product.id,
    category: 'Kue Kering',
    offers: {
      '@type': 'AggregateOffer',
      lowPrice: product.variants.length > 0 ? Math.min(...product.variants.map((v) => v.price)) : 0,
      highPrice: product.variants.length > 0 ? Math.max(...product.variants.map((v) => v.price)) : 0,
      priceCurrency: 'IDR',
      offerCount: product.variants.length,
      availability: product.variants.some((v) => v.stok > 0)
        ? 'https://schema.org/InStock'
        : 'https://schema.org/OutOfStock',
      offers,
    },
  };

  const safeJsonLd = JSON.stringify(jsonLd).replace(/</g, '\\u003c');

  return (
    <section className="min-h-screen bg-white selection:bg-[#111111] selection:text-white">
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: safeJsonLd }} />
      <main className="mx-auto max-w-360 px-4 md:px-6 pt-24 md:pt-32 pb-10 md:pb-16">
        <DetailClient
          product={product}
          initialReviews={reviewsRes.data || []}
          fpGrowthProducts={fpGrowthProducts}
          fallbackProducts={fallbackProducts}
          recommendationSource={recommendationSource}
        />
      </main>
      <Footer />
    </section>
  );
}
