"use client";

import React, { useEffect, useState, useRef } from "react";
import Image from "next/image";
import Link from "next/link";
import { Sparkles, ShoppingCart, Loader2, TrendingUp } from "lucide-react";
import { supabase } from "@/lib/supabase";
import { useQueryClient } from "@tanstack/react-query";
import { toast } from "@/components/ui/toast";
import { trackImpressions, trackRecommendation } from "@/lib/trackRecommendation";

interface BundlingSuggestion {
  id: string;
  name: string;
  price: number;
  image: string;
  variantId: string;
  ukuran: string;
  stok: number;
  confidence: number;
  support: number;
  becauseOf: string;
}

interface CartBundlingSuggestionProps {
  cartProductNames: string[];
  userId: string | null;
}

export default function CartBundlingSuggestion({ cartProductNames, userId }: CartBundlingSuggestionProps) {
  const queryClient = useQueryClient();
  const [suggestions, setSuggestions] = useState<BundlingSuggestion[]>([]);
  const [isLoading, setIsLoading] = useState(false);
  const [addingItemId, setAddingItemId] = useState<string | null>(null);
  const impressionTracked = useRef(false);

  useEffect(() => {
    if (cartProductNames.length === 0) {
      setSuggestions([]);
      return;
    }

    const fetchSuggestions = async () => {
      setIsLoading(true);
      try {
        const apiUrl = process.env.NEXT_PUBLIC_API_URL || "http://localhost:3001";
        const res = await fetch(`${apiUrl}/analytics/recommendations/batch`, {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ productNames: cartProductNames }),
        });
        const data = await res.json();

        if (data.success && data.recommendations?.length > 0) {
          setSuggestions(data.recommendations);
          // Track impressions
          if (!impressionTracked.current) {
            impressionTracked.current = true;
            trackImpressions(
              "cart",
              data.recommendations.map((r: BundlingSuggestion) => ({
                productA: r.becauseOf,
                productB: r.name,
                confidence: r.confidence,
                support: r.support,
              }))
            );
          }
        } else {
          setSuggestions([]);
        }
      } catch (err) {
        console.error("Gagal fetch saran bundling:", err);
        setSuggestions([]);
      } finally {
        setIsLoading(false);
      }
    };

    fetchSuggestions();
  }, [cartProductNames.join(",")]); // eslint-disable-line react-hooks/exhaustive-deps

  const handleAddToCart = async (suggestion: BundlingSuggestion) => {
    if (!userId) {
      toast.add({ type: "error", title: "Belum Login", description: "Silakan login terlebih dahulu." });
      return;
    }

    setAddingItemId(suggestion.variantId);
    try {
      // Cek apakah sudah ada di cart
      const { data: existingItem } = await supabase
        .from("cart_items")
        .select("id, qty")
        .eq("user_id", userId)
        .eq("variant_id", suggestion.variantId)
        .maybeSingle();

      if (existingItem) {
        if (existingItem.qty + 1 > suggestion.stok) {
          toast.add({ type: "error", title: "Stok Tidak Cukup", description: `Stok ${suggestion.name} tersisa ${suggestion.stok - existingItem.qty} pcs lagi.` });
          return;
        }
        const { error } = await supabase.from("cart_items").update({ qty: existingItem.qty + 1 }).eq("id", existingItem.id);
        if (error) throw error;
      } else {
        const { error } = await supabase.from("cart_items").insert([{
          user_id: userId,
          variant_id: suggestion.variantId,
          qty: 1,
        }]);
        if (error) throw error;
      }

      await queryClient.invalidateQueries({ queryKey: ["cart"] });
      toast.add({ type: "success", title: "Ditambahkan!", description: `${suggestion.name} berhasil ditambahkan ke keranjang.` });

      // Track conversion
      trackRecommendation({
        eventType: "conversion",
        source: "cart",
        productA: suggestion.becauseOf,
        productB: suggestion.name,
        confidence: suggestion.confidence,
        support: suggestion.support,
      });

      // Hapus dari saran setelah ditambahkan
      setSuggestions((prev) => prev.filter((s) => s.variantId !== suggestion.variantId));
    } catch {
      toast.add({ type: "error", title: "Gagal", description: "Gagal menambahkan produk ke keranjang." });
    } finally {
      setAddingItemId(null);
    }
  };

  if (isLoading) {
    return (
      <div className="rounded-2xl border border-amber-100 bg-gradient-to-br from-amber-50/80 to-white p-5 md:p-6">
        <div className="flex items-center gap-2 mb-4">
          <div className="flex h-7 w-7 items-center justify-center rounded-lg bg-amber-100">
            <Sparkles className="h-3.5 w-3.5 text-amber-600" />
          </div>
          <span className="text-sm font-bold text-gray-400">Mencari rekomendasi bundling...</span>
        </div>
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          {[1, 2].map((i) => (
            <div key={i} className="animate-pulse rounded-xl border border-gray-100 bg-white p-3">
              <div className="flex items-center gap-3">
                <div className="h-14 w-14 rounded-xl bg-gray-100 shrink-0" />
                <div className="flex-1 space-y-2">
                  <div className="h-4 w-3/4 rounded bg-gray-100" />
                  <div className="h-3 w-1/2 rounded bg-gray-100" />
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    );
  }

  if (suggestions.length === 0) return null;

  return (
    <div className="rounded-2xl border border-amber-100 bg-gradient-to-br from-amber-50/80 to-white p-5 md:p-6">
      {/* Header */}
      <div className="flex items-start gap-2 mb-1">
        <div className="flex h-7 w-7 items-center justify-center rounded-lg bg-amber-100 shrink-0 mt-0.5">
          <Sparkles className="h-3.5 w-3.5 text-amber-600" />
        </div>
        <div>
          <h3 className="text-base font-bold text-gray-900">Sering Dibeli Bersamaan</h3>
          <p className="text-xs text-gray-500 mt-0.5">Berdasarkan pola belanja pelanggan lain</p>
        </div>
      </div>

      {/* Suggestion cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 mt-4">
        {suggestions.map((suggestion) => (
          <div
            key={suggestion.variantId}
            className="group relative flex items-center gap-3 rounded-xl border border-gray-100 bg-white p-3 transition-all hover:border-amber-200 hover:shadow-sm"
          >
            {/* Badge confidence */}
            <div className="absolute -top-2 -right-2 z-10 flex items-center gap-0.5 rounded-full bg-amber-500 px-1.5 py-0.5 shadow-sm">
              <TrendingUp className="h-2 w-2 text-white" />
              <span className="text-[9px] font-bold text-white">{(suggestion.confidence * 100).toFixed(0)}%</span>
            </div>

            {/* Product image */}
            <Link href={`/product/${suggestion.id}`} className="shrink-0">
              <div className="relative h-14 w-14 overflow-hidden rounded-xl border border-gray-100 bg-gray-50">
                <Image
                  src={suggestion.image}
                  alt={suggestion.name}
                  fill
                  sizes="56px"
                  className="object-cover transition-transform duration-500 group-hover:scale-110"
                />
              </div>
            </Link>

            {/* Product info */}
            <div className="flex-1 min-w-0">
              <Link href={`/product/${suggestion.id}`}>
                <h4 className="text-sm font-bold text-gray-900 truncate hover:text-amber-700 transition-colors">{suggestion.name}</h4>
              </Link>
              <p className="text-xs font-semibold text-gray-700">Rp{suggestion.price.toLocaleString("id-ID")}</p>
              <p className="text-[10px] text-amber-600 mt-0.5">
                {(suggestion.confidence * 100).toFixed(0)}% pembeli <span className="font-semibold">{suggestion.becauseOf}</span> juga membeli ini
              </p>
            </div>

            {/* Add to cart button */}
            <button
              onClick={() => handleAddToCart(suggestion)}
              disabled={addingItemId === suggestion.variantId}
              className="shrink-0 flex h-9 w-9 items-center justify-center rounded-xl bg-amber-500 text-white shadow-sm transition-all hover:bg-amber-600 active:scale-95 disabled:opacity-50"
              title="Tambah ke Keranjang"
            >
              {addingItemId === suggestion.variantId ? (
                <Loader2 className="h-4 w-4 animate-spin" />
              ) : (
                <ShoppingCart className="h-4 w-4" />
              )}
            </button>
          </div>
        ))}
      </div>
    </div>
  );
}
