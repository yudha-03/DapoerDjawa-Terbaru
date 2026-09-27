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
          chartData: { daily: [], weekly: [], monthly: [] },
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

      const dailyMap = new Map<string, { dateLabel: string; revenue: number; rawDate: Date }>();
      const weeklyMap = new Map<string, { label: string; revenue: number; rawDate: Date }>();
      const monthlyMap = new Map<string, { label: string; revenue: number; rawDate: Date }>();
      const productCounts: Record<string, { nama: string; terjual: number; harga: string }> = {};

      orders.forEach((order) => {
        const revenue = Number(order.grand_total) || 0;
        totalRevenue += revenue;
        const date = new Date(order.created_at);

        const dayKey = date.toISOString().split('T')[0];
        const dayLabel = `${date.getDate()} ${monthNames[date.getMonth()]}`;
        if (!dailyMap.has(dayKey)) dailyMap.set(dayKey, { dateLabel: dayLabel, revenue: 0, rawDate: date });
        dailyMap.get(dayKey)!.revenue += revenue;

        const weekNum = Math.ceil(date.getDate() / 7);
        const weekKey = `${date.getFullYear()}-${date.getMonth()}-W${weekNum}`;
        const weekLabel = `M${weekNum} ${monthNames[date.getMonth()]}`;
        if (!weeklyMap.has(weekKey)) weeklyMap.set(weekKey, { label: weekLabel, revenue: 0, rawDate: date });
        weeklyMap.get(weekKey)!.revenue += revenue;

        const monthKey = `${date.getFullYear()}-${date.getMonth()}`;
        const monthLabel = `${monthNames[date.getMonth()]} ${date.getFullYear().toString().slice(-2)}`;
        if (!monthlyMap.has(monthKey)) monthlyMap.set(monthKey, { label: monthLabel, revenue: 0, rawDate: date });
        monthlyMap.get(monthKey)!.revenue += revenue;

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

      const daily = Array.from(dailyMap.values()).sort((a, b) => a.rawDate.getTime() - b.rawDate.getTime()).map((i) => ({ name: i.dateLabel, revenue: i.revenue }));
      const weekly = Array.from(weeklyMap.values()).sort((a, b) => a.rawDate.getTime() - b.rawDate.getTime()).map((i) => ({ name: i.label, revenue: i.revenue }));
      const monthly = Array.from(monthlyMap.values()).sort((a, b) => a.rawDate.getTime() - b.rawDate.getTime()).map((i) => ({ name: i.label, revenue: i.revenue }));

      const topProducts = Object.values(productCounts)
        .sort((a, b) => b.terjual - a.terjual)
        .slice(0, 5)
        .map((p) => ({ ...p, gambar: imageMap.get(p.nama.trim().toLowerCase()) }));

      const fpGrowthRules = (rulesData || []).map((rule) => ({
        ...rule,
        image_a: imageMap.get(rule.product_a.trim().toLowerCase()),
        image_b: imageMap.get(rule.product_b.trim().toLowerCase()),
      }));

      return {
        success: true,
        totalRevenue,
        totalOrders: orders.length,
        totalProducts,
        chartData: { daily, weekly, monthly },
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

  async generateFpGrowthRules(minSupport = 0.05, minConfidence = 0.3) {
    try {
      const supabase = this.supabaseService.adminClient;

      // 1. Tarik data order dan order_items yang sudah delivered
      const { data: orders, error } = await supabase
        .from('orders')
        .select('id, order_items(product_name)')
        .eq('status', 'delivered');

      if (error) throw new Error(`Supabase error: ${error.message}`);
      if (!orders || orders.length === 0) return { success: true, totalRules: 0 };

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

      // 4. Filter item yang memenuhi minimum support
      const frequentItems = Object.entries(itemFrequencies)
        .filter(([, count]) => count >= minSupportCount)
        .sort((a, b) => b[1] - a[1]); // Urutkan descending berdasarkan frekuensi

      if (frequentItems.length === 0) return { success: true, totalRules: 0 };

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

      // Masukkan setiap transaksi ke FP-Tree
      allBaskets.forEach((basket) => {
        // Filter hanya item frequent, lalu urutkan sesuai frekuensi descending
        const filteredSorted = basket
          .filter((item) => itemOrder.has(item))
          .sort((a, b) => itemOrder.get(a)! - itemOrder.get(b)!);

        if (filteredSorted.length === 0) return;

        // Insert ke tree
        let currentNode = root;
        filteredSorted.forEach((item) => {
          if (currentNode.children.has(item)) {
            currentNode = currentNode.children.get(item)!;
            currentNode.count += 1;
          } else {
            const newNode = new FpTreeNode(item, currentNode);
            newNode.count = 1;
            currentNode.children.set(item, newNode);

            // Update header table linked list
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

      // 6. Mining frequent itemsets dari FP-Tree
      const frequentItemsets: Array<{ items: string[]; count: number }> = [];

      // Proses setiap item di header table (dari frekuensi terendah ke tertinggi)
      const reversedItems = [...frequentItems].reverse();

      for (const [item] of reversedItems) {
        // Bangun conditional pattern base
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

        // Bangun conditional FP-Tree
        const condItemFreq: Record<string, number> = {};
        conditionalPatternBase.forEach(({ path, count }) => {
          path.forEach((pathItem) => {
            condItemFreq[pathItem] = (condItemFreq[pathItem] || 0) + count;
          });
        });

        // Filter item yang memenuhi min support di conditional tree
        const freqCondItems = Object.entries(condItemFreq)
          .filter(([, count]) => count >= minSupportCount);

        // Generate frequent 2-itemsets dari conditional pattern base
        freqCondItems.forEach(([condItem, count]) => {
          frequentItemsets.push({
            items: [condItem, item].sort(),
            count,
          });
        });
      }

      // 7. Deduplikasi frequent itemsets (karena bisa muncul duplikat)
      const uniqueItemsets = new Map<string, number>();
      frequentItemsets.forEach(({ items, count }) => {
        const key = items.join('|');
        const existing = uniqueItemsets.get(key) || 0;
        if (count > existing) {
          uniqueItemsets.set(key, count);
        }
      });

      // 8. Generate association rules dari frequent 2-itemsets
      const rules: Array<{ product_a: string; product_b: string; support: number; confidence: number }> = [];

      for (const [pairKey, pairCount] of uniqueItemsets.entries()) {
        const support = pairCount / numTransactions;
        const [itemA, itemB] = pairKey.split('|');

        // Rule A → B
        const confAB = pairCount / itemFrequencies[itemA];
        if (confAB >= minConfidence) {
          rules.push({ product_a: itemA, product_b: itemB, support, confidence: confAB });
        }

        // Rule B → A
        const confBA = pairCount / itemFrequencies[itemB];
        if (confBA >= minConfidence) {
          rules.push({ product_a: itemB, product_b: itemA, support, confidence: confBA });
        }
      }

      // 9. Simpan hasil ke database
      if (rules.length > 0) {
        await supabase.from('fp_growth_rules').delete().neq('id', '00000000-0000-0000-0000-000000000000');
        const { error: insertError } = await supabase.from('fp_growth_rules').insert(rules);
        if (insertError) throw new Error(insertError.message);
      }

      return { success: true, totalRules: rules.length };
    } catch (error: unknown) {
      const errMessage = error instanceof Error ? error.message : 'Terjadi kesalahan';
      this.logger.error('FP-Growth Error:', errMessage);
      return { success: false, error: 'Gagal generate rule FP-Growth' };
    }
  }
}
