"use client";

import { useState, useRef, useEffect } from "react";
import { useRouter } from "next/navigation";
import Image from "next/image";
import { TrendingUp, ShoppingBag, Package, Box, Download, Sparkles, RefreshCw, ArrowUpRight, ChevronDown, SlidersHorizontal, Info, BarChart3, BookOpen, Clock, FileText, ChevronRight } from "lucide-react";
import {
  AreaChart,
  Area,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
} from "recharts";
import jsPDF from "jspdf";
import autoTable from "jspdf-autotable";
import { supabase } from "@/lib/supabase";
import toast, { Toaster } from "react-hot-toast";
import FpGrowthVisualization from "./FpGrowthVisualization";

type TimeFrame = "today" | "last7" | "last30" | "thisMonth" | "thisYear";

interface ChartDataItem {
  name: string;
  revenue: number;
  orders?: number;
}

interface PeriodStats {
  revenue: number;
  orders: number;
}

interface OverviewTabProps {
  initialStats: {
    totalRevenue?: number;
    totalOrders?: number;
    totalProducts?: number;
    chartData?: {
      today?: ChartDataItem[];
      last7?: ChartDataItem[];
      last30?: ChartDataItem[];
      thisMonth?: ChartDataItem[];
      thisYear?: ChartDataItem[];
    };
    periodStats?: {
      today?: PeriodStats;
      last7?: PeriodStats;
      last30?: PeriodStats;
      thisMonth?: PeriodStats;
      thisYear?: PeriodStats;
    };
    topProducts?: Array<{ nama: string; terjual: number; harga: string; gambar?: string }>;
    activeRulesCount?: number;
    fpGrowthRules?: Array<{
      product_a: string;
      product_b: string;
      support: number;
      confidence: number;
      image_a?: string;
      image_b?: string;
    }>;
  };
}

interface JsPDFCustom extends jsPDF {
  lastAutoTable: {
    finalY: number;
  };
}

