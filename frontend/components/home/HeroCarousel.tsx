'use client';

import { useEffect, useState } from 'react';
import Image from 'next/image';
import Link from 'next/link';

import { Button } from '@/components/ui/button';

export interface Banner {
  id: string | number;
  img: string;
  alt: string;
  link?: string | null;
}

const isValidLink = (url: string) => url.startsWith('/') || /^https:\/\//i.test(url);

export default function HeroCarousel({ banners }: { banners: Banner[] }) {
  const [currentSlide, setCurrentSlide] = useState(0);

  useEffect(() => {
    if (banners.length <= 1) return;
    const timer = setInterval(() => setCurrentSlide((p) => (p + 1) % banners.length), 5000);
    return () => clearInterval(timer);
  }, [banners.length]);

  if (!banners?.length) return null;

  return (
    <div className="carousel relative container mx-auto px-4 md:px-0 max-w-[1600px]">
      <div className="carousel-inner relative w-full rounded-xl shadow-md bg-gray-100 flex items-center justify-center overflow-hidden">
        {banners.map((c, index) => {
          const img = (
            <div className="relative w-full aspect-[16/9] md:aspect-[7/2]">
              <Image
                src={c.img}
                alt={c.alt}
                fill
                priority={index === 0}
                sizes="(max-width: 768px) 100vw, 1200px"
                className="object-cover"
              />
            </div>
          );
          const safeLink = c.link && isValidLink(c.link) ? c.link : null;
          return (
            <div key={c.id} className={`w-full transition-all duration-700 ease-in-out ${index === currentSlide ? 'relative opacity-100 z-10 scale-100' : 'absolute top-0 left-0 opacity-0 z-0 pointer-events-none scale-[1.02]'}`}>
              {safeLink ? <Link href={safeLink} className="w-full block">{img}</Link> : <div className="w-full block">{img}</div>}
            </div>
          );
        })}
        {banners.length > 1 && (
          <>
            <Button variant="outline" size="icon" aria-label="Slide sebelumnya" onClick={() => setCurrentSlide((p) => (p - 1 + banners.length) % banners.length)} className="w-8 h-8 absolute left-2 rounded-full bg-white/80 z-20">‹</Button>
            <Button variant="outline" size="icon" aria-label="Slide selanjutnya" onClick={() => setCurrentSlide((p) => (p + 1) % banners.length)} className="w-8 h-8 absolute right-2 rounded-full bg-white/80 z-20">›</Button>
            <div className="absolute bottom-3 flex justify-center gap-2 z-20 w-full">
              {banners.map((_, idx) => (
                <button key={idx} onClick={() => setCurrentSlide(idx)} className={`h-2 rounded-full transition-all ${idx === currentSlide ? 'bg-gray-900 w-6' : 'bg-gray-400 w-2'}`} />
              ))}
            </div>
          </>
        )}
      </div>
    </div>
  );
}
