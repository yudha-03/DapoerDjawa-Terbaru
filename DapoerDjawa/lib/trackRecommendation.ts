/**
 * Fire-and-forget tracking untuk rekomendasi FP-Growth.
 * Tidak blocking UI — error silently ignored.
 */

type EventType = "impression" | "click" | "conversion";
type EventSource = "product_detail" | "cart";

interface TrackEvent {
  eventType: EventType;
  source: EventSource;
  productA: string;       // Produk sumber rekomendasi
  productB: string;       // Produk yang direkomendasikan
  confidence: number;
  support: number;
}

const API_URL = process.env.NEXT_PUBLIC_API_URL || "http://localhost:3001";

export function trackRecommendation(event: TrackEvent) {
  // Fire-and-forget — no await, no error handling
  fetch(`${API_URL}/analytics/track`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(event),
  }).catch(() => {
    // Silent fail — tracking should never break UX
  });
}

/**
 * Track multiple impressions at once (batch).
 */
export function trackImpressions(
  source: EventSource,
  items: Array<{ productA: string; productB: string; confidence: number; support: number }>
) {
  items.forEach((item) => {
    trackRecommendation({
      eventType: "impression",
      source,
      ...item,
    });
  });
}
