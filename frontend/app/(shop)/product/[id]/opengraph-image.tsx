import { ImageResponse } from 'next/og';

export const alt = 'Produk DapoerDjawa';
export const size = { width: 1200, height: 630 };
export const contentType = 'image/png';

export default async function Image({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;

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
          {id}
        </div>
        <div style={{ fontSize: 22, color: '#6b7280' }}>
          Kue kering premium - Balikpapan
        </div>
      </div>
    ),
    size,
  );
}
