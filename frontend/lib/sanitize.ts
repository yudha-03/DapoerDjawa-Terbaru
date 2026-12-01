/**
 * Strip HTML tags and control characters from user input while preserving
 * plain punctuation like '/', '&', and apostrophes for addresses, names,
 * courier APIs, and PDF invoices.
 */
export function sanitizeInput(input: string): string {
  return input
    .replace(/<[^>]*>/g, '')
    .replace(/[\u0000-\u001F\u007F]/g, '')
    .trim();
}

/**
 * Safely serialize an object as a JSON-LD string for use in
 * `dangerouslySetInnerHTML`. Escapes `<` so a `</script>` inside
 * product data cannot break out of the JSON-LD `<script>` block.
 */
export function escapeJsonLd(data: unknown): string {
  return JSON.stringify(data).replace(/</g, '\\u003c');
}
