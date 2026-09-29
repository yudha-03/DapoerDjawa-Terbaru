import type { Metadata } from 'next';

import { STORE_NAME } from '@/lib/store-defaults';
import ReturnPolicy from './components/ReturnPolicy';

export const metadata: Metadata = {
  title: `Kebijakan Pengembalian | ${STORE_NAME}`,
  description: `Syarat dan prosedur pengembalian barang atau dana di ${STORE_NAME}.`,
};

export default function ReturnPolicyPage() {
  return <ReturnPolicy />;
}
