import { ImageResponse } from 'next/og';

export const alt = 'Produk DapoerDjawa';
export const size = { width: 1200, height: 630 };
export const contentType = 'image/png';

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

const SUPABASE_URL = process.env.NEXT_PUBLIC_SUPABASE_URL ?? '';
const SUPABASE_KEY = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY ?? '';

export default async function Image({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;

  let name = 'Produk';
  let priceStr = '';

  try {
    if (SUPABASE_URL && SUPABASE_KEY) {
      const isUuid = UUID_RE.test(id);
      const filter = isUuid ? `id=eq.${id}` : `slug=eq.${id}`;
      const headers = { apikey: SUPABASE_KEY, Authorization: `Bearer ${SUPABASE_KEY}` };

      const prodRes = await fetch(
        `${SUPABASE_URL}/rest/v1/produk?select=id,nama_produk&${filter}&limit=1`,
        { headers },
      );
      if (prodRes.ok) {
        const rows = await prodRes.json();
        const product = rows[0];
        if (product?.nama_produk) name = product.nama_produk;

        const priceRes = await fetch(
          `${SUPABASE_URL}/rest/v1/produk_varian?select=price&produk_id=eq.${product?.id ?? id}&order=price.asc&limit=1`,
          { headers },
        );
        if (priceRes.ok) {
          const priceRows = await priceRes.json();
          const minPrice = priceRows[0]?.price ?? 0;
          if (minPrice) {
            priceStr = `Rp${minPrice.toLocaleString('id-ID')}`;
          }
        }
      }
    }
  } catch {
    // fallback to defaults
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
          DapoerDjawa
        </div>
        <div style={{ fontSize: 64, fontWeight: 800, color: '#111111' }}>
          {name}
        </div>
        {priceStr !== '' && (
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
