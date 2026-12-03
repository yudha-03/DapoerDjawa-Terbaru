import { BadRequestException, HttpException, HttpStatus, Injectable, Logger } from '@nestjs/common';

import { SupabaseService } from '../../config/supabase.config';
import { MemoryCache } from '../../common/utils/cache.util';
import { runFpGrowth } from './fp-growth.engine';

const EMPTY_RESULT = { success: true, recommendations: [], source: 'none' };
const MONTH_NAMES = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Ags', 'Sep', 'Okt', 'Nov', 'Des'];
const MS_PER_DAY = 86400000;

function emptyPeriod() {
  return { revenue: 0, orders: 0 };
}

function filterSortMapDaily(
  dailyMap: Map<string, { label: string; revenue: number; orders: number; rawDate: Date }>,
  cutoff: Date,
) {
  return Array.from(dailyMap.values())
    .filter((i) => i.rawDate >= cutoff)
    .sort((a, b) => a.rawDate.getTime() - b.rawDate.getTime())
    .map((i) => ({ name: i.label, revenue: i.revenue, orders: i.orders }));
}

interface ChartPoint {
  name: string;
  revenue: number;
  orders: number;
}

interface PeriodSummary {
  revenue: number;
  orders: number;
}

export interface DashboardStats {
  success: boolean;
  totalRevenue: number;
  totalOrders: number;
  totalProducts: number;
  chartData: {
    today: ChartPoint[];
    last7: ChartPoint[];
    last30: ChartPoint[];
    thisMonth: ChartPoint[];
    thisYear: ChartPoint[];
    allTime: ChartPoint[];
  };
  periodStats: {
    today: PeriodSummary;
    last7: PeriodSummary;
    last30: PeriodSummary;
    thisMonth: PeriodSummary;
    thisYear: PeriodSummary;
    allTime: PeriodSummary;
  };
  topProducts: Array<{ gambar: string | undefined; nama: string; terjual: number; harga: string }>;
  activeRulesCount: number;
  fpGrowthRules: Array<{
    image_a: string | undefined;
    image_b: string | undefined;
    image_c: string | null | undefined;
    product_a: string;
    product_b: string;
    product_c: string | null;
    support: number;
    confidence: number;
    lift: number;
  }>;
}

@Injectable()
export class AnalyticsService {
  private readonly logger = new Logger(AnalyticsService.name);
  private readonly recommendationCache = new MemoryCache();
  private readonly dashboardCache = new MemoryCache();

  constructor(private supabaseService: SupabaseService) {}

