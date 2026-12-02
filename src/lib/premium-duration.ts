/** The database computes expiry from this whole-day count. */
export function parsePremiumDays(value: string): number | null {
  if (!/^\d+$/.test(value.trim())) return null;
  const days = Number(value);
  return Number.isSafeInteger(days) && days > 0 && days <= 2147483647 ? days : null;
}