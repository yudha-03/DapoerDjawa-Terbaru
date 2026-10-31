'use client';

import { useCallback, useEffect, useRef, useState } from 'react';
import Image from 'next/image';
import Link from 'next/link';
import { ChevronLeft, ChevronRight } from 'lucide-react';

export interface Banner {
  id: string | number;
  img: string;
  alt: string;
  link?: string | null;
}

const isValidLink = (url: string) => url.startsWith('/') || /^https:\/\//i.test(url);

export default function HeroCarousel({ banners }: { banners: Banner[] }) {
  const [current, setCurrent] = useState(0);
  const [paused, setPaused] = useState(false);
  const touchStart = useRef(0);
  const touchEnd = useRef(0);

  const next = useCallback(() => setCurrent((p) => (p + 1) % banners.length), [banners.length]);
  const prev = useCallback(() => setCurrent((p) => (p - 1 + banners.length) % banners.length), [banners.length]);

  // Auto-advance with pause on hover
  useEffect(() => {
    if (banners.length <= 1 || paused) return;
    const timer = setInterval(next, 5000);
    return () => clearInterval(timer);
  }, [banners.length, paused, next]);

  // Swipe handlers
  const onTouchStart = (e: React.TouchEvent) => {
    touchStart.current = e.targetTouches[0].clientX;
    touchEnd.current = e.targetTouches[0].clientX;
  };
  const onTouchMove = (e: React.TouchEvent) => {
    touchEnd.current = e.targetTouches[0].clientX;
  };
  const onTouchEnd = () => {
    const diff = touchStart.current - touchEnd.current;
    if (Math.abs(diff) > 50) {
      diff > 0 ? next() : prev();
    }
  };

  if (!banners?.length) return null;

  return (
    <div className="carousel relative mx-auto w-full max-w-[1600px] px-4 md:px-6 lg:px-8">
      <div
        className="carousel-inner relative w-full overflow-hidden rounded-2xl bg-gray-100 shadow-lg"
        onMouseEnter={() => setPaused(true)}
        onMouseLeave={() => setPaused(false)}
        onTouchStart={onTouchStart}
        onTouchMove={onTouchMove}
        onTouchEnd={onTouchEnd}
      >
        {/* Aspect ratio container - gradual breakpoints, gap minimal */}
        <div className="relative w-full aspect-[2/1] sm:aspect-[5/2] md:aspect-[3/1] lg:aspect-[10/3] xl:aspect-[7/2]">
          {banners.map((c, index) => {
            const isActive = index === current;
            const img = (
              <Image
                src={c.img}
                alt={c.alt}
                fill
                priority={index === 0}
                sizes="(max-width: 640px) 100vw, (max-width: 1024px) 100vw, 1600px"
                className={`object-cover transition-opacity duration-700 ease-in-out ${isActive ? 'opacity-100' : 'opacity-0'}`}
              />
            );
            const safeLink = c.link && isValidLink(c.link) ? c.link : null;
            return (
              <div
                key={c.id}
                className={`absolute inset-0 ${isActive ? 'z-10' : 'z-0 pointer-events-none'}`}
                aria-hidden={!isActive}
              >
                {safeLink ? (
                  <Link href={safeLink} className="block h-full w-full" tabIndex={isActive ? 0 : -1}>
                    {img}
                  </Link>
                ) : (
                  img
                )}
              </div>
            );
          })}
        </div>

        {/* Navigation arrows */}
        {banners.length > 1 && (
          <>
            <button
              aria-label="Slide sebelumnya"
              onClick={prev}
              className="absolute left-2 top-1/2 z-20 flex h-10 w-10 -translate-y-1/2 items-center justify-center rounded-full bg-white/80 shadow-md backdrop-blur-sm transition-all hover:bg-white hover:scale-110 md:left-4 md:h-11 md:w-11"
            >
              <ChevronLeft className="h-5 w-5 text-gray-700" />
            </button>
            <button
              aria-label="Slide selanjutnya"
              onClick={next}
              className="absolute right-2 top-1/2 z-20 flex h-10 w-10 -translate-y-1/2 items-center justify-center rounded-full bg-white/80 shadow-md backdrop-blur-sm transition-all hover:bg-white hover:scale-110 md:right-4 md:h-11 md:w-11"
            >
              <ChevronRight className="h-5 w-5 text-gray-700" />
            </button>

            {/* Dot indicators */}
            <div className="absolute bottom-3 z-20 flex w-full justify-center gap-2 md:bottom-4">
              {banners.map((_, idx) => (
                <button
                  key={idx}
                  onClick={() => setCurrent(idx)}
                  aria-label={`Slide ${idx + 1}`}
                  className={`h-2 rounded-full transition-all duration-300 ${idx === current ? 'w-7 bg-white shadow-md' : 'w-2 bg-white/50 hover:bg-white/70'}`}
                />
              ))}
            </div>
          </>
        )}
      </div>
    </div>
  );
}
