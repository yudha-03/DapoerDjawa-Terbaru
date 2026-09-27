import { Injectable, Logger } from '@nestjs/common';
import { SupabaseService } from '../../config/supabase.config';

// ===== Struktur data FP-Tree =====

class FpTreeNode {
  item: string | null;
  count: number;
  parent: FpTreeNode | null;
  children: Map<string, FpTreeNode>;
  next: FpTreeNode | null; // Link ke node dengan item sama di header table

  constructor(item: string | null, parent: FpTreeNode | null) {
    this.item = item;
    this.count = 0;
    this.parent = parent;
    this.children = new Map();
    this.next = null;
  }
}

@Injectable()
export class AnalyticsService {
  private readonly logger = new Logger(AnalyticsService.name);

  constructor(private supabaseService: SupabaseService) {}

  // ===== Rekomendasi publik berdasarkan FP-Growth rules =====

  async getRecommendations(productName: string) {
    try {
      if (!productName || productName.trim() === '') {
        return { success: true, recommendations: [], source: 'none' };
      }

      const supabase = this.supabaseService.adminClient;
      const trimmedName = productName.trim();

      // 1. Cari rules dimana produk ini sebagai product_a (antecedent)
      const { data: rules, error } = await supabase
        .from('fp_growth_rules')
        .select('product_b, support, confidence')
        .eq('product_a', trimmedName)
        .order('confidence', { ascending: false })
        .limit(10);

      if (error) {
        this.logger.error('Error fetch FP-Growth rules:', error.message);
        return { success: true, recommendations: [], source: 'none' };
      }

      if (!rules || rules.length === 0) {
        return { success: true, recommendations: [], source: 'none' };
      }

      // 2. Ambil data produk (id, nama, varian dengan harga & gambar) untuk setiap rekomendasi
      const recommendedNames = rules.map((r) => r.product_b);

      const { data: produkData } = await supabase
        .from('produk')
        .select('id, nama_produk')
        .in('nama_produk', recommendedNames);

      if (!produkData || produkData.length === 0) {
        return { success: true, recommendations: [], source: 'none' };
      }

      const produkIds = produkData.map((p) => p.id);
      const { data: varianData } = await supabase
        .from('produk_varian')
        .select('produk_id, price, img')
        .in('produk_id', produkIds);

      // 3. Gabungkan data: rules + produk + varian
      const recommendations = rules
        .map((rule) => {
          const produk = produkData.find((p) => p.nama_produk === rule.product_b);
          if (!produk) return null;

          const varian = varianData?.find((v) => v.produk_id === produk.id);

          return {
            id: produk.id,
            name: produk.nama_produk,
            price: varian?.price || 0,
            image: varian?.img || '/placeholder.png',
            confidence: rule.confidence,
            support: rule.support,
          };
        })
        .filter(Boolean);

      return {
        success: true,
        recommendations,
        source: 'fp-growth',
      };
    } catch (err: unknown) {
      const errorMessage = err instanceof Error ? err.message : 'Internal Server Error';
      this.logger.error('Recommendation Exception:', errorMessage);
      return { success: true, recommendations: [], source: 'none' };
    }
  }

  // ===== Rekomendasi batch — untuk halaman cart (multiple produk sekaligus) =====