  /**
   * Fetch product recommendations for a single product using FP-Growth association rules.
   * @param productName - Product name to find recommendations for
   * @returns Object with success flag, recommendation list, and source identifier
   */
  async getRecommendations(productName: string) {
    try {
      if (!productName?.trim()) return EMPTY_RESULT;

      const trimmedName = productName.trim();
      const cacheKey = `rec:${trimmedName.toLowerCase()}`;
      const cached = this.recommendationCache.get<typeof EMPTY_RESULT>(cacheKey);
      if (cached) return cached;

      const supabase = this.supabaseService.adminClient;
      const lowerName = trimmedName.toLowerCase();
      const escapedName = trimmedName.replace(/[%_\\]/g, '\\$&');

      // Fetch 2-itemset and 3-itemset rules in parallel
      const [rules2Result, rules3Result] = await Promise.all([
        supabase
          .from('fp_growth_rules')
          .select('product_b, product_c, support, confidence, lift')
          .eq('product_a', trimmedName)
          .order('confidence', { ascending: false })
          .limit(10),
        supabase
          .from('fp_growth_rules')
          .select('product_a, product_b, product_c, support, confidence, lift')
          .not('product_c', 'is', null)
          .ilike('product_a', `%${escapedName}%`)
          .order('confidence', { ascending: false })
          .limit(10),
      ]);

      const { data: rules2, error: err2 } = rules2Result;
      const { data: rules3Raw } = rules3Result;

      if (err2) {
        this.logger.error('Error fetch FP-Growth rules:', err2.message);
        return EMPTY_RESULT;
      }

      // Filter 3-itemset: ensure exact product name match (not substring)
      const rules3 = (rules3Raw || []).filter((r) => {
        const parts = r.product_a.split(',').map((s: string) => s.trim().toLowerCase());
        return parts.includes(lowerName);
      });

      const allRules = [...(rules2 || []), ...rules3];
      if (!allRules.length) return EMPTY_RESULT;

      // Deduplicate: keep highest confidence per recommended product
      const bestRuleMap = new Map<string, (typeof allRules)[0]>();
      for (const rule of allRules) {
        const key = rule.product_b.trim().toLowerCase();
        // Exclude self-recommendation
        if (key === lowerName) continue;
        const existing = bestRuleMap.get(key);
        if (!existing || rule.confidence > existing.confidence) {
          bestRuleMap.set(key, rule);
        }
      }

      const uniqueRules = Array.from(bestRuleMap.values())
        .sort((a, b) => b.confidence - a.confidence);

      if (!uniqueRules.length) return EMPTY_RESULT;

      const recommendedNames = uniqueRules.map((r) => r.product_b);
      const { data: produkData } = await supabase
        .from('produk')
        .select('id, nama_produk, slug')
        .in('nama_produk', recommendedNames);

      if (!produkData?.length) return EMPTY_RESULT;

      const produkIds = produkData.map((p) => p.id);
      const { data: varianData } = await supabase
        .from('produk_varian')
        .select('produk_id, price, img, stok')
        .in('produk_id', produkIds)
        .order('price', { ascending: true });

      const recommendations = uniqueRules
        .map((rule) => {
          const produk = produkData.find((p) => p.nama_produk === rule.product_b);
          if (!produk) return null;
          // Pick cheapest variant with stock > 0
          const varian = varianData?.find((v) => v.produk_id === produk.id && v.stok > 0)
            || varianData?.find((v) => v.produk_id === produk.id);
          if (!varian || varian.stok <= 0) return null;
          return {
            id: produk.id,
            slug: (produk as typeof produk & { slug?: string }).slug || produk.id,
            name: produk.nama_produk,
            price: varian.price || 0,
            image: varian.img || '/placeholder.png',
            confidence: rule.confidence,
            support: rule.support,
          };
        })
        .filter(Boolean);

      const result = { success: true, recommendations, source: 'fp-growth' };
      this.recommendationCache.set(cacheKey, result, 120000);
      return result;
    } catch (err: unknown) {
      this.logger.error('Recommendation Exception:', err instanceof Error ? err.message : 'Internal Server Error');
      return EMPTY_RESULT;
    }
  }

  /**
   * Fetch product recommendations for multiple products (e.g. cart contents).
   * @param productNames - Array of product names currently in the cart
   * @returns Object with success flag, up to 6 recommendations, and source identifier
   */
  async getBatchRecommendations(productNames: string[]) {
    try {
      if (!productNames?.length) return EMPTY_RESULT;

      const supabase = this.supabaseService.adminClient;
      const trimmedNames = productNames.map((n) => n.trim()).filter(Boolean);

      const { data: rules, error } = await supabase
        .from('fp_growth_rules')
        .select('product_a, product_b, product_c, support, confidence, lift')
        .order('confidence', { ascending: false });

      if (error) {
        this.logger.error('Error fetch batch FP-Growth rules:', error.message);
        return EMPTY_RESULT;
      }
      if (!rules?.length) return EMPTY_RESULT;

      const cartNameSet = new Set(trimmedNames.map((n) => n.toLowerCase()));
      const filteredRules = rules.filter((r) => {
        const target = r.product_b.trim().toLowerCase();
        if (cartNameSet.has(target)) return false;
        const antecedents = r.product_a.split(',').map((s: string) => s.trim().toLowerCase()).filter(Boolean);
        return antecedents.some((a: string) => cartNameSet.has(a));
      });
      if (!filteredRules.length) return EMPTY_RESULT;

      const bestRuleMap = new Map<string, typeof filteredRules[0]>();
      filteredRules.forEach((rule) => {
        const key = rule.product_b.trim().toLowerCase();
        const existing = bestRuleMap.get(key);
        if (!existing || rule.confidence > existing.confidence) {
          bestRuleMap.set(key, rule);
        }
      });

      // Prefer rules where all antecedents are already in the cart, then sort by confidence
      const uniqueRules = Array.from(bestRuleMap.values())
        .sort((a, b) => {
          const aAll = a.product_a.split(',').every((s: string) => cartNameSet.has(s.trim().toLowerCase())) ? 1 : 0;
          const bAll = b.product_a.split(',').every((s: string) => cartNameSet.has(s.trim().toLowerCase())) ? 1 : 0;
          if (aAll !== bAll) return bAll - aAll;
          return b.confidence - a.confidence;
        })
        .slice(0, 6);

      const recommendedNames = uniqueRules.map((r) => r.product_b);
      const { data: produkData } = await supabase
        .from('produk')
        .select('id, nama_produk, slug')
        .in('nama_produk', recommendedNames);

      if (!produkData?.length) return EMPTY_RESULT;

      const { data: varianData } = await supabase
        .from('produk_varian')
        .select('id, produk_id, price, img, ukuran, stok')
        .in('produk_id', produkData.map((p) => p.id))
        .order('price', { ascending: true });

      const recommendations = uniqueRules
        .map((rule) => {
          const produk = produkData.find((p) => p.nama_produk === rule.product_b);
          if (!produk) return null;
          const varian = varianData?.find((v) => v.produk_id === produk.id && v.stok > 0)
            || varianData?.find((v) => v.produk_id === produk.id);
          if (!varian || varian.stok <= 0) return null;
          return {
            id: produk.id,
            slug: (produk as typeof produk & { slug?: string }).slug || produk.id,
            name: produk.nama_produk,
            price: varian.price || 0,
            image: varian.img || '/placeholder.png',
            variantId: varian.id,
            ukuran: varian.ukuran || 'Reguler',
            stok: varian.stok,
            confidence: rule.confidence,
            support: rule.support,
            becauseOf: rule.product_a,
          };
        })
        .filter(Boolean);

      return { success: true, recommendations, source: 'fp-growth' };
    } catch (err: unknown) {
      this.logger.error('Batch Recommendation Exception:', err instanceof Error ? err.message : 'Internal Server Error');
      return EMPTY_RESULT;
    }
  }

