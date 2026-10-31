'use client';

import { useCallback, useEffect, useRef, useState } from 'react';
import Image from 'next/image';
import Link from 'next/link';
import { ChevronLeft, ChevronRight, Copy, Check } from 'lucide-react';

export interface Banner {
  id: string | number;
  img: string;
  alt: string;
  link?: string | null;
  title?: string | null;
  subtitle?: string | null;
  promoCode?: string | null;
  ctaText?: string | null;
}

const isValidLink = (url: string) => url.startsWith('/') || /^https:\/\//i.test(url);

function PromoCodeBadge({ code }: { code: string }) {
  const [copied, setCopied] = useState(false);

  const handleCopy = async (e: React.MouseEvent) => {
    e.preventDefault();
    e.stopPropagation();
    try {
      await navigator.clipboard.writeText(code);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // Fallback
      const el = document.createElement('textarea');
      el.value = code;
      document.body.appendChild(el);
      el.select();
      document.execCommand('copy');
      document.body.removeChild(el);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    }
  };

  return (
    <button
      onClick={handleCopy}
      className="group inline-flex items-center gap-2 rounded-lg border-2 border-dashed border-white/60 bg-white/15 px-3 py-1.5 backdrop-blur-sm transition-all hover:border-white hover:bg-white/25 active:scale-95 sm:px-4 sm:py-2"
      title="Klik untuk salin kode promo"
    >
      <span className="font-mono text-sm font-bold tracking-wider text-white sm:text-base">
        {code}
      </span>
      {copied ? (
        <Check className="h-3.5 w-3.5 text-green-300 sm:h-4 sm:w-4" />
      ) : (
        <Copy className="h-3.5 w-3.5 text-white/70 transition-colors group-hover:text-white sm:h-4 sm:w-4" />
      )}
    </button>
  );
}

export default function HeroCarousel({ banners }: { banners: Banner[] }) {
  const [current, setCurrent] = useState(0);
  const [paused, setPaused] = useState(false);
  const touchStart = useRef(0);
  const touchEnd = useRef(0);

  const next = useCallback(() => setCurrent((p) => (p + 1) % banners.length), [banners.length]);
  const prev = useCallback(() => setCurrent((p) => (p - 1 + banners.length) % banners.length), [banners.length]);

  useEffect(() => {
    if (banners.length <= 1 || paused) return;
    const timer = setInterval(next, 5000);
    return () => clearInterval(timer);
  }, [banners.length, paused, next]);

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

  const hasOverlay = (b: Banner) => b.title || b.subtitle || b.promoCode;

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
        {/* Aspect ratio container */}
        <div className="relative w-full aspect-[2/1] sm:aspect-[5/2] md:aspect-[3/1] lg:aspect-[10/3] xl:aspect-[7/2]">
          {banners.map((c, index) => {
            const isActive = index === current;
            const safeLink = c.link && isValidLink(c.link) ? c.link : null;
            const ctaText = c.ctaText || 'Belanja Sekarang';

            return (
              <div
                key={c.id}
                className={`absolute inset-0 ${isActive ? 'z-10' : 'z-0 pointer-events-none'}`}
                aria-hidden={!isActive}
              >
                {/* Background image */}
                <Image
                  src={c.img}
                  alt={c.alt}
                  fill
                  priority={index === 0}
                  sizes="(max-width: 640px) 100vw, (max-width: 1024px) 100vw, 1600px"
                  className={`object-cover transition-opacity duration-700 ease-in-out ${isActive ? 'opacity-100' : 'opacity-0'}`}
                />

                {/* Dark gradient overlay for text readability */}
                {hasOverlay(c) && (
                  <div className="absolute inset-0 bg-gradient-to-r from-black/60 via-black/30 to-transparent" />
                )}

                {/* Text overlay */}
                {hasOverlay(c) && (
                  <div className={`absolute inset-0 flex items-center transition-all duration-700 ${isActive ? 'opacity-100 translate-x-0' : 'opacity-0 -translate-x-4'}`}>
                    <div className="w-full px-6 sm:px-10 md:px-14 lg:px-20">
                      <div className="max-w-lg space-y-2 sm:space-y-3 md:space-y-4">
                        {/* Title */}
                        {c.title && (
                          <h2 className="text-lg font-bold leading-tight text-white drop-shadow-lg sm:text-2xl md:text-3xl lg:text-4xl">
                            {c.title}
                          </h2>
                        )}

                        {/* Subtitle */}
                        {c.subtitle && (
                          <p className="text-xs leading-relaxed text-white/90 drop-shadow-md sm:text-sm md:text-base lg:text-lg">
                            {c.subtitle}
                          </p>
                        )}

                        {/* Promo code */}
                        {c.promoCode && (
                          <div className="flex items-center gap-2 sm:gap-3">
                            <span className="text-[10px] font-semibold text-white/80 sm:text-xs">
                              Gunakan Kode:
                            </span>
                            <PromoCodeBadge code={c.promoCode} />
                          </div>
                        )}

                        {/* CTA button */}
                        {safeLink && (
                          <div className="pt-1 sm:pt-2">
                            <Link
                              href={safeLink}
                              tabIndex={isActive ? 0 : -1}
                              className="inline-flex items-center rounded-full bg-white px-4 py-2 text-xs font-bold text-gray-900 shadow-lg transition-all hover:bg-amber-50 hover:shadow-xl active:scale-95 sm:px-6 sm:py-2.5 sm:text-sm md:px-8 md:py-3 md:text-base"
                            >
                              {ctaText}
                              <ChevronRight className="ml-1 h-3.5 w-3.5 sm:h-4 sm:w-4" />
                            </Link>
                          </div>
                        )}
                      </div>
                    </div>
                  </div>
                )}

                {/* Clickable area when no overlay but has link */}
                {!hasOverlay(c) && safeLink && (
                  <Link href={safeLink} className="absolute inset-0 z-[5]" tabIndex={isActive ? 0 : -1}>
                    <span className="sr-only">{c.alt}</span>
                  </Link>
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