  async getBatchRecommendations(productNames: string[]) {
    try {
      if (!productNames || productNames.length === 0) {
        return { success: true, recommendations: [], source: 'none' };
      }

      const supabase = this.supabaseService.adminClient;
      const trimmedNames = productNames.map((n) => n.trim()).filter(Boolean);

      // 1. Cari semua rules dimana product_a ada di daftar produk cart
      const { data: rules, error } = await supabase
        .from('fp_growth_rules')
        .select('product_a, product_b, support, confidence')
        .in('product_a', trimmedNames)
        .order('confidence', { ascending: false });

      if (error) {
        this.logger.error('Error fetch batch FP-Growth rules:', error.message);
        return { success: true, recommendations: [], source: 'none' };
      }

      if (!rules || rules.length === 0) {
        return { success: true, recommendations: [], source: 'none' };
      }

      // 2. Filter: hanya rekomendasikan produk yang BELUM ada di cart
      const cartNameSet = new Set(trimmedNames.map((n) => n.toLowerCase()));
      const filteredRules = rules.filter(
        (r) => !cartNameSet.has(r.product_b.trim().toLowerCase()),
      );

      if (filteredRules.length === 0) {
        return { success: true, recommendations: [], source: 'none' };
      }

      // 3. Deduplikasi: jika product_b sama dari beberapa product_a, ambil confidence tertinggi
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

      // 4. Ambil data produk + varian
      const recommendedNames = uniqueRules.map((r) => r.product_b);

      const { data: produkData } = await supabase
        .from('produk')
        .select('id, nama_produk')
        .in('nama_produk', recommendedNames);

      if (!produkData || produkData.length === 0) {
        return { success: true, recommendations: [], source: 'none' };
      }

      const produkIds = produkData.map((p) => p.id);
      const { data: varianData } = await supabase
        .from('produk_varian')
        .select('id, produk_id, price, img, ukuran, stok')
        .in('produk_id', produkIds);

      // 5. Gabungkan
      const recommendations = uniqueRules
        .map((rule) => {
          const produk = produkData.find((p) => p.nama_produk === rule.product_b);
          if (!produk) return null;

          const varian = varianData?.find((v) => v.produk_id === produk.id);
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

      return {
        success: true,
        recommendations,
        source: 'fp-growth',
      };
    } catch (err: unknown) {
      const errorMessage = err instanceof Error ? err.message : 'Internal Server Error';
      this.logger.error('Batch Recommendation Exception:', errorMessage);
      return { success: true, recommendations: [], source: 'none' };
    }
  }

  async getDashboardStats() {
    try {
      const supabase = this.supabaseService.adminClient;

      // 1. Total produk
      const { count: totalProductsCount } = await supabase
        .from('produk')
        .select('*', { count: 'exact', head: true });

      const { data: orders, error } = await supabase
        .from('orders')
        .select('id, grand_total, created_at, order_items(product_name, price, qty)')
        .eq('status', 'delivered');

      const { data: rulesData } = await supabase
        .from('fp_growth_rules')
        .select('product_a, product_b, support, confidence')
        .order('confidence', { ascending: false });

      const { data: variantsData, error: variantError } = await supabase
        .from('produk_varian')
        .select('img, produk(nama_produk)');

      if (variantError) this.logger.error('Error ambil relasi produk_varian:', variantError.message);
      if (error) return { success: false, error: 'Gagal mengambil data pesanan' };

      const totalProducts = totalProductsCount || 0;

      if (!orders || orders.length === 0) {
        return {
          success: true,
          totalRevenue: 0,
          totalOrders: 0,
          totalProducts,
          chartData: {
            today: [], last7: [], last30: [], thisMonth: [], thisYear: [],
          },
          periodStats: {
            today: { revenue: 0, orders: 0 },
            last7: { revenue: 0, orders: 0 },
            last30: { revenue: 0, orders: 0 },
            thisMonth: { revenue: 0, orders: 0 },
            thisYear: { revenue: 0, orders: 0 },
          },
          topProducts: [],
          activeRulesCount: 0,
          fpGrowthRules: [],
        };
      }

      const imageMap = new Map<string, string>();
      if (variantsData) {
        variantsData.forEach((variant: { img?: string | null; produk?: { nama_produk?: string } | { nama_produk?: string }[] | null }) => {
          const produkObj = Array.isArray(variant.produk) ? variant.produk[0] : variant.produk;
          const productName = produkObj?.nama_produk;

          if (productName && variant.img) {
            const cleanName = productName.trim().toLowerCase();
            if (!imageMap.has(cleanName)) {
              imageMap.set(cleanName, variant.img);
            }
          }
        });
      }

      let totalRevenue = 0;
      const monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Ags', 'Sep', 'Okt', 'Nov', 'Des'];
      const productCounts: Record<string, { nama: string; terjual: number; harga: string }> = {};

      const now = new Date();
      const nowMs = now.getTime();
      const msPerDay = 86400000;

      // Cutoff dates
      const startOfToday = new Date(now.getFullYear(), now.getMonth(), now.getDate());
      const cutoff7d = new Date(nowMs - 7 * msPerDay); cutoff7d.setHours(0, 0, 0, 0);
      const cutoff30d = new Date(nowMs - 30 * msPerDay); cutoff30d.setHours(0, 0, 0, 0);
      const startOfMonth = new Date(now.getFullYear(), now.getMonth(), 1);
      const startOfYear = new Date(now.getFullYear(), 0, 1);

      // ── Hourly map untuk "Hari Ini" (per jam) ──
      const hourlyMap = new Map<number, { revenue: number; orders: number }>();
      for (let h = 0; h <= 23; h++) hourlyMap.set(h, { revenue: 0, orders: 0 });

      // ── Daily map untuk "7 Hari" dan "30 Hari" dan "Bulan Ini" ──
      const dailyMap = new Map<string, { label: string; revenue: number; orders: number; rawDate: Date }>();

      // ── Monthly map untuk "Tahun Ini" ──
      const monthlyMap = new Map<string, { label: string; revenue: number; orders: number; rawDate: Date }>();

      // Period accumulators
      const periodAcc = {
        today: { revenue: 0, orders: 0 },
        last7: { revenue: 0, orders: 0 },
        last30: { revenue: 0, orders: 0 },
        thisMonth: { revenue: 0, orders: 0 },
        thisYear: { revenue: 0, orders: 0 },
      };

      orders.forEach((order) => {
        const revenue = Number(order.grand_total) || 0;
        totalRevenue += revenue;
        const date = new Date(order.created_at);

        // Accumulate per period
        if (date >= startOfToday) {
          periodAcc.today.revenue += revenue;
          periodAcc.today.orders += 1;
          // Hourly chart
          const hour = date.getHours();
          const h = hourlyMap.get(hour)!;
          h.revenue += revenue;
          h.orders += 1;
        }
        if (date >= cutoff7d) {
          periodAcc.last7.revenue += revenue;
          periodAcc.last7.orders += 1;
        }
        if (date >= cutoff30d) {
          periodAcc.last30.revenue += revenue;
          periodAcc.last30.orders += 1;
        }
        if (date >= startOfMonth) {
          periodAcc.thisMonth.revenue += revenue;
          periodAcc.thisMonth.orders += 1;
        }
        if (date >= startOfYear) {
          periodAcc.thisYear.revenue += revenue;
          periodAcc.thisYear.orders += 1;
        }

        // Daily map (all time, we filter later)
        const dayKey = date.toISOString().split('T')[0];
        const dayLabel = `${date.getDate()} ${monthNames[date.getMonth()]}`;
        if (!dailyMap.has(dayKey)) dailyMap.set(dayKey, { label: dayLabel, revenue: 0, orders: 0, rawDate: date });
        dailyMap.get(dayKey)!.revenue += revenue;
        dailyMap.get(dayKey)!.orders += 1;

        // Monthly map (all time, we filter later)
        const monthKey = `${date.getFullYear()}-${date.getMonth()}`;
        const monthLabel = `${monthNames[date.getMonth()]} ${date.getFullYear().toString().slice(-2)}`;
        if (!monthlyMap.has(monthKey)) monthlyMap.set(monthKey, { label: monthLabel, revenue: 0, orders: 0, rawDate: date });
        monthlyMap.get(monthKey)!.revenue += revenue;
        monthlyMap.get(monthKey)!.orders += 1;

        // Product counts
        const items = order.order_items as unknown as Array<{ product_name: string; price: number | string; qty: number }>;
        if (Array.isArray(items)) {
          items.forEach((item) => {
            const productName = item.product_name;
            const formattedPrice = `Rp ${new Intl.NumberFormat('id-ID').format(Number(item.price))}`;
            if (!productCounts[productName]) {
              productCounts[productName] = { nama: productName, terjual: 0, harga: formattedPrice };
            }
            productCounts[productName].terjual += Number(item.qty) || 0;
          });
        }
      });

      // ── Build chart data arrays ──

      // Hari Ini — per jam
      const chartToday = Array.from(hourlyMap.entries())
        .sort((a, b) => a[0] - b[0])
        .map(([hour, data]) => ({ name: `${String(hour).padStart(2, '0')}:00`, revenue: data.revenue, orders: data.orders }));

      // 7 Hari — per hari
      const chart7d = Array.from(dailyMap.values())
        .filter((i) => i.rawDate >= cutoff7d)
        .sort((a, b) => a.rawDate.getTime() - b.rawDate.getTime())
        .map((i) => ({ name: i.label, revenue: i.revenue, orders: i.orders }));

      // 30 Hari — per hari
      const chart30d = Array.from(dailyMap.values())
        .filter((i) => i.rawDate >= cutoff30d)
        .sort((a, b) => a.rawDate.getTime() - b.rawDate.getTime())
        .map((i) => ({ name: i.label, revenue: i.revenue, orders: i.orders }));

      // Bulan Ini — per hari
      const chartThisMonth = Array.from(dailyMap.values())
        .filter((i) => i.rawDate >= startOfMonth)
        .sort((a, b) => a.rawDate.getTime() - b.rawDate.getTime())
        .map((i) => ({ name: i.label, revenue: i.revenue, orders: i.orders }));

      // Tahun Ini — per bulan
      const chartThisYear = Array.from(monthlyMap.values())
        .filter((i) => i.rawDate >= startOfYear)
        .sort((a, b) => a.rawDate.getTime() - b.rawDate.getTime())
        .map((i) => ({ name: i.label, revenue: i.revenue, orders: i.orders }));

      const topProducts = Object.values(productCounts)
        .sort((a, b) => b.terjual - a.terjual)
        .slice(0, 5)
        .map((p) => ({ ...p, gambar: imageMap.get(p.nama.trim().toLowerCase()) }));

      const fpGrowthRules = (rulesData || []).map((rule) => ({
        ...rule,
        image_a: imageMap.get(rule.product_a.trim().toLowerCase()),
        image_b: imageMap.get(rule.product_b.trim().toLowerCase()),
      }));

      const periodStats = {
        today: periodAcc.today,
        last7: periodAcc.last7,
        last30: periodAcc.last30,
        thisMonth: periodAcc.thisMonth,
        thisYear: periodAcc.thisYear,
      };

      return {
        success: true,
        totalRevenue,
        totalOrders: orders.length,
        totalProducts,
        chartData: {
          today: chartToday,
          last7: chart7d,
          last30: chart30d,
          thisMonth: chartThisMonth,
          thisYear: chartThisYear,
        },
        periodStats,
        topProducts,
        activeRulesCount: fpGrowthRules.length,
        fpGrowthRules,
      };
    } catch (err: unknown) {
      const errorMessage = err instanceof Error ? err.message : 'Internal Server Error';
      this.logger.error('Dashboard Exception:', errorMessage);
      return { success: false, error: 'Gagal memuat dashboard analitik' };
    }
  }

  // ===== Algoritma FP-Growth =====

  async generateFpGrowthRules(minSupport = 0.05, minConfidence = 0.3, dryRun = false) {
    const startTime = Date.now();
    try {
      const supabase = this.supabaseService.adminClient;

      // 1. Tarik data order dan order_items yang sudah delivered
      const { data: orders, error } = await supabase
        .from('orders')
        .select('id, order_items(product_name)')
        .eq('status', 'delivered');

      if (error) throw new Error(`Supabase error: ${error.message}`);
      if (!orders || orders.length === 0) return { success: true, totalRules: 0, processData: null };

      const numTransactions = orders.length;
      const minSupportCount = Math.ceil(minSupport * numTransactions);

      // 2. Bentuk keranjang belanja (produk unik per transaksi)
      const allBaskets: string[][] = orders.map((order) => {
        const items = order.order_items as unknown as Array<{ product_name: string }>;
        return Array.from(new Set(items.map((item) => item.product_name)));
      });

      // 3. Hitung frekuensi setiap item (1-itemset) dari SEMUA transaksi
      const itemFrequencies: Record<string, number> = {};
      allBaskets.forEach((basket) => {
        basket.forEach((item) => {
          itemFrequencies[item] = (itemFrequencies[item] || 0) + 1;
        });
      });

      // [PROSES] Step 1 — Semua item dengan frekuensi
      const processStep1_allItems = Object.entries(itemFrequencies)
        .map(([item, count]) => ({ item, count, support: count / numTransactions }))
        .sort((a, b) => b.count - a.count);

      // 4. Filter item yang memenuhi minimum support
      const frequentItems = Object.entries(itemFrequencies)
        .filter(([, count]) => count >= minSupportCount)
        .sort((a, b) => b[1] - a[1]);

      if (frequentItems.length === 0) return { success: true, totalRules: 0, processData: null };

      // [PROSES] Step 2 — Item frequent yang lolos min support
      const processStep2_frequentItems = frequentItems.map(([item, count]) => ({
        item,
        count,
        support: count / numTransactions,
        passed: true,
      }));

      // Buat mapping item ke urutan prioritas (untuk sorting transaksi)
      const itemOrder = new Map<string, number>();
      frequentItems.forEach(([item], index) => {
        itemOrder.set(item, index);
      });

      // 5. Bangun FP-Tree
      const root = new FpTreeNode(null, null);
      const headerTable = new Map<string, { count: number; head: FpTreeNode | null }>();

      // Inisialisasi header table
      frequentItems.forEach(([item, count]) => {
        headerTable.set(item, { count, head: null });
      });

      // [PROSES] Step 3 — Transaksi yang diurutkan (untuk visualisasi pembangunan tree)
      const processStep3_orderedTransactions: Array<{ original: string[]; ordered: string[] }> = [];

      // Masukkan setiap transaksi ke FP-Tree
      allBaskets.forEach((basket) => {
        const filteredSorted = basket
          .filter((item) => itemOrder.has(item))
          .sort((a, b) => itemOrder.get(a)! - itemOrder.get(b)!);

        if (filteredSorted.length === 0) return;

        // Simpan max 20 transaksi untuk visualisasi
        if (processStep3_orderedTransactions.length < 20) {
          processStep3_orderedTransactions.push({
            original: basket,
            ordered: filteredSorted,
          });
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
            if (header.head === null) {
              header.head = newNode;
            } else {
              let tail = header.head;
              while (tail.next !== null) {
                tail = tail.next;
              }
              tail.next = newNode;
            }

            currentNode = newNode;
          }
        });
      });

      // [PROSES] Step 4 — Struktur FP-Tree (serialized untuk frontend)
      const serializeTree = (node: FpTreeNode): object => {
        const children: object[] = [];
        node.children.forEach((child) => {
          children.push(serializeTree(child));
        });
        return {
          item: node.item || 'root',
          count: node.count,
          children,
        };
      };
      const processStep4_fpTree = serializeTree(root);

      // [PROSES] Step 5 — Header Table
      const processStep5_headerTable = frequentItems.map(([item, count]) => ({
        item,
        count,
      }));

      // 6. Mining frequent itemsets dari FP-Tree
      const frequentItemsets: Array<{ items: string[]; count: number }> = [];

      const reversedItems = [...frequentItems].reverse();

      // [PROSES] Step 6 — Conditional Pattern Bases per item
      const processStep6_conditionalPatterns: Array<{
        item: string;
        patterns: Array<{ path: string[]; count: number }>;
        frequentCondItems: Array<{ item: string; count: number }>;
      }> = [];

      for (const [item] of reversedItems) {
        const conditionalPatternBase: Array<{ path: string[]; count: number }> = [];
        let node = headerTable.get(item)?.head || null;

        while (node !== null) {
          const path: string[] = [];
          let parent = node.parent;
          while (parent !== null && parent.item !== null) {
            path.push(parent.item);
            parent = parent.parent;
          }
          if (path.length > 0) {
            conditionalPatternBase.push({ path: path.reverse(), count: node.count });
          }
          node = node.next;
        }

        const condItemFreq: Record<string, number> = {};
        conditionalPatternBase.forEach(({ path, count }) => {
          path.forEach((pathItem) => {
            condItemFreq[pathItem] = (condItemFreq[pathItem] || 0) + count;
          });
        });

        const freqCondItems = Object.entries(condItemFreq)
          .filter(([, count]) => count >= minSupportCount);

        // Simpan data proses
        processStep6_conditionalPatterns.push({
          item,
          patterns: conditionalPatternBase,
          frequentCondItems: freqCondItems.map(([condItem, count]) => ({ item: condItem, count })),
        });

        freqCondItems.forEach(([condItem, count]) => {
          frequentItemsets.push({
            items: [condItem, item].sort(),
            count,
          });
        });
      }

      // 7. Deduplikasi frequent itemsets
      const uniqueItemsets = new Map<string, number>();
      frequentItemsets.forEach(({ items, count }) => {
        const key = items.join('|');
        const existing = uniqueItemsets.get(key) || 0;
        if (count > existing) {
          uniqueItemsets.set(key, count);
        }
      });

      // [PROSES] Step 7 — Frequent 2-itemsets
      const processStep7_frequentItemsets = Array.from(uniqueItemsets.entries()).map(([key, count]) => {
        const [itemA, itemB] = key.split('|');
        return { itemA, itemB, count, support: count / numTransactions };
      });

      // 8. Generate association rules dari frequent 2-itemsets
      const rules: Array<{ product_a: string; product_b: string; support: number; confidence: number }> = [];

      for (const [pairKey, pairCount] of uniqueItemsets.entries()) {
        const support = pairCount / numTransactions;
        const [itemA, itemB] = pairKey.split('|');

        const confAB = pairCount / itemFrequencies[itemA];
        if (confAB >= minConfidence) {
          rules.push({ product_a: itemA, product_b: itemB, support, confidence: confAB });
        }

        const confBA = pairCount / itemFrequencies[itemB];
        if (confBA >= minConfidence) {
          rules.push({ product_a: itemB, product_b: itemA, support, confidence: confBA });
        }
      }

      // [PROSES] Step 8 — Rules final
      const processStep8_rules = rules.map((r) => ({
        ...r,
        supportPercent: (r.support * 100).toFixed(2) + '%',
        confidencePercent: (r.confidence * 100).toFixed(2) + '%',
      }));

      // 9. Simpan hasil ke database (skip jika dry run / pengujian)
      if (!dryRun && rules.length > 0) {
        await supabase.from('fp_growth_rules').delete().neq('id', '00000000-0000-0000-0000-000000000000');
        const { error: insertError } = await supabase.from('fp_growth_rules').insert(rules);
        if (insertError) throw new Error(insertError.message);
      }

      const executionTimeMs = Date.now() - startTime;

      return {
        success: true,
        totalRules: rules.length,
        executionTimeMs,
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
      const errMessage = error instanceof Error ? error.message : 'Terjadi kesalahan';
      this.logger.error('FP-Growth Error:', errMessage);
      return { success: false, error: 'Gagal generate rule FP-Growth' };
    }
  }

  // ===== Tracking Rekomendasi =====

  async trackEvent(event: {
    eventType: string;
    source: string;
    productA: string;
    productB: string;
    confidence: number;
    support: number;
  }) {
    try {
      const supabase = this.supabaseService.adminClient;
      const { error } = await supabase.from('recommendation_events').insert({
        event_type: event.eventType,
        source: event.source,
        product_a: event.productA,
        product_b: event.productB,
        confidence: event.confidence,
        support: event.support,
      });
      if (error) {
        this.logger.error('Track event error:', error.message);
        return { success: false };
      }
      return { success: true };
    } catch {
      return { success: false };
    }
  }

  async getRecommendationEffectiveness() {
    try {
      const supabase = this.supabaseService.adminClient;

      // Ambil semua events
      const { data: events, error } = await supabase
        .from('recommendation_events')
        .select('event_type, source, product_a, product_b, confidence, created_at')
        .order('created_at', { ascending: false });

      if (error) throw new Error(error.message);
      if (!events || events.length === 0) {
        return {
          success: true,
          totalImpressions: 0,
          totalConversions: 0,
          conversionRate: 0,
          bySource: {},
          topConverted: [],
          dailyTrend: [],
        };
      }

      const impressions = events.filter((e) => e.event_type === 'impression');
      const conversions = events.filter((e) => e.event_type === 'conversion');

      const totalImpressions = impressions.length;
      const totalConversions = conversions.length;
      const conversionRate = totalImpressions > 0 ? totalConversions / totalImpressions : 0;

      // Per source
      const bySource: Record<string, { impressions: number; conversions: number; rate: number }> = {};
      for (const source of ['product_detail', 'cart']) {
        const srcImp = impressions.filter((e) => e.source === source).length;
        const srcConv = conversions.filter((e) => e.source === source).length;
        bySource[source] = {
          impressions: srcImp,
          conversions: srcConv,
          rate: srcImp > 0 ? srcConv / srcImp : 0,
        };
      }

      // Top converted products
      const conversionCounts: Record<string, { product: string; count: number; avgConfidence: number; confidenceSum: number }> = {};
      conversions.forEach((e) => {
        const key = e.product_b;
        if (!conversionCounts[key]) {
          conversionCounts[key] = { product: key, count: 0, avgConfidence: 0, confidenceSum: 0 };
        }
        conversionCounts[key].count += 1;
        conversionCounts[key].confidenceSum += Number(e.confidence) || 0;
      });
      const topConverted = Object.values(conversionCounts)
        .map((c) => ({ ...c, avgConfidence: c.count > 0 ? c.confidenceSum / c.count : 0 }))
        .sort((a, b) => b.count - a.count)
        .slice(0, 10);

      // Daily trend (last 30 days)
      const now = new Date();
      const monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Ags', 'Sep', 'Okt', 'Nov', 'Des'];
      const dailyTrend: Array<{ date: string; impressions: number; conversions: number }> = [];
      for (let i = 29; i >= 0; i--) {
        const d = new Date(now.getTime() - i * 86400000);
        const dateKey = d.toISOString().split('T')[0];
        const label = `${d.getDate()} ${monthNames[d.getMonth()]}`;
        const dayImp = impressions.filter((e) => e.created_at?.startsWith(dateKey)).length;
        const dayConv = conversions.filter((e) => e.created_at?.startsWith(dateKey)).length;
        dailyTrend.push({ date: label, impressions: dayImp, conversions: dayConv });
      }

      return {
        success: true,
        totalImpressions,
        totalConversions,
        conversionRate,
        bySource,
        topConverted,
        dailyTrend,
      };
    } catch (err: unknown) {
      const errMessage = err instanceof Error ? err.message : 'Error';
      this.logger.error('Effectiveness error:', errMessage);
      return { success: false, error: 'Gagal memuat data efektivitas' };
    }
  }
}
