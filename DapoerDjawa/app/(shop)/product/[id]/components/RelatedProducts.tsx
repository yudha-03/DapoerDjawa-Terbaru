import React from "react";
import Link from "next/link";
import { ArrowRight, Sparkles, TrendingUp } from "lucide-react";
import { motion } from "framer-motion";

export interface RelatedProduct { id: string; name: string; price: number; image: string; }
export interface FpGrowthProduct extends RelatedProduct { confidence: number; support: number; }

interface RelatedProductsProps { 
  fpGrowthProducts: FpGrowthProduct[];
  fallbackProducts: RelatedProduct[];
  recommendationSource: string;
  currentProductName: string;
}

export default function RelatedProducts({ fpGrowthProducts, fallbackProducts, recommendationSource, currentProductName }: RelatedProductsProps) {
  const hasFpGrowth = recommendationSource === "fp-growth" && fpGrowthProducts.length > 0;
  const products = hasFpGrowth ? fpGrowthProducts : fallbackProducts;

  if (products.length === 0) return null;

  return (
    <div className="mt-8 md:mt-10 mb-12 md:mb-20">
      {/* Header section */}
      <div className="mb-6 md:mb-8">
        <div className="flex items-center gap-2 mb-1">
          {hasFpGrowth ? (
            <>
              <div className="flex h-7 w-7 items-center justify-center rounded-lg bg-amber-100">
                <Sparkles className="h-3.5 w-3.5 text-amber-600" />
              </div>
              <h2 className="text-xl md:text-2xl font-bold text-[#111111]">Sering Dibeli Bersamaan</h2>
            </>
          ) : (
            <h2 className="text-xl md:text-2xl font-bold text-[#111111]">Anda Mungkin Juga Suka</h2>
          )}
        </div>
        {hasFpGrowth && (
          <p className="text-xs md:text-sm text-gray-500 mt-1 ml-9">
            Berdasarkan pola belanja pelanggan yang membeli <span className="font-semibold text-gray-700">{currentProductName}</span>
          </p>
        )}
      </div>

      {/* Product grid */}
      <motion.div 
        className="grid grid-cols-2 gap-3 md:gap-4 lg:grid-cols-6 lg:gap-6"
        initial="hidden"
        whileInView="visible"
        viewport={{ once: true, margin: "-50px" }}
        variants={{
          hidden: { opacity: 0 },
          visible: { opacity: 1, transition: { staggerChildren: 0.08 } }
        }}
      >
        {products.map((p) => {
          const isFpGrowth = hasFpGrowth && "confidence" in p;
          const confidence = isFpGrowth ? (p as FpGrowthProduct).confidence : 0;

          return (
            <motion.div
              key={p.id}
              variants={{
                hidden: { opacity: 0, y: 20 },
                visible: { opacity: 1, y: 0, transition: { type: "spring", stiffness: 300, damping: 24 } }
              }}
            >
            <Link href={`/product/${p.id}`} className="group relative flex flex-col overflow-hidden rounded-xl md:rounded-[1.5rem] bg-white transition-all duration-300 hover:shadow-xl hover:-translate-y-1 border border-gray-100">
              {/* Badge confidence FP-Growth */}
              {isFpGrowth && (
                <div className="absolute top-2 left-2 z-10 flex items-center gap-1 rounded-full bg-amber-500 px-2 py-0.5 shadow-sm">
                  <TrendingUp className="h-2.5 w-2.5 text-white" />
                  <span className="text-[10px] font-bold text-white">{(confidence * 100).toFixed(0)}%</span>
                </div>
              )}
              <div className="relative aspect-square overflow-hidden bg-gray-50">
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img src={p.image} alt={p.name} className="w-full h-full object-cover transition-transform duration-700 group-hover:scale-110" />
              </div>
              <div className="flex flex-col p-3 md:p-5">
                <h3 className="mb-1 text-xs md:text-sm font-bold text-gray-800 truncate">{p.name}</h3>
                <p className="text-sm md:text-base font-bold text-[#111111]">Rp{p.price.toLocaleString("id-ID")}</p>
                {isFpGrowth && (
                  <p className="mt-1 text-[10px] text-amber-600 font-medium">
                    {(confidence * 100).toFixed(0)}% pembeli juga membeli ini
                  </p>
                )}
              </div>
            </Link>
            </motion.div>
          );
        })}

        <motion.div
          variants={{
            hidden: { opacity: 0, y: 20 },
            visible: { opacity: 1, y: 0, transition: { type: "spring", stiffness: 300, damping: 24 } }
          }}
        >
        <Link href="/" className="group flex flex-col items-center justify-center overflow-hidden rounded-xl md:rounded-[1.5rem] bg-gray-50 transition-all duration-300 hover:bg-gray-100 border border-gray-200 min-h-32 md:min-h-50">
          <div className="flex flex-col items-center justify-center p-3 md:p-4 text-center">
            <div className="bg-white p-3 md:p-4 rounded-full shadow-sm mb-2 md:mb-4 group-hover:scale-110 transition-transform">
              <ArrowRight className="w-5 h-5 md:w-6 md:h-6 text-gray-900" />
            </div>
            <span className="font-bold text-xs md:text-sm text-gray-900 leading-tight">Lihat Semua<br />Produk</span>
          </div>
        </Link>
        </motion.div>
      </motion.div>
    </div>
  );
}