  /**
   * Compute admin dashboard statistics: revenue, orders, top products, and chart data.
   * @param timeframe - Optional filter: 'thisMonth' | 'thisYear' | undefined (all time)
   * @returns Aggregated stats including chart data, period breakdowns, and FP-Growth rules
   */
  async getDashboardStats(timeframe?: string): Promise<DashboardStats> {
    try {
      const cacheKey = `dash:${timeframe || 'all'}`;
      const cached = this.dashboardCache.get<DashboardStats>(cacheKey);
      if (cached) return cached;

      const supabase = this.supabaseService.adminClient;

      const now = new Date();
      const firstDayOfMonth = new Date(now.getFullYear(), now.getMonth(), 1);
      const firstDayOfYear = new Date(now.getFullYear(), 0, 1);

      let ordersQuery = supabase
        .from('orders')
        .select('id, grand_total, created_at, order_items(product_name, price, qty)')
        .eq('status', 'delivered');

      if (timeframe === 'thisMonth') {
        ordersQuery = ordersQuery.gte('created_at', firstDayOfMonth.toISOString());
      } else if (timeframe === 'thisYear') {
        ordersQuery = ordersQuery.gte('created_at', firstDayOfYear.toISOString());
      }

      const [
        { count: totalProductsCount },
        { data: orders, error },
        { data: rulesData },
        { data: variantsData, error: variantError },
      ] = await Promise.all([
        supabase
          .from('produk')
          .select('*', { count: 'exact', head: true }),
        ordersQuery,
        supabase
          .from('fp_growth_rules')
          .select('product_a, product_b, product_c, support, confidence, lift')
          .order('confidence', { ascending: false }),
        supabase
          .from('produk_varian')
          .select('img, produk(nama_produk)'),
      ]);

      if (variantError) this.logger.error('Error ambil relasi produk_varian:', variantError.message);
      if (error) throw new HttpException('Gagal mengambil data pesanan', HttpStatus.INTERNAL_SERVER_ERROR);

      const totalProducts = totalProductsCount || 0;

      if (!orders?.length) {
        return {
          success: true,
          totalRevenue: 0,
          totalOrders: 0,
          totalProducts,
          chartData: { today: [], last7: [], last30: [], thisMonth: [], thisYear: [], allTime: [] },
          periodStats: {
            today: emptyPeriod(), last7: emptyPeriod(), last30: emptyPeriod(),
            thisMonth: emptyPeriod(), thisYear: emptyPeriod(), allTime: emptyPeriod(),
          },
          topProducts: [],
          activeRulesCount: 0,
          fpGrowthRules: [],
        };
      }

      const imageMap = new Map<string, string>();
      variantsData?.forEach((variant: { img?: string | null; produk?: { nama_produk?: string } | { nama_produk?: string }[] | null }) => {
        const produkObj = Array.isArray(variant.produk) ? variant.produk[0] : variant.produk;
        const productName = produkObj?.nama_produk;
        if (productName && variant.img) {
          const cleanName = productName.trim().toLowerCase();
          if (!imageMap.has(cleanName)) imageMap.set(cleanName, variant.img);
        }
      });

      let totalRevenue = 0;
      const productCounts: Record<string, { nama: string; terjual: number; harga: string }> = {};

      const nowMs = now.getTime();
      const startOfToday = new Date(now.getFullYear(), now.getMonth(), now.getDate());
      const cutoff7d = new Date(nowMs - 7 * MS_PER_DAY); cutoff7d.setHours(0, 0, 0, 0);
      const cutoff30d = new Date(nowMs - 30 * MS_PER_DAY); cutoff30d.setHours(0, 0, 0, 0);
      const startOfMonth = new Date(now.getFullYear(), now.getMonth(), 1);
      const startOfYear = new Date(now.getFullYear(), 0, 1);

      const hourlyMap = new Map<number, { revenue: number; orders: number }>();
      for (let h = 0; h <= 23; h++) hourlyMap.set(h, emptyPeriod());

      const dailyMap = new Map<string, { label: string; revenue: number; orders: number; rawDate: Date }>();
      const monthlyMap = new Map<string, { label: string; revenue: number; orders: number; rawDate: Date }>();

      const periodAcc = {
        today: emptyPeriod(), last7: emptyPeriod(), last30: emptyPeriod(),
        thisMonth: emptyPeriod(), thisYear: emptyPeriod(),
      };

      orders.forEach((order) => {
        const revenue = Number(order.grand_total) || 0;
        totalRevenue += revenue;
        const date = new Date(order.created_at);

        if (date >= startOfToday) {
          periodAcc.today.revenue += revenue;
          periodAcc.today.orders += 1;
          const h = hourlyMap.get(date.getHours())!;
          h.revenue += revenue;
          h.orders += 1;
        }
        if (date >= cutoff7d) { periodAcc.last7.revenue += revenue; periodAcc.last7.orders += 1; }
        if (date >= cutoff30d) { periodAcc.last30.revenue += revenue; periodAcc.last30.orders += 1; }
        if (date >= startOfMonth) { periodAcc.thisMonth.revenue += revenue; periodAcc.thisMonth.orders += 1; }
        if (date >= startOfYear) { periodAcc.thisYear.revenue += revenue; periodAcc.thisYear.orders += 1; }

        const dayKey = date.toISOString().split('T')[0];
        const dayLabel = `${date.getDate()} ${MONTH_NAMES[date.getMonth()]}`;
        if (!dailyMap.has(dayKey)) dailyMap.set(dayKey, { label: dayLabel, revenue: 0, orders: 0, rawDate: date });
        dailyMap.get(dayKey)!.revenue += revenue;
        dailyMap.get(dayKey)!.orders += 1;

        const monthKey = `${date.getFullYear()}-${date.getMonth()}`;
        const monthLabel = `${MONTH_NAMES[date.getMonth()]} ${date.getFullYear().toString().slice(-2)}`;
        if (!monthlyMap.has(monthKey)) monthlyMap.set(monthKey, { label: monthLabel, revenue: 0, orders: 0, rawDate: date });
        monthlyMap.get(monthKey)!.revenue += revenue;
        monthlyMap.get(monthKey)!.orders += 1;

        const items = order.order_items as unknown as Array<{ product_name: string; price: number | string; qty: number }>;
        if (Array.isArray(items)) {
          items.forEach((item) => {
            const formattedPrice = `Rp ${new Intl.NumberFormat('id-ID').format(Number(item.price))}`;
            if (!productCounts[item.product_name]) {
              productCounts[item.product_name] = { nama: item.product_name, terjual: 0, harga: formattedPrice };
            }
            productCounts[item.product_name].terjual += Number(item.qty) || 0;
          });
        }
      });

      const chartToday = Array.from(hourlyMap.entries())
        .sort((a, b) => a[0] - b[0])
        .map(([hour, data]) => ({ name: `${String(hour).padStart(2, '0')}:00`, revenue: data.revenue, orders: data.orders }));

      const chartThisYear = Array.from(monthlyMap.values())
        .filter((i) => i.rawDate >= startOfYear)
        .sort((a, b) => a.rawDate.getTime() - b.rawDate.getTime())
        .map((i) => ({ name: i.label, revenue: i.revenue, orders: i.orders }));

      const chartAllTime = Array.from(monthlyMap.values())
        .sort((a, b) => a.rawDate.getTime() - b.rawDate.getTime())
        .map((i) => ({ name: i.label, revenue: i.revenue, orders: i.orders }));

      const topProducts = Object.values(productCounts)
        .sort((a, b) => b.terjual - a.terjual)
        .slice(0, 5)
        .map((p) => ({ ...p, gambar: imageMap.get(p.nama.trim().toLowerCase()) }));

      const fpGrowthRules = (rulesData || []).map((rule) => {
        // Untuk 3-itemset, product_a = "Produk1, Produk2" (comma-separated)
        // Split untuk lookup image masing-masing
        const antecedents = rule.product_a.split(', ').map((s: string) => s.trim());
        return {
          ...rule,
          image_a: imageMap.get(antecedents[0].toLowerCase()),
          image_b: imageMap.get(rule.product_b.trim().toLowerCase()),
          image_c: antecedents[1] ? imageMap.get(antecedents[1].toLowerCase()) : null,
        };
      });

      const statsResult = {
        success: true,
        totalRevenue,
        totalOrders: orders.length,
        totalProducts,
        chartData: {
          today: chartToday,
          last7: filterSortMapDaily(dailyMap, cutoff7d),
          last30: filterSortMapDaily(dailyMap, cutoff30d),
          thisMonth: filterSortMapDaily(dailyMap, startOfMonth),
          thisYear: chartThisYear,
          allTime: chartAllTime,
        },
        periodStats: {
          ...periodAcc,
          allTime: { revenue: totalRevenue, orders: orders.length },
        },
        topProducts,
        activeRulesCount: fpGrowthRules.length,
        fpGrowthRules,
      };
      this.dashboardCache.set(cacheKey, statsResult, 30000);
      return statsResult;
    } catch (err: unknown) {
      this.logger.error('Dashboard Exception:', err instanceof Error ? err.message : 'Internal Server Error');
      throw new HttpException('Gagal memuat dashboard analitik', HttpStatus.INTERNAL_SERVER_ERROR);
    }
  }

