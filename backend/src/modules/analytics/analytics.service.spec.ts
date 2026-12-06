import { Test, TestingModule } from '@nestjs/testing';
import { HttpException } from '@nestjs/common';

import { AnalyticsService } from './analytics.service';
import { SupabaseService } from '../../config/supabase.config';

// ---------------------------------------------------------------------------
// Chainable Supabase mock — each from() call returns a fresh chain
// ---------------------------------------------------------------------------

interface MockChain {
  [k: string]: jest.Mock | ((val: unknown) => void);
  _resolve: (val: unknown) => void;
}

function makeChain(): MockChain {
  let _resolve: (val: unknown) => void;
  const pending = new Promise((res) => { _resolve = res; });

  const self: Record<string, unknown> = {};
  const methods = [
    'from', 'select', 'insert', 'delete', 'update',
    'eq', 'neq', 'in', 'not', 'ilike', 'gte', 'lte',
    'order', 'limit', 'single', 'maybeSingle',
  ];
  for (const m of methods) {
    self[m] = jest.fn().mockReturnValue(self);
  }
  // Make chain thenable for `await chain`
  self['then'] = (onfulfilled: (v: unknown) => unknown, onrejected?: (e: unknown) => unknown) =>
    pending.then(onfulfilled, onrejected);
  self['_resolve'] = _resolve!;

  return self as unknown as MockChain;
}

function tick() {
  return new Promise((r) => setImmediate(r));
}

// ---------------------------------------------------------------------------
// Suite
// ---------------------------------------------------------------------------

