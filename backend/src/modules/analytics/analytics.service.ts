import { HttpException, HttpStatus, Injectable, Logger } from '@nestjs/common';

import { SupabaseService } from '../../config/supabase.config';
import { MemoryCache } from '../../common/utils/cache.util';

const EMPTY_RESULT = { success: true, recommendations: [], source: 'none' };
const MONTH_NAMES = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Ags', 'Sep', 'Okt', 'Nov', 'Des'];
const MS_PER_DAY = 86400000;

class FpTreeNode {
  item: string | null;
  count: number;
  parent: FpTreeNode | null;
  children: Map<string, FpTreeNode>;
  next: FpTreeNode | null;

  constructor(item: string | null, parent: FpTreeNode | null) {
    this.item = item;
    this.count = 0;
    this.parent = parent;
    this.children = new Map();
    this.next = null;
  }
}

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

function serializeTree(node: FpTreeNode): object {
  const children: object[] = [];
  node.children.forEach((child) => children.push(serializeTree(child)));
  return { item: node.item || 'root', count: node.count, children };
}

@Injectable()
export class AnalyticsService {
  private readonly logger = new Logger(AnalyticsService.name);
  private readonly recommendationCache = new MemoryCache();

  constructor(private supabaseService: SupabaseService) {}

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
        .select('id, nama_produk')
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

