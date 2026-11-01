/**
 * Strip HTML tags from user input to prevent XSS.
 * Used on text inputs before sending to API.
 */
export function sanitizeInput(input: string): string {
  return input.replace(/<[^>]*>/g, '').trim();
}
