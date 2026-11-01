const API_URL = process.env.NEXT_PUBLIC_API_URL || 'http://localhost:3001';

export { API_URL };

export function formatRupiah(value: number): string {
  return new Intl.NumberFormat('id-ID', {
    style: 'currency',
    currency: 'IDR',
    maximumFractionDigits: 0,
  }).format(value);
}
