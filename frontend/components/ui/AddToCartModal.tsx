'use client';

import { useState, useCallback, createContext, useContext, useRef } from 'react';
import Image from 'next/image';
import Link from 'next/link';
import { CheckCircle, ShoppingCart, X } from 'lucide-react';
import { AnimatePresence, motion } from 'framer-motion';

type CartModalData = {
  productName: string;
  variant: string;
  qty: number;
  price: number;
  image: string;
};

type ShowCartModalFn = (data: CartModalData) => void;

const CartModalContext = createContext<ShowCartModalFn | null>(null);

export function useCartModal(): ShowCartModalFn {
  const fn = useContext(CartModalContext);
  if (!fn) throw new Error('useCartModal must be used within CartModalProvider');
  return fn;
}

export function CartModalProvider({ children }: { children: React.ReactNode }) {
  const [state, setState] = useState<(CartModalData & { open: boolean }) | null>(null);
  const timerRef = useRef<ReturnType<typeof setTimeout> | null>(null);

  const show = useCallback<ShowCartModalFn>((data) => {
    if (timerRef.current) clearTimeout(timerRef.current);
    setState({ ...data, open: true });
    timerRef.current = setTimeout(() => setState(null), 8000);
  }, []);

  const close = () => {
    if (timerRef.current) clearTimeout(timerRef.current);
    setState(null);
  };

  const formatRupiah = (n: number) =>
    new Intl.NumberFormat('id-ID', { style: 'currency', currency: 'IDR', minimumFractionDigits: 0 }).format(n);

  return (
    <CartModalContext.Provider value={show}>
      {children}
      <AnimatePresence>
        {state?.open && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            transition={{ duration: 0.15 }}
            className="fixed inset-0 z-[90] flex items-center justify-center bg-black/40 backdrop-blur-sm px-4"
            onClick={close}
          >
            <motion.div
              initial={{ opacity: 0, scale: 0.95, y: 10 }}
              animate={{ opacity: 1, scale: 1, y: 0 }}
              exit={{ opacity: 0, scale: 0.95, y: 10 }}
              transition={{ duration: 0.2 }}
              onClick={(e) => e.stopPropagation()}
              className="w-full max-w-sm rounded-2xl bg-white p-6 shadow-2xl border border-gray-100"
            >
              {/* Header */}
              <div className="flex items-center justify-between mb-4">
                <div className="flex items-center gap-2">
                  <div className="flex h-8 w-8 items-center justify-center rounded-full bg-green-100">
                    <CheckCircle className="h-4.5 w-4.5 text-green-600" />
                  </div>
                  <span className="text-sm font-bold text-gray-900">Ditambahkan ke Keranjang</span>
                </div>
                <button onClick={close} className="rounded-lg p-2 text-gray-400 hover:bg-gray-100 hover:text-gray-600 transition">
                  <X className="h-4 w-4" />
                </button>
              </div>

              {/* Product info */}
              <div className="flex gap-3 rounded-xl bg-gray-50 p-3 mb-5">
                <div className="relative h-16 w-16 shrink-0 overflow-hidden rounded-lg bg-white border border-gray-100">
                  <Image
                    src={state.image || '/placeholder.jpg'}
                    alt={state.productName}
                    fill
                    className="object-cover"
                    sizes="64px"
                  />
                </div>
                <div className="flex-1 min-w-0">
                  <p className="text-sm font-bold text-gray-900 truncate">{state.productName}</p>
                  <p className="text-xs text-gray-500 mt-0.5">{state.variant} - {state.qty} pcs</p>
                  <p className="text-sm font-bold text-gray-900 mt-1">{formatRupiah(state.price * state.qty)}</p>
                </div>
              </div>

              {/* CTA buttons */}
              <div className="flex gap-2.5">
                <button
                  onClick={close}
                  className="flex-1 rounded-xl px-4 py-2.5 text-sm font-semibold text-gray-700 bg-gray-100 hover:bg-gray-200 transition active:scale-[0.98]"
                >
                  Lanjut Belanja
                </button>
                <Link
                  href="/cart"
                  onClick={close}
                  className="flex-1 flex items-center justify-center gap-2 rounded-xl px-4 py-2.5 text-sm font-bold text-white bg-black hover:bg-gray-800 transition active:scale-[0.98]"
                >
                  <ShoppingCart className="h-4 w-4" />
                  Lihat Keranjang
                </Link>
              </div>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>
    </CartModalContext.Provider>
  );
}
