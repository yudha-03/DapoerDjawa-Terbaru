import { ImageResponse } from 'next/og';
import { STORE_NAME } from '@/lib/store-defaults';

export const alt = 'Produk DapoerDjawa';
export const size = { width: 1200, height: 630 };
export const contentType = 'image/png';

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

async function fetchProduct(id: string) {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
  if (!url || !key) return null;

  const isUuid = UUID_RE.test(id);
  const filter = isUuid ? `id=eq.${id}` : `slug=eq.${id}`;

  const res = await fetch(
    `${url}/rest/v1/produk?select=id,nama_produk&${filter}&limit=1`,
    { headers: { apikey: key, Authorization: `Bearer ${key}` } },
  );
  if (!res.ok) return null;
  const rows = await res.json();
  return rows[0] ?? null;
}

async function fetchMinPrice(productId: string) {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
  if (!url || !key) return 0;

  const res = await fetch(
    `${url}/rest/v1/produk_varian?select=price&produk_id=eq.${productId}&order=price.asc&limit=1`,
    { headers: { apikey: key, Authorization: `Bearer ${key}` } },
  );
  if (!res.ok) return 0;
  const rows = await res.json();
  return rows[0]?.price ?? 0;
}

export default async function Image({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;

  let name = 'Produk';
  let priceStr = '';

  try {
    const product = await fetchProduct(id);
    if (product?.nama_produk) name = product.nama_produk;

    const minPrice = await fetchMinPrice(product?.id ?? id);
    if (minPrice) {
      priceStr = new Intl.NumberFormat('id-ID', {
        style: 'currency',
        currency: 'IDR',
        minimumFractionDigits: 0,
      }).format(minPrice);
    }
  } catch {
    // Gracefully degrade - render with defaults
  }

  return new ImageResponse(
    (
      <div
        style={{
          width: '100%',
          height: '100%',
          display: 'flex',
          flexDirection: 'column',
          justifyContent: 'center',
          background: '#fffbeb',
          padding: 64,
          gap: 24,
        }}
      >
        <div style={{ fontSize: 28, color: '#d97706', fontWeight: 600 }}>
          {STORE_NAME}
        </div>
        <div style={{ fontSize: 64, fontWeight: 800, color: '#111111' }}>
          {name}
        </div>
        {priceStr && (
          <div style={{ fontSize: 36, color: '#374151' }}>
            Mulai {priceStr}
          </div>
        )}
        <div style={{ fontSize: 22, color: '#6b7280' }}>
          Kue kering premium - Balikpapan
        </div>
      </div>
    ),
    size,
  );
}
