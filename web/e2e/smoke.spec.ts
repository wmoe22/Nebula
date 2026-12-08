import { expect, test } from "@playwright/test";

test("the root redirects straight to admin sign-in", async ({ page }) => {
  await page.goto("/");
  await expect(page).toHaveURL(/\/admin\/login$/);
  await expect(page).toHaveTitle("Nebula Admin");
  await expect(page.locator('input[type="email"]')).toBeVisible();
  await expect(page.locator('input[type="password"]')).toBeVisible();
});

test("sign-in fits the viewport and keeps its language preference", async ({ page }) => {
  await page.setViewportSize({ width: 320, height: 720 });
  await page.goto("/admin/login");
  await page.getByRole("button", { name: "EN", exact: true }).click();
  await expect(page.getByRole("heading", { name: "Admin Sign In" })).toBeVisible();
  await page.reload();
  await expect(page.locator("html")).toHaveAttribute("lang", "en");
  const overflow = await page.evaluate(() => document.documentElement.scrollWidth - window.innerWidth);
  expect(overflow).toBeLessThanOrEqual(1);
});

test("sign-in can reveal and hide the password without submitting", async ({ page }) => {
  await page.goto("/admin/login");
  await page.getByRole("button", { name: "EN", exact: true }).click();
  const password = page.getByLabel("Password", { exact: true });
  await password.fill("test-password");
  await page.getByRole("button", { name: "Show", exact: true }).click();
  await expect(password).toHaveAttribute("type", "text");
  await page.getByRole("button", { name: "Hide", exact: true }).click();
  await expect(password).toHaveAttribute("type", "password");
  await expect(password).toHaveValue("test-password");
});

test("an anonymous visit to the workspace redirects to sign-in", async ({ page }) => {
  await page.goto("/admin");
  await expect(page).toHaveURL(/\/admin\/login$/);
  await expect(page.locator('input[type="email"]')).toBeVisible();
});
