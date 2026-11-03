import { InternalServerErrorException, BadRequestException } from '@nestjs/common';

import { SettingsService } from './settings.service';

/* ------------------------------------------------------------------ */
/*  Supabase mock helpers                                              */
/* ------------------------------------------------------------------ */
const mockChain = (terminal: Record<string, unknown>) => {
  const chain: Record<string, jest.Mock> = {};
  const wrap = (obj: Record<string, jest.Mock>) => {
    for (const key of ['select', 'insert', 'update', 'delete', 'eq', 'order', 'from']) {
      if (!obj[key]) obj[key] = jest.fn().mockReturnValue(obj);
    }
    return obj;
  };
  chain.single = jest.fn().mockResolvedValue(terminal);
  wrap(chain);
  // order / select at tail should still resolve for list queries
  chain.order.mockResolvedValue(terminal);
  chain.select.mockReturnValue(chain); // keep chain by default
  return chain;
};

const buildSupabase = (chain: Record<string, jest.Mock>) => ({
  adminClient: { from: jest.fn().mockReturnValue(chain) },
});

describe('SettingsService', () => {
  let service: SettingsService;
  let chain: ReturnType<typeof mockChain>;
  let supabase: ReturnType<typeof buildSupabase>;

  beforeEach(() => {
    chain = mockChain({ data: null, error: null });
    supabase = buildSupabase(chain);
    service = new SettingsService(supabase as any, { log: jest.fn() } as any);
  });

  /* ======================== BANNERS ======================== */

  describe('getBanners', () => {
    it('returns banners on success', async () => {
      const banners = [{ id: '1', title: 'Banner 1' }];
      chain.order.mockResolvedValueOnce({ data: banners, error: null });

      const result = await service.getBanners();

      expect(result).toEqual({ success: true, data: banners });
      expect(supabase.adminClient.from).toHaveBeenCalledWith('hero_banners');
    });

    it('returns empty array when data is null', async () => {
      chain.order.mockResolvedValueOnce({ data: null, error: null });

      const result = await service.getBanners();

      expect(result).toEqual({ success: true, data: [] });
    });

    it('throws InternalServerErrorException on DB error', async () => {
      chain.order.mockResolvedValueOnce({ data: null, error: { message: 'db down' } });

      await expect(service.getBanners()).rejects.toThrow(InternalServerErrorException);
    });
  });

  describe('createBanner', () => {
    it('creates and returns banner', async () => {
      const created = { id: '1', title: 'New' };
      chain.single.mockResolvedValueOnce({ data: created, error: null });

      const result = await service.createBanner({ title: 'New' } as any);

      expect(result).toEqual({ success: true, data: created });
    });

    it('throws InternalServerErrorException on DB error', async () => {
      chain.single.mockResolvedValueOnce({ data: null, error: { message: 'dup' } });

      await expect(service.createBanner({} as any)).rejects.toThrow(InternalServerErrorException);
    });
  });

  describe('updateBanner', () => {
    it('updates and returns banner', async () => {
      const updated = { id: '1', title: 'Updated' };
      chain.single.mockResolvedValueOnce({ data: updated, error: null });

      const result = await service.updateBanner('1', { title: 'Updated' } as any);

      expect(result).toEqual({ success: true, data: updated });
    });

    it('throws on DB error (e.g. not found)', async () => {
      chain.single.mockResolvedValueOnce({ data: null, error: { message: 'not found' } });

      await expect(service.updateBanner('999', {} as any)).rejects.toThrow(InternalServerErrorException);
    });
  });

  describe('deleteBanner', () => {
    it('deletes banner successfully', async () => {
      chain.eq.mockResolvedValueOnce({ error: null });

      const result = await service.deleteBanner('1');

      expect(result).toEqual({ success: true });
    });

    it('throws on DB error', async () => {
      chain.eq.mockResolvedValueOnce({ error: { message: 'fk constraint' } });

      await expect(service.deleteBanner('1')).rejects.toThrow(InternalServerErrorException);
    });
  });

  /* ======================== PROMOS ======================== */

  describe('getPromos', () => {
    it('returns promos on success', async () => {
      const promos = [{ id: '1', code: 'SAVE10' }];
      chain.order.mockResolvedValueOnce({ data: promos, error: null });

      const result = await service.getPromos();

      expect(result).toEqual({ success: true, data: promos });
      expect(supabase.adminClient.from).toHaveBeenCalledWith('promo_codes');
    });

    it('throws InternalServerErrorException on DB error', async () => {
      chain.order.mockResolvedValueOnce({ data: null, error: { message: 'timeout' } });

      await expect(service.getPromos()).rejects.toThrow(InternalServerErrorException);
    });
  });

  describe('createPromo', () => {
    it('creates promo successfully', async () => {
      const promo = { id: '1', code: 'SAVE10' };
      chain.single.mockResolvedValueOnce({ data: promo, error: null });

      const result = await service.createPromo({
        code: 'SAVE10',
        discount_type: 'fixed',
        discount_value: 5000,
      } as any);

      expect(result).toEqual({ success: true, data: promo });
    });

    it('rejects percentage discount > 100', async () => {
      await expect(
        service.createPromo({ discount_type: 'percentage', discount_value: 150 } as any),
      ).rejects.toThrow(BadRequestException);
    });

    it('rejects end_date before start_date', async () => {
      await expect(
        service.createPromo({
          discount_type: 'fixed',
          discount_value: 10,
          start_date: '2026-12-01',
          end_date: '2026-01-01',
        } as any),
      ).rejects.toThrow(BadRequestException);
    });

    it('throws InternalServerErrorException on DB error', async () => {
      chain.single.mockResolvedValueOnce({ data: null, error: { message: 'dup' } });

      await expect(
        service.createPromo({ discount_type: 'fixed', discount_value: 10 } as any),
      ).rejects.toThrow(InternalServerErrorException);
    });
  });

  describe('updatePromo', () => {
    it('updates promo successfully', async () => {
      const existing = { discount_type: 'nominal', start_date: null };
      const updated = { id: '1', code: 'SAVE20' };
      // First call: fetch existing promo
      chain.single.mockResolvedValueOnce({ data: existing, error: null });
      // Second call: update promo
      chain.single.mockResolvedValueOnce({ data: updated, error: null });

      const result = await service.updatePromo('1', { discount_value: 20 } as any);

      expect(result).toEqual({ success: true, data: updated });
    });

    it('rejects percentage discount > 100 on update', async () => {
      const existing = { discount_type: 'percentage', start_date: null };
      chain.single.mockResolvedValueOnce({ data: existing, error: null });

      await expect(
        service.updatePromo('1', { discount_type: 'percentage', discount_value: 200 } as any),
      ).rejects.toThrow(BadRequestException);
    });

    it('rejects end_date before start_date on update', async () => {
      const existing = { discount_type: 'nominal', start_date: '2026-12-01' };
      chain.single.mockResolvedValueOnce({ data: existing, error: null });

      await expect(
        service.updatePromo('1', {
          end_date: '2026-01-01',
        } as any),
      ).rejects.toThrow(BadRequestException);
    });

    it('throws BadRequestException when promo not found', async () => {
      chain.single.mockResolvedValueOnce({ data: null, error: null });

      await expect(
        service.updatePromo('nonexistent', { discount_value: 10 } as any),
      ).rejects.toThrow(BadRequestException);
    });

    it('throws InternalServerErrorException on DB update error', async () => {
      const existing = { discount_type: 'nominal', start_date: null };
      // Fetch succeeds
      chain.single.mockResolvedValueOnce({ data: existing, error: null });
      // Update fails
      chain.single.mockResolvedValueOnce({ data: null, error: { message: 'db error' } });

      await expect(service.updatePromo('999', {} as any)).rejects.toThrow(InternalServerErrorException);
    });
  });

  describe('deletePromo', () => {
    it('deletes promo successfully', async () => {
      chain.eq.mockResolvedValueOnce({ error: null });

      const result = await service.deletePromo('1');

      expect(result).toEqual({ success: true });
    });

    it('throws on DB error', async () => {
      chain.eq.mockResolvedValueOnce({ error: { message: 'constraint' } });

      await expect(service.deletePromo('1')).rejects.toThrow(InternalServerErrorException);
    });
  });
});
