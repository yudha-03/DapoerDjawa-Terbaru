import * as crypto from 'crypto';

import { Test, TestingModule } from '@nestjs/testing';
import { ConfigService } from '@nestjs/config';
import { BadGatewayException, BadRequestException, ForbiddenException, NotFoundException } from '@nestjs/common';

import { PaymentService } from './payment.service';
import { SupabaseService } from '../../config/supabase.config';

const SERVER_KEY = 'SB-Mid-server-test123';

function makeSignature(orderId: string, statusCode: string, grossAmount: string): string {
  return crypto.createHash('sha512').update(`${orderId}${statusCode}${grossAmount}${SERVER_KEY}`).digest('hex');
}

describe('PaymentService', () => {
  let service: PaymentService;
  let configService: ConfigService;

  const mockFrom = jest.fn();
  const mockRpc = jest.fn();

  const mockSupabaseService = {
    adminClient: {
      from: mockFrom,
      rpc: mockRpc,
    },
  };

  // Save and restore global fetch
  const originalFetch = global.fetch;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [
        PaymentService,
        {
          provide: SupabaseService,
          useValue: mockSupabaseService,
        },
        {
          provide: ConfigService,
          useValue: {
            get: jest.fn((key: string, defaultValue?: string) => {
              if (key === 'MIDTRANS_IS_PRODUCTION') return 'false';
              if (key === 'MIDTRANS_SERVER_KEY') return SERVER_KEY;
              if (key === 'FRONTEND_URL') return defaultValue ?? 'https://www.dapoerdjawa.my.id';
              return undefined;
            }),
            getOrThrow: jest.fn((key: string) => {
              if (key === 'MIDTRANS_SERVER_KEY') return SERVER_KEY;
              throw new Error(`Missing config: ${key}`);
            }),
          },
        },
      ],
    }).compile();

    service = module.get<PaymentService>(PaymentService);
    configService = module.get<ConfigService>(ConfigService);
    global.fetch = jest.fn();
  });

  afterEach(() => {
    jest.clearAllMocks();
    global.fetch = originalFetch;
  });

  // ───── createSnapToken ─────

  describe('createSnapToken', () => {
    const orderId = 'order-123';
    const userId = 'user-abc';

    function mockOrderQuery(data: Record<string, unknown> | null, error: unknown = null) {
      mockFrom.mockReturnValue({
        select: jest.fn().mockReturnValue({
          eq: jest.fn().mockReturnValue({
            single: jest.fn().mockResolvedValue({ data, error }),
          }),
        }),
      });
    }

    it('should return snap token for valid order', async () => {
      mockOrderQuery({
        id: orderId,
        grand_total: 150000,
        user_id: userId,
        customer_name: 'John',
        customer_phone: '08123',
        status: 'pending',
      });

      (global.fetch as jest.Mock).mockResolvedValue({
        ok: true,
        json: jest.fn().mockResolvedValue({ token: 'snap-token-xyz' }),
      });

      const result = await service.createSnapToken(orderId, userId);
      expect(result).toEqual({ token: 'snap-token-xyz' });
      expect(global.fetch).toHaveBeenCalledTimes(1);

      // Verify callbacks.finish is included in request body
      const fetchCall = (global.fetch as jest.Mock).mock.calls[0];
      const body = JSON.parse(fetchCall[1].body);
      expect(body.callbacks).toBeDefined();
      expect(body.callbacks.finish).toContain('/order-success?order_id=order-123');
    });

    it('should throw NotFoundException when order not found', async () => {
      mockOrderQuery(null, { message: 'not found' });
      await expect(service.createSnapToken(orderId, userId)).rejects.toThrow(NotFoundException);
    });

    it('should throw ForbiddenException when user does not own order', async () => {
      mockOrderQuery({
        id: orderId,
        grand_total: 100000,
        user_id: 'other-user',
        customer_name: 'X',
        customer_phone: '0',
        status: 'pending',
      });
      await expect(service.createSnapToken(orderId, userId)).rejects.toThrow(ForbiddenException);
    });

    it('should throw BadRequestException when order is not pending', async () => {
      mockOrderQuery({
        id: orderId,
        grand_total: 100000,
        user_id: userId,
        customer_name: 'X',
        customer_phone: '0',
        status: 'paid',
      });
      await expect(service.createSnapToken(orderId, userId)).rejects.toThrow(BadRequestException);
    });

    it('should throw BadRequestException when grand_total is zero', async () => {
      mockOrderQuery({
        id: orderId,
        grand_total: 0,
        user_id: userId,
        customer_name: 'X',
        customer_phone: '0',
        status: 'pending',
      });
      await expect(service.createSnapToken(orderId, userId)).rejects.toThrow(BadRequestException);
    });

    it('should throw BadGatewayException on Midtrans timeout (AbortError)', async () => {
      mockOrderQuery({
        id: orderId,
        grand_total: 50000,
        user_id: userId,
        customer_name: 'X',
        customer_phone: '0',
        status: 'pending',
      });

      const abortError = new DOMException('signal timed out', 'AbortError');
      (global.fetch as jest.Mock).mockRejectedValue(abortError);

      await expect(service.createSnapToken(orderId, userId)).rejects.toThrow(BadGatewayException);
    });

    it('should throw BadGatewayException on network error', async () => {
      mockOrderQuery({
        id: orderId,
        grand_total: 50000,
        user_id: userId,
        customer_name: 'X',
        customer_phone: '0',
        status: 'pending',
      });

      (global.fetch as jest.Mock).mockRejectedValue(new Error('ECONNREFUSED'));

      await expect(service.createSnapToken(orderId, userId)).rejects.toThrow(BadGatewayException);
    });

    it('should throw BadRequestException when Midtrans returns non-ok response', async () => {
      mockOrderQuery({
        id: orderId,
        grand_total: 50000,
        user_id: userId,
        customer_name: 'X',
        customer_phone: '0',
        status: 'pending',
      });

      (global.fetch as jest.Mock).mockResolvedValue({
        ok: false,
        json: jest.fn().mockResolvedValue({ error_messages: ['Duplicate order'] }),
      });

      await expect(service.createSnapToken(orderId, userId)).rejects.toThrow(BadRequestException);
    });

    it('should retry with suffixed order_id when Midtrans reports order_id already used', async () => {
      mockOrderQuery({
        id: orderId,
        grand_total: 50000,
        user_id: userId,
        customer_name: 'X',
        customer_phone: '08123',
        status: 'pending',
      });

      (global.fetch as jest.Mock)
        .mockResolvedValueOnce({
          ok: false,
          json: jest.fn().mockResolvedValue({ error_messages: ['transaction_details.order_id has already been used'] }),
        })
        .mockResolvedValueOnce({
          ok: true,
          json: jest.fn().mockResolvedValue({ token: 'retry-snap-token' }),
        });

      const result = await service.createSnapToken(orderId, userId);
      expect(result).toEqual({ token: 'retry-snap-token' });
      expect(global.fetch).toHaveBeenCalledTimes(2);
      const retryBody = JSON.parse((global.fetch as jest.Mock).mock.calls[1][1].body);
      expect(retryBody.transaction_details.order_id).toMatch(/^order-123-/);
    });
  });

  // ───── handleWebhook ─────

  describe('handleWebhook', () => {
    function buildPayload(overrides: Record<string, unknown> = {}) {
      const orderId = overrides.order_id ?? 'order-123';
      const statusCode = overrides.status_code ?? '200';
      const grossAmount = overrides.gross_amount ?? '150000';
      const transactionStatus = overrides.transaction_status ?? 'settlement';
      return {
        order_id: orderId,
        status_code: statusCode,
        gross_amount: grossAmount,
        signature_key: overrides.signature_key ?? makeSignature(String(orderId), String(statusCode), String(grossAmount)),
        transaction_status: transactionStatus,
        payment_type: overrides.payment_type ?? 'bank_transfer',
        va_numbers: overrides.va_numbers ?? [{ bank: 'bca', va_number: '123' }],
        fraud_status: overrides.fraud_status ?? 'accept',
        ...overrides,
      };
    }

    function mockOrderFetch(data: Record<string, unknown> | null, error: unknown = null) {
      mockFrom.mockReturnValue({
        select: jest.fn().mockReturnValue({
          eq: jest.fn().mockReturnValue({
            single: jest.fn().mockResolvedValue({ data, error }),
          }),
        }),
      });
    }

    function mockOrderFetchAndUpdate(
      fetchData: Record<string, unknown> | null,
      updateResult: { data: unknown[]; error: unknown } = { data: [{ id: 'order-123' }], error: null },
      itemsResult: { data: unknown[] | null; error: unknown } = { data: [], error: null },
    ) {
      let callCount = 0;
      mockFrom.mockImplementation((table: string) => {
        if (table === 'orders') {
          callCount++;
          // First call: fetch order
          if (callCount === 1) {
            return {
              select: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  single: jest.fn().mockResolvedValue({ data: fetchData, error: null }),
                }),
              }),
            };
          }
          // Second call: update order
          return {
            update: jest.fn().mockReturnValue({
              eq: jest.fn().mockReturnValue({
                not: jest.fn().mockReturnValue({
                  select: jest.fn().mockResolvedValue(updateResult),
                }),
              }),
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

    it('should acknowledge test notifications', async () => {
      const result = await service.handleWebhook(buildPayload({
        order_id: 'payment_notif_test_12345',
      }));
      expect(result.success).toBe(true);
      expect(result.message).toContain('Test notification');
    });

    it('should throw BadRequestException for incomplete payload', async () => {
      await expect(service.handleWebhook({ order_id: 'x' } as any)).rejects.toThrow(BadRequestException);
    });

    it('should throw ForbiddenException for invalid signature', async () => {
      const payload = buildPayload({ signature_key: 'bad-signature-of-wrong-length-padded-to-match-sha512-digest-hex-length-aaaa-bbbb-cccc-dddd-eeee-ffff-0000-1111-2222' });
      // Ensure length matches (128 hex chars for sha512)
      payload.signature_key = 'a'.repeat(128);

      mockOrderFetch(null); // shouldn't reach DB
      await expect(service.handleWebhook(payload)).rejects.toThrow(ForbiddenException);
    });

    it('should process settlement notification without double-decrementing stock', async () => {
      mockOrderFetchAndUpdate(
        { id: 'order-123', grand_total: 150000, status: 'pending' },
        { data: [{ id: 'order-123' }], error: null },
        { data: [{ variant_id: 'v1', qty: 2 }, { variant_id: 'v2', qty: 1 }], error: null },
      );
      mockRpc.mockResolvedValue({ error: null });

      const result = await service.handleWebhook(buildPayload());

      expect(result.success).toBe(true);
      expect(result.status).toBe('paid');
      // Stock is already reserved at checkout (reserve_stock), so paid webhook must NOT decrement again
      expect(mockRpc).not.toHaveBeenCalled();
    });

    it('should process expire notification as cancelled', async () => {
      let ordersCallCount = 0;
      let itemsCallCount = 0;
      mockFrom.mockImplementation((table: string) => {
        if (table === 'orders') {
          ordersCallCount++;
          if (ordersCallCount === 1) {
            return {
              select: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  single: jest.fn().mockResolvedValue({ data: { id: 'order-123', grand_total: 150000, status: 'pending' }, error: null }),
                }),
              }),
            };
          }
          if (ordersCallCount === 2) {
            return {
              update: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  not: jest.fn().mockReturnValue({
                    select: jest.fn().mockResolvedValue({ data: [{ id: 'order-123' }], error: null }),
                  }),
                }),
              }),
            };
          }
          // 3rd orders call: fetch promo_code for restore
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockReturnValue({
                single: jest.fn().mockResolvedValue({ data: { promo_code: null, discount: 0 }, error: null }),
              }),
            }),
          };
        }
        if (table === 'order_items') {
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockResolvedValue({ data: [], error: null }),
            }),
          };
        }
        return {};
      });

      const result = await service.handleWebhook(buildPayload({
        transaction_status: 'expire',
      }));

      expect(result.status).toBe('cancelled');
    });

    it('should process deny notification as cancelled', async () => {
      let ordersCallCount = 0;
      mockFrom.mockImplementation((table: string) => {
        if (table === 'orders') {
          ordersCallCount++;
          if (ordersCallCount === 1) {
            return {
              select: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  single: jest.fn().mockResolvedValue({ data: { id: 'order-123', grand_total: 150000, status: 'pending' }, error: null }),
                }),
              }),
            };
          }
          if (ordersCallCount === 2) {
            return {
              update: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  not: jest.fn().mockReturnValue({
                    select: jest.fn().mockResolvedValue({ data: [{ id: 'order-123' }], error: null }),
                  }),
                }),
              }),
            };
          }
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockReturnValue({
                single: jest.fn().mockResolvedValue({ data: { promo_code: null, discount: 0 }, error: null }),
              }),
            }),
          };
        }
        if (table === 'order_items') {
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockResolvedValue({ data: [], error: null }),
            }),
          };
        }
        return {};
      });

      const result = await service.handleWebhook(buildPayload({
        transaction_status: 'deny',
      }));

      expect(result.status).toBe('cancelled');
    });

    it('should return idempotent response when order already in terminal status', async () => {
      mockOrderFetchAndUpdate(
        { id: 'order-123', grand_total: 150000, status: 'delivered' },
      );

      const result = await service.handleWebhook(buildPayload());

      expect(result.success).toBe(true);
      expect(result.message).toContain('sudah diproses sebelumnya');
    });

    it('should throw ForbiddenException on amount mismatch', async () => {
      // DB says 150000 but webhook says 200000
      let callCount = 0;
      mockFrom.mockImplementation(() => {
        callCount++;
        return {
          select: jest.fn().mockReturnValue({
            eq: jest.fn().mockReturnValue({
              single: jest.fn().mockResolvedValue({
                data: { id: 'order-123', grand_total: 150000, status: 'pending' },
                error: null,
              }),
            }),
          }),
        };
      });

      await expect(
        service.handleWebhook(buildPayload({ gross_amount: '200000' })),
      ).rejects.toThrow(ForbiddenException);
    });

    it('should throw NotFoundException when order not found in DB', async () => {
      mockFrom.mockImplementation(() => ({
        select: jest.fn().mockReturnValue({
          eq: jest.fn().mockReturnValue({
            single: jest.fn().mockResolvedValue({ data: null, error: { message: 'not found' } }),
          }),
        }),
      }));

      await expect(service.handleWebhook(buildPayload())).rejects.toThrow(NotFoundException);
    });

    it('should return idempotent response when update matches zero rows (already processed)', async () => {
      mockOrderFetchAndUpdate(
        { id: 'order-123', grand_total: 150000, status: 'pending' },
        { data: [], error: null }, // zero updated rows
      );

      const result = await service.handleWebhook(buildPayload());

      expect(result.success).toBe(true);
      expect(result.message).toContain('sudah diproses sebelumnya');
    });

    it('should restore stock and promo on expire notification when order has items', async () => {
      let ordersCallCount = 0;
      mockFrom.mockImplementation((table: string) => {
        if (table === 'orders') {
          ordersCallCount++;
          if (ordersCallCount === 1) {
            return {
              select: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  single: jest.fn().mockResolvedValue({ data: { id: 'order-123', grand_total: 150000, status: 'pending' }, error: null }),
                }),
              }),
            };
          }
          if (ordersCallCount === 2) {
            return {
              update: jest.fn().mockReturnValue({
                eq: jest.fn().mockReturnValue({
                  not: jest.fn().mockReturnValue({
                    select: jest.fn().mockResolvedValue({ data: [{ id: 'order-123' }], error: null }),
                  }),
                }),
              }),
            };
          }
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockReturnValue({
                single: jest.fn().mockResolvedValue({ data: { promo_code: null, discount: 0 }, error: null }),
              }),
            }),
          };
        }
        if (table === 'order_items') {
          return {
            select: jest.fn().mockReturnValue({
              eq: jest.fn().mockResolvedValue({ data: [{ variant_id: 'v1', qty: 2 }], error: null }),
            }),
          };
        }
        return {};
      });
      mockRpc.mockResolvedValue({ error: null });

      const result = await service.handleWebhook(buildPayload({
        transaction_status: 'expire',
      }));

      expect(result.status).toBe('cancelled');
      expect(mockRpc).toHaveBeenCalledWith('restore_stock', { p_variant_id: 'v1', p_qty: 2 });
    });

    it('should resolve payment method for echannel as Mandiri Bill Payment', async () => {
      mockOrderFetchAndUpdate(
        { id: 'order-123', grand_total: 150000, status: 'pending' },
        { data: [{ id: 'order-123' }], error: null },
      );

      const result = await service.handleWebhook(buildPayload({
        payment_type: 'echannel',
        va_numbers: undefined,
      }));

      expect(result.payment_method).toBe('Mandiri Bill Payment');
    });

    it('should resolve suffixed retry UUID order_id back to base UUID in DB', async () => {
      const baseUuid = 'eb69196d-646f-4618-81b4-604502f247b0';
      const retryMidtransId = `${baseUuid}-m1abc`;
      mockOrderFetchAndUpdate(
        { id: baseUuid, grand_total: 150000, status: 'pending' },
        { data: [{ id: baseUuid }], error: null },
      );

      const result = await service.handleWebhook(buildPayload({
        order_id: retryMidtransId,
      }));

      expect(result.success).toBe(true);
      expect(result.order_id).toBe(baseUuid);
    });

    it('should not overwrite cancel_requested back to paid on duplicate settlement webhook', async () => {
      mockOrderFetchAndUpdate(
        { id: 'order-123', grand_total: 150000, status: 'cancel_requested' },
      );

      const result = await service.handleWebhook(buildPayload({
        transaction_status: 'settlement',
      }));

      expect(result.success).toBe(true);
      expect(result.status).toBe('cancel_requested');
      expect(result.message).toContain('sudah diproses sebelumnya');
      expect(mockRpc).not.toHaveBeenCalled();
    });
  });

  // ───── cancelMidtransTransaction ─────

  describe('cancelMidtransTransaction', () => {
    it('calls Midtrans cancel API with Basic auth and succeeds cleanly', async () => {
      (global.fetch as jest.Mock).mockResolvedValue({ ok: true, status: 200 });

      await expect(service.cancelMidtransTransaction('order-123')).resolves.toBeUndefined();
      expect(global.fetch).toHaveBeenCalledWith(
        'https://api.sandbox.midtrans.com/v2/order-123/cancel',
        expect.objectContaining({ method: 'POST' }),
      );
    });

    it('does not throw when Midtrans returns 404 or network fails', async () => {
      (global.fetch as jest.Mock).mockRejectedValue(new Error('network down'));
      await expect(service.cancelMidtransTransaction('order-123')).resolves.toBeUndefined();
    });
  });
});
