/**
 * Biteship courier company and type mappings.
 * Maps user-facing courier names to Biteship API identifiers.
 */

/** Alias map for normalizing courier company names to Biteship codes. */
export const COURIER_COMPANY_ALIASES: Record<string, string> = {
  'j&t': 'jnt',
  'j & t': 'jnt',
  'j&t express': 'jnt',
  'si cepat': 'sicepat',
  'anter aja': 'anteraja',
  'id express': 'ide',
  'pos indonesia': 'pos',
};

/** Courier type codes recognized as direct matches (no further mapping needed). */
export const DIRECT_COURIER_CODES = [
  'reg', 'yes', 'oke', 'jtr', 'jtr_150', 'jtr_150_250', 'jtr_250',
  'same_day', 'next_day', 'instant', 'instant_car', 'normal',
  'ons', 'sds', 'eko', 'ndp', 'rgp', 'pas', 'ecp', 'hwp',
];

/**
 * Resolve a raw shipping courier string to a Biteship courier company code.
 * Extracts the portion before the first '-' and normalizes it.
 */
export function getCourierCompany(shippingCourier: string | null): string {
  const raw = shippingCourier?.split('-')[0]?.trim().toLowerCase() || '';
  return COURIER_COMPANY_ALIASES[raw] || raw;
}

/**
 * Resolve a raw shipping courier string to a Biteship courier type code.
 * Uses direct code matching first, then falls back to keyword-based detection.
 */
export function getCourierType(shippingCourier: string | null): string {
  if (!shippingCourier) return '';
  const courier = shippingCourier.trim().toLowerCase();
  const lastPart = courier.split('-').slice(1).join('-').trim();

  if (DIRECT_COURIER_CODES.includes(lastPart)) return lastPart;

  const isMatch = (words: string[]) => words.some((w) => courier.includes(w));

  if (isMatch(['jne'])) {
    if (isMatch(['reguler', 'regular'])) return 'reg';
    if (isMatch(['yes'])) return 'yes';
    if (isMatch(['oke'])) return 'oke';
    if (isMatch(['jtr 150 250'])) return 'jtr_150_250';
    if (isMatch(['jtr 250'])) return 'jtr_250';
    if (isMatch(['jtr 150'])) return 'jtr_150';
    if (isMatch(['jtr'])) return 'jtr';
  }
  if (isMatch(['jnt', 'j&t']) && isMatch(['ez', 'reg'])) return 'ez';
  if (isMatch(['sicepat']) && isMatch(['reguler', 'regular'])) return 'reg';
  if (isMatch(['anteraja'])) {
    if (isMatch(['reguler', 'regular'])) return 'reg';
    if (isMatch(['same day'])) return 'same_day';
    if (isMatch(['next day'])) return 'next_day';
  }
  if (isMatch(['tiki'])) {
    if (isMatch(['reguler', 'regular', 'reg'])) return 'reg';
    if (isMatch(['ons'])) return 'ons';
    if (isMatch(['sds'])) return 'sds';
    if (isMatch(['eko'])) return 'eko';
  }
  if (isMatch(['wahana'])) return 'normal';
  if (isMatch(['pos'])) {
    if (isMatch(['kilat'])) return 'kilat_khusus';
    if (isMatch(['q9'])) return 'q9_same_day';
    if (isMatch(['same day'])) return 'same_day';
    if (isMatch(['next day'])) return 'next_day';
    if (isMatch(['jumbo'])) return 'jumbo_ekonomi';
  }

  return '';
}