export default function OverviewTab({ initialStats }: OverviewTabProps) {
  const router = useRouter();
  const [timeFrame, setTimeFrame] = useState<TimeFrame>("last30");
  const [showExportMenu, setShowExportMenu] = useState(false);
  const dropdownRef = useRef<HTMLDivElement>(null);

  const [stats, setStats] = useState(initialStats);
  const [isLoadingStats, setIsLoadingStats] = useState(true);

  // Fetch dashboard stats dari backend NestJS
  useEffect(() => {
    const fetchStats = async () => {
      try {
        const { data: { session } } = await supabase.auth.getSession();
        const res = await fetch(`${process.env.NEXT_PUBLIC_API_URL || 'http://localhost:3001'}/analytics/dashboard`, {
          headers: {
            ...(session?.access_token ? { Authorization: `Bearer ${session.access_token}` } : {}),
          },
        });
        const data = await res.json();
        if (data.success) {
          setStats(data);
        }
      } catch (err) {
        console.error("Gagal memuat statistik dashboard:", err);
      } finally {
        setIsLoadingStats(false);
      }
    };
    fetchStats();
  }, []);

  const {
    totalRevenue = 0,
    totalOrders = 0,
    totalProducts = 0,
    chartData,
    periodStats,
    topProducts = [],
    activeRulesCount = 0,
    fpGrowthRules = [],
  } = stats;

  const [isLoadingFpGrowth, setIsLoadingFpGrowth] = useState(false);
  const [currentRulesCount, setCurrentRulesCount] = useState(activeRulesCount);
  const [showFpGrowthResults, setShowFpGrowthResults] = useState(false);
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const [fpGrowthProcessData, setFpGrowthProcessData] = useState<any>(null);
  const [fpGrowthExecutionTime, setFpGrowthExecutionTime] = useState<number | null>(null);
  const [showFpGrowthPanel, setShowFpGrowthPanel] = useState(false);
  const [minSupport, setMinSupport] = useState(0.05);
  const [minConfidence, setMinConfidence] = useState(0.3);
  const fpGrowthPanelRef = useRef<HTMLDivElement>(null);

  // Pengujian Parameter
  const [testResults, setTestResults] = useState<Array<{
    minSupport: number;
    minConfidence: number;
    totalRules: number;
    totalTransactions: number;
    executionTime: number;
    rules: Array<{ product_a: string; product_b: string; support: number; confidence: number }>;
  }>>([]);
  const [isRunningTest, setIsRunningTest] = useState(false);

  // Efektivitas Rekomendasi
  interface EffectivenessData {
    totalImpressions: number;
    totalConversions: number;
    conversionRate: number;
    bySource: Record<string, { impressions: number; conversions: number; rate: number }>;
    topConverted: Array<{ product: string; count: number; avgConfidence: number }>;
    dailyTrend: Array<{ date: string; impressions: number; conversions: number }>;
  }
  const [effectivenessData, setEffectivenessData] = useState<EffectivenessData | null>(null);
  const [isLoadingEffectiveness, setIsLoadingEffectiveness] = useState(false);
  const [showExplanation, setShowExplanation] = useState(false);
  const [isExportingProcess, setIsExportingProcess] = useState(false);

  useEffect(() => {
    function handleClickOutside(event: MouseEvent) {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target as Node)) {
        setShowExportMenu(false);
      }
      if (fpGrowthPanelRef.current && !fpGrowthPanelRef.current.contains(event.target as Node)) {
        setShowFpGrowthPanel(false);
      }
    }
    document.addEventListener("mousedown", handleClickOutside);
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, []);

  const getActiveChartData = (): ChartDataItem[] => {
    if (!chartData) return [];
    if (Array.isArray(chartData)) return chartData;
    return chartData[timeFrame] || [];
  };

  const activeChart = getActiveChartData();

  const formatRupiah = (value: number): string => {
    return new Intl.NumberFormat("id-ID", {
      style: "currency",
      currency: "IDR",
      maximumFractionDigits: 0,
    }).format(value);
  };

  const periodLabels: Record<TimeFrame, string> = {
    today: "Hari Ini",
    last7: "7 Hari",
    last30: "30 Hari",
    thisMonth: "Bulan Ini",
    thisYear: "Tahun Ini",
  };

  // Ambil stats sesuai periode terpilih
  const activePeriod = periodStats?.[timeFrame] || { revenue: 0, orders: 0 };
  const activePeriodLabel = periodLabels[timeFrame];

  const summaryCards = [
    {
      title: `Pendapatan (${activePeriodLabel})`,
      value: formatRupiah(activePeriod.revenue),
      subtext: `Total omset periode ${activePeriodLabel.toLowerCase()}`,
      icon: TrendingUp,
      color: "text-emerald-600",
      bgColor: "bg-emerald-50",
      borderColor: "border-emerald-100",
      badge: activePeriodLabel,
      badgeColor: "bg-emerald-100 text-emerald-700",
    },
    {
      title: `Pesanan (${activePeriodLabel})`,
      value: activePeriod.orders.toLocaleString("id-ID"),
      subtext: `Transaksi delivered periode ${activePeriodLabel.toLowerCase()}`,
      icon: ShoppingBag,
      color: "text-blue-600",
      bgColor: "bg-blue-50",
      borderColor: "border-blue-100",
      badge: `${activePeriod.orders} order`,
      badgeColor: "bg-blue-100 text-blue-700",
    },
    {
      title: "Aturan Bundling",
      value: currentRulesCount.toString(),
      subtext: "Pola paket FP-Growth",
      icon: Package,
      color: "text-amber-600",
      bgColor: "bg-amber-50",
      borderColor: "border-amber-100",
      badge: "Aktif",
      badgeColor: "bg-amber-100 text-amber-700",
    },
    {
      title: "Total Produk",
      value: totalProducts.toString(),
      subtext: "Katalog varian toko",
      icon: Box,
      color: "text-purple-600",
      bgColor: "bg-purple-50",
      borderColor: "border-purple-100",
      badge: "Siap Jual",
      badgeColor: "bg-purple-100 text-purple-700",
    },
  ];

  const handleRunFpGrowth = async () => {
    setIsLoadingFpGrowth(true);
    try {
      const { data: { session } } = await supabase.auth.getSession();
      const response = await fetch(`${process.env.NEXT_PUBLIC_API_URL || 'http://localhost:3001'}/analytics/fp-growth`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          ...(session?.access_token ? { Authorization: `Bearer ${session.access_token}` } : {}),
        },
        body: JSON.stringify({ minSupport, minConfidence }),
      });
      const res = await response.json();
      if (res.success && typeof res.totalRules === "number") {
        setCurrentRulesCount(res.totalRules);
        setShowFpGrowthResults(true);
        if (res.processData) {
          setFpGrowthProcessData(res.processData);
        }
        if (typeof res.executionTimeMs === "number") {
          setFpGrowthExecutionTime(res.executionTimeMs);
        }
        toast.success(`Berhasil! Ditemukan ${res.totalRules} rekomendasi bundling terbaru.`);
        
        // Refresh data agar rules FP-Growth terbaru muncul di fpGrowthRules
        const statsRes = await fetch(`${process.env.NEXT_PUBLIC_API_URL || 'http://localhost:3001'}/analytics/dashboard`, {
          headers: {
            ...(session?.access_token ? { Authorization: `Bearer ${session.access_token}` } : {}),
          },
        });
        const statsData = await statsRes.json();
        if (statsData.success) {
          setStats(statsData);
        }
      } else {
        toast.error(`Gagal memproses rekomendasi: ${res.error}`);
      }
    } catch {
      toast.error("Terjadi kesalahan saat memproses data.");
    } finally {
      setIsLoadingFpGrowth(false);
    }
  };

  const handleRunParameterTest = async () => {
    setIsRunningTest(true);
    setTestResults([]);

    // Kombinasi pengujian: variasi support × confidence
    const supportValues = [0.01, 0.03, 0.05, 0.1, 0.15, 0.2];
    const confidenceValues = [0.2, 0.3, 0.5, 0.7];

    try {
      const { data: { session } } = await supabase.auth.getSession();
      const results: typeof testResults = [];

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

  // Auto-fetch effectiveness on mount
  useEffect(() => {
    handleFetchEffectiveness();
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  // Export proses FP-Growth ke PDF
  const handleExportProcessPDF = () => {
    if (!fpGrowthProcessData) {
      toast.error("Jalankan FP-Growth terlebih dahulu sebelum export.");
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
      doc.text("DapoerDjawa — Sistem Rekomendasi Bundling Produk", margin, 21);
      const pdfNow = new Date();
      doc.text(`Digenerate: ${pdfNow.toLocaleDateString("id-ID", { day: "numeric", month: "long", year: "numeric" })} ${pdfNow.toLocaleTimeString("id-ID")}`, margin, 27);
      doc.setTextColor(0, 0, 0);
      y = 40;

      // Parameter Info
      const params = fpGrowthProcessData.parameters;
      doc.setFillColor(248, 250, 252);
      doc.roundedRect(margin, y, pageW - 2 * margin, 22, 3, 3, "F");
      doc.setFontSize(10);
      doc.setFont("helvetica", "bold");
      doc.text("Parameter", margin + 4, y + 6);
      doc.setFont("helvetica", "normal");
      doc.setFontSize(9);
      doc.text(`Min Support: ${params.minSupport}  |  Min Confidence: ${params.minConfidence}  |  Min Support Count: ${params.minSupportCount}`, margin + 4, y + 12);
      doc.text(`Total Transaksi: ${params.totalTransactions}  |  Waktu Eksekusi: ${fpGrowthExecutionTime != null ? `${fpGrowthExecutionTime} ms` : "-"}`, margin + 4, y + 18);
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
        y = (doc as unknown as { lastAutoTable: { finalY: number } }).lastAutoTable.finalY + 6;
      }

      // Step 2: Frequent Items
      if (fpGrowthProcessData.step2_frequentItems?.length > 0) {
        if (y > 250) { doc.addPage(); y = 15; }
        doc.setFontSize(11);
        doc.setFont("helvetica", "bold");
        doc.text("Step 2: Item Frekuen (≥ min support)", margin, y);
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
        y = (doc as unknown as { lastAutoTable: { finalY: number } }).lastAutoTable.finalY + 6;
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
        y = (doc as unknown as { lastAutoTable: { finalY: number } }).lastAutoTable.finalY + 6;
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
        y = (doc as unknown as { lastAutoTable: { finalY: number } }).lastAutoTable.finalY + 6;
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
        doc.text("DapoerDjawa — Laporan Proses FP-Growth", margin, doc.internal.pageSize.getHeight() - 7);
      }

      doc.save(`Laporan-Proses-FP-Growth-${pdfNow.toISOString().split("T")[0]}.pdf`);
      toast.success("Laporan proses FP-Growth berhasil di-export!");
    } catch {
      toast.error("Gagal export PDF proses FP-Growth.");
    } finally {
      setIsExportingProcess(false);
    }
  };

  const handleExportPDF = (mode: TimeFrame) => {
    setShowExportMenu(false);
    
    const doc = new jsPDF();
    const pageWidth = doc.internal.pageSize.getWidth();
    const pageHeight = doc.internal.pageSize.getHeight();
    const margin = 14;
    const contentWidth = pageWidth - margin * 2;
    
    const printDate = new Intl.DateTimeFormat("id-ID", {
      dateStyle: "full",
      timeStyle: "short",
    }).format(new Date());

    const periodLabelMap: Record<TimeFrame, string> = {
      today: "Hari Ini",
      last7: "7 Hari Terakhir",
      last30: "30 Hari Terakhir",
      thisMonth: "Bulan Ini",
      thisYear: "Tahun Ini",
    };
    const periodText = periodLabelMap[mode];

    const periodChartData = chartData?.[mode] || [];
    const periodRevenue = periodChartData.length > 0 
      ? periodChartData.reduce((acc, curr) => acc + (curr.revenue || 0), 0)
      : totalRevenue;

    // ─── WARNA TEMA ───
    const COLORS = {
      dark: [15, 23, 42] as [number, number, number],
      slate700: [51, 65, 85] as [number, number, number],
      slate500: [100, 116, 139] as [number, number, number],
      amber600: [217, 119, 6] as [number, number, number],
      amber50: [255, 251, 235] as [number, number, number],
      emerald600: [5, 150, 105] as [number, number, number],
      blue600: [37, 99, 235] as [number, number, number],
      white: [255, 255, 255] as [number, number, number],
      line: [226, 232, 240] as [number, number, number],
      bgLight: [248, 250, 252] as [number, number, number],
    };

    // ─── HELPER: GARIS DEKORATIF ───
    const drawAccentLine = (y: number) => {
      doc.setDrawColor(...COLORS.amber600);
      doc.setLineWidth(0.8);
      doc.line(margin, y, margin + 40, y);
      doc.setDrawColor(...COLORS.line);
      doc.setLineWidth(0.2);
      doc.line(margin + 42, y, pageWidth - margin, y);
    };

    // ─── HELPER: SECTION TITLE ───
    const drawSectionTitle = (title: string, y: number): number => {
      drawAccentLine(y);
      doc.setTextColor(...COLORS.dark);
      doc.setFontSize(13);
      doc.setFont("helvetica", "bold");
      doc.text(title, margin, y + 8);
      return y + 14;
    };

    // ─── HELPER: FOOTER ───
    const drawFooter = (pageNum: number, totalPagesPlaceholder?: string) => {
      doc.setDrawColor(...COLORS.line);
      doc.setLineWidth(0.3);
      doc.line(margin, pageHeight - 15, pageWidth - margin, pageHeight - 15);
      
      doc.setFontSize(7);
      doc.setFont("helvetica", "normal");
      doc.setTextColor(...COLORS.slate500);
      doc.text("Dokumen ini digenerate otomatis oleh sistem DapoerDjawa", margin, pageHeight - 10);
      doc.text(
        `Halaman ${pageNum}${totalPagesPlaceholder ? ` dari ${totalPagesPlaceholder}` : ""}`,
        pageWidth - margin,
        pageHeight - 10,
        { align: "right" }
      );
    };

    // ─── HELPER: CEK PAGE BREAK ───
    const checkPageBreak = (y: number, needed: number): number => {
      if (y + needed > pageHeight - 25) {
        drawFooter(doc.getNumberOfPages());
        doc.addPage();
        return 20;
      }
      return y;
    };

    // ═══════════════════════════════════════════
    // HALAMAN 1 — HEADER
    // ═══════════════════════════════════════════

    // Background header utama
    doc.setFillColor(...COLORS.dark);
    doc.rect(0, 0, pageWidth, 44, "F");

    // Accent strip amber
    doc.setFillColor(...COLORS.amber600);
    doc.rect(0, 44, pageWidth, 3, "F");

    // Judul
    doc.setTextColor(...COLORS.white);
    doc.setFont("helvetica", "bold");
    doc.setFontSize(20);
    doc.text("LAPORAN KINERJA", margin, 18);
    
    doc.setFontSize(24);
    doc.text("DAPOER DJAWA", margin, 28);

    // Badge periode
    doc.setFillColor(...COLORS.amber600);
    doc.roundedRect(pageWidth - margin - 52, 10, 52, 12, 2, 2, "F");
    doc.setFontSize(8);
    doc.setFont("helvetica", "bold");
    doc.setTextColor(...COLORS.white);
    doc.text(`PERIODE ${periodText.toUpperCase()}`, pageWidth - margin - 26, 17.5, { align: "center" });

    // Tanggal cetak
    doc.setFontSize(8);
    doc.setFont("helvetica", "normal");
    doc.setTextColor(180, 190, 200);
    doc.text(`Dicetak: ${printDate}`, margin, 38);

    // ═══════════════════════════════════════════
    // RINGKASAN EKSEKUTIF — CARD LAYOUT
    // ═══════════════════════════════════════════

    let y = 58;
    
    doc.setTextColor(...COLORS.dark);
    doc.setFontSize(13);
    doc.setFont("helvetica", "bold");
    doc.text("Ringkasan Eksekutif", margin, y);
    y += 6;

    const pdfPeriodStats = periodStats?.[mode] || { revenue: 0, orders: 0 };

    const cardWidth = (contentWidth - 9) / 4;
    const cardHeight = 28;
    const cardData = [
      { label: `Pendapatan (${periodText})`, value: formatRupiah(pdfPeriodStats.revenue), accent: COLORS.emerald600 },
      { label: `Pesanan (${periodText})`, value: `${pdfPeriodStats.orders}`, accent: COLORS.blue600 },
      { label: "Varian Produk", value: `${totalProducts}`, accent: COLORS.amber600 },
      { label: "Bundling Aktif", value: `${currentRulesCount}`, accent: COLORS.dark },
    ];

    cardData.forEach((card, i) => {
      const x = margin + i * (cardWidth + 3);
      
      // Card background
      doc.setFillColor(...COLORS.bgLight);
      doc.roundedRect(x, y, cardWidth, cardHeight, 2, 2, "F");
      
      // Top accent line
      doc.setFillColor(...(card.accent as [number, number, number]));
      doc.rect(x, y, cardWidth, 2, "F");
      
      // Label
      doc.setFontSize(7);
      doc.setFont("helvetica", "normal");
      doc.setTextColor(...COLORS.slate500);
      doc.text(card.label.toUpperCase(), x + cardWidth / 2, y + 10, { align: "center" });
      
      // Value
      doc.setFontSize(12);
      doc.setFont("helvetica", "bold");
      doc.setTextColor(...COLORS.dark);
      doc.text(card.value, x + cardWidth / 2, y + 20, { align: "center" });
    });

    y += cardHeight + 14;

    // ═══════════════════════════════════════════
    // RINCIAN TRANSAKSI
    // ═══════════════════════════════════════════

    if (periodChartData.length > 0) {
      y = checkPageBreak(y, 60);
      y = drawSectionTitle(`Rincian Pendapatan — ${periodText}`, y);

      const chartRows = periodChartData.map((item, idx) => [
        `${idx + 1}`,
        item.name,
        formatRupiah(item.revenue),
      ]);

      // Total row
      chartRows.push(["", "TOTAL", formatRupiah(periodRevenue)]);

      autoTable(doc, {
        startY: y,
        head: [["No", mode === "today" ? "Jam" : mode === "thisYear" ? "Bulan" : "Tanggal", "Pendapatan"]],
        body: chartRows,
        theme: "plain",
        showHead: "everyPage",
        margin: { left: margin, right: margin, bottom: 22 },
        styles: {
          fontSize: 9,
          cellPadding: { top: 4, bottom: 4, left: 6, right: 6 },
          font: "helvetica",
          lineColor: COLORS.line,
          lineWidth: 0.2,
        },
        headStyles: {
          fillColor: COLORS.dark,
          textColor: COLORS.white,
          fontStyle: "bold",
          fontSize: 8,
          halign: "center",
        },
        bodyStyles: { textColor: COLORS.slate700 },
        alternateRowStyles: { fillColor: COLORS.bgLight },
        columnStyles: {
          0: { cellWidth: 16, halign: "center", fontStyle: "bold" },
          1: { cellWidth: "auto" },
          2: { cellWidth: 55, halign: "right", fontStyle: "bold", textColor: COLORS.emerald600 },
        },
        didParseCell: (data) => {
          // Style total row
          if (data.row.index === chartRows.length - 1) {
            data.cell.styles.fillColor = COLORS.amber50;
            data.cell.styles.fontStyle = "bold";
            data.cell.styles.textColor = COLORS.dark;
            data.cell.styles.fontSize = 10;
          }
        },
      });

      y = (doc as JsPDFCustom).lastAutoTable.finalY + 14;
    }

    // ═══════════════════════════════════════════
    // PRODUK TERLARIS
    // ═══════════════════════════════════════════

    y = checkPageBreak(y, 60);
    y = drawSectionTitle("Produk Terlaris — Top 5", y);

    if (topProducts.length > 0) {
      const topProductsData = topProducts.map((p, index) => [
        `${index + 1}`,
        p.nama,
        `${p.terjual} pcs`,
        p.harga,
      ]);

      autoTable(doc, {
        startY: y,
        head: [["#", "Nama Produk", "Terjual", "Harga Satuan"]],
        body: topProductsData,
        theme: "plain",
        showHead: "everyPage",
        margin: { left: margin, right: margin, bottom: 22 },
        styles: {
          fontSize: 9,
          cellPadding: { top: 4, bottom: 4, left: 6, right: 6 },
          font: "helvetica",
          lineColor: COLORS.line,
          lineWidth: 0.2,
        },
        headStyles: {
          fillColor: COLORS.amber600,
          textColor: COLORS.white,
          fontStyle: "bold",
          fontSize: 8,
          halign: "center",
        },
        bodyStyles: { textColor: COLORS.slate700 },
        alternateRowStyles: { fillColor: COLORS.bgLight },
        columnStyles: {
          0: { cellWidth: 14, halign: "center", fontStyle: "bold", textColor: COLORS.amber600 },
          1: { cellWidth: "auto", fontStyle: "bold" },
          2: { cellWidth: 32, halign: "center" },
          3: { cellWidth: 45, halign: "right", textColor: COLORS.emerald600 },
        },
      });

      y = (doc as JsPDFCustom).lastAutoTable.finalY + 14;
    }

    // ═══════════════════════════════════════════
    // REKOMENDASI BUNDLING FP-GROWTH
    // ═══════════════════════════════════════════

    if (fpGrowthRules.length > 0) {
      y = checkPageBreak(y, 60);
      y = drawSectionTitle("Rekomendasi Bundling — Algoritma FP-Growth", y);

      // Keterangan
      doc.setFontSize(7.5);
      doc.setFont("helvetica", "italic");
      doc.setTextColor(...COLORS.slate500);
      doc.text(
        "Association rules digenerate otomatis dari pola belanja pelanggan menggunakan algoritma FP-Growth.",
        margin,
        y
      );
      y += 6;

      const fpGrowthData = fpGrowthRules.slice(0, 10).map((r, i) => [
        `${i + 1}`,
        r.product_a,
        r.product_b,
        `${(r.confidence * 100).toFixed(0)}%`,
        `${(r.support * 100).toFixed(1)}%`,
      ]);

      autoTable(doc, {
        startY: y,
        head: [["No", "Produk A", "Produk B", "Confidence", "Support"]],
        body: fpGrowthData,
        theme: "plain",
        showHead: "everyPage",
        margin: { left: margin, right: margin, bottom: 22 },
        styles: {
          fontSize: 9,
          cellPadding: { top: 4, bottom: 4, left: 6, right: 6 },
          font: "helvetica",
          lineColor: COLORS.line,
          lineWidth: 0.2,
        },
        headStyles: {
          fillColor: COLORS.dark,
          textColor: COLORS.white,
          fontStyle: "bold",
          fontSize: 8,
          halign: "center",
        },
        bodyStyles: { textColor: COLORS.slate700 },
        alternateRowStyles: { fillColor: COLORS.bgLight },
        columnStyles: {
          0: { cellWidth: 14, halign: "center", fontStyle: "bold" },
          1: { cellWidth: "auto", fontStyle: "bold" },
          2: { cellWidth: "auto", fontStyle: "bold" },
          3: { cellWidth: 30, halign: "center", fontStyle: "bold", textColor: COLORS.emerald600 },
          4: { cellWidth: 28, halign: "center", textColor: COLORS.blue600 },
        },
      });

      y = (doc as JsPDFCustom).lastAutoTable.finalY + 6;

      // Legend box
      y = checkPageBreak(y, 20);
      doc.setFillColor(...COLORS.bgLight);
      doc.roundedRect(margin, y, contentWidth, 16, 2, 2, "F");
      
      doc.setFontSize(7);
      doc.setFont("helvetica", "bold");
      doc.setTextColor(...COLORS.dark);
      doc.text("Keterangan:", margin + 4, y + 5);
      
      doc.setFont("helvetica", "normal");
      doc.setTextColor(...COLORS.slate500);
      doc.text("Confidence = Persentase pembeli Produk A yang juga membeli Produk B", margin + 4, y + 10);
      doc.text("Support = Persentase kemunculan kombinasi dari total seluruh transaksi", margin + 4, y + 14);
    }

    // ─── FOOTER SEMUA HALAMAN ───
    const totalPagesCount = doc.getNumberOfPages();
    for (let p = 1; p <= totalPagesCount; p++) {
      doc.setPage(p);
      drawFooter(p, `${totalPagesCount}`);
    }

    doc.save(`Laporan_DapoerDjawa_${periodText}_${new Date().getTime()}.pdf`);
  };

  return (
    <div className="space-y-6">
      {/* Container Toast untuk menampilkan notifikasi */}
      <Toaster position="top-right" reverseOrder={false} />

      <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-center">
        <div>
          <h2 className="text-xl sm:text-2xl font-extrabold tracking-tight text-gray-900">Ringkasan Bisnis</h2>
          <p className="text-xs sm:text-sm text-gray-500">Pantau performa penjualan dan hasil rekomendasi algoritma FP-Growth.</p>
        </div>
        <div className="flex flex-col sm:flex-row sm:flex-wrap items-stretch sm:items-center gap-2 sm:gap-3">
          <div className="relative" ref={fpGrowthPanelRef}>
            <button
              onClick={() => setShowFpGrowthPanel(!showFpGrowthPanel)}
              disabled={isLoadingFpGrowth}
              className="flex items-center justify-center gap-2 rounded-lg bg-amber-600 px-4 py-2.5 text-sm font-semibold text-white shadow-sm transition hover:bg-amber-700 disabled:opacity-50 active:scale-95 w-full sm:w-auto"
            >
              {isLoadingFpGrowth ? <RefreshCw className="h-4 w-4 animate-spin" /> : <Sparkles className="h-4 w-4" />}
              {isLoadingFpGrowth ? "Memproses..." : "Rekomendasi Bundling"}
              <ChevronDown className={`h-4 w-4 transition-transform ${showFpGrowthPanel ? "rotate-180" : ""}`} />
            </button>

            {showFpGrowthPanel && (
              <div className="absolute left-0 sm:right-0 sm:left-auto top-full mt-2 w-80 sm:w-96 origin-top-right rounded-2xl border border-amber-100 bg-white p-5 shadow-xl z-50 animate-in fade-in zoom-in-95 duration-150">
                <div className="flex items-center gap-2 mb-4">
                  <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-amber-100">
                    <SlidersHorizontal className="h-4 w-4 text-amber-700" />
                  </div>
                  <div>
                    <h4 className="text-sm font-bold text-gray-900">Parameter FP-Growth</h4>
                    <p className="text-[10px] text-gray-500">Atur threshold untuk mining association rules</p>
                  </div>
                </div>

                <div className="space-y-4">
                  {/* Min Support */}
                  <div>
                    <div className="flex items-center justify-between mb-1.5">
                      <label className="text-xs font-semibold text-gray-700">Minimum Support</label>
                      <span className="text-xs font-bold text-amber-700 bg-amber-50 px-2 py-0.5 rounded-md">{(minSupport * 100).toFixed(0)}%</span>
                    </div>
                    <input
                      type="range"
                      min="1"
                      max="50"
                      value={minSupport * 100}
                      onChange={(e) => setMinSupport(Number(e.target.value) / 100)}
                      className="w-full h-2 bg-gray-200 rounded-lg appearance-none cursor-pointer accent-amber-600"
                    />
                    <div className="flex justify-between text-[10px] text-gray-400 mt-1">
                      <span>1%</span>
                      <span>50%</span>
                    </div>
                    <div className="flex items-start gap-1.5 mt-1.5 p-2 rounded-lg bg-blue-50">
                      <Info className="h-3 w-3 text-blue-500 mt-0.5 shrink-0" />
                      <p className="text-[10px] text-blue-700 leading-relaxed">
                        Seberapa sering kombinasi produk muncul di seluruh transaksi. Nilai kecil = lebih banyak rules, nilai besar = hanya pola yang sangat sering.
                      </p>
                    </div>
                  </div>

                  {/* Min Confidence */}
                  <div>
                    <div className="flex items-center justify-between mb-1.5">
                      <label className="text-xs font-semibold text-gray-700">Minimum Confidence</label>
                      <span className="text-xs font-bold text-emerald-700 bg-emerald-50 px-2 py-0.5 rounded-md">{(minConfidence * 100).toFixed(0)}%</span>
                    </div>
                    <input
                      type="range"
                      min="10"
                      max="100"
                      value={minConfidence * 100}
                      onChange={(e) => setMinConfidence(Number(e.target.value) / 100)}
                      className="w-full h-2 bg-gray-200 rounded-lg appearance-none cursor-pointer accent-emerald-600"
                    />
                    <div className="flex justify-between text-[10px] text-gray-400 mt-1">
                      <span>10%</span>
                      <span>100%</span>
                    </div>
                    <div className="flex items-start gap-1.5 mt-1.5 p-2 rounded-lg bg-blue-50">
                      <Info className="h-3 w-3 text-blue-500 mt-0.5 shrink-0" />
                      <p className="text-[10px] text-blue-700 leading-relaxed">
                        Seberapa yakin pembeli Produk A juga akan membeli Produk B. Nilai tinggi = rekomendasi lebih akurat tapi lebih sedikit.
                      </p>
                    </div>
                  </div>
                </div>

                <div className="mt-4 pt-3 border-t border-gray-100">
                  <button
                    onClick={() => {
                      setShowFpGrowthPanel(false);
                      handleRunFpGrowth();
                    }}
                    disabled={isLoadingFpGrowth}
                    className="w-full flex items-center justify-center gap-2 rounded-lg bg-amber-600 px-4 py-2.5 text-sm font-bold text-white shadow-sm transition hover:bg-amber-700 disabled:opacity-50 active:scale-95"
                  >
                    {isLoadingFpGrowth ? <RefreshCw className="h-4 w-4 animate-spin" /> : <Sparkles className="h-4 w-4" />}
                    Jalankan FP-Growth
                  </button>
                  <p className="text-[10px] text-gray-400 text-center mt-2">
                    Proses akan menganalisis seluruh transaksi dan menyimpan rules baru
                  </p>
                </div>
              </div>
            )}
          </div>
          
          <div className="relative" ref={dropdownRef}>
            <button
              onClick={() => setShowExportMenu(!showExportMenu)}
              className="flex items-center justify-center gap-2 rounded-lg bg-blue-600 px-4 py-2.5 text-sm font-semibold text-white shadow-sm transition hover:bg-blue-700 active:scale-95 w-full sm:w-auto"
            >
              <Download className="h-4 w-4" />
              Cetak PDF
              <ChevronDown className={`h-4 w-4 transition-transform ${showExportMenu ? "rotate-180" : ""}`} />
            </button>

            {showExportMenu && (
              <div className="absolute right-0 top-full mt-2 w-48 origin-top-right overflow-hidden rounded-xl border border-gray-100 bg-white p-1.5 shadow-lg outline-none z-50 animate-in fade-in zoom-in-95 duration-100">
                <div className="px-2 py-1.5 text-[10px] font-bold tracking-wider text-gray-400 uppercase">Pilih Periode</div>
                <button 
                  onClick={() => handleExportPDF("today")} 
                  className="flex w-full items-center rounded-lg px-3 py-2 text-sm font-medium text-gray-700 transition hover:bg-blue-50 hover:text-blue-700"
                >
                  Laporan Hari Ini
                </button>
                <button 
                  onClick={() => handleExportPDF("last7")} 
                  className="flex w-full items-center rounded-lg px-3 py-2 text-sm font-medium text-gray-700 transition hover:bg-blue-50 hover:text-blue-700"
                >
                  Laporan 7 Hari Terakhir
                </button>
                <button 
                  onClick={() => handleExportPDF("last30")} 
                  className="flex w-full items-center rounded-lg px-3 py-2 text-sm font-medium text-gray-700 transition hover:bg-blue-50 hover:text-blue-700"
                >
                  Laporan 30 Hari Terakhir
                </button>
                <button 
                  onClick={() => handleExportPDF("thisMonth")} 
                  className="flex w-full items-center rounded-lg px-3 py-2 text-sm font-medium text-gray-700 transition hover:bg-blue-50 hover:text-blue-700"
                >
                  Laporan Bulan Ini
                </button>
                <button 
                  onClick={() => handleExportPDF("thisYear")} 
                  className="flex w-full items-center rounded-lg px-3 py-2 text-sm font-medium text-gray-700 transition hover:bg-blue-50 hover:text-blue-700"
                >
                  Laporan Tahun Ini
                </button>
              </div>
            )}
          </div>
        </div>
      </div>

      <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-4">
        {summaryCards.map((stat) => {
          const Icon = stat.icon;
          return (
            <div key={stat.title} className={`relative overflow-hidden rounded-2xl border ${stat.borderColor} bg-white p-5 shadow-xs transition-all hover:shadow-md`}>
              <div className="flex items-center justify-between">
                <div className={`flex h-12 w-12 items-center justify-center rounded-xl ${stat.bgColor}`}>
                  <Icon className={`h-6 w-6 ${stat.color}`} />
                </div>
                <span className={`inline-flex items-center gap-1 rounded-full px-2.5 py-0.5 text-xs font-semibold ${stat.badgeColor}`}>
                  {stat.badge}
                  <ArrowUpRight className="h-3 w-3" />
                </span>
              </div>
              <div className="mt-4">
                <p className="text-xs font-medium text-gray-500">{stat.title}</p>
                <h3 className="mt-1 text-2xl font-bold tracking-tight text-gray-900">{stat.value}</h3>
                <p className="mt-1 text-[11px] text-gray-400">{stat.subtext}</p>
              </div>
            </div>
          );
        })}
      </div>

      <div className="grid grid-cols-1 gap-6 lg:grid-cols-3">
        <div className="rounded-2xl border border-gray-100 bg-white p-3 sm:p-6 shadow-xs lg:col-span-2">
          <div className="mb-6 flex flex-col justify-between gap-3 sm:flex-row sm:items-center">
            <div>
              <h3 className="text-lg font-bold text-gray-900">Grafik Pendapatan Penjualan</h3>
              <p className="text-xs text-gray-500">Tren statistik pemasukan berdasarkan rentang waktu terpilih</p>
            </div>
            <div className="inline-flex rounded-xl bg-gray-100 p-0.5 sm:p-1">
              {(["today", "last7", "last30", "thisMonth", "thisYear"] as const).map((mode) => (
                <button
                  key={mode}
                  onClick={() => setTimeFrame(mode)}
                  className={`rounded-lg px-2.5 sm:px-3.5 py-1 sm:py-1.5 text-[11px] sm:text-xs font-semibold transition-all ${
                    timeFrame === mode ? "bg-white text-amber-700 shadow-xs" : "text-gray-500 hover:text-gray-900"
                  }`}
                >
                  {periodLabels[mode]}
                </button>
              ))}
            </div>
          </div>
          <div className="h-56 sm:h-72 w-full -ml-2 sm:ml-0">
            <ResponsiveContainer width="100%" height="100%">
              <AreaChart data={activeChart} margin={{ top: 10, right: 5, left: 0, bottom: 0 }}>
                <defs>
                  <linearGradient id="colorPendapatan" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="#d97706" stopOpacity={0.3} />
                    <stop offset="95%" stopColor="#d97706" stopOpacity={0} />
                  </linearGradient>
                </defs>
                <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#f1f5f9" />
                <XAxis dataKey="name" axisLine={false} tickLine={false} tick={{ fontSize: 10, fill: "#64748b" }} dy={10} />
                <YAxis
                  axisLine={false}
                  tickLine={false}
                  tick={{ fontSize: 10, fill: "#64748b" }}
                  tickFormatter={(val) => (Number(val) >= 1000000 ? `${Number(val) / 1000000}M` : `${Number(val) / 1000}k`)}
                  width={45}
                />
                <Tooltip
                  formatter={(value) => [formatRupiah(Number(value ?? 0)), "Pendapatan"]}
                  labelStyle={{ color: "#1f2937", fontWeight: "bold" }}
                  contentStyle={{ borderRadius: "12px", border: "1px solid #f3f4f6", boxShadow: "0 10px 15px -3px rgb(0 0 0 / 0.05)" }}
                />
                <Area type="monotone" dataKey="revenue" stroke="#d97706" strokeWidth={3} fillOpacity={1} fill="url(#colorPendapatan)" />
              </AreaChart>
            </ResponsiveContainer>
          </div>
        </div>

        <div className="rounded-2xl border border-gray-100 bg-white p-3 sm:p-6 shadow-xs">
          <h3 className="mb-1 text-lg font-bold text-gray-900">Produk Terlaris</h3>
          <p className="mb-6 text-xs text-gray-500">Peringkat 5 kue favorit pembeli</p>
          <div className="space-y-5">
            {topProducts.length > 0 ? (
              topProducts.map((product, index) => (
                <div key={product.nama} className="flex items-center justify-between">
                  <div className="flex items-center gap-3">
                    <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-amber-50 text-xs font-extrabold text-amber-700">
                      #{index + 1}
                    </div>
                    <div className="flex h-11 w-11 shrink-0 items-center justify-center overflow-hidden rounded-xl border border-gray-100 bg-gray-50 shadow-xs">
                      {product.gambar ? (
                        <Image src={product.gambar} alt={product.nama} width={44} height={44} className="h-full w-full object-cover" />
                      ) : (
                        <span className="text-sm font-bold text-gray-400">{product.nama.charAt(0)}</span>
                      )}
                    </div>
                    <div>
                      <p className="text-sm font-semibold text-gray-800">{product.nama}</p>
                      <p className="text-xs font-medium text-gray-400">{product.harga}</p>
                    </div>
                  </div>
                  <div className="ml-2 text-right whitespace-nowrap">
                    <span className="text-sm font-bold text-gray-900">{product.terjual}</span>
                    <span className="ml-1 text-xs text-gray-500">pcs</span>
                  </div>
                </div>
              ))
            ) : (
              <p className="text-sm text-gray-500">Belum ada data penjualan.</p>
            )}
          </div>
        </div>
      </div>

      {showFpGrowthResults && fpGrowthRules.length > 0 && (
        <div className="rounded-2xl border border-amber-100 bg-white p-3 sm:p-6 shadow-xs">
          <div className="mb-4 sm:mb-5 flex items-center gap-2">
            <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-amber-100 text-amber-600">
              <Sparkles className="h-4 w-4" />
            </div>
            <div className="min-w-0">
              <h3 className="text-base sm:text-lg font-bold text-gray-900">Rekomendasi Bundling Aktif (Hasil FP-Growth)</h3>
              <p className="text-xs text-gray-500">
                Strategi paket produk otomatis dari riwayat transaksi
                <span className="ml-2 inline-flex items-center gap-1 text-[10px] font-medium text-amber-600">
                  Support ≥ {(minSupport * 100).toFixed(0)}% · Confidence ≥ {(minConfidence * 100).toFixed(0)}%
                </span>
              </p>
            </div>
          </div>
          <div className="grid grid-cols-1 gap-4 md:grid-cols-2 lg:grid-cols-3">
            {fpGrowthRules.slice(0, 6).map((rule, idx) => (
              <div key={idx} className="rounded-xl border border-amber-100 bg-amber-50/40 p-4 transition-all hover:border-amber-200 hover:bg-amber-50">
                <div className="text-xs font-bold tracking-wide text-amber-700 uppercase">Paket Bundling #{idx + 1}</div>
                <div className="my-3 flex items-center gap-3">
                  <div className="flex h-12 w-12 shrink-0 items-center justify-center overflow-hidden rounded-xl border-2 border-white bg-white shadow-xs">
                    {rule.image_a ? (
                      <Image src={rule.image_a} alt={rule.product_a} width={48} height={48} className="h-full w-full object-cover" />
                    ) : (
                      <span className="text-base font-bold text-amber-700">{rule.product_a.charAt(0)}</span>
                    )}
                  </div>
                  <div className="flex h-6 w-6 shrink-0 items-center justify-center rounded-full bg-amber-200 text-amber-800 text-xs font-bold">+</div>
                  <div className="flex h-12 w-12 shrink-0 items-center justify-center overflow-hidden rounded-xl border-2 border-white bg-white shadow-xs">
                    {rule.image_b ? (
                      <Image src={rule.image_b} alt={rule.product_b} width={48} height={48} className="h-full w-full object-cover" />
                    ) : (
                      <span className="text-base font-bold text-amber-700">{rule.product_b.charAt(0)}</span>
                    )}
                  </div>
                </div>
                <div className="text-sm font-bold text-gray-800">
                  {rule.product_a} <span className="text-amber-600">+</span> {rule.product_b}
                </div>
                <div className="mt-2 space-y-1 text-xs text-gray-600">
                  <p>
                    <span className="font-bold text-emerald-600">{(rule.confidence * 100).toFixed(0)}%</span> pembeli <strong>{rule.product_a}</strong> juga membeli <strong>{rule.product_b}</strong>.
                  </p>
                  <p className="text-[10px] text-gray-400">*Muncul di {(rule.support * 100).toFixed(1)}% total transaksi.</p>
                </div>
              </div>
            ))}
          </div>
        </div>
      )}
      {showFpGrowthResults && fpGrowthProcessData && (
        <FpGrowthVisualization processData={fpGrowthProcessData} />
      )}

      {/* EFEKTIVITAS REKOMENDASI */}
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

      {/* PANEL PENJELASAN FP-GROWTH (Tahap 4) */}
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

      {/* EXPORT PROSES FP-GROWTH + WAKTU EKSEKUSI (Tahap 5) */}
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
          <button
            onClick={handleExportProcessPDF}
            disabled={isExportingProcess || !fpGrowthProcessData}
            className="flex items-center justify-center gap-2 rounded-lg bg-cyan-600 px-4 py-2 text-sm font-semibold text-white shadow-sm transition hover:bg-cyan-700 disabled:opacity-50 active:scale-95"
          >
            <Download className="h-3.5 w-3.5" />
            Export PDF Proses
          </button>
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
                      const isActive = r.minSupport === minSupport && r.minConfidence === minConfidence;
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
            <p className="text-sm text-gray-400">Jalankan FP-Growth atau Pengujian Parameter untuk melihat data performa</p>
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

      {/* PENGUJIAN PARAMETER FP-GROWTH */}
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
                    const isCurrentConfig = result.minSupport === minSupport && result.minConfidence === minConfidence;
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
                <strong>Cara membaca:</strong> Semakin kecil Min Support → semakin banyak rules (pola jarang pun dimasukkan). Semakin besar Min Confidence → semakin sedikit rules (hanya rekomendasi berkualitas tinggi). Pilih kombinasi yang menghasilkan jumlah rules yang cukup namun tetap relevan. Hasil pengujian ini <strong>tidak mengubah data rekomendasi aktif</strong> — gunakan tombol &quot;Jalankan FP-Growth&quot; untuk menyimpan.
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