import { expect, test } from "@playwright/test";

test("admin sign-in remains available at its own route", async ({ page }) => {
  await page.goto("/admin/login");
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

test("landing footer opens GED help and policies", async ({ page }) => {
  await page.goto("/");
  for (const [title, path] of [["Support", "/support"], ["Privacy policy", "/privacy"], ["Terms of service", "/terms"]]) {
    await page.getByRole("contentinfo").getByRole("link", { name: title, exact: true }).click();
    await expect(page).toHaveURL(path);
    await expect(page.getByRole("heading", { level: 1, name: title })).toBeVisible();
    await expect(page.getByRole("main").getByRole("link").first()).toHaveAttribute("href", "mailto:nebulaGEDsupport@gmail.com");
  }
});

test("public pages load the approved display, body and Burmese fonts", async ({ page }) => {
  for (const path of ["/", "/support", "/privacy", "/terms", "/study-guide"]) {
    await page.goto(path);
    await page.evaluate(() => document.fonts.ready);
    const selectors = path === "/"
      ? { h1: "instrumentserif", h2: "instrumentserif", h3: "instrumentsans", p: "instrumentsans", button: "instrumentsans", 'div[lang="my"]': "myanmar" }
      : { h1: "instrumentserif", h2: "instrumentsans", p: "instrumentsans" };
    for (const [selector, expected] of Object.entries(selectors)) {
      const face = await page.locator(selector).first().evaluate(element => {
        const style = getComputedStyle(element);
        const family = style.fontFamily.split(",")[0].replace(/['"]/g, "");
        const loaded = Array.from(document.fonts).some(font => font.family.replace(/['"]/g, "") === family && font.status === "loaded");
        return { family: family.toLowerCase(), loaded, weight: style.fontWeight };
      });
      expect(face.family, selector).toContain(expected);
      expect(face.loaded, selector).toBe(true);
      if (expected === "instrumentserif") expect(face.weight).toBe("400");
    }
  }
});

test("visitors can check pricing, open FAQs and practice from the sticky menu", async ({ page }) => {
  await page.goto("/");
  const nav = page.getByRole("navigation", { name: "Main navigation" });
  await nav.getByText("FAQ").click();
  const faq = page.locator("#faq");
  await faq.locator("summary").first().click();
  await expect(faq.locator("details p").first()).toBeVisible();
  await nav.getByText("Pricing").click();
  await expect(page.locator("#pricing")).toBeInViewport();
  await page.locator("#pricing a").first().click();
  await page.getByRole("link", { name: /Practice Science/ }).click();
  await expect(page.getByRole("banner")).toBeInViewport();
  await expect(page.locator("#practice h2")).toBeInViewport();
  await page.getByLabel("Hours of light").check();
  await page.getByRole("button", { name: "Check answer" }).click();
  await expect(page.locator("#practice form")).toContainText("Correct.");
});

test("learners can open the bilingual example and continue the quiz by keyboard", async ({ page }) => {
  await page.goto("/");
  await page.locator('main [lang="my"] a').click();
  await expect(page.locator("#review h2")).toBeInViewport();
  await expect(page.locator('#review p[lang="my"]')).toBeVisible();
  await page.getByRole("banner").getByRole("link", { name: "Try a question" }).click();
  await page.getByLabel("$24").check();
  await page.getByRole("button", { name: "Check answer" }).click();
  await page.getByRole("button", { name: "Retry question" }).press("Enter");
  const prompt = page.locator("#practice legend");
  await expect(prompt).toBeFocused();
  await page.keyboard.press("Tab");
  await expect(page.getByLabel("$24")).toBeFocused();
  await page.getByLabel("$30").check();
  await page.getByRole("button", { name: "Check answer" }).click();
  await page.getByRole("button", { name: "Next subject" }).press("Enter");
  await expect(prompt).toBeFocused();
  await expect(prompt).toContainText("Language Arts");
  await expect(prompt).toBeInViewport();
});