describe('AnalyticsService', () => {
  let service: AnalyticsService;
  let chains: MockChain[];

  beforeEach(async () => {
    chains = [];

    const mockSupabase = {
      adminClient: new Proxy({} as Record<string, unknown>, {
        get: (_t, prop: string) => {
          if (prop === 'from') {
            return (...args: unknown[]) => {
              const c = makeChain();
              c.from(args[0]);
              chains.push(c);
              return c;
            };
          }
          if (prop === 'rpc') return jest.fn();
          return undefined;
        },
      }),
    };

    const module: TestingModule = await Test.createTestingModule({
      providers: [
        AnalyticsService,
        { provide: SupabaseService, useValue: mockSupabase },
      ],
    }).compile();

    service = module.get<AnalyticsService>(AnalyticsService);
  });

  const EMPTY = { success: true, recommendations: [], source: 'none' };

  // =========================================================================
  // getRecommendations
  // =========================================================================
  describe('getRecommendations', () => {
    it('returns EMPTY_RESULT for empty string', async () => {
      expect(await service.getRecommendations('')).toEqual(EMPTY);
      expect(await service.getRecommendations('   ')).toEqual(EMPTY);
    });

    it('returns EMPTY_RESULT when no rules found', async () => {
      // getRecommendations fires 2 parallel from() calls (rules2, rules3)
      const p = service.getRecommendations('Nastar Classic');
      await tick();
      // chain 0 = fp_growth_rules (rules2)
      // chain 1 = fp_growth_rules (rules3)
      chains[0]._resolve({ data: [], error: null });
      chains[1]._resolve({ data: [], error: null });
      const result = await p;
      expect(result).toEqual(EMPTY);
    });

    it('returns recommendations for valid product with rules', async () => {
      const rules2 = [
        { product_b: 'Kastengel Keju', product_c: null, support: 0.3, confidence: 0.8, lift: 1.5 },
        { product_b: 'Lidah Kucing', product_c: null, support: 0.2, confidence: 0.6, lift: 1.2 },
      ];

      const p = service.getRecommendations('Nastar Classic');
      await tick();
      // chain 0 = rules2, chain 1 = rules3
      chains[0]._resolve({ data: rules2, error: null });
      chains[1]._resolve({ data: [], error: null });
      await tick();
      // chain 2 = produk lookup (.in)
      const produkData = [
        { id: 'p1', nama_produk: 'Kastengel Keju' },
        { id: 'p2', nama_produk: 'Lidah Kucing' },
      ];
      chains[2]._resolve({ data: produkData, error: null });
      await tick();
      // chain 3 = produk_varian lookup (.in)
      const varianData = [
        { produk_id: 'p1', price: 5000, img: '/kastengel-keju.jpg', stok: 10 },
        { produk_id: 'p2', price: 3000, img: '/lidah-kucing.jpg', stok: 5 },
      ];
      chains[3]._resolve({ data: varianData, error: null });

      const result = await p;
      expect(result.success).toBe(true);
      expect(result.source).toBe('fp-growth');
      expect(result.recommendations.length).toBe(2);
      expect((result.recommendations as Array<{ slug: string }>)[0].slug).toBe('p1');
    });

    it('returns EMPTY_RESULT on Supabase error', async () => {
      const p = service.getRecommendations('Lidah Kucing');
      await tick();
      chains[0]._resolve({ data: null, error: { message: 'DB down' } });
      chains[1]._resolve({ data: [], error: null });
      const result = await p;
      expect(result).toEqual(EMPTY);
    });

    it('serves cached result on second call', async () => {
      // First call — returns recommendations
      const rules2 = [{ product_b: 'Kastengel Keju', product_c: null, support: 0.3, confidence: 0.8, lift: 1.5 }];
      const p1 = service.getRecommendations('Putri Salju');
      await tick();
      chains[0]._resolve({ data: rules2, error: null });
      chains[1]._resolve({ data: [], error: null });
      await tick();
      chains[2]._resolve({ data: [{ id: 'p1', nama_produk: 'Kastengel Keju' }], error: null });
      await tick();
      chains[3]._resolve({ data: [{ produk_id: 'p1', price: 5000, img: '/k.jpg', stok: 5 }], error: null });
      const result1 = await p1;
      expect(result1.source).toBe('fp-growth');

      // Record chain count before second call
      const chainCountBefore = chains.length;

      // Second call — should hit cache, no new Supabase calls
      const result2 = await service.getRecommendations('Putri Salju');
      expect(result2).toEqual(result1);
      expect(chains.length).toBe(chainCountBefore); // no new chains created
    });

    it('excludes self-recommendation', async () => {
      const rules2 = [
        { product_b: 'Nastar Classic', product_c: null, support: 0.5, confidence: 0.9, lift: 2.0 },
        { product_b: 'Kastengel Keju', product_c: null, support: 0.3, confidence: 0.7, lift: 1.5 },
      ];

      const p = service.getRecommendations('Nastar Classic');
      await tick();
      chains[0]._resolve({ data: rules2, error: null });
      chains[1]._resolve({ data: [], error: null });
      await tick();
      chains[2]._resolve({ data: [{ id: 'p1', nama_produk: 'Kastengel Keju' }], error: null });
      await tick();
      chains[3]._resolve({ data: [{ produk_id: 'p1', price: 5000, img: '/k.jpg', stok: 5 }], error: null });

      const result = await p;
      const names = (result.recommendations as Array<{ name: string }>).map((r) => r.name);
      expect(names).not.toContain('Nastar Classic');
      expect(names).toContain('Kastengel Keju');
    });
  });

  // =========================================================================
  // getBatchRecommendations
  // =========================================================================
  describe('getBatchRecommendations', () => {
    it('returns EMPTY_RESULT for empty array', async () => {
      expect(await service.getBatchRecommendations([])).toEqual(EMPTY);
    });

    it('returns EMPTY_RESULT when Supabase errors', async () => {
      const p = service.getBatchRecommendations(['Nastar Classic']);
      await tick();
      chains[0]._resolve({ data: null, error: { message: 'timeout' } });
      const result = await p;
      expect(result).toEqual(EMPTY);
    });

    it('filters out cart items from recommendations', async () => {
      const rules = [
        { product_a: 'Nastar Classic', product_b: 'Kastengel Keju', product_c: null, support: 0.3, confidence: 0.8, lift: 1.5 },
        { product_a: 'Nastar Classic', product_b: 'Nastar Classic', product_c: null, support: 0.3, confidence: 0.9, lift: 2.0 },
      ];

      const p = service.getBatchRecommendations(['Nastar Classic']);
      await tick();
      chains[0]._resolve({ data: rules, error: null });
      await tick();
      chains[1]._resolve({ data: [{ id: 'p1', nama_produk: 'Kastengel Keju' }], error: null });
      await tick();
      chains[2]._resolve({ data: [{ id: 'v1', produk_id: 'p1', price: 5000, img: '/k.jpg', ukuran: '300gr', stok: 10 }], error: null });

      const result = await p;
      expect(result.success).toBe(true);
      const names = (result.recommendations as Array<{ name: string }>).map((r) => r.name);
      expect(names).not.toContain('Nastar Classic');
      expect(names).toContain('Kastengel Keju');
    });

    it('returns EMPTY_RESULT when no rules exist', async () => {
      const p = service.getBatchRecommendations(['Sagu Keju']);
      await tick();
      chains[0]._resolve({ data: [], error: null });
      const result = await p;
      expect(result).toEqual(EMPTY);
    });

    it('limits to 6 recommendations', async () => {
      // 7 rules with unique product_b — should cap at 6
      const rules = Array.from({ length: 7 }, (_, i) => ({
        product_a: 'Nastar Classic', product_b: `Produk${i}`, product_c: null,
        support: 0.3, confidence: 0.8 - i * 0.05, lift: 1.5,
      }));

      const p = service.getBatchRecommendations(['Nastar Classic']);
      await tick();
      chains[0]._resolve({ data: rules, error: null });
      await tick();
      const produkData = rules.map((r, i) => ({ id: `p${i}`, nama_produk: r.product_b }));
      chains[1]._resolve({ data: produkData, error: null });
      await tick();
      const varianData = rules.map((r, i) => ({
        id: `v${i}`, produk_id: `p${i}`, price: 5000, img: '/img.jpg', ukuran: '300gr', stok: 10,
      }));
      chains[2]._resolve({ data: varianData, error: null });

      const result = await p;
      expect(result.success).toBe(true);
      expect((result.recommendations as unknown[]).length).toBeLessThanOrEqual(6);
    });

    it('matches 3-itemset rules when antecedent is in cart', async () => {
      const rules = [
        {
          product_a: 'Nastar Classic, Putri Salju',
          product_b: 'Nastar Daun',
          product_c: 'Putri Salju',
          support: 0.04,
          confidence: 0.72,
          lift: 1.8,
        },
      ];

      const p = service.getBatchRecommendations(['Nastar Classic']);
      await tick();
      chains[0]._resolve({ data: rules, error: null });
      await tick();
      chains[1]._resolve({ data: [{ id: 'p2', nama_produk: 'Nastar Daun', slug: 'nastar-daun' }], error: null });
      await tick();
      chains[2]._resolve({ data: [{ id: 'v2', produk_id: 'p2', price: 75000, img: '/nd.png', ukuran: '300gr', stok: 12 }], error: null });

      const result = await p;
      expect(result.success).toBe(true);
      expect(result.source).toBe('fp-growth');
      expect((result.recommendations as unknown[])[0]).toMatchObject({
        name: 'Nastar Daun',
        slug: 'nastar-daun',
      });
    });
  });

  // =========================================================================
  // getDashboardStats
  // =========================================================================
  describe('getDashboardStats', () => {
    it('throws HttpException on orders fetch error', async () => {
      // Chain creation order:
      // chain 0 = ordersQuery (from('orders').select().eq() — created BEFORE Promise.all)
      // chain 1 = produk count (from('produk').select())
      // chain 2 = fp_growth_rules (from('fp_growth_rules').select().order())
      // chain 3 = produk_varian (from('produk_varian').select())
      const p = service.getDashboardStats();
      await tick();
      chains[0]._resolve({ data: null, error: { message: 'DB error' } }); // orders — ERROR
      chains[1]._resolve({ count: 5, error: null }); // produk count
      chains[2]._resolve({ data: [], error: null }); // rules
      chains[3]._resolve({ data: [], error: null }); // variants
      await expect(p).rejects.toThrow(HttpException);
    });

    it('returns empty stats when no orders', async () => {
      const p = service.getDashboardStats();
      await tick();
      chains[0]._resolve({ data: [], error: null }); // orders — empty
      chains[1]._resolve({ count: 3, error: null }); // produk count
      chains[2]._resolve({ data: [], error: null }); // rules
      chains[3]._resolve({ data: [], error: null }); // variants

      const result = await p;
      expect(result.success).toBe(true);
      expect(result.totalRevenue).toBe(0);
      expect(result.totalOrders).toBe(0);
      expect(result.totalProducts).toBe(3);
      expect(result.chartData.today).toEqual([]);
    });

    it('computes stats correctly with orders', async () => {
      const now = new Date();
      const orders = [
        {
          id: 'o1', grand_total: 50000, created_at: now.toISOString(),
          order_items: [{ product_name: 'Nastar Classic', price: 25000, qty: 2 }],
        },
        {
          id: 'o2', grand_total: 30000, created_at: now.toISOString(),
          order_items: [{ product_name: 'Sagu Keju', price: 30000, qty: 1 }],
        },
      ];

      const p = service.getDashboardStats();
      await tick();
      chains[0]._resolve({ data: orders, error: null }); // orders
      chains[1]._resolve({ count: 10, error: null }); // produk count
      chains[2]._resolve({ data: [], error: null }); // rules
      chains[3]._resolve({ data: [], error: null }); // variants

      const result = await p;
      expect(result.success).toBe(true);
      expect(result.totalRevenue).toBe(80000);
      expect(result.totalOrders).toBe(2);
      expect(result.totalProducts).toBe(10);
      expect(result.topProducts.length).toBe(2);
    });

    it('applies thisMonth timeframe filter', async () => {
      const p = service.getDashboardStats('thisMonth');
      await tick();
      chains[0]._resolve({ data: [], error: null }); // orders
      chains[1]._resolve({ count: 0, error: null }); // produk count
      chains[2]._resolve({ data: [], error: null }); // rules
      chains[3]._resolve({ data: [], error: null }); // variants

      const result = await p;
      expect(result.success).toBe(true);
      expect(result.totalRevenue).toBe(0);
    });

    it('applies thisYear timeframe filter', async () => {
      const p = service.getDashboardStats('thisYear');
      await tick();
      chains[0]._resolve({ data: [], error: null }); // orders
      chains[1]._resolve({ count: 2, error: null }); // produk count
      chains[2]._resolve({ data: [], error: null }); // rules
      chains[3]._resolve({ data: [], error: null }); // variants

      const result = await p;
      expect(result.success).toBe(true);
      expect(result.totalOrders).toBe(0);
    });
  });

  // =========================================================================
  // generateFpGrowthRules
  // =========================================================================
  describe('generateFpGrowthRules', () => {
    it('returns totalRules 0 when no delivered orders', async () => {
      const p = service.generateFpGrowthRules();
      await tick();
      // chain 0 = orders query
      chains[0]._resolve({ data: [], error: null });
      const result = await p;
      expect(result).toMatchObject({ success: true, totalRules: 0, processData: null });
    });

    it('throws when orders query errors', async () => {
      const p = service.generateFpGrowthRules();
      await tick();
      chains[0]._resolve({ data: null, error: { message: 'fail' } });
      await expect(p).rejects.toThrow(HttpException);
    });

    it('generates rules from transactions and inserts to DB', async () => {
      const orders = [
        ...Array.from({ length: 8 }, (_, i) => ({
          id: `o${i}`,
          order_items: [
            { product_name: 'Nastar Classic' },
            { product_name: 'Kastengel Keju' },
            ...(i < 5 ? [{ product_name: 'Lidah Kucing' }] : []),
          ],
        })),
        ...Array.from({ length: 4 }, (_, i) => ({
          id: `bg${i}`,
          order_items: [{ product_name: 'Kue Kacang' }],
        })),
      ];

      const p = service.generateFpGrowthRules(0.05, 0.4);
      await tick();
      // chain 0 = orders fetch
      chains[0]._resolve({ data: orders, error: null });
      await tick();
      // chain 1 = fp_growth_rules delete old
      chains[1]._resolve({ data: null, error: null });
      await tick();
      // chain 2 = fp_growth_rules insert
      chains[2]._resolve({ data: null, error: null });

      const result = await p;
      expect(result.processData).toBeDefined();
      expect(result.processData!.parameters.totalTransactions).toBe(12);
      expect(result.processData!.step1_allItems.length).toBeGreaterThan(0);
      expect(result.processData!.step2_frequentItems.length).toBeGreaterThan(0);
      expect(result.processData!.step8_rules.length).toBeGreaterThan(0);
    });

    it('returns no rules when no items pass min support', async () => {
      // Each order unique product — no frequent pairs at high threshold
      const orders = Array.from({ length: 3 }, (_, i) => ({
        id: `o${i}`,
        order_items: [{ product_name: `UniqueProduct${i}` }],
      }));

      const p = service.generateFpGrowthRules(0.99, 0.99);
      await tick();
      chains[0]._resolve({ data: orders, error: null });
      const result = await p;
      expect(result).toMatchObject({ success: true, totalRules: 0, processData: null });
    });

    it('handles insert error by throwing HttpException', async () => {
      const orders = [
        ...Array.from({ length: 8 }, (_, i) => ({
          id: `o${i}`,
          order_items: [
            { product_name: 'Nastar Classic' },
            { product_name: 'Kastengel Keju' },
          ],
        })),
        ...Array.from({ length: 4 }, (_, i) => ({
          id: `bg${i}`,
          order_items: [{ product_name: 'Kue Kacang' }],
        })),
      ];

      const p = service.generateFpGrowthRules(0.05, 0.4);
      await tick();
      chains[0]._resolve({ data: orders, error: null });
      await tick();
      // delete ok, or insert fails
      chains[1]._resolve({ data: null, error: { message: 'insert failed' } });

      await expect(p).rejects.toThrow(HttpException);
    });
  });
});
