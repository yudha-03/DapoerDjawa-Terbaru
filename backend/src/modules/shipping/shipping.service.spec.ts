import { Test, TestingModule } from '@nestjs/testing';
import { ConfigService } from '@nestjs/config';
import { BadGatewayException } from '@nestjs/common';

import { ShippingService } from './shipping.service';

describe('ShippingService', () => {
  let service: ShippingService;

  const originalFetch = global.fetch;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [
        ShippingService,
        {
          provide: ConfigService,
          useValue: {
            get: jest.fn((key: string, fallback?: string) => {
              if (key === 'BITESHIP_ORIGIN_AREA_ID') return 'ORIGIN_AREA_123';
              return fallback;
            }),
            getOrThrow: jest.fn((key: string) => {
              if (key === 'BITESHIP_API_KEY') return 'biteship-test-key';
              throw new Error(`Missing config: ${key}`);
            }),
          },
        },
      ],
    }).compile();

    service = module.get<ShippingService>(ShippingService);
    global.fetch = jest.fn();
  });

  afterEach(() => {
    jest.clearAllMocks();
    global.fetch = originalFetch;
  });

  // ───── getRates ─────

  describe('getRates', () => {
    it('should return mapped rates for valid response', async () => {
      (global.fetch as jest.Mock).mockResolvedValue({
        ok: true,
        json: jest.fn().mockResolvedValue({
          pricing: [
            {
              courier_code: 'jne',
              courier_service_name: 'REG',
              price: 15000,
              shipment_duration_range: '2-3',
              shipment_duration_unit: 'days',
            },
            {
              courier_code: 'sicepat',
              courier_service_name: 'Regular',
              price: 12000,
              shipment_duration_range: '3-4',
              shipment_duration_unit: 'days',
            },
          ],
        }),
      });

      const result = await service.getRates('DEST_AREA_456');

      expect(result.data).toHaveLength(2);
      expect(result.data[0]).toEqual({
        id: 'jne-REG',
        code: 'jne',
        name: 'JNE - REG',
        cost: 15000,
        estimation: '2-3 days',
      });
      expect(result.data[1].code).toBe('sicepat');
    });

    it('should return empty data with error message on non-ok response', async () => {
      (global.fetch as jest.Mock).mockResolvedValue({
        ok: false,
        status: 500,
        json: jest.fn().mockResolvedValue({}),
      });

      const result = await service.getRates('DEST_AREA_456');

      expect(result.data).toEqual([]);
      expect(result.error).toBeDefined();
    });

    it('should throw BadGatewayException on timeout (AbortError)', async () => {
      const abortError = new DOMException('signal timed out', 'AbortError');
      (global.fetch as jest.Mock).mockRejectedValue(abortError);

      await expect(service.getRates('DEST_AREA_456')).rejects.toThrow(BadGatewayException);
    });

    it('should throw BadGatewayException on network error', async () => {
      (global.fetch as jest.Mock).mockRejectedValue(new Error('ECONNREFUSED'));

      await expect(service.getRates('DEST_AREA_456')).rejects.toThrow(BadGatewayException);
    });

    it('should return empty data when pricing is null/empty', async () => {
      (global.fetch as jest.Mock).mockResolvedValue({
        ok: true,
        json: jest.fn().mockResolvedValue({ pricing: [] }),
      });

      const result = await service.getRates('DEST_AREA_456');

      expect(result.data).toEqual([]);
    });

    it('should pass custom weight/dimensions to payload', async () => {
      (global.fetch as jest.Mock).mockResolvedValue({
        ok: true,
        json: jest.fn().mockResolvedValue({ pricing: [] }),
      });

      await service.getRates('DEST', 1000, 20, 20, 15, 100000);

      const body = JSON.parse((global.fetch as jest.Mock).mock.calls[0][1].body);
      expect(body.items[0].weight).toBe(1000);
      expect(body.items[0].length).toBe(20);
      expect(body.items[0].width).toBe(20);
      expect(body.items[0].height).toBe(15);
      expect(body.items[0].value).toBe(100000);
    });
  });

  // ───── searchAreas ─────

  describe('searchAreas', () => {
    it('should return empty data for short search term', async () => {
      const result = await service.searchAreas('ab');

      expect(result.data).toEqual([]);
      expect(global.fetch).not.toHaveBeenCalled();
    });

    it('should return mapped areas for valid search', async () => {
      (global.fetch as jest.Mock).mockResolvedValue({
        ok: true,
        json: jest.fn().mockResolvedValue({
          areas: [
            {
              id: 'area-1',
              name: 'Kebayoran Baru',
              administrative_division_level_1_name: 'DKI Jakarta',
              administrative_division_level_2_name: 'Jakarta Selatan',
            },
          ],
        }),
      });

      const result = await service.searchAreas('kebayoran');

      expect(result.data).toHaveLength(1);
      expect(result.data[0]).toEqual({
        id: 'area-1',
        name: 'Kebayoran Baru',
        label: 'Kebayoran Baru, Jakarta Selatan, DKI Jakarta',
      });
    });

    it('should return cached result on second call', async () => {
      (global.fetch as jest.Mock).mockResolvedValue({
        ok: true,
        json: jest.fn().mockResolvedValue({
          areas: [{ id: 'a1', name: 'Test', administrative_division_level_1_name: 'P1', administrative_division_level_2_name: 'P2' }],
        }),
      });

      // First call — hits API
      await service.searchAreas('testarea');
      expect(global.fetch).toHaveBeenCalledTimes(1);

      // Second call — should use cache, not fetch again
      const result2 = await service.searchAreas('testarea');
      expect(global.fetch).toHaveBeenCalledTimes(1);
      expect(result2.data).toHaveLength(1);
    });

    it('should return empty data with error on non-ok response', async () => {
      (global.fetch as jest.Mock).mockResolvedValue({
        ok: false,
        status: 403,
        json: jest.fn().mockResolvedValue({}),
      });

      const result = await service.searchAreas('somewhere');

      expect(result.data).toEqual([]);
      expect('error' in result ? result.error : undefined).toBeDefined();
    });

    it('should throw BadGatewayException on timeout', async () => {
      const abortError = new DOMException('signal timed out', 'AbortError');
      (global.fetch as jest.Mock).mockRejectedValue(abortError);

      await expect(service.searchAreas('somewhere')).rejects.toThrow(BadGatewayException);
    });

    it('should throw BadGatewayException on generic fetch error', async () => {
      (global.fetch as jest.Mock).mockRejectedValue(new TypeError('Failed to fetch'));

      await expect(service.searchAreas('somewhere')).rejects.toThrow(BadGatewayException);
    });

    it('should handle empty areas array', async () => {
      (global.fetch as jest.Mock).mockResolvedValue({
        ok: true,
        json: jest.fn().mockResolvedValue({ areas: [] }),
      });

      const result = await service.searchAreas('nowhere');
      expect(result.data).toEqual([]);
    });
  });
});
