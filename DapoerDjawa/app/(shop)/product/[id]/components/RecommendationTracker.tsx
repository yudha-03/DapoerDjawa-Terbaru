"use client";

import { useEffect, useRef } from "react";
import { trackImpressions } from "@/lib/trackRecommendation";

interface Props {
  currentProductName: string;
  products: Array<{ name: string; confidence: number; support: number }>;
  children: React.ReactNode;
}

/**
 * Wrapper yang fire impression tracking saat rekomendasi FP-Growth tampil di viewport.
 * Hanya fire sekali per mount.
 */
export default function RecommendationTracker({ currentProductName, products, children }: Props) {
  const tracked = useRef(false);

  useEffect(() => {
    if (tracked.current || products.length === 0) return;
    tracked.current = true;

    trackImpressions(
      "product_detail",
      products.map((p) => ({
        productA: currentProductName,
        productB: p.name,
        confidence: p.confidence,
        support: p.support,
      }))
    );
  }, [currentProductName, products]);

  return <>{children}</>;
}
