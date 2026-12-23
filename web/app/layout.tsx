import type { Metadata } from "next";
import { cookies } from "next/headers";
import localFont from "next/font/local";
import { I18nProvider } from "@/lib/i18n";
import { LOCALE_COOKIE } from "@/lib/i18n/settings";
import "./globals.css";
import "./typography.css";

const instrumentSerif = localFont({
  src: [
    { path: "./fonts/InstrumentSerif-Regular.woff2", style: "normal" },
    { path: "./fonts/InstrumentSerif-Italic.woff2", style: "italic" },
  ],
  weight: "400",
  variable: "--font-instrument-serif",
  display: "swap",
});

const instrumentSans = localFont({
  src: "./fonts/InstrumentSans-Variable.woff2",
  weight: "400 700",
  variable: "--font-instrument-sans",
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
  title: "Nebula Admin",
  description: "Administration for Nebula's exam preparation content.",
  icons: {
    icon: [
      { url: "/nebula-white.svg", media: "(prefers-color-scheme: light)" },
      { url: "/nebula-black.svg", media: "(prefers-color-scheme: dark)" },
    ],
  },
  robots: { index: false, follow: false },
};

export default async function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  const locale = (await cookies()).get(LOCALE_COOKIE)?.value === "en" ? "en" : "my";
  return (
    <html lang={locale} className={`${instrumentSerif.variable} ${instrumentSans.variable} ${myanmar.variable} ${japanese.variable}`}>
      <body className="min-h-screen antialiased">
        <I18nProvider initialLocale={locale}>{children}</I18nProvider>
      </body>
    </html>
  );
}
