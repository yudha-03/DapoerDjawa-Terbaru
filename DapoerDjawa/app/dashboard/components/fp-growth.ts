"use server";

import { createClient } from "@/lib/server";
import { createClient as createSupabaseClient } from "@supabase/supabase-js";

// ===== Struktur data FP-Tree =====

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

export async function generateFpGrowthRules(minSupport = 0.05, minConfidence = 0.3) {
  try {
    const supabase = await createClient();
    const { data: { user } } = await supabase.auth.getUser();
    
    if (!user) {
      throw new Error("Unauthorized");
    }
    
    const { data: profile } = await supabase.from("users").select("role").eq("id_user", user.id).single();
    if (profile?.role !== "owner" && profile?.role !== "admin") {
      throw new Error("Forbidden");
    }

    // Gunakan service role untuk kalkulasi FP-Growth yang butuh akses penuh tanpa terhambat RLS
    const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL!;
    const supabaseKey = process.env.SUPABASE_SERVICE_ROLE_KEY || process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!;
    const adminSupabase = createSupabaseClient(supabaseUrl, supabaseKey);

    // 1. Tarik data order dan order_items yang sudah delivered
    const { data: orders, error } = await adminSupabase
      .from("orders")
      .select("id, order_items(product_name)")
      .eq("status", "delivered");

    if (error) throw new Error(`Supabase error: ${error.message}`);
    if (!orders || orders.length === 0) return { success: true, totalRules: 0 };

    const numTransactions = orders.length;
    const minSupportCount = Math.ceil(minSupport * numTransactions);

    // 2. Bentuk keranjang belanja (produk unik per transaksi)
    const allBaskets = orders.map((order) => {
      const items = order.order_items as unknown as Array<{ product_name: string }>;
      return Array.from(new Set(items.map((item) => item.product_name)));
    });

    // 3. Hitung frekuensi setiap item dari SEMUA transaksi
    const itemFrequencies: Record<string, number> = {};
    allBaskets.forEach((basket) => {
      basket.forEach((item) => {
        itemFrequencies[item] = (itemFrequencies[item] || 0) + 1;
      });
    });

    // 4. Filter item yang memenuhi minimum support, urutkan descending
    const frequentItems = Object.entries(itemFrequencies)
      .filter(([, count]) => count >= minSupportCount)
      .sort((a, b) => b[1] - a[1]);

    if (frequentItems.length === 0) return { success: true, totalRules: 0 };

    // Mapping item ke urutan prioritas
    const itemOrder = new Map<string, number>();
    frequentItems.forEach(([item], index) => {
      itemOrder.set(item, index);
    });

    // 5. Bangun FP-Tree
    const root = new FpTreeNode(null, null);
    const headerTable = new Map<string, { count: number; head: FpTreeNode | null }>();

    frequentItems.forEach(([item, count]) => {
      headerTable.set(item, { count, head: null });
    });

    allBaskets.forEach((basket) => {
      const filteredSorted = basket
        .filter((item) => itemOrder.has(item))
        .sort((a, b) => itemOrder.get(a)! - itemOrder.get(b)!);

      if (filteredSorted.length === 0) return;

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

    // 6. Mining frequent itemsets dari FP-Tree
    const frequentItemsets: Array<{ items: string[]; count: number }> = [];
    const reversedItems = [...frequentItems].reverse();

    for (const [item] of reversedItems) {
      // Conditional pattern base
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

      // Hitung frekuensi di conditional tree
      const condItemFreq: Record<string, number> = {};
      conditionalPatternBase.forEach(({ path, count }) => {
        path.forEach((pathItem) => {
          condItemFreq[pathItem] = (condItemFreq[pathItem] || 0) + count;
        });
      });

      // Frequent 2-itemsets dari conditional pattern base
      const freqCondItems = Object.entries(condItemFreq)
        .filter(([, count]) => count >= minSupportCount);

      freqCondItems.forEach(([condItem, count]) => {
        frequentItemsets.push({
          items: [condItem, item].sort(),
          count,
        });
      });
    }

    // 7. Deduplikasi
    const uniqueItemsets = new Map<string, number>();
    frequentItemsets.forEach(({ items, count }) => {
      const key = items.join("|");
      const existing = uniqueItemsets.get(key) || 0;
      if (count > existing) {
        uniqueItemsets.set(key, count);
      }
    });

    // 8. Generate association rules
    const rules: Array<{ product_a: string; product_b: string; support: number; confidence: number }> = [];

    for (const [pairKey, pairCount] of uniqueItemsets.entries()) {
      const support = pairCount / numTransactions;
      const [itemA, itemB] = pairKey.split("|");

      const confAB = pairCount / itemFrequencies[itemA];
      if (confAB >= minConfidence) {
        rules.push({ product_a: itemA, product_b: itemB, support, confidence: confAB });
      }

      const confBA = pairCount / itemFrequencies[itemB];
      if (confBA >= minConfidence) {
        rules.push({ product_a: itemB, product_b: itemA, support, confidence: confBA });
      }
    }

    // 9. Simpan ke database
    if (rules.length > 0) {
      await adminSupabase.from("fp_growth_rules").delete().neq("id", "00000000-0000-0000-0000-000000000000");
      const { error: insertError } = await adminSupabase.from("fp_growth_rules").insert(rules);
      if (insertError) throw new Error(insertError.message);
    }

    return { success: true, totalRules: rules.length };

  } catch (error: unknown) {
    const errMessage = error instanceof Error ? error.message : "Terjadi kesalahan";
    console.error("FP-Growth Error:", errMessage);
    return { success: false, error: errMessage };
  }
}
