'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { X } from 'lucide-react';

export default function CookieConsent() {
  const [show, setShow] = useState(false);

  useEffect(() => {
    const consent = localStorage.getItem('cookie-consent');
    if (!consent) {
      const timer = setTimeout(() => setShow(true), 1500);
      return () => clearTimeout(timer);
    }
  }, []);

  const handleAccept = () => {
    localStorage.setItem('cookie-consent', 'accepted');
    setShow(false);
  };

  const handleDismiss = () => {
    localStorage.setItem('cookie-consent', 'dismissed');
    setShow(false);
  };

  if (!show) return null;

  return (
    <div className="fixed bottom-0 left-0 right-0 z-50 animate-in slide-in-from-bottom-4 duration-300">
      <div className="mx-auto max-w-4xl p-4">
        <div className="flex flex-col sm:flex-row items-start sm:items-center gap-4 rounded-2xl border border-gray-200 bg-white p-4 sm:p-5 shadow-xl">
          <div className="flex-1 min-w-0">
            <p className="text-sm text-gray-700">
              Website ini menggunakan cookie untuk menjaga sesi login Anda. Kami tidak menggunakan cookie pelacakan untuk iklan.{' '}
              <Link href="/privacy-policy" className="font-semibold text-gray-900 hover:underline">
                Kebijakan Privasi
              </Link>
            </p>
          </div>
          <div className="flex items-center gap-2 shrink-0">
            <button
              onClick={handleAccept}
              className="rounded-xl bg-black px-5 py-2.5 text-xs font-bold text-white transition hover:bg-gray-800 active:scale-[0.98]"
            >
              Terima
            </button>
            <button
              onClick={handleDismiss}
              className="rounded-xl p-2 text-gray-400 transition hover:bg-gray-100 hover:text-gray-600"
              aria-label="Tutup"
            >
              <X className="h-4 w-4" />
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
