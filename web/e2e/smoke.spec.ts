import { expect, test } from "@playwright/test";

test("landing renders headline, previews, waitlist, and footer", async ({ page }) => {
  await page.goto("/");
  await expect(page).toHaveTitle(/JLPT N5/);
  await expect(page.getByRole("heading", { level: 1 })).toBeVisible();

  // App preview mockups (H13) are present with captions.
  await expect(page.getByText(/Unit 3/)).toBeVisible();
  await expect(page.getByText(/Vocabulary 82%/)).toBeVisible();

  // Waitlist form exists and blocks empty email submission natively.
  const email = page.getByPlaceholder(/@/);
  await expect(email).toBeVisible();
  await page.locator('button[type="submit"]').click();
  // Native validation blocks the empty submission; page stays usable.
  await expect(email).toBeVisible();
});

test("landing fits a mobile viewport without horizontal scroll", async ({ page }) => {
  await page.goto("/");
  const overflow = await page.evaluate(
    () => document.documentElement.scrollWidth - document.documentElement.clientWidth,
  );
  expect(overflow).toBeLessThanOrEqual(1);
});

test("admin login page renders the sign-in form", async ({ page }) => {
  await page.goto("/admin/login");
  await expect(page.locator('input[type="email"]')).toBeVisible();
  await expect(page.locator('input[type="password"]')).toBeVisible();
});

test("admin route does not render the console to anonymous visitors", async ({ page }) => {
  await page.goto("/admin");
  await expect(page).toHaveURL(/\/admin\/login$/);
  await expect(page.locator('input[type="email"]')).toBeVisible();
});