  /**
   * Run FP-Growth algorithm on delivered orders and persist association rules to DB.
   * @param minSupport - Minimum support threshold (default 0.05 = 5%)
   * @param minConfidence - Minimum confidence threshold (default 0.4 = 40%)
   * @returns Process data for visualization, or null when no rules generated
   */
  async generateFpGrowthRules(minSupport = 0.03, minConfidence = 0.5) {
    try {
      const supabase = this.supabaseService.adminClient;

      const { data: orders, error } = await supabase
        .from('orders')
        .select('id, order_items(product_name)')
        .in('status', ['paid', 'shipped', 'delivered']);

      if (error) throw new Error(`Supabase error: ${error.message}`);
      if (!orders?.length) {
        this.logger.warn('FP-Growth: No delivered orders found');
        return { success: true, totalRules: 0, processData: null, message: 'Tidak ada pesanan dengan status delivered' };
      }

      this.logger.log(`FP-Growth: Processing ${orders.length} delivered orders`);

      const allBaskets: string[][] = orders.map((order) => {
        const items = order.order_items as unknown as Array<{ product_name: string }>;
        return Array.from(new Set(items.map((item) => item.product_name)));
      }).filter((basket) => basket.length > 0);

      if (allBaskets.length > 10_000) {
        throw new BadRequestException(
          'Terlalu banyak transaksi. Maksimum 10.000 transaksi untuk analisis FP-Growth.',
        );
      }

      const result = runFpGrowth(allBaskets, minSupport, minConfidence);
      if (!result) return { success: true, totalRules: 0, processData: null };

      const { rules: finalRules, processData } = result;

      if (finalRules.length) {
        const batchId = new Date().toISOString();
        const rulesWithBatch = finalRules.map((r) => ({ ...r, batch_id: batchId }));

        // Atomic swap: delete old rules first, then insert new ones
        // Use a single batch_id to track this generation
        const { error: deleteError } = await supabase
          .from('fp_growth_rules')
          .delete()
          .not('id', 'is', null);
        if (deleteError) {
          this.logger.error('Failed to delete old FP-Growth rules:', deleteError.message);
          throw new Error(`Delete old rules failed: ${deleteError.message}`);
        }
        const { error: insertError } = await supabase.from('fp_growth_rules').insert(rulesWithBatch);
        if (insertError) throw new Error(insertError.message);
      }

      this.recommendationCache.clear();
      this.dashboardCache.clear();

      return { success: true, totalRules: finalRules.length, processData };
    } catch (error: unknown) {
      this.logger.error('FP-Growth Error:', error instanceof Error ? error.message : 'Terjadi kesalahan');
      throw new HttpException('Gagal generate rule FP-Growth', HttpStatus.INTERNAL_SERVER_ERROR);
    }
  }
}
