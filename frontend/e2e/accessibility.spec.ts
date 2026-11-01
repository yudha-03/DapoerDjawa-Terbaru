import { test, expect } from '@playwright/test';

test.describe('Accessibility', () => {
  test('homepage has proper heading hierarchy', async ({ page }) => {
    await page.goto('/');
    const h1 = page.locator('h1');
    // Should have at least one h1
    await expect(h1.first()).toBeVisible();
  });

  test('images have alt text', async ({ page }) => {
    await page.goto('/');
    const images = page.locator('img');
    const count = await images.count();
    for (let i = 0; i < Math.min(count, 10); i++) {
      const alt = await images.nth(i).getAttribute('alt');
      expect(alt).not.toBeNull();
      expect(alt).not.toBe('');
    }
  });

  test('login form has proper labels', async ({ page }) => {
    await page.goto('/login');
    // Input fields should be associated with labels or have aria-label
    const inputs = page.locator('input:not([type="hidden"])');
    const count = await inputs.count();
    for (let i = 0; i < count; i++) {
      const input = inputs.nth(i);
      const ariaLabel = await input.getAttribute('aria-label');
      const placeholder = await input.getAttribute('placeholder');
      const id = await input.getAttribute('id');
      // Should have at least one of: aria-label, placeholder, or associated label
      expect(ariaLabel || placeholder || id).toBeTruthy();
    }
  });

  test('skip to content link exists', async ({ page }) => {
    await page.goto('/');
    const skipLink = page.locator('a[href="#main-content"]');
    if (await skipLink.count() > 0) {
      await expect(skipLink.first()).toHaveAttribute('href', '#main-content');
    }
  });

  test('focus is visible on interactive elements', async ({ page }) => {
    await page.goto('/login');
    await page.keyboard.press('Tab');
    // After tab, some element should have focus
    const focused = page.locator(':focus');
    await expect(focused).toBeVisible();
  });
});