  async getBatchRecommendations(productNames: string[]) {
    try {
      if (!productNames?.length) return EMPTY_RESULT;

      const supabase = this.supabaseService.adminClient;
      const trimmedNames = productNames.map((n) => n.trim()).filter(Boolean);

      const { data: rules, error } = await supabase
        .from('fp_growth_rules')
        .select('product_a, product_b, product_c, support, confidence, lift')
        .in('product_a', trimmedNames)
        .order('confidence', { ascending: false });

      if (error) {
        this.logger.error('Error fetch batch FP-Growth rules:', error.message);
        return EMPTY_RESULT;
      }
      if (!rules?.length) return EMPTY_RESULT;

      const cartNameSet = new Set(trimmedNames.map((n) => n.toLowerCase()));
      const filteredRules = rules.filter((r) => !cartNameSet.has(r.product_b.trim().toLowerCase()));
      if (!filteredRules.length) return EMPTY_RESULT;

      const bestRuleMap = new Map<string, typeof filteredRules[0]>();
      filteredRules.forEach((rule) => {
        const key = rule.product_b.toLowerCase();
        const existing = bestRuleMap.get(key);
        if (!existing || rule.confidence > existing.confidence) {
          bestRuleMap.set(key, rule);
        }
      });

      const uniqueRules = Array.from(bestRuleMap.values())
        .sort((a, b) => b.confidence - a.confidence)
        .slice(0, 6);

      const recommendedNames = uniqueRules.map((r) => r.product_b);
      const { data: produkData } = await supabase
        .from('produk')
        .select('id, nama_produk')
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

  async getDashboardStats(timeframe?: string) {
    try {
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

      return {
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
    } catch (err: unknown) {
      this.logger.error('Dashboard Exception:', err instanceof Error ? err.message : 'Internal Server Error');
      throw new HttpException('Gagal memuat dashboard analitik', HttpStatus.INTERNAL_SERVER_ERROR);
    }
  }

  async generateFpGrowthRules(minSupport = 0.05, minConfidence = 0.4) {
    try {
      const supabase = this.supabaseService.adminClient;

      const { data: orders, error } = await supabase
        .from('orders')
        .select('id, order_items(product_name)')
        .eq('status', 'delivered');

      if (error) throw new Error(`Supabase error: ${error.message}`);
      if (!orders?.length) return { success: true, totalRules: 0, processData: null };

      const numTransactions = orders.length;
      const minSupportCount = Math.ceil(minSupport * numTransactions);

      const allBaskets: string[][] = orders.map((order) => {
        const items = order.order_items as unknown as Array<{ product_name: string }>;
        return Array.from(new Set(items.map((item) => item.product_name)));
      });

      const itemFrequencies: Record<string, number> = {};
      allBaskets.forEach((basket) => {
        basket.forEach((item) => { itemFrequencies[item] = (itemFrequencies[item] || 0) + 1; });
      });

      const processStep1_allItems = Object.entries(itemFrequencies)
        .map(([item, count]) => ({ item, count, support: count / numTransactions }))
        .sort((a, b) => b.count - a.count);

      const frequentItems = Object.entries(itemFrequencies)
        .filter(([, count]) => count >= minSupportCount)
        .sort((a, b) => b[1] - a[1]);

      if (!frequentItems.length) return { success: true, totalRules: 0, processData: null };

      const processStep2_frequentItems = frequentItems.map(([item, count]) => ({
        item, count, support: count / numTransactions, passed: true,
      }));

      const itemOrder = new Map<string, number>();
      frequentItems.forEach(([item], index) => itemOrder.set(item, index));

      const root = new FpTreeNode(null, null);
      const headerTable = new Map<string, { count: number; head: FpTreeNode | null }>();
      frequentItems.forEach(([item, count]) => headerTable.set(item, { count, head: null }));

      const processStep3_orderedTransactions: Array<{ original: string[]; ordered: string[] }> = [];

      allBaskets.forEach((basket) => {
        const filteredSorted = basket
          .filter((item) => itemOrder.has(item))
          .sort((a, b) => itemOrder.get(a)! - itemOrder.get(b)!);
        if (!filteredSorted.length) return;

        if (processStep3_orderedTransactions.length < 20) {
          processStep3_orderedTransactions.push({ original: basket, ordered: filteredSorted });
        }

        let currentNode = root;
        filteredSorted.forEach((item) => {
          if (currentNode.children.has(item)) {
            currentNode = currentNode.children.get(item)!;
            currentNode.count += 1;
          } else {
            const newNode = new FpTreeNode(item, currentNode);
            newNode.count = 1;
            currentNode.children.set(item, newNode);
            const header = headerTable.get(item)!;
            if (!header.head) {
              header.head = newNode;
            } else {
              let tail = header.head;
              while (tail.next) tail = tail.next;
              tail.next = newNode;
            }
            currentNode = newNode;
          }
        });
      });

      const processStep4_fpTree = serializeTree(root);

      const processStep5_headerTable = frequentItems.map(([item, count]) => ({ item, count }));

      const frequentItemsets: Array<{ items: string[]; count: number }> = [];
      const reversedItems = [...frequentItems].reverse();

      const processStep6_conditionalPatterns: Array<{
        item: string;
        patterns: Array<{ path: string[]; count: number }>;
        frequentCondItems: Array<{ item: string; count: number }>;
        frequent3Itemsets: Array<{ items: string[]; count: number }>;
      }> = [];

      for (const [item] of reversedItems) {
        const conditionalPatternBase: Array<{ path: string[]; count: number }> = [];
        let node = headerTable.get(item)?.head ?? null;

        while (node) {
          const path: string[] = [];
          let parent = node.parent;
          while (parent?.item) {
            path.push(parent.item);
            parent = parent.parent;
          }
          if (path.length) conditionalPatternBase.push({ path: path.reverse(), count: node.count });
          node = node.next;
        }

        const condItemFreq: Record<string, number> = {};
        conditionalPatternBase.forEach(({ path, count }) => {
          path.forEach((pathItem) => { condItemFreq[pathItem] = (condItemFreq[pathItem] || 0) + count; });
        });

        const freqCondItems = Object.entries(condItemFreq).filter(([, count]) => count >= minSupportCount);

        // 2-itemsets: {condItem, item}
        freqCondItems.forEach(([condItem, count]) => {
          frequentItemsets.push({ items: [condItem, item].sort(), count });
        });

        // 3-itemsets: cari pasangan dari freqCondItems yang co-occur di conditional pattern base
        const found3Itemsets: Array<{ items: string[]; count: number }> = [];
        if (freqCondItems.length >= 2) {
          const freqCondNames = freqCondItems.map(([name]) => name);
          for (let i = 0; i < freqCondNames.length; i++) {
            for (let j = i + 1; j < freqCondNames.length; j++) {
              const a = freqCondNames[i];
              const b = freqCondNames[j];
              // Hitung co-occurrence a dan b di conditional pattern base
              let coCount = 0;
              conditionalPatternBase.forEach(({ path, count }) => {
                if (path.includes(a) && path.includes(b)) coCount += count;
              });
              if (coCount >= minSupportCount) {
                const sorted = [a, b, item].sort();
                frequentItemsets.push({ items: sorted, count: coCount });
                found3Itemsets.push({ items: sorted, count: coCount });
              }
            }
          }
        }

        processStep6_conditionalPatterns.push({
          item,
          patterns: conditionalPatternBase,
          frequentCondItems: freqCondItems.map(([condItem, count]) => ({ item: condItem, count })),
          frequent3Itemsets: found3Itemsets,
        });
      }

      const uniqueItemsets = new Map<string, number>();
      frequentItemsets.forEach(({ items, count }) => {
        const key = items.join('|');
        if (count > (uniqueItemsets.get(key) || 0)) uniqueItemsets.set(key, count);
      });

      const processStep7_frequentItemsets = Array.from(uniqueItemsets.entries()).map(([key, count]) => {
        const items = key.split('|');
        return { items, count, support: count / numTransactions };
      });

      const rules: Array<{ product_a: string; product_b: string; product_c: string | null; support: number; confidence: number; lift: number }> = [];

      for (const [setKey, setCount] of uniqueItemsets.entries()) {
        const items = setKey.split('|');
        const support = setCount / numTransactions;

        if (items.length === 2) {
          // 2-itemset rules: A → B, B → A
          const [itemA, itemB] = items;
          const supportA = itemFrequencies[itemA] / numTransactions;
          const supportB = itemFrequencies[itemB] / numTransactions;
          const confAB = setCount / itemFrequencies[itemA];
          if (confAB >= minConfidence) rules.push({ product_a: itemA, product_b: itemB, product_c: null, support, confidence: confAB, lift: confAB / supportB });
          const confBA = setCount / itemFrequencies[itemB];
          if (confBA >= minConfidence) rules.push({ product_a: itemB, product_b: itemA, product_c: null, support, confidence: confBA, lift: confBA / supportA });
        } else if (items.length === 3) {
          // 3-itemset rules: {A,B} → C, {A,C} → B, {B,C} → A
          const [a, b, c] = items;
          const pairKeys = [
            { ante: [a, b], cons: c },
            { ante: [a, c], cons: b },
            { ante: [b, c], cons: a },
          ];
          for (const { ante, cons } of pairKeys) {
            const anteKey = [...ante].sort().join('|');
            const anteCount = uniqueItemsets.get(anteKey);
            if (!anteCount) continue;
            const conf = setCount / anteCount;
            const supportCons = itemFrequencies[cons] / numTransactions;
            if (conf >= minConfidence) {
              rules.push({
                product_a: ante.join(', '),
                product_b: cons,
                product_c: ante[1] || null,
                support,
                confidence: conf,
                lift: conf / supportCons,
              });
            }
          }
        }
      }

      const processStep8_rules = rules.map((r) => ({
        ...r,
        supportPercent: (r.support * 100).toFixed(2) + '%',
        confidencePercent: (r.confidence * 100).toFixed(2) + '%',
        liftRatio: r.lift.toFixed(4),
      }));

      // Deduplikasi: 1 kombinasi produk = 1 rule (confidence tertinggi)
      rules.sort((a, b) => b.confidence - a.confidence);
      const seenBundles = new Set<string>();
      const uniqueRules = rules.filter((r) => {
        // Split product_a karena 3-itemset punya "ProdukA, ProdukB" di product_a
        const allProducts = [...r.product_a.split(', '), r.product_b];
        const key = allProducts.map((p) => p.trim().toLowerCase()).sort().join('|');
        if (seenBundles.has(key)) return false;
        seenBundles.add(key);
        return true;
      });

      // Ambil 5 teratas 3-itemset + sisa dari 2-itemset, total max 10
      const unique3 = uniqueRules.filter((r) => r.product_c).slice(0, 5);
      const unique2 = uniqueRules.filter((r) => !r.product_c).slice(0, 10 - unique3.length);
      const finalRules = [...unique3, ...unique2];

      if (finalRules.length) {
        const batchId = new Date().toISOString();
        const rulesWithBatch = finalRules.map((r) => ({ ...r, batch_id: batchId }));
        const { error: insertError } = await supabase.from('fp_growth_rules').insert(rulesWithBatch);
        if (insertError) throw new Error(insertError.message);
        // Delete old rules only after successful insert
        const { error: deleteError } = await supabase
          .from('fp_growth_rules')
          .delete()
          .neq('batch_id', batchId);
        if (deleteError) {
          this.logger.error('Failed to delete old FP-Growth rules:', deleteError.message);
        }
      }

      this.recommendationCache.clear();

      return {
        processData: {
          parameters: { minSupport, minConfidence, minSupportCount, totalTransactions: numTransactions },
          step1_allItems: processStep1_allItems,
          step2_frequentItems: processStep2_frequentItems,
          step3_orderedTransactions: processStep3_orderedTransactions,
          step4_fpTree: processStep4_fpTree,
          step5_headerTable: processStep5_headerTable,
          step6_conditionalPatterns: processStep6_conditionalPatterns,
          step7_frequentItemsets: processStep7_frequentItemsets,
          step8_rules: processStep8_rules,
        },
      };
    } catch (error: unknown) {
      this.logger.error('FP-Growth Error:', error instanceof Error ? error.message : 'Terjadi kesalahan');
      throw new HttpException('Gagal generate rule FP-Growth', HttpStatus.INTERNAL_SERVER_ERROR);
    }
  }
}
