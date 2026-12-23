import { expect, test } from "@playwright/test";

test("GED Prep admin sign-in is available from its own route", async ({ page }) => {
  await page.goto("/admin/login");
  await expect(page).toHaveURL(/\/admin\/login$/);
  await expect(page).toHaveTitle("GED Prep Admin");
  await expect(page.getByText("GED Prep", { exact: true })).toBeVisible();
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

test("admin sign-in loads Tailwind layout utilities", async ({ page }) => {
  await page.goto("/admin/login");
  await expect(page.locator("main.admin-login")).toHaveCSS("display", "grid");
  await expect(page.locator(".admin-login-card")).toHaveCSS("max-width", "448px");
});

for (const colorScheme of ["light", "dark"] as const) {
  test(`Nebula pages fit narrow screens and respect ${colorScheme} mode`, async ({ page }) => {
    await page.emulateMedia({ colorScheme, reducedMotion: "reduce" });
    for (const path of ["/", "/support", "/privacy", "/terms", "/study-guide", "/admin/login"]) {
      await page.goto(path);
      await page.evaluate(() => document.fonts.ready);
      const logo = page.locator("header picture img, .admin-login-card picture img").first();
      await expect.poll(() => logo.evaluate(img => (img as HTMLImageElement).currentSrc))
        .toContain(colorScheme === "dark" ? "/nebula-black.svg" : "/nebula-white.svg");
      for (const width of [320, 390]) {
        await page.setViewportSize({ width, height: 800 });
        const overflow = await page.evaluate(() => document.documentElement.scrollWidth - innerWidth);
        const offenders = overflow > 1 ? await page.evaluate(() =>
          Array.from(document.querySelectorAll("main *")).filter(el => el instanceof HTMLElement && el.getBoundingClientRect().right > innerWidth + 1)
            .map(el => [el.tagName, el.textContent?.slice(0, 50), el.getBoundingClientRect().right]).slice(0, 10)
        ) : [];
        expect(overflow, `${path} at ${width}px ${JSON.stringify(offenders)}`).toBeLessThanOrEqual(1);
      }
    }
    const card = page.locator(".admin-login-card");
    await expect(card).toHaveCSS("background-color", colorScheme === "dark" ? "rgb(34, 34, 34)" : "rgb(255, 255, 255)");
    await page.keyboard.press("Tab");
    await expect(page.locator(".admin-login :focus-visible")).toHaveCSS("outline-width", "2px");
  });
}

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
