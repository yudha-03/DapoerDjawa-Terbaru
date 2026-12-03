import type { Metadata } from 'next';
import { notFound, permanentRedirect } from 'next/navigation';

import { Footer } from '@/components/layout/Footer';
import { API_URL } from '@/lib/api';
import { escapeJsonLd } from '@/lib/sanitize';
import { STORE_NAME } from '@/lib/store-defaults';
import { getServerSupabase } from '@/lib/supabase-server';
import DetailClient from './components/DetailClient';

export const revalidate = 300; // Revalidate every 5 minutes

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

/** Lookup product by slug or UUID. If UUID, redirect to slug. */
async function resolveProduct(idOrSlug: string) {
  const supabase = await getServerSupabase();
  const isUuid = UUID_RE.test(idOrSlug);

  if (isUuid) {
    // UUID access - lookup and redirect to slug
    const { data } = await supabase.from('produk').select('slug').eq('id', idOrSlug).single();
    if (data?.slug) {
      permanentRedirect(`/product/${data.slug}`);
    }
    // No slug yet (migration not run) - fall through to UUID lookup
    return supabase.from('produk').select('*').eq('id', idOrSlug).single();
  }

  // Slug access - canonical
  return supabase.from('produk').select('*').eq('slug', idOrSlug).single();
}

export async function generateMetadata({ params }: { params: Promise<{ id: string }> }): Promise<Metadata> {
  const { id } = await params;
  if (!id) return { title: 'URL Tidak Valid' };

  const supabase = await getServerSupabase();
  const isUuid = UUID_RE.test(id);
  const query = isUuid
    ? supabase.from('produk').select('nama_produk, deskripsi, slug').eq('id', id).single()
    : supabase.from('produk').select('nama_produk, deskripsi, slug').eq('slug', id).single();

  const { data } = await query;
  if (!data) notFound();

  const slug = data.slug || id;
  const title = data.nama_produk;
  const description = data.deskripsi
    ? data.deskripsi.slice(0, data.deskripsi.lastIndexOf(' ', 150) > 80 ? data.deskripsi.lastIndexOf(' ', 150) : 150)
    : `Kue kering premium dari ${STORE_NAME}`;

  return {
    title,
    description,
    openGraph: {
      title,
      description,
      url: `/product/${slug}`,
      type: 'article',
    },
    twitter: {
      card: 'summary_large_image',
      title,
      description,
    },
    alternates: { canonical: `/product/${slug}` },
    other: { 'product:price:amount': '', 'product:price:currency': 'IDR' },
  };
}

export default async function DetailPage({ params }: { params: Promise<{ id: string }> }) {
  const { id: idOrSlug } = await params;

  const produkRes = await resolveProduct(idOrSlug);

  if (!produkRes.data) {
    notFound();
  }

  const productId = produkRes.data.id;

  const supabase = await getServerSupabase();
  const [varianRes, reviewsRes] = await Promise.all([
    supabase.from('produk_varian').select('*').eq('produk_id', productId),
    supabase.from('reviews').select('*').eq('produk_id', productId).order('created_at', { ascending: false }),
  ]);

  const product = {
    id: produkRes.data.id,
    nama_produk: produkRes.data.nama_produk,
    deskripsi: produkRes.data.deskripsi,
    foto_2: produkRes.data.foto_2,
    foto_3: (varianRes.data || [])[0]?.foto_3 ?? null,
    variants: varianRes.data || [],
  };

  let fpGrowthProducts: Array<{ id: string; slug?: string; name: string; price: number; image: string; confidence: number; support: number }> = [];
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
  } catch (err) {
    console.error('[FP-Growth] Gagal fetch rekomendasi:', err instanceof Error ? err.message : err);
  }

  let fallbackProducts: Array<{ id: string; slug: string; name: string; price: number; image: string }> = [];

  {
    const excludeIds = [productId, ...fpGrowthProducts.map(p => p.id)];

    const supabaseFallback = await getServerSupabase();
    const { data: randomRes } = await supabaseFallback
      .from('produk')
      .select('id, nama_produk, slug')
      .not('id', 'in', `(${excludeIds.join(',')})`)
      .limit(5);

    const fallbackIds = (randomRes || []).map(r => r.id);
    const { data: fallbackVariants } = fallbackIds.length > 0
      ? await supabaseFallback.from('produk_varian').select('produk_id, price, img').in('produk_id', fallbackIds)
      : { data: [] };

    fallbackProducts = (randomRes || []).map(rp => {
      const variant = fallbackVariants?.find(v => v.produk_id === rp.id);
      return {
        id: rp.id,
        slug: (rp as typeof rp & { slug?: string }).slug || rp.id,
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

  const safeJsonLd = escapeJsonLd(jsonLd);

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
