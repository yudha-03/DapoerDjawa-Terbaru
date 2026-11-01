import { Logger } from '@nestjs/common';
import { SupabaseClient } from '@supabase/supabase-js';

const logger = new Logger('PromoUtil');

/**
 * Decrement promo usage count (restore one use).
 * Swallows errors to avoid breaking the caller's main flow.
 */
export async function restorePromoUsage(
  supabase: SupabaseClient,
  promoCode: string,
): Promise<void> {
  try {
    const { error } = await supabase.rpc('decrement_promo_usage', { p_promo_code: promoCode });
    if (error) {
      logger.error(`Failed to restore promo usage for ${promoCode}: ${error.message}`);
    }
  } catch (err) {
    logger.error(`Failed to restore promo usage for ${promoCode}`, err);
  }
}
