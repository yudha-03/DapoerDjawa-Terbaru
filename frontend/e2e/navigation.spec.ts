import { test, expect } from '@playwright/test';

test.describe('Navigation', () => {
  test('navigate to login page', async ({ page }) => {
    await page.goto('/');
    await page.getByRole('link', { name: /masuk/i }).first().click();
    await expect(page).toHaveURL(/\/login/);
  });

  test('navigate to cart page', async ({ page }) => {
    await page.goto('/');
    await page.getByRole('link', { name: /keranjang/i }).first().click();
    await expect(page).toHaveURL(/\/cart/);
  });

  test('legal pages accessible', async ({ page }) => {
    await page.goto('/privacy-policy');
    await expect(page.getByText(/kebijakan privasi/i)).toBeVisible();
  });

  test('terms page accessible', async ({ page }) => {
    await page.goto('/terms-of-service');
    await expect(page.getByText(/syarat/i)).toBeVisible();
  });

  test('404 page for unknown routes', async ({ page }) => {
    await page.goto('/this-does-not-exist');
    await expect(page.getByText(/tidak ditemukan|not found|404/i)).toBeVisible();
  });
});
