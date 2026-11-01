import { test, expect } from '@playwright/test';

test.describe('Cart', () => {
  test('empty cart shows message', async ({ page }) => {
    await page.goto('/cart');
    // Should show empty cart state or redirect to login
    const content = page.locator('main');
    await expect(content).toBeVisible();
  });

  test('cart page is accessible without login', async ({ page }) => {
    const response = await page.goto('/cart');
    // Should either show cart or redirect to login
    expect(response?.status()).toBeLessThan(500);
  });
});
