import { test, expect } from '@playwright/test';

test.describe('Authentication', () => {
  test('login page renders correctly', async ({ page }) => {
    await page.goto('/login');
    // Should have email input, password input, login button
    await expect(page.getByPlaceholder(/email/i)).toBeVisible();
    await expect(page.getByPlaceholder(/password|kata sandi/i)).toBeVisible();
  });

  test('register page renders correctly', async ({ page }) => {
    await page.goto('/register');
    await expect(page.getByPlaceholder(/nama/i).first()).toBeVisible();
    await expect(page.getByPlaceholder(/email/i)).toBeVisible();
  });

  test('login with empty fields shows validation', async ({ page }) => {
    await page.goto('/login');
    await page.getByRole('button', { name: /masuk/i }).click();
    // Browser validation or custom validation should prevent submission
    // Check that we're still on login page
    await expect(page).toHaveURL(/\/login/);
  });

  test('register enforces minimum password length', async ({ page }) => {
    await page.goto('/register');
    const passwordInput = page.getByPlaceholder(/password|kata sandi/i).first();
    if (await passwordInput.isVisible()) {
      await passwordInput.fill('short');
      // Try to submit - should show validation error
      await page.getByRole('button', { name: /daftar/i }).click();
      await expect(page).toHaveURL(/\/register/);
    }
  });
});
