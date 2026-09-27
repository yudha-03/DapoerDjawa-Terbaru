"use client";

import { useState, useEffect } from "react";
import {
  BarChart3,
  BookOpen,
  Clock,
  Download,
  FileText,
  Info,
  RefreshCw,
  SlidersHorizontal,
  Sparkles,
  ChevronRight,
} from "lucide-react";
import jsPDF from "jspdf";
import autoTable from "jspdf-autotable";
import { supabase } from "@/lib/supabase";
import toast, { Toaster } from "react-hot-toast";

// ===== Types =====

interface JsPDFCustom extends jsPDF {
  lastAutoTable: {
    finalY: number;
  };
}

interface EffectivenessData {
  totalImpressions: number;
  totalConversions: number;
  conversionRate: number;
  bySource: Record<string, { impressions: number; conversions: number; rate: number }>;
  topConverted: Array<{ product: string; count: number; avgConfidence: number }>;
  dailyTrend: Array<{ date: string; impressions: number; conversions: number }>;
}

interface TestResult {
  minSupport: number;
  minConfidence: number;
  totalRules: number;
  totalTransactions: number;
  executionTime: number;
  rules: Array<{ product_a: string; product_b: string; support: number; confidence: number }>;
}

export default function AnalysisFpGrowthTab() {
  // Efektivitas Rekomendasi
  const [effectivenessData, setEffectivenessData] = useState<EffectivenessData | null>(null);
  const [isLoadingEffectiveness, setIsLoadingEffectiveness] = useState(false);

  // Panel Penjelasan
  const [showExplanation, setShowExplanation] = useState(false);

  // Export & Performa
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const [fpGrowthProcessData, setFpGrowthProcessData] = useState<any>(null);
  const [fpGrowthExecutionTime, setFpGrowthExecutionTime] = useState<number | null>(null);
  const [isExportingProcess, setIsExportingProcess] = useState(false);
  const [currentRulesCount, setCurrentRulesCount] = useState(0);

  // Pengujian Parameter
  const [testResults, setTestResults] = useState<TestResult[]>([]);
  const [isRunningTest, setIsRunningTest] = useState(false);
  const [activeMinSupport] = useState(0.05);
  const [activeMinConfidence] = useState(0.3);
  const [isGenerating, setIsGenerating] = useState(false);

  // ===== Handlers =====

  // Single FP-Growth run untuk export PDF (tanpa harus jalankan 24 pengujian)
  const handleGenerateForExport = async () => {
    setIsGenerating(true);
    try {
      const { data: { session } } = await supabase.auth.getSession();
      const response = await fetch(`${process.env.NEXT_PUBLIC_API_URL || 'http://localhost:3001'}/analytics/fp-growth/test`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          ...(session?.access_token ? { Authorization: `Bearer ${session.access_token}` } : {}),
        },
        body: JSON.stringify({ minSupport: activeMinSupport, minConfidence: activeMinConfidence }),
      });
      const res = await response.json();
      if (res.success && res.processData) {
        setFpGrowthProcessData(res.processData);
        setCurrentRulesCount(res.totalRules || 0);
        if (typeof res.executionTimeMs === "number") {
          setFpGrowthExecutionTime(res.executionTimeMs);
        }
        toast.success("Data proses FP-Growth berhasil dimuat. Silakan export PDF.");
      } else {
        toast.error("Gagal generate data proses.");
      }
    } catch {
      toast.error("Gagal menjalankan FP-Growth.");
    } finally {
      setIsGenerating(false);
    }
  };

  const handleFetchEffectiveness = async () => {
    setIsLoadingEffectiveness(true);
    try {
      const { data: { session } } = await supabase.auth.getSession();
      const res = await fetch(`${process.env.NEXT_PUBLIC_API_URL || 'http://localhost:3001'}/analytics/effectiveness`, {
        headers: {
          ...(session?.access_token ? { Authorization: `Bearer ${session.access_token}` } : {}),
        },
      });
      const data = await res.json();
      if (data.success) {
        setEffectivenessData(data);
      }
    } catch {
      toast.error("Gagal memuat data efektivitas.");
    } finally {
      setIsLoadingEffectiveness(false);
    }
  };

  useEffect(() => {
    handleFetchEffectiveness();
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const handleRunParameterTest = async () => {
    setIsRunningTest(true);
    setTestResults([]);

    const supportValues = [0.01, 0.03, 0.05, 0.1, 0.15, 0.2];
    const confidenceValues = [0.2, 0.3, 0.5, 0.7];

    try {
      const { data: { session } } = await supabase.auth.getSession();
      const results: TestResult[] = [];

      for (const sup of supportValues) {
        for (const conf of confidenceValues) {
          const startTime = performance.now();
          const response = await fetch(`${process.env.NEXT_PUBLIC_API_URL || 'http://localhost:3001'}/analytics/fp-growth/test`, {
            method: "POST",
            headers: {
              "Content-Type": "application/json",
              ...(session?.access_token ? { Authorization: `Bearer ${session.access_token}` } : {}),
            },
            body: JSON.stringify({ minSupport: sup, minConfidence: conf }),
          });
          const endTime = performance.now();
          const res = await response.json();

          if (res.success) {
            // Simpan processData + executionTime dari run pertama untuk export PDF
            if (!fpGrowthProcessData && res.processData) {
              setFpGrowthProcessData(res.processData);
              setCurrentRulesCount(res.totalRules || 0);
            }
            if (fpGrowthExecutionTime == null && typeof res.executionTimeMs === "number") {
              setFpGrowthExecutionTime(res.executionTimeMs);
            }

            results.push({
              minSupport: sup,
              minConfidence: conf,
              totalRules: res.totalRules || 0,
              totalTransactions: res.processData?.parameters?.totalTransactions || 0,
              executionTime: res.executionTimeMs || Math.round(endTime - startTime),
              rules: res.processData?.step8_rules?.map((r: { product_a: string; product_b: string; support: number; confidence: number }) => ({
                product_a: r.product_a,
                product_b: r.product_b,
                support: r.support,
                confidence: r.confidence,
              })) || [],
            });
          }
        }
      }

      setTestResults(results);
      toast.success(`Pengujian selesai! ${results.length} kombinasi parameter diuji.`);
    } catch {
      toast.error("Gagal menjalankan pengujian parameter.");
    } finally {
      setIsRunningTest(false);
    }
  };

  const handleExportProcessPDF = () => {
    if (!fpGrowthProcessData) {
      toast.error("Jalankan Pengujian Parameter terlebih dahulu sebelum export.");
      return;
    }
    setIsExportingProcess(true);
    try {
      const doc = new jsPDF("p", "mm", "a4");
      const pageW = doc.internal.pageSize.getWidth();
      const margin = 14;
      let y = 15;

      // Header
      doc.setFillColor(79, 70, 229);
      doc.rect(0, 0, pageW, 32, "F");
      doc.setTextColor(255, 255, 255);
      doc.setFontSize(16);
      doc.setFont("helvetica", "bold");
      doc.text("Laporan Proses Algoritma FP-Growth", margin, 14);
      doc.setFontSize(9);
      doc.setFont("helvetica", "normal");
      doc.text("DapoerDjawa - Sistem Rekomendasi Bundling Produk", margin, 21);
      const pdfNow = new Date();
      doc.text(`Digenerate: ${pdfNow.toLocaleDateString("id-ID", { day: "numeric", month: "long", year: "numeric" })} ${pdfNow.toLocaleTimeString("id-ID")}`, margin, 27);
      doc.setTextColor(0, 0, 0);
      y = 40;

      // Parameter Info
      const params = fpGrowthProcessData.parameters || {};
      doc.setFillColor(248, 250, 252);
      doc.roundedRect(margin, y, pageW - 2 * margin, 22, 3, 3, "F");
      doc.setFontSize(10);
      doc.setFont("helvetica", "bold");
      doc.text("Parameter", margin + 4, y + 6);
      doc.setFont("helvetica", "normal");
      doc.setFontSize(9);
      doc.text(`Min Support: ${params.minSupport ?? "-"}  |  Min Confidence: ${params.minConfidence ?? "-"}  |  Min Support Count: ${params.minSupportCount ?? "-"}`, margin + 4, y + 12);
      doc.text(`Total Transaksi: ${params.totalTransactions ?? "-"}  |  Waktu Eksekusi: ${fpGrowthExecutionTime != null ? `${fpGrowthExecutionTime} ms` : "-"}`, margin + 4, y + 18);
      y += 28;

      // Step 1: Semua Item
      if (fpGrowthProcessData.step1_allItems?.length > 0) {
        doc.setFontSize(11);
        doc.setFont("helvetica", "bold");
        doc.text("Step 1: Semua Item & Frekuensi", margin, y);
        y += 4;
        autoTable(doc, {
          startY: y,
          head: [["Item", "Count", "Support"]],
          body: fpGrowthProcessData.step1_allItems.map((it: { item: string; count: number; support: number }) => [
            it.item, it.count.toString(), (it.support * 100).toFixed(2) + "%",
          ]),
          margin: { left: margin, right: margin },
          styles: { fontSize: 7, cellPadding: 1.5 },
          headStyles: { fillColor: [79, 70, 229], textColor: 255 },
          alternateRowStyles: { fillColor: [248, 250, 252] },
        });
        y = (doc as JsPDFCustom).lastAutoTable.finalY + 6;
      }

      // Step 2: Frequent Items
      if (fpGrowthProcessData.step2_frequentItems?.length > 0) {
        if (y > 250) { doc.addPage(); y = 15; }
        doc.setFontSize(11);
        doc.setFont("helvetica", "bold");
        doc.text("Step 2: Item Frekuen (>= min support)", margin, y);
        y += 4;
        autoTable(doc, {
          startY: y,
          head: [["Item", "Count", "Support"]],
          body: fpGrowthProcessData.step2_frequentItems.map((it: { item: string; count: number; support: number }) => [
            it.item, it.count.toString(), (it.support * 100).toFixed(2) + "%",
          ]),
          margin: { left: margin, right: margin },
          styles: { fontSize: 7, cellPadding: 1.5 },
          headStyles: { fillColor: [34, 197, 94], textColor: 255 },
          alternateRowStyles: { fillColor: [240, 253, 244] },
        });
        y = (doc as JsPDFCustom).lastAutoTable.finalY + 6;
      }

      // Step 6: Conditional Pattern Bases
      if (fpGrowthProcessData.step6_conditionalPatterns?.length > 0) {
        if (y > 250) { doc.addPage(); y = 15; }
        doc.setFontSize(11);
        doc.setFont("helvetica", "bold");
        doc.text("Step 6: Conditional Pattern Bases", margin, y);
        y += 4;
        autoTable(doc, {
          startY: y,
          head: [["Item", "Conditional Patterns", "Frequent Itemsets"]],
          body: fpGrowthProcessData.step6_conditionalPatterns.map((cp: { item: string; patterns: Array<{ items: string[]; count: number }>; frequentItemsets: Array<{ items: string[]; support: number }> }) => [
            cp.item,
            cp.patterns.map((p: { items: string[]; count: number }) => `{${p.items.join(", ")}} : ${p.count}`).join("\n") || "-",
            cp.frequentItemsets.map((fi: { items: string[]; support: number }) => `{${fi.items.join(", ")}} (${(fi.support * 100).toFixed(1)}%)`).join("\n") || "-",
          ]),
          margin: { left: margin, right: margin },
          styles: { fontSize: 7, cellPadding: 1.5 },
          headStyles: { fillColor: [234, 179, 8], textColor: 0 },
          alternateRowStyles: { fillColor: [254, 252, 232] },
        });
        y = (doc as JsPDFCustom).lastAutoTable.finalY + 6;
      }

      // Step 8: Association Rules
      if (fpGrowthProcessData.step8_rules?.length > 0) {
        if (y > 250) { doc.addPage(); y = 15; }
        doc.setFontSize(11);
        doc.setFont("helvetica", "bold");
        doc.text("Step 8: Association Rules (Hasil Akhir)", margin, y);
        y += 4;
        autoTable(doc, {
          startY: y,
          head: [["#", "Produk A", "Produk B", "Support", "Confidence"]],
          body: fpGrowthProcessData.step8_rules.map((r: { product_a: string; product_b: string; support: number; confidence: number }, i: number) => [
            (i + 1).toString(),
            r.product_a,
            r.product_b,
            (r.support * 100).toFixed(2) + "%",
            (r.confidence * 100).toFixed(2) + "%",
          ]),
          margin: { left: margin, right: margin },
          styles: { fontSize: 7, cellPadding: 1.5 },
          headStyles: { fillColor: [79, 70, 229], textColor: 255 },
          alternateRowStyles: { fillColor: [248, 250, 252] },
        });
        y = (doc as JsPDFCustom).lastAutoTable.finalY + 6;
      }

      // Execution Time Footer
      if (y > 270) { doc.addPage(); y = 15; }
      doc.setFillColor(240, 253, 244);
      doc.roundedRect(margin, y, pageW - 2 * margin, 14, 3, 3, "F");
      doc.setFontSize(9);
      doc.setFont("helvetica", "bold");
      doc.setTextColor(22, 163, 74);
      doc.text(`Waktu Eksekusi Server: ${fpGrowthExecutionTime != null ? `${fpGrowthExecutionTime} ms` : "-"}`, margin + 4, y + 6);
      doc.text(`Total Rules: ${fpGrowthProcessData.step8_rules?.length || 0}`, margin + 4, y + 11);
      doc.setTextColor(0, 0, 0);

      // Page numbers
      const totalPages = doc.getNumberOfPages();
      for (let i = 1; i <= totalPages; i++) {
        doc.setPage(i);
        doc.setFontSize(7);
        doc.setTextColor(150);
        doc.text(`Halaman ${i} / ${totalPages}`, pageW - margin, doc.internal.pageSize.getHeight() - 7, { align: "right" });
        doc.text("DapoerDjawa - Laporan Proses FP-Growth", margin, doc.internal.pageSize.getHeight() - 7);
      }

      doc.save(`Laporan-Proses-FP-Growth-${pdfNow.toISOString().split("T")[0]}.pdf`);
      toast.success("Laporan proses FP-Growth berhasil di-export!");
    } catch (err) {
      console.error("Export PDF error:", err);
      toast.error("Gagal export PDF proses FP-Growth.");
    } finally {
      setIsExportingProcess(false);
    }
  };

  // ===== RENDER =====

  return (
    <div className="flex flex-col gap-4 sm:gap-6">
      <Toaster position="top-right" toastOptions={{ duration: 4000 }} />

      {/* HEADER */}
      <div className="flex items-center gap-3">
        <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-indigo-100">
          <BarChart3 className="h-5 w-5 text-indigo-600" />
        </div>
        <div>
          <h2 className="text-lg sm:text-xl font-bold text-gray-900">Analisis FP-Growth</h2>
          <p className="text-xs text-gray-500">Efektivitas rekomendasi, pengujian parameter, dan export laporan proses</p>
        </div>
      </div>

      {/* 1. EFEKTIVITAS REKOMENDASI */}
      <div className="rounded-2xl border border-emerald-100 bg-white p-3 sm:p-6 shadow-xs">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 mb-5">
          <div className="flex items-center gap-2">
            <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-emerald-100">
              <BarChart3 className="h-4 w-4 text-emerald-600" />
            </div>
            <div>
              <h3 className="text-base sm:text-lg font-bold text-gray-900">Efektivitas Rekomendasi</h3>
              <p className="text-xs text-gray-500">Tracking impression & conversion dari rekomendasi FP-Growth</p>
            </div>
          </div>
          <button
            onClick={handleFetchEffectiveness}
            disabled={isLoadingEffectiveness}
            className="flex items-center justify-center gap-2 rounded-lg bg-emerald-600 px-4 py-2 text-sm font-semibold text-white shadow-sm transition hover:bg-emerald-700 disabled:opacity-50 active:scale-95"
          >
            <RefreshCw className={`h-3.5 w-3.5 ${isLoadingEffectiveness ? "animate-spin" : ""}`} />
            Refresh
          </button>
        </div>

        {isLoadingEffectiveness && (
          <div className="flex items-center justify-center gap-3 py-10">
            <RefreshCw className="h-5 w-5 animate-spin text-emerald-500" />
            <p className="text-sm text-gray-500">Memuat data efektivitas...</p>
          </div>
        )}

        {!isLoadingEffectiveness && effectivenessData && (
          <div className="space-y-5">
            {/* Summary Cards */}
            <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
              <div className="rounded-xl bg-blue-50 border border-blue-100 p-3 sm:p-4">
                <p className="text-[10px] sm:text-xs font-semibold text-blue-600 uppercase mb-1">Total Impressions</p>
                <p className="text-xl sm:text-2xl font-bold text-gray-900">{effectivenessData.totalImpressions.toLocaleString("id-ID")}</p>
                <p className="text-[10px] text-gray-500 mt-1">Rekomendasi ditampilkan</p>
              </div>
              <div className="rounded-xl bg-emerald-50 border border-emerald-100 p-3 sm:p-4">
                <p className="text-[10px] sm:text-xs font-semibold text-emerald-600 uppercase mb-1">Total Conversions</p>
                <p className="text-xl sm:text-2xl font-bold text-gray-900">{effectivenessData.totalConversions.toLocaleString("id-ID")}</p>
                <p className="text-[10px] text-gray-500 mt-1">Ditambah ke keranjang</p>
              </div>
              <div className="rounded-xl bg-amber-50 border border-amber-100 p-3 sm:p-4">
                <p className="text-[10px] sm:text-xs font-semibold text-amber-600 uppercase mb-1">Conversion Rate</p>
                <p className="text-xl sm:text-2xl font-bold text-gray-900">{(effectivenessData.conversionRate * 100).toFixed(1)}%</p>
                <p className="text-[10px] text-gray-500 mt-1">Rasio konversi</p>
              </div>
            </div>

            {/* Per Source */}
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              {Object.entries(effectivenessData.bySource).map(([source, data]) => (
                <div key={source} className="rounded-xl border border-gray-100 p-3 sm:p-4">
                  <p className="text-xs font-bold text-gray-700 mb-2">
                    {source === "product_detail" ? "📦 Halaman Produk" : "🛒 Halaman Cart"}
                  </p>
                  <div className="flex items-center justify-between text-sm">
                    <span className="text-gray-500">Impressions</span>
                    <span className="font-bold text-gray-900">{data.impressions.toLocaleString("id-ID")}</span>
                  </div>
                  <div className="flex items-center justify-between text-sm">
                    <span className="text-gray-500">Conversions</span>
                    <span className="font-bold text-emerald-600">{data.conversions.toLocaleString("id-ID")}</span>
                  </div>
                  <div className="flex items-center justify-between text-sm mt-1 pt-1 border-t border-gray-100">
                    <span className="text-gray-500">Rate</span>
                    <span className="font-bold text-amber-600">{(data.rate * 100).toFixed(1)}%</span>
                  </div>
                </div>
              ))}
            </div>

            {/* Top Converted Products */}
            {effectivenessData.topConverted.length > 0 && (
              <div>
                <h4 className="text-sm font-bold text-gray-700 mb-3">Produk Paling Sering Dikonversi</h4>
                <div className="overflow-x-auto rounded-xl border border-gray-200">
                  <table className="w-full text-sm">
                    <thead>
                      <tr className="bg-gray-50">
                        <th className="px-3 py-2.5 text-left text-xs font-bold text-gray-500 uppercase">#</th>
                        <th className="px-3 py-2.5 text-left text-xs font-bold text-gray-500 uppercase">Produk</th>
                        <th className="px-3 py-2.5 text-center text-xs font-bold text-gray-500 uppercase">Konversi</th>
                        <th className="px-3 py-2.5 text-center text-xs font-bold text-gray-500 uppercase">Avg Confidence</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-gray-100">
                      {effectivenessData.topConverted.map((item, idx) => (
                        <tr key={idx} className={idx % 2 === 0 ? "bg-white" : "bg-gray-50/50"}>
                          <td className="px-3 py-2 text-xs font-bold text-gray-400">{idx + 1}</td>
                          <td className="px-3 py-2 text-sm font-semibold text-gray-800">{item.product}</td>
                          <td className="px-3 py-2 text-center">
                            <span className="inline-flex items-center rounded-md bg-emerald-50 px-2 py-0.5 text-xs font-bold text-emerald-700">{item.count}×</span>
                          </td>
                          <td className="px-3 py-2 text-center text-xs font-medium text-gray-500">{(item.avgConfidence * 100).toFixed(0)}%</td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              </div>
            )}

            {/* Info */}
            <div className="p-3 rounded-xl bg-gray-50 border border-gray-100">
              <p className="text-[10px] text-gray-500 leading-relaxed">
                <strong>Impression</strong> = rekomendasi ditampilkan ke pelanggan (halaman produk atau cart).
                <strong> Conversion</strong> = pelanggan menambahkan produk rekomendasi ke keranjang dari saran bundling cart.
                <strong> Conversion Rate</strong> = conversions ÷ impressions × 100%.
                Data ini membuktikan efektivitas algoritma FP-Growth dalam meningkatkan cross-selling.
              </p>
            </div>
          </div>
        )}

        {!isLoadingEffectiveness && !effectivenessData && (
          <div className="text-center py-8">
            <BarChart3 className="h-10 w-10 text-gray-300 mx-auto mb-3" />
            <p className="text-sm text-gray-400">Belum ada data tracking rekomendasi</p>
            <p className="text-[10px] text-gray-300 mt-1">Data akan terisi otomatis saat pelanggan melihat rekomendasi</p>
          </div>
        )}
      </div>

      {/* 2. PANEL PENJELASAN FP-GROWTH */}
      <div className="rounded-2xl border border-violet-100 bg-white p-3 sm:p-6 shadow-xs">
        <button
          onClick={() => setShowExplanation(!showExplanation)}
          className="flex w-full items-center justify-between"
        >
          <div className="flex items-center gap-2">
            <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-violet-100">
              <BookOpen className="h-4 w-4 text-violet-600" />
            </div>
            <div className="text-left">
              <h3 className="text-base sm:text-lg font-bold text-gray-900">Penjelasan Algoritma FP-Growth</h3>
              <p className="text-xs text-gray-500">Memahami cara kerja algoritma untuk rekomendasi bundling</p>
            </div>
          </div>
          <ChevronRight className={`h-5 w-5 text-gray-400 transition-transform ${showExplanation ? "rotate-90" : ""}`} />
        </button>

        {showExplanation && (
          <div className="mt-5 space-y-4">
            {/* Apa itu FP-Growth */}
            <div className="rounded-xl bg-violet-50 border border-violet-100 p-4">
              <h4 className="text-sm font-bold text-violet-800 mb-2">📌 Apa itu FP-Growth?</h4>
              <p className="text-xs text-gray-600 leading-relaxed">
                <strong>FP-Growth (Frequent Pattern Growth)</strong> adalah algoritma data mining untuk menemukan pola asosiasi antar produk berdasarkan histori transaksi.
                Berbeda dengan Apriori yang menggunakan <em>candidate generation</em>, FP-Growth membangun struktur data <strong>FP-Tree</strong> yang lebih efisien — tanpa perlu membuat
                kombinasi kandidat itemset berulang kali, sehingga lebih cepat untuk dataset besar.
              </p>
            </div>

            {/* Tahapan Algoritma */}
            <div className="rounded-xl bg-white border border-gray-200 p-4">
              <h4 className="text-sm font-bold text-gray-800 mb-3">🔄 Tahapan Proses FP-Growth</h4>
              <div className="space-y-2.5">
                {[
                  { step: "1", title: "Hitung Frekuensi Item", desc: "Scan seluruh transaksi, hitung berapa kali setiap produk muncul." },
                  { step: "2", title: "Filter Item Frekuen", desc: "Buang item yang frekuensinya di bawah minimum support threshold." },
                  { step: "3", title: "Urutkan Transaksi", desc: "Tiap transaksi diurutkan berdasarkan frekuensi item (descending), item tidak frekuen dibuang." },
                  { step: "4", title: "Bangun FP-Tree", desc: "Masukkan transaksi satu per satu ke FP-Tree. Node yang sama di-merge, counter bertambah." },
                  { step: "5", title: "Header Table", desc: "Buat tabel referensi yang menghubungkan setiap item ke node-nya di FP-Tree via linked list." },
                  { step: "6", title: "Conditional Pattern Base", desc: "Untuk setiap item, telusuri path dari header table ke root. Kumpulan path ini = conditional pattern base." },
                  { step: "7", title: "Mining Frequent Itemsets", desc: "Dari conditional pattern base, bangun conditional FP-Tree dan tambang frequent itemsets." },
                  { step: "8", title: "Generate Association Rules", desc: "Dari frequent itemsets, buat rules A → B dengan menghitung confidence = support(A∪B) / support(A)." },
                ].map((s) => (
                  <div key={s.step} className="flex gap-3">
                    <div className="flex h-6 w-6 shrink-0 items-center justify-center rounded-full bg-violet-600 text-[10px] font-bold text-white">{s.step}</div>
                    <div>
                      <p className="text-xs font-bold text-gray-800">{s.title}</p>
                      <p className="text-[10px] text-gray-500 leading-relaxed">{s.desc}</p>
                    </div>
                  </div>
                ))}
              </div>
            </div>

            {/* Parameter */}
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              <div className="rounded-xl bg-blue-50 border border-blue-100 p-4">
                <h4 className="text-sm font-bold text-blue-800 mb-2">📊 Minimum Support</h4>
                <p className="text-xs text-gray-600 leading-relaxed">
                  Proporsi minimum transaksi yang harus mengandung suatu item/itemset agar dianggap &quot;frekuen&quot;.
                  <br /><strong>Contoh:</strong> Support 0.05 (5%) berarti item harus muncul di minimal 5% dari seluruh transaksi.
                  <br />Support terlalu tinggi → sedikit rules. Terlalu rendah → terlalu banyak rules (noise).
                </p>
              </div>
              <div className="rounded-xl bg-amber-50 border border-amber-100 p-4">
                <h4 className="text-sm font-bold text-amber-800 mb-2">🎯 Minimum Confidence</h4>
                <p className="text-xs text-gray-600 leading-relaxed">
                  Probabilitas bahwa pelanggan yang membeli produk A juga membeli produk B.
                  <br /><strong>Contoh:</strong> Confidence 0.3 (30%) artinya 30% pelanggan yang beli A juga beli B.
                  <br />Confidence tinggi → rekomendasi lebih akurat tapi lebih sedikit.
                </p>
              </div>
            </div>

            {/* Keunggulan vs Apriori */}
            <div className="rounded-xl bg-emerald-50 border border-emerald-100 p-4">
              <h4 className="text-sm font-bold text-emerald-800 mb-2">⚡ Keunggulan FP-Growth vs Apriori</h4>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 text-xs text-gray-600">
                <div className="flex gap-2"><span className="text-emerald-500 font-bold">✓</span> Tidak perlu candidate generation</div>
                <div className="flex gap-2"><span className="text-emerald-500 font-bold">✓</span> Hanya 2× scan database</div>
                <div className="flex gap-2"><span className="text-emerald-500 font-bold">✓</span> Struktur FP-Tree kompak di memori</div>
                <div className="flex gap-2"><span className="text-emerald-500 font-bold">✓</span> Lebih cepat untuk dataset besar</div>
                <div className="flex gap-2"><span className="text-emerald-500 font-bold">✓</span> Cocok untuk real-time recommendation</div>
                <div className="flex gap-2"><span className="text-emerald-500 font-bold">✓</span> Divide-and-conquer approach</div>
              </div>
            </div>

            {/* Manfaat untuk toko */}
            <div className="rounded-xl bg-gray-50 border border-gray-100 p-4">
              <h4 className="text-sm font-bold text-gray-800 mb-2">🏪 Manfaat untuk DapoerDjawa</h4>
              <p className="text-xs text-gray-600 leading-relaxed">
                Algoritma FP-Growth secara otomatis menganalisis pola pembelian pelanggan untuk menemukan produk mana yang sering dibeli bersamaan.
                Hasilnya ditampilkan sebagai <strong>&quot;Sering Dibeli Bersamaan&quot;</strong> di halaman produk dan <strong>saran bundling</strong> di keranjang belanja.
                Ini meningkatkan strategi <em>cross-selling</em> yang dapat menaikkan nilai rata-rata pesanan (<em>average order value</em>).
              </p>
            </div>
          </div>
        )}
      </div>

      {/* 3. EXPORT PROSES FP-GROWTH + WAKTU EKSEKUSI */}
      <div className="rounded-2xl border border-cyan-100 bg-white p-3 sm:p-6 shadow-xs">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 mb-5">
          <div className="flex items-center gap-2">
            <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-cyan-100">
              <FileText className="h-4 w-4 text-cyan-600" />
            </div>
            <div>
              <h3 className="text-base sm:text-lg font-bold text-gray-900">Export & Performa FP-Growth</h3>
              <p className="text-xs text-gray-500">Export laporan proses ke PDF & lihat perbandingan waktu eksekusi</p>
            </div>
          </div>
          <div className="flex items-center gap-2">
            {!fpGrowthProcessData && (
              <button
                onClick={handleGenerateForExport}
                disabled={isGenerating}
                className="flex items-center justify-center gap-2 rounded-lg bg-indigo-600 px-4 py-2 text-sm font-semibold text-white shadow-sm transition hover:bg-indigo-700 disabled:opacity-50 active:scale-95"
              >
                {isGenerating ? <RefreshCw className="h-3.5 w-3.5 animate-spin" /> : <Sparkles className="h-3.5 w-3.5" />}
                {isGenerating ? "Memproses..." : "Generate Data"}
              </button>
            )}
            <button
              onClick={handleExportProcessPDF}
              disabled={isExportingProcess || !fpGrowthProcessData}
              className="flex items-center justify-center gap-2 rounded-lg bg-cyan-600 px-4 py-2 text-sm font-semibold text-white shadow-sm transition hover:bg-cyan-700 disabled:opacity-50 active:scale-95"
            >
              <Download className="h-3.5 w-3.5" />
              Export PDF Proses
            </button>
          </div>
        </div>

        {/* Waktu Eksekusi */}
        <div className="grid grid-cols-1 sm:grid-cols-3 gap-3 mb-4">
          <div className="rounded-xl bg-cyan-50 border border-cyan-100 p-3 sm:p-4">
            <div className="flex items-center gap-2 mb-1">
              <Clock className="h-3.5 w-3.5 text-cyan-600" />
              <p className="text-[10px] sm:text-xs font-semibold text-cyan-600 uppercase">Waktu Eksekusi Server</p>
            </div>
            <p className="text-xl sm:text-2xl font-bold text-gray-900">
              {fpGrowthExecutionTime != null ? `${fpGrowthExecutionTime} ms` : "—"}
            </p>
            <p className="text-[10px] text-gray-500 mt-1">Waktu proses di server (backend)</p>
          </div>
          <div className="rounded-xl bg-indigo-50 border border-indigo-100 p-3 sm:p-4">
            <p className="text-[10px] sm:text-xs font-semibold text-indigo-600 uppercase mb-1">Total Rules</p>
            <p className="text-xl sm:text-2xl font-bold text-gray-900">{currentRulesCount}</p>
            <p className="text-[10px] text-gray-500 mt-1">Association rules aktif</p>
          </div>
          <div className="rounded-xl bg-purple-50 border border-purple-100 p-3 sm:p-4">
            <p className="text-[10px] sm:text-xs font-semibold text-purple-600 uppercase mb-1">Total Transaksi</p>
            <p className="text-xl sm:text-2xl font-bold text-gray-900">
              {fpGrowthProcessData?.parameters?.totalTransactions ?? "—"}
            </p>
            <p className="text-[10px] text-gray-500 mt-1">Data transaksi yang dianalisis</p>
          </div>
        </div>

        {/* Perbandingan Waktu Eksekusi dari Parameter Testing */}
        {testResults.length > 0 && (
          <div>
            <h4 className="text-sm font-bold text-gray-700 mb-3 flex items-center gap-2">
              <Clock className="h-4 w-4 text-cyan-500" />
              Perbandingan Waktu Eksekusi per Kombinasi Parameter
            </h4>
            <div className="overflow-x-auto rounded-xl border border-gray-200">
              <table className="w-full text-sm">
                <thead>
                  <tr className="bg-gray-50">
                    <th className="px-3 py-2.5 text-left text-xs font-bold text-gray-500 uppercase">Support</th>
                    <th className="px-3 py-2.5 text-left text-xs font-bold text-gray-500 uppercase">Confidence</th>
                    <th className="px-3 py-2.5 text-center text-xs font-bold text-gray-500 uppercase">Rules</th>
                    <th className="px-3 py-2.5 text-center text-xs font-bold text-gray-500 uppercase">Waktu (ms)</th>
                    <th className="px-3 py-2.5 text-center text-xs font-bold text-gray-500 uppercase">Kecepatan</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-gray-100">
                  {testResults
                    .sort((a, b) => a.executionTime - b.executionTime)
                    .map((r, idx) => {
                      const fastest = testResults.reduce((min, t) => Math.min(min, t.executionTime), Infinity);
                      const slowest = testResults.reduce((max, t) => Math.max(max, t.executionTime), 0);
                      const isActive = r.minSupport === activeMinSupport && r.minConfidence === activeMinConfidence;
                      const speedBar = slowest > 0 ? (r.executionTime / slowest) * 100 : 0;
                      return (
                        <tr key={idx} className={isActive ? "bg-cyan-50" : idx % 2 === 0 ? "bg-white" : "bg-gray-50/50"}>
                          <td className="px-3 py-2 text-xs font-medium text-gray-700">{r.minSupport}</td>
                          <td className="px-3 py-2 text-xs font-medium text-gray-700">{r.minConfidence}</td>
                          <td className="px-3 py-2 text-center text-xs font-bold text-gray-900">{r.totalRules}</td>
                          <td className="px-3 py-2 text-center">
                            <span className={`inline-flex items-center rounded-md px-2 py-0.5 text-xs font-bold ${
                              r.executionTime === fastest ? "bg-emerald-50 text-emerald-700" :
                              r.executionTime === slowest ? "bg-red-50 text-red-700" :
                              "bg-gray-100 text-gray-700"
                            }`}>
                              {r.executionTime} ms
                            </span>
                          </td>
                          <td className="px-3 py-2">
                            <div className="w-full bg-gray-100 rounded-full h-1.5">
                              <div
                                className={`h-1.5 rounded-full ${
                                  r.executionTime === fastest ? "bg-emerald-500" :
                                  r.executionTime === slowest ? "bg-red-400" :
                                  "bg-cyan-400"
                                }`}
                                style={{ width: `${speedBar}%` }}
                              />
                            </div>
                          </td>
                        </tr>
                      );
                    })}
                </tbody>
              </table>
            </div>

            {/* Summary */}
            <div className="mt-3 grid grid-cols-2 sm:grid-cols-4 gap-2">
              <div className="rounded-lg bg-emerald-50 p-2 text-center">
                <p className="text-[9px] font-semibold text-emerald-600 uppercase">Tercepat</p>
                <p className="text-sm font-bold text-gray-900">{Math.min(...testResults.map(r => r.executionTime))} ms</p>
              </div>
              <div className="rounded-lg bg-red-50 p-2 text-center">
                <p className="text-[9px] font-semibold text-red-600 uppercase">Terlambat</p>
                <p className="text-sm font-bold text-gray-900">{Math.max(...testResults.map(r => r.executionTime))} ms</p>
              </div>
              <div className="rounded-lg bg-blue-50 p-2 text-center">
                <p className="text-[9px] font-semibold text-blue-600 uppercase">Rata-rata</p>
                <p className="text-sm font-bold text-gray-900">{Math.round(testResults.reduce((s, r) => s + r.executionTime, 0) / testResults.length)} ms</p>
              </div>
              <div className="rounded-lg bg-purple-50 p-2 text-center">
                <p className="text-[9px] font-semibold text-purple-600 uppercase">Total Uji</p>
                <p className="text-sm font-bold text-gray-900">{testResults.length} kombo</p>
              </div>
            </div>
          </div>
        )}

        {!fpGrowthProcessData && testResults.length === 0 && (
          <div className="text-center py-6">
            <Clock className="h-8 w-8 text-gray-300 mx-auto mb-2" />
            <p className="text-sm text-gray-400">Jalankan Pengujian Parameter untuk melihat data performa</p>
          </div>
        )}

        {/* Penjelasan */}
        <div className="mt-4 p-3 rounded-xl bg-gray-50 border border-gray-100">
          <p className="text-[10px] text-gray-500 leading-relaxed">
            <strong>Export PDF</strong> mencakup seluruh tahapan proses FP-Growth: frekuensi item, item frekuen, conditional pattern base, dan association rules.
            Cocok untuk dokumentasi skripsi BAB IV. <strong>Perbandingan waktu eksekusi</strong> menunjukkan seberapa cepat algoritma memproses di berbagai konfigurasi parameter —
            berguna sebagai data pendukung analisis performa algoritma.
          </p>
        </div>
      </div>

      {/* 4. PENGUJIAN PARAMETER FP-GROWTH */}
      <div className="rounded-2xl border border-indigo-100 bg-white p-3 sm:p-6 shadow-xs">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 mb-5">
          <div className="flex items-center gap-2">
            <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-indigo-100">
              <SlidersHorizontal className="h-4 w-4 text-indigo-600" />
            </div>
            <div>
              <h3 className="text-base sm:text-lg font-bold text-gray-900">Pengujian Parameter FP-Growth</h3>
              <p className="text-xs text-gray-500">Bandingkan hasil berbagai kombinasi threshold tanpa menyimpan ke database</p>
            </div>
          </div>
          <button
            onClick={handleRunParameterTest}
            disabled={isRunningTest}
            className="flex items-center justify-center gap-2 rounded-lg bg-indigo-600 px-4 py-2.5 text-sm font-semibold text-white shadow-sm transition hover:bg-indigo-700 disabled:opacity-50 active:scale-95"
          >
            {isRunningTest ? <RefreshCw className="h-4 w-4 animate-spin" /> : <Sparkles className="h-4 w-4" />}
            {isRunningTest ? "Menguji..." : "Jalankan Pengujian"}
          </button>
        </div>

        {isRunningTest && (
          <div className="flex items-center justify-center gap-3 py-10">
            <RefreshCw className="h-5 w-5 animate-spin text-indigo-500" />
            <p className="text-sm text-gray-500">Sedang menguji 24 kombinasi parameter (6 support × 4 confidence)...</p>
          </div>
        )}

        {!isRunningTest && testResults.length > 0 && (
          <div className="space-y-5">
            {/* Info */}
            <div className="flex items-start gap-2 p-3 rounded-xl bg-indigo-50 border border-indigo-100">
              <Info className="h-4 w-4 text-indigo-500 mt-0.5 shrink-0" />
              <div className="text-xs text-indigo-700 space-y-1">
                <p><strong>Total Transaksi:</strong> {testResults[0]?.totalTransactions || 0} order delivered</p>
                <p>Tabel di bawah menunjukkan jumlah <strong>association rules</strong> yang dihasilkan untuk setiap kombinasi <strong>Min Support</strong> dan <strong>Min Confidence</strong>. Data ini <strong>tidak disimpan</strong> ke database — hanya untuk analisis.</p>
              </div>
            </div>

            {/* Tabel Hasil */}
            <div className="overflow-x-auto rounded-xl border border-gray-200">
              <table className="w-full text-sm">
                <thead>
                  <tr className="bg-gray-50">
                    <th className="px-3 py-3 text-left text-xs font-bold text-gray-500 uppercase tracking-wider">Support</th>
                    <th className="px-3 py-3 text-left text-xs font-bold text-gray-500 uppercase tracking-wider">Confidence</th>
                    <th className="px-3 py-3 text-center text-xs font-bold text-gray-500 uppercase tracking-wider">Rules</th>
                    <th className="px-3 py-3 text-center text-xs font-bold text-gray-500 uppercase tracking-wider">Waktu (ms)</th>
                    <th className="px-3 py-3 text-left text-xs font-bold text-gray-500 uppercase tracking-wider">Keterangan</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-gray-100">
                  {testResults.map((result, idx) => {
                    const isCurrentConfig = result.minSupport === activeMinSupport && result.minConfidence === activeMinConfidence;
                    return (
                      <tr
                        key={idx}
                        className={`transition-colors ${
                          isCurrentConfig
                            ? "bg-amber-50 border-l-2 border-l-amber-500"
                            : idx % 2 === 0
                            ? "bg-white"
                            : "bg-gray-50/50"
                        } hover:bg-gray-50`}
                      >
                        <td className="px-3 py-2.5">
                          <span className="inline-flex items-center rounded-md bg-blue-50 px-2 py-0.5 text-xs font-bold text-blue-700">
                            {(result.minSupport * 100).toFixed(0)}%
                          </span>
                        </td>
                        <td className="px-3 py-2.5">
                          <span className="inline-flex items-center rounded-md bg-emerald-50 px-2 py-0.5 text-xs font-bold text-emerald-700">
                            {(result.minConfidence * 100).toFixed(0)}%
                          </span>
                        </td>
                        <td className="px-3 py-2.5 text-center">
                          <span className={`text-sm font-bold ${result.totalRules > 0 ? "text-gray-900" : "text-gray-400"}`}>
                            {result.totalRules}
                          </span>
                        </td>
                        <td className="px-3 py-2.5 text-center">
                          <span className="text-xs font-medium text-gray-500">{result.executionTime}</span>
                        </td>
                        <td className="px-3 py-2.5">
                          {isCurrentConfig && (
                            <span className="inline-flex items-center rounded-full bg-amber-100 px-2 py-0.5 text-[10px] font-bold text-amber-700">
                              ← Konfigurasi aktif
                            </span>
                          )}
                          {result.totalRules === 0 && (
                            <span className="text-[10px] text-gray-400 italic">Tidak ada rules</span>
                          )}
                          {result.totalRules > 10 && (
                            <span className="text-[10px] text-blue-500 font-medium">Banyak rekomendasi</span>
                          )}
                        </td>
                      </tr>
                    );
                  })}
                </tbody>
              </table>
            </div>

            {/* Ringkasan */}
            <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
              <div className="rounded-xl bg-emerald-50 border border-emerald-100 p-3 sm:p-4">
                <p className="text-[10px] sm:text-xs font-semibold text-emerald-600 uppercase mb-1">Rules Terbanyak</p>
                <p className="text-lg font-bold text-gray-900">
                  {Math.max(...testResults.map(r => r.totalRules))} rules
                </p>
                <p className="text-[10px] text-gray-500 mt-1">
                  {(() => {
                    const best = testResults.reduce((a, b) => a.totalRules > b.totalRules ? a : b);
                    return `Support ${(best.minSupport * 100).toFixed(0)}% · Confidence ${(best.minConfidence * 100).toFixed(0)}%`;
                  })()}
                </p>
              </div>
              <div className="rounded-xl bg-blue-50 border border-blue-100 p-3 sm:p-4">
                <p className="text-[10px] sm:text-xs font-semibold text-blue-600 uppercase mb-1">Rata-rata Rules</p>
                <p className="text-lg font-bold text-gray-900">
                  {(testResults.reduce((sum, r) => sum + r.totalRules, 0) / testResults.length).toFixed(1)} rules
                </p>
                <p className="text-[10px] text-gray-500 mt-1">Dari {testResults.length} kombinasi</p>
              </div>
              <div className="rounded-xl bg-purple-50 border border-purple-100 p-3 sm:p-4">
                <p className="text-[10px] sm:text-xs font-semibold text-purple-600 uppercase mb-1">Rata-rata Waktu</p>
                <p className="text-lg font-bold text-gray-900">
                  {Math.round(testResults.reduce((sum, r) => sum + r.executionTime, 0) / testResults.length)} ms
                </p>
                <p className="text-[10px] text-gray-500 mt-1">Per eksekusi</p>
              </div>
            </div>

            {/* Keterangan */}
            <div className="p-3 rounded-xl bg-gray-50 border border-gray-100">
              <p className="text-[10px] text-gray-500 leading-relaxed">
                <strong>Cara membaca:</strong> Semakin kecil Min Support → semakin banyak rules (pola jarang pun dimasukkan). Semakin besar Min Confidence → semakin sedikit rules (hanya rekomendasi berkualitas tinggi). Pilih kombinasi yang menghasilkan jumlah rules yang cukup namun tetap relevan. Hasil pengujian ini <strong>tidak mengubah data rekomendasi aktif</strong> — gunakan tombol &quot;Jalankan FP-Growth&quot; di tab Ringkasan untuk menyimpan.
              </p>
            </div>
          </div>
        )}

        {!isRunningTest && testResults.length === 0 && (
          <div className="text-center py-8">
            <SlidersHorizontal className="h-10 w-10 text-gray-300 mx-auto mb-3" />
            <p className="text-sm text-gray-400">Klik &quot;Jalankan Pengujian&quot; untuk membandingkan berbagai kombinasi parameter</p>
            <p className="text-[10px] text-gray-300 mt-1">6 nilai Support × 4 nilai Confidence = 24 kombinasi</p>
          </div>
        )}
      </div>
    </div>
  );
}
