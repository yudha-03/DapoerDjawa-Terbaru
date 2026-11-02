import { ImageResponse } from 'next/og';
import { STORE_NAME } from '@/lib/store-defaults';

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
  let priceStr = '';

  try {
    const { createClient } = await import('@supabase/supabase-js');
    const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
    const key = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

    if (url && key) {
      const supabase = createClient(url, key);
      const isUuid = UUID_RE.test(id);

      const query = isUuid
        ? supabase.from('produk').select('id, nama_produk').eq('id', id).single()
        : supabase.from('produk').select('id, nama_produk').eq('slug', id).single();

      const { data } = await query;
      if (data?.nama_produk) name = data.nama_produk;
      const productId = data?.id ?? id;

      const { data: variants } = await supabase
        .from('produk_varian')
        .select('price')
        .eq('produk_id', productId)
        .order('price', { ascending: true });

      const minPrice = variants?.[0]?.price ?? 0;
      if (minPrice) {
        priceStr = new Intl.NumberFormat('id-ID', { style: 'currency', currency: 'IDR', minimumFractionDigits: 0 }).format(minPrice);
      }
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
