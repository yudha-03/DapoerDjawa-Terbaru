import { ImageResponse } from 'next/og';

export const alt = 'Produk DapoerDjawa';
export const size = { width: 1200, height: 630 };
export const contentType = 'image/png';

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

export default async function Image({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;

  let name = 'Produk';
  let priceLabel = '';

  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

  if (url && key) {
    try {
      const isUuid = UUID_RE.test(id);
      const filter = isUuid ? `id=eq.${id}` : `slug=eq.${id}`;
      const headers: Record<string, string> = {
        apikey: key,
        Authorization: `Bearer ${key}`,
      };

      const prodRes = await fetch(
        `${url}/rest/v1/produk?select=id,nama_produk&${filter}&limit=1`,
        { headers, cache: 'no-store' },
      );

      if (prodRes.ok) {
        const rows: Array<{ id: string; nama_produk: string }> = await prodRes.json();
        const product = rows[0];
        if (product?.nama_produk) name = product.nama_produk;

        const pid = product?.id ?? id;
        const priceRes = await fetch(
          `${url}/rest/v1/produk_varian?select=price&produk_id=eq.${pid}&order=price.asc&limit=1`,
          { headers, cache: 'no-store' },
        );

        if (priceRes.ok) {
          const priceRows: Array<{ price: number }> = await priceRes.json();
          const p = priceRows[0]?.price;
          if (p && p > 0) {
            priceLabel = 'Mulai Rp' + p.toLocaleString('id-ID');
          }
        }
      }
    } catch {
      // render with defaults
    }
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
        {priceLabel !== '' && (
          <div style={{ fontSize: 36, color: '#374151' }}>
            {priceLabel}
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
