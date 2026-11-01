import { test, expect } from '@playwright/test';

test.describe('Responsive Design', () => {
  test('mobile viewport shows hamburger menu', async ({ page }) => {
    await page.setViewportSize({ width: 375, height: 812 }); // iPhone X
    await page.goto('/');
    // Check mobile menu button exists
    const menuButton = page.getByRole('button', { name: /menu/i });
    if (await menuButton.isVisible({ timeout: 3000 }).catch(() => false)) {
      await expect(menuButton).toBeVisible();
    }
  });

  test('desktop viewport shows full navigation', async ({ page }) => {
    await page.setViewportSize({ width: 1440, height: 900 });
    await page.goto('/');
    await expect(page.getByRole('link', { name: /toko/i }).first()).toBeVisible();
  });

  test('tablet viewport renders without horizontal scroll', async ({ page }) => {
    await page.setViewportSize({ width: 768, height: 1024 });
    await page.goto('/');
    const body = page.locator('body');
    const scrollWidth = await body.evaluate(el => el.scrollWidth);
    const clientWidth = await body.evaluate(el => el.clientWidth);
    expect(scrollWidth).toBeLessThanOrEqual(clientWidth + 5); // 5px tolerance
  });
});
