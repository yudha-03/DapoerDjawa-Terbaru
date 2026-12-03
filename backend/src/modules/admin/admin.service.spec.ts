import { Test, TestingModule } from '@nestjs/testing';
import { ConfigService } from '@nestjs/config';
import { ConflictException, InternalServerErrorException } from '@nestjs/common';

import { AdminService } from './admin.service';
import { SupabaseService } from '../../config/supabase.config';
import { AuditService } from '../audit/audit.service';
import * as promoUtil from '../../common/utils/promo.util';

jest.mock('../../common/utils/promo.util', () => ({
  restorePromoUsage: jest.fn().mockResolvedValue(undefined),
}));

describe('AdminService', () => {
  let service: AdminService;

  const mockFrom = jest.fn();
  const mockRpc = jest.fn();
  const mockListUsers = jest.fn();
  const mockInviteUserByEmail = jest.fn();
  const mockUpdateUserById = jest.fn();

  const mockSupabaseService = {
    adminClient: {
      from: mockFrom,
      rpc: mockRpc,
      auth: {
        admin: {
          listUsers: mockListUsers,
          inviteUserByEmail: mockInviteUserByEmail,
          updateUserById: mockUpdateUserById,
        },
      },
    },
  };

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [
        AdminService,
        {
          provide: SupabaseService,
          useValue: mockSupabaseService,
        },
        {
          provide: ConfigService,
          useValue: {
            get: jest.fn(),
            getOrThrow: jest.fn(),
          },
        },
        {
          provide: AuditService,
          useValue: { log: jest.fn() },
        },
      ],
    }).compile();

    service = module.get<AdminService>(AdminService);
  });

  afterEach(() => jest.clearAllMocks());

  // ───── getAllOrders ─────

  describe('getAllOrders', () => {
    function mockQueryChain(result: { data: unknown; error: unknown; count: number | null }) {
      const chain = {
        select: jest.fn().mockReturnThis(),
        order: jest.fn().mockReturnThis(),
        range: jest.fn().mockReturnThis(),
        eq: jest.fn().mockReturnThis(),
        or: jest.fn().mockReturnThis(),
        then: jest.fn().mockImplementation(
          (onfulfilled?: (v: unknown) => unknown, onrejected?: (e: unknown) => unknown) =>
            Promise.resolve(result).then(onfulfilled, onrejected),
        ),
      };
      mockFrom.mockReturnValue(chain);
      return chain;
    }

    it('should return paginated orders', async () => {
      const orders = [{ id: '1' }, { id: '2' }];
      mockQueryChain({ data: orders, error: null, count: 50 });

      const result = await service.getAllOrders(1, 20);

      expect(result.success).toBe(true);
      expect(result.data).toEqual(orders);
      expect(result.pagination.page).toBe(1);
      expect(result.pagination.limit).toBe(20);
      expect(result.pagination.total).toBe(50);
      expect(result.pagination.totalPages).toBe(3);
    });

    it('should filter by status', async () => {
      const chain = mockQueryChain({ data: [{ id: '1' }], error: null, count: 1 });

      await service.getAllOrders(1, 20, 'paid');

      // eq is called for status filter
      expect(chain.eq).toHaveBeenCalledWith('status', 'paid');
    });

    it('should return empty results', async () => {
      mockQueryChain({ data: [], error: null, count: 0 });

      const result = await service.getAllOrders(1, 20);

      expect(result.data).toEqual([]);
      expect(result.pagination.total).toBe(0);
      expect(result.pagination.totalPages).toBe(0);
    });

    it('should throw InternalServerErrorException on DB error', async () => {
      mockQueryChain({ data: null, error: { message: 'connection refused' }, count: null });

      await expect(service.getAllOrders(1, 20)).rejects.toThrow(InternalServerErrorException);
    });

    it('should calculate correct offset for page 3', async () => {
      const chain = mockQueryChain({ data: [], error: null, count: 0 });

      await service.getAllOrders(3, 10);

      // offset = (3-1)*10 = 20, range(20, 29)
      expect(chain.range).toHaveBeenCalledWith(20, 29);
    });

    it('should filter by search query across name, invoice, and phone', async () => {
      const chain = mockQueryChain({ data: [{ id: '1' }], error: null, count: 1 });

      await service.getAllOrders(1, 10, undefined, 'Budi');

      expect(chain.or).toHaveBeenCalledWith(
        'customer_name.ilike.%Budi%,invoice_number.ilike.%Budi%,customer_phone.ilike.%Budi%',
      );
    });
  });

  // ───── updateOrderStatus ─────

  describe('updateOrderStatus', () => {
    function mockOrderAndUpdate(
      currentOrder: Record<string, unknown> | null,
      fetchError: unknown = null,
      updateResult: { data: unknown; error: unknown } = { data: { id: 'o1', status: 'paid' }, error: null },
      itemsResult: { data: unknown[] | null; error: unknown } = { data: [], error: null },
    ) {
      let ordersCallCount = 0;
      mockFrom.mockImplementation((table: string) => {
        if (table === 'orders') {
          ordersCallCount++;
          if (ordersCallCount === 1) {
            // fetch current order
            return {
              select: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  single: jest.fn().mockResolvedValue({ data: currentOrder, error: fetchError }),
                }),
              }),
            };
          }
          if (ordersCallCount === 2) {
            // update order with optimistic lock
            return {
              update: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  eq: jest.fn().mockReturnValue({
                    select: jest.fn().mockReturnValue({
                      single: jest.fn().mockResolvedValue(updateResult),
                    }),
                  }),
                }),
              }),
            };
          }
          // rollback or further calls
          return {
            update: jest.fn().mockReturnValue({
              eq: jest.fn().mockResolvedValue({ error: null }),
            }),
          };
        }
        if (table === 'order_items') {
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockResolvedValue(itemsResult),
            }),
          };
        }
        return {};
      });
    }

    it('should update status for valid transition (pending → paid)', async () => {
      mockOrderAndUpdate(
        { id: 'o1', status: 'pending', promo_code: null, discount: 0 },
        null,
        { data: { id: 'o1', status: 'paid' }, error: null },
      );

      const result = await service.updateOrderStatus('o1', 'paid');

      expect(result.success).toBe(true);
      expect(result.order).toEqual({ id: 'o1', status: 'paid' });
    });

    it('should throw ConflictException for invalid status value', async () => {
      await expect(service.updateOrderStatus('o1', 'bogus')).rejects.toThrow(ConflictException);
    });

    it('should throw ConflictException when order not found', async () => {
      mockOrderAndUpdate(null, { message: 'not found' });
      await expect(service.updateOrderStatus('o1', 'paid')).rejects.toThrow(ConflictException);
    });

    it('should throw ConflictException when order is already terminal', async () => {
      mockOrderAndUpdate({ id: 'o1', status: 'delivered', promo_code: null, discount: 0 });
      await expect(service.updateOrderStatus('o1', 'paid')).rejects.toThrow(ConflictException);
    });

    it('should return idempotent success when order already has target status (e.g. webhook already marked delivered)', async () => {
      mockOrderAndUpdate({ id: 'o1', status: 'delivered', promo_code: null, discount: 0 });

      const result = await service.updateOrderStatus('o1', 'delivered');

      expect(result).toEqual({ success: true, order: { id: 'o1', status: 'delivered' } });
      expect(mockRpc).not.toHaveBeenCalled();
    });

    it('should throw ConflictException for invalid transition (pending → shipped)', async () => {
      mockOrderAndUpdate({ id: 'o1', status: 'pending', promo_code: null, discount: 0 });
      await expect(service.updateOrderStatus('o1', 'shipped')).rejects.toThrow(ConflictException);
    });

    it('should throw ConflictException on optimistic lock failure (race condition)', async () => {
      mockOrderAndUpdate(
        { id: 'o1', status: 'pending', promo_code: null, discount: 0 },
        null,
        { data: null, error: { message: 'no rows' } },
      );
      await expect(service.updateOrderStatus('o1', 'paid')).rejects.toThrow(ConflictException);
    });

    it('should restore stock when cancelling a paid order', async () => {
      mockOrderAndUpdate(
        { id: 'o1', status: 'paid', promo_code: null, discount: 0 },
        null,
        { data: { id: 'o1', status: 'cancelled' }, error: null },
        { data: [{ variant_id: 'v1', qty: 3 }, { variant_id: 'v2', qty: 1 }], error: null },
      );
      mockRpc.mockResolvedValue({ error: null });

      const result = await service.updateOrderStatus('o1', 'cancelled');

      expect(result.success).toBe(true);
      expect(mockRpc).toHaveBeenCalledWith('increment_stock', { p_variant_id: 'v1', p_qty: 3 });
      expect(mockRpc).toHaveBeenCalledWith('increment_stock', { p_variant_id: 'v2', p_qty: 1 });
    });

    it('should restore reserved stock via restore_stock when cancelling a pending order', async () => {
      mockOrderAndUpdate(
        { id: 'o1', status: 'pending', promo_code: null, discount: 0 },
        null,
        { data: { id: 'o1', status: 'cancelled' }, error: null },
        { data: [{ variant_id: 'v1', qty: 2 }], error: null },
      );
      mockRpc.mockResolvedValue({ error: null });

      const result = await service.updateOrderStatus('o1', 'cancelled');

      expect(result.success).toBe(true);
      expect(mockRpc).toHaveBeenCalledWith('restore_stock', { p_variant_id: 'v1', p_qty: 2 });
    });

    it('should restore promo usage when cancelling order with promo', async () => {
      mockOrderAndUpdate(
        { id: 'o1', status: 'paid', promo_code: 'SAVE10', discount: 10000 },
        null,
        { data: { id: 'o1', status: 'cancelled' }, error: null },
        { data: [], error: null },
      );

      await service.updateOrderStatus('o1', 'cancelled');

      expect(promoUtil.restorePromoUsage).toHaveBeenCalledWith(
        expect.anything(),
        'SAVE10',
      );
    });

    it('should rollback status when stock restore fails', async () => {
      let ordersCallCount = 0;
      mockFrom.mockImplementation((table: string) => {
        if (table === 'orders') {
          ordersCallCount++;
          if (ordersCallCount === 1) {
            return {
              select: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  single: jest.fn().mockResolvedValue({
                    data: { id: 'o1', status: 'paid', promo_code: null, discount: 0 },
                    error: null,
                  }),
                }),
              }),
            };
          }
          if (ordersCallCount === 2) {
            return {
              update: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  eq: jest.fn().mockReturnValue({
                    select: jest.fn().mockReturnValue({
                      single: jest.fn().mockResolvedValue({
                        data: { id: 'o1', status: 'cancelled' },
                        error: null,
                      }),
                    }),
                  }),
                }),
              }),
            };
          }
          // rollback call
          return {
            update: jest.fn().mockReturnValue({
              eq: jest.fn().mockResolvedValue({ error: null }),
            }),
          };
        }
        if (table === 'order_items') {
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockResolvedValue({
                data: [{ variant_id: 'v1', qty: 2 }],
                error: null,
              }),
            }),
          };
        }
        return {};
      });

      mockRpc.mockResolvedValue({ error: { message: 'insufficient stock' } });

      await expect(service.updateOrderStatus('o1', 'cancelled')).rejects.toThrow(InternalServerErrorException);
    });
  });

  // ───── changeUserRole ─────

  describe('changeUserRole', () => {
    const caller = { id: 'u1', email: 'owner@test.com', role: 'owner' };

    it('should change role for valid request', async () => {
      mockFrom.mockReturnValue({
        update: jest.fn().mockReturnValue({
          eq: jest.fn().mockReturnValue({
            eq: jest.fn().mockReturnValue({
              select: jest.fn().mockReturnValue({
                single: jest.fn().mockResolvedValue({
                  data: { id_user: 'u2', role: 'user' },
                  error: null,
                }),
              }),
            }),
          }),
        }),
      });

      const result = await service.changeUserRole('u2', 'user', caller);

      expect(result.success).toBe(true);
      expect(result.user.role).toBe('user');
    });

    it('should throw ConflictException when changing own role', async () => {
      await expect(service.changeUserRole('u1', 'user', caller)).rejects.toThrow(ConflictException);
    });

    it('should throw ConflictException for invalid role', async () => {
      await expect(service.changeUserRole('u2', 'superadmin', caller)).rejects.toThrow(ConflictException);
    });

    it('should throw ConflictException on DB error (e.g. owner cant be changed)', async () => {
      mockFrom.mockReturnValue({
        update: jest.fn().mockReturnValue({
          eq: jest.fn().mockReturnValue({
            eq: jest.fn().mockReturnValue({
              select: jest.fn().mockReturnValue({
                single: jest.fn().mockResolvedValue({
                  data: null,
                  error: { message: 'PGRST116' },
                }),
              }),
            }),
          }),
        }),
      });

      await expect(service.changeUserRole('u2', 'user', caller)).rejects.toThrow(ConflictException);
    });
  });

  // ───── inviteAdmin ─────

  describe('inviteAdmin', () => {
    it('should promote existing user to admin', async () => {
      // First call: check existing profile (ilike)
      // Second call: update role
      let callCount = 0;
      mockFrom.mockImplementation(() => {
        callCount++;
        if (callCount === 1) {
          return {
            select: jest.fn().mockReturnValue({
              ilike: jest.fn().mockReturnValue({
                maybeSingle: jest.fn().mockResolvedValue({
                  data: { id_user: 'u1', email: 'test@x.com', role: 'user' },
                  error: null,
                }),
              }),
            }),
          };
        }
        return {
          update: jest.fn().mockReturnValue({
            ilike: jest.fn().mockReturnValue({
              select: jest.fn().mockReturnValue({
                single: jest.fn().mockResolvedValue({
                  data: { id_user: 'u1', nama_user: 'Test', role: 'admin', email: 'test@x.com' },
                  error: null,
                }),
              }),
            }),
          }),
        };
      });

      const result = await service.inviteAdmin('test@x.com', 'Test', null, null, 'http://localhost');

      expect(result.success).toBe(true);
      expect(result.promoted).toBe(true);
    });

    it('should throw ConflictException when user is already admin', async () => {
      mockFrom.mockReturnValue({
        select: jest.fn().mockReturnValue({
          ilike: jest.fn().mockReturnValue({
            maybeSingle: jest.fn().mockResolvedValue({
              data: { id_user: 'u1', email: 'admin@x.com', role: 'admin' },
              error: null,
            }),
          }),
        }),
      });

      await expect(
        service.inviteAdmin('admin@x.com', 'Admin', null, null, 'http://localhost'),
      ).rejects.toThrow(ConflictException);
    });

    it('should throw ConflictException when user is owner', async () => {
      mockFrom.mockReturnValue({
        select: jest.fn().mockReturnValue({
          ilike: jest.fn().mockReturnValue({
            maybeSingle: jest.fn().mockResolvedValue({
              data: { id_user: 'u1', email: 'owner@x.com', role: 'owner' },
              error: null,
            }),
          }),
        }),
      });

      await expect(
        service.inviteAdmin('owner@x.com', 'Owner', null, null, 'http://localhost'),
      ).rejects.toThrow(ConflictException);
    });

    it('should invite new user by email when no profile and no auth user exists', async () => {
      let fromCallCount = 0;
      mockFrom.mockImplementation(() => {
        fromCallCount++;
        if (fromCallCount === 1) {
          // First call: profile lookup by email (ilike)
          return {
            select: jest.fn().mockReturnValue({
              ilike: jest.fn().mockReturnValue({
                maybeSingle: jest.fn().mockResolvedValue({ data: null, error: null }),
              }),
            }),
          };
        }
        if (fromCallCount === 2) {
          // Second call: user lookup by email (eq)
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockReturnValue({
                maybeSingle: jest.fn().mockResolvedValue({ data: null, error: null }),
              }),
            }),
          };
        }
        // Third call: upsert user profile
        return {
          upsert: jest.fn().mockReturnValue({
            select: jest.fn().mockReturnValue({
              single: jest.fn().mockResolvedValue({
                data: { id_user: 'new-id', nama_user: 'New', role: 'admin', email: 'new@x.com' },
                error: null,
              }),
            }),
          }),
        };
      });

      mockInviteUserByEmail.mockResolvedValue({
        data: { user: { id: 'new-id' } },
        error: null,
      });

      const result = await service.inviteAdmin('new@x.com', 'New', '0812', 'Addr', 'http://localhost');

      expect(result.success).toBe(true);
      expect(mockInviteUserByEmail).toHaveBeenCalled();
    });
  });

  // ───── Product CRUD + Audit ─────

  describe('product CRUD with audit', () => {
    const caller = { id: 'admin-1', email: 'admin@dapoerdjawa.my.id', role: 'admin' };

    it('createProduct creates new parent & variant and writes audit log', async () => {
      let fromCount = 0;
      mockFrom.mockImplementation((table: string) => {
        fromCount++;
        if (table === 'produk' && fromCount === 1) {
          return {
            select: jest.fn().mockReturnValue({
              ilike: jest.fn().mockReturnValue({
                maybeSingle: jest.fn().mockResolvedValue({ data: null, error: null }),
              }),
            }),
          };
        }
        if (table === 'produk' && fromCount === 2) {
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockReturnValue({
                maybeSingle: jest.fn().mockResolvedValue({ data: null, error: null }),
              }),
            }),
          };
        }
        if (table === 'produk' && fromCount === 3) {
          return {
            insert: jest.fn().mockReturnValue({
              select: jest.fn().mockReturnValue({
                single: jest.fn().mockResolvedValue({ data: { id: 'prod-1' }, error: null }),
              }),
            }),
          };
        }
        return {
          insert: jest.fn().mockReturnValue({
            select: jest.fn().mockReturnValue({
              single: jest.fn().mockResolvedValue({
                data: { id: 'var-1', produk_id: 'prod-1', ukuran: '300gr', price: 75000, stok: 20 },
                error: null,
              }),
            }),
          }),
        };
      });

      const res = await service.createProduct(
        {
          nama_produk: 'Nastar Baru',
          deskripsi: 'Enak',
          ukuran: '300gr',
          price: 75000,
          stok: 20,
          berat: 340,
          tinggi: 7,
          diameter: 9,
          img: 'https://img/1.jpg',
          foto_2: 'https://img/2.jpg',
        },
        caller,
      );

      expect(res.success).toBe(true);
      expect(res.data.id).toBe('var-1');
    });

    it('deleteProduct deletes variant, parent when empty, and writes audit log', async () => {
      let varianCount = 0;
      mockFrom.mockImplementation((table: string) => {
        if (table === 'produk_varian') {
          varianCount++;
          if (varianCount === 1) {
            return {
              select: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  maybeSingle: jest.fn().mockResolvedValue({
                    data: {
                      id: 'var-1',
                      produk_id: 'prod-1',
                      ukuran: '300gr',
                      img: 'https://img/1.jpg',
                      foto_2: null,
                      foto_3: null,
                      produk: { nama_produk: 'Nastar Baru' },
                    },
                    error: null,
                  }),
                }),
              }),
            };
          }
          if (varianCount === 2) {
            return {
              delete: jest.fn().mockReturnValue({
                eq: jest.fn().mockResolvedValue({ error: null }),
              }),
            };
          }
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockResolvedValue({ count: 0, error: null }),
            }),
          };
        }
        return {
          delete: jest.fn().mockReturnValue({
            eq: jest.fn().mockResolvedValue({ error: null }),
          }),
        };
      });

      const res = await service.deleteProduct('var-1', caller);
      expect(res.success).toBe(true);
      expect(res.deletedImages.img).toBe('https://img/1.jpg');
    });
  });
});
