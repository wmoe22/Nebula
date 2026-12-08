import type { Metadata } from "next";
import { cookies } from "next/headers";
import localFont from "next/font/local";
import { I18nProvider } from "@/lib/i18n";
import { LOCALE_COOKIE } from "@/lib/i18n/settings";
import "./globals.css";

const geist = localFont({
  src: [{ path: "./fonts/Geist-Variable.woff2", weight: "100 900" }],
  variable: "--font-geist",
  display: "swap",
});

const japanese = localFont({
  src: "./fonts/NotoSansCJKJP-Practice.woff2",
  variable: "--font-japanese",
  display: "swap",
  preload: false,
});

const myanmar = localFont({
  src: [
    {
      path: "./fonts/MasterpieceUniRound.ttf",
      weight: "400",
      style: "normal",
    },
  ],
  variable: "--font-myanmar",
  display: "swap",
});

export const metadata: Metadata = {
  title: "JLPT N5 Burmese Prep",
  description:
    "Offline-first JLPT N5 lessons with Burmese explanations, a spaced-repetition mistake bank, readiness tracking, and timed mock tests for Myanmar learners.",
  openGraph: {
    title: "JLPT N5 Burmese Prep",
    description:
      "Pass JLPT N5 with Burmese explanations. Short offline lessons, mistake bank, and timed mock tests.",
    siteName: "JLPT N5 Burmese Prep",
    type: "website",
  },
  twitter: {
    card: "summary_large_image",
    title: "JLPT N5 Burmese Prep",
    description:
      "Pass JLPT N5 with Burmese explanations. Offline lessons, mistake bank, and timed mock tests.",
  },
};

export default async function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  const locale = (await cookies()).get(LOCALE_COOKIE)?.value === "en" ? "en" : "my";
  return (
    <html lang={locale} className={`${geist.variable} ${myanmar.variable} ${japanese.variable}`}>
      <body className="min-h-screen antialiased">
        <I18nProvider initialLocale={locale}>{children}</I18nProvider>
      </body>
    </html>
  );
}
