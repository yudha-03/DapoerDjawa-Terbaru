import { BadRequestException, Injectable, InternalServerErrorException, Logger } from '@nestjs/common';

import { SupabaseService } from '../../config/supabase.config';
import { CreateBannerDto } from './dto/create-banner.dto';
import { CreatePromoDto } from './dto/create-promo.dto';
import { UpdateBannerDto } from './dto/update-banner.dto';
import { UpdatePromoDto } from './dto/update-promo.dto';

@Injectable()
export class SettingsService {
  private readonly logger = new Logger(SettingsService.name);

  constructor(private supabaseService: SupabaseService) {}

  async getBanners() {
    const { data, error } = await this.supabaseService.adminClient
      .from('hero_banners')
      .select('id, title, subtitle, image_url, link_url, is_active, sort_order')
      .order('sort_order', { ascending: true });
    if (error) {
      this.logger.error('Failed to fetch banners:', error.message);
      throw new InternalServerErrorException('Gagal memuat banner');
    }
    return { success: true, data: data ?? [] };
  }

  async createBanner(dto: CreateBannerDto) {
    const { data, error } = await this.supabaseService.adminClient
      .from('hero_banners')
      .insert([dto])
      .select()
      .single();
    if (error) {
      this.logger.error('Failed to create banner:', error.message);
      throw new InternalServerErrorException('Gagal membuat banner');
    }
    return { success: true, data };
  }

  async updateBanner(id: string, dto: UpdateBannerDto) {
    const { data, error } = await this.supabaseService.adminClient
      .from('hero_banners')
      .update(dto)
      .eq('id', id)
      .select()
      .single();
    if (error) {
      this.logger.error('Failed to update banner:', error.message);
      throw new InternalServerErrorException('Gagal memperbarui banner');
    }
    return { success: true, data };
  }

  async deleteBanner(id: string) {
    const { error } = await this.supabaseService.adminClient
      .from('hero_banners')
      .delete()
      .eq('id', id);
    if (error) {
      this.logger.error('Failed to delete banner:', error.message);
      throw new InternalServerErrorException('Gagal menghapus banner');
    }
    return { success: true };
  }

  async getPromos() {
    const { data, error } = await this.supabaseService.adminClient
      .from('promo_codes')
      .select('id, code, discount_type, discount_value, max_discount, min_order_value, usage_limit, used_count, is_active, start_date, end_date, created_at')
      .order('created_at', { ascending: false });
    if (error) {
      this.logger.error('Failed to fetch promos:', error.message);
      throw new InternalServerErrorException('Gagal memuat promo');
    }
    return { success: true, data: data ?? [] };
  }

  async createPromo(dto: CreatePromoDto) {
    if (dto.discount_type === 'percentage' && dto.discount_value > 100) {
      throw new BadRequestException('Diskon persentase tidak boleh lebih dari 100%');
    }
    if (dto.start_date && dto.end_date && new Date(dto.end_date) < new Date(dto.start_date)) {
      throw new BadRequestException('Tanggal selesai tidak boleh lebih awal dari tanggal mulai');
    }

    const { data, error } = await this.supabaseService.adminClient
      .from('promo_codes')
      .insert([dto])
      .select()
      .single();
    if (error) {
      this.logger.error('Failed to create promo:', error.message);
      throw new InternalServerErrorException('Gagal membuat promo');
    }
    return { success: true, data };
  }

  async updatePromo(id: string, dto: UpdatePromoDto) {
    const supabase = this.supabaseService.adminClient;

    // Fetch existing promo to validate partial updates correctly
    const { data: existing, error: fetchErr } = await supabase
      .from('promo_codes')
      .select('discount_type, start_date')
      .eq('id', id)
      .single();
    if (fetchErr || !existing) throw new BadRequestException('Promo tidak ditemukan');

    const effectiveType = dto.discount_type ?? existing.discount_type;
    if (effectiveType === 'percentage' && dto.discount_value !== undefined && dto.discount_value > 100) {
      throw new BadRequestException('Diskon persentase tidak boleh lebih dari 100%');
    }

    const effectiveStart = dto.start_date ?? existing.start_date;
    if (effectiveStart && dto.end_date && new Date(dto.end_date) < new Date(effectiveStart)) {
      throw new BadRequestException('Tanggal selesai tidak boleh lebih awal dari tanggal mulai');
    }

    const { data, error } = await supabase
      .from('promo_codes')
      .update(dto)
      .eq('id', id)
      .select()
      .single();
    if (error) {
      this.logger.error('Failed to update promo:', error.message);
      throw new InternalServerErrorException('Gagal memperbarui promo');
    }
    return { success: true, data };
  }

  async deletePromo(id: string) {
    const { error } = await this.supabaseService.adminClient
      .from('promo_codes')
      .delete()
      .eq('id', id);
    if (error) {
      this.logger.error('Failed to delete promo:', error.message);
      throw new InternalServerErrorException('Gagal menghapus promo');
    }
    return { success: true };
  }
}
