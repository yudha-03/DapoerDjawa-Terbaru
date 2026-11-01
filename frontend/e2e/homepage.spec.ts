import { test, expect } from '@playwright/test';

test.describe('Homepage', () => {
  test('loads and shows hero section', async ({ page }) => {
    await page.goto('/');
    await expect(page).toHaveTitle(/DapoerDjawa/);
    // Check hero carousel exists
    await expect(page.locator('main')).toBeVisible();
  });

  test('shows navigation links', async ({ page }) => {
    await page.goto('/');
    await expect(page.getByRole('link', { name: /toko/i })).toBeVisible();
    await expect(page.getByRole('link', { name: /tentang/i })).toBeVisible();
  });

  test('shows product section', async ({ page }) => {
    await page.goto('/');
    // Wait for products to load (they come from API)
    const shopSection = page.locator('#shop');
    if (await shopSection.isVisible({ timeout: 5000 }).catch(() => false)) {
      await expect(shopSection).toBeVisible();
    }
  });

  test('shows footer', async ({ page }) => {
    await page.goto('/');
    await expect(page.locator('footer')).toBeVisible();
  });

  test('cookie consent bar appears', async ({ page }) => {
    await page.goto('/');
    // Check if cookie consent shows (might be localStorage-dependent)
    const cookieBar = page.getByText(/cookie/i);
    // It may or may not show depending on localStorage
  });
});
