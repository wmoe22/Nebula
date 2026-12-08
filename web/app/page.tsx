"use client";

import { useState, type FormEvent } from "react";
import { useI18n } from "@/lib/i18n";
import { getSupabaseClient } from "@/lib/supabase";

export default function HomePage() {
  const { t, locale, toggleLocale } = useI18n();
  const [email, setEmail] = useState("");
  const [submitting, setSubmitting] = useState(false);
  const [feedback, setFeedback] = useState<{
    kind: "success" | "error";
    text: string;
  } | null>(null);

  const handleWaitlist = async (e: FormEvent) => {
    e.preventDefault();
    const cleaned = email.trim().toLowerCase();
    if (!cleaned) return;
    setSubmitting(true);
    setFeedback(null);

    try {
      const supabase = getSupabaseClient();
      const { error } = await supabase
        .from("waitlist_entries")
        .insert({ email: cleaned, locale });

      if (error) {
        if (error.code === "23505") {
          setFeedback({ kind: "success", text: t.landing.joinDuplicate });
        } else {
          setFeedback({ kind: "error", text: t.landing.joinError });
        }
        return;
      }

      setEmail("");
      setFeedback({ kind: "success", text: t.landing.joinSuccess });
    } catch {
      setFeedback({ kind: "error", text: t.landing.joinError });
    } finally {
      setSubmitting(false);
    }
  };

  const features = [
    { title: t.landing.feature1Title, desc: t.landing.feature1Desc },
    { title: t.landing.feature2Title, desc: t.landing.feature2Desc },
    { title: t.landing.feature3Title, desc: t.landing.feature3Desc },
    { title: t.landing.feature4Title, desc: t.landing.feature4Desc },
  ];

  const steps = [
    { title: t.landing.step1Title, desc: t.landing.step1Desc },
    { title: t.landing.step2Title, desc: t.landing.step2Desc },
    { title: t.landing.step3Title, desc: t.landing.step3Desc },
  ];

  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <header className="border-b border-slate-200 bg-white">
        <div className="mx-auto flex max-w-5xl items-center justify-between px-4 py-3 sm:px-6">
          <span className="text-base font-bold text-green-700">
            {t.appTitle}
          </span>
          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={toggleLocale}
              className="rounded-xl border border-slate-300 bg-white px-3 py-1.5 text-xs font-semibold text-slate-700 hover:bg-slate-50"
            >
              {t.common.languageToggle}
            </button>
          </div>
        </div>
      </header>

      <main className="mx-auto max-w-5xl space-y-12 px-4 py-10 sm:px-6">
        <section className="rounded-3xl border border-green-200 bg-white p-6 text-center shadow-sm sm:p-10">
          <span className="inline-block rounded-full bg-green-100 px-3 py-1 text-xs font-bold text-green-800">
            {t.landing.badge}
          </span>
          <h1 className="mt-4 text-2xl font-extrabold leading-snug text-slate-900 sm:text-4xl">
            {t.landing.headline}
          </h1>
          <p className="mx-auto mt-3 max-w-2xl text-sm leading-relaxed text-slate-600 sm:text-base">
            {t.landing.subheadline}
          </p>
          <div className="mt-6">
            <a
              href="#waitlist"
              className="inline-flex rounded-2xl bg-green-700 px-6 py-3 text-sm font-bold text-white hover:bg-green-800"
            >
              {t.landing.ctaWaitlist}
            </a>
          </div>
        </section>

        <section>
          <h2 className="text-lg font-bold text-slate-900 sm:text-xl">
            {t.landing.featuresTitle}
          </h2>
          <div className="mt-4 grid gap-4 sm:grid-cols-2">
            {features.map((f) => (
              <div
                key={f.title}
                className="rounded-2xl border border-slate-200 bg-white p-5"
              >
                <h3 className="text-base font-bold text-slate-900">
                  {f.title}
                </h3>
                <p className="mt-1.5 text-sm leading-relaxed text-slate-600">
                  {f.desc}
                </p>
              </div>
            ))}
          </div>
        </section>

        <section>
          <h2 className="text-lg font-bold text-slate-900 sm:text-xl">
            {t.landing.howTitle}
          </h2>
          <div className="mt-4 grid gap-4 sm:grid-cols-3">
            {steps.map((s) => (
              <div
                key={s.title}
                className="rounded-2xl border border-slate-200 bg-white p-5"
              >
                <h3 className="text-sm font-bold text-green-700">{s.title}</h3>
                <p className="mt-1.5 text-sm leading-relaxed text-slate-600">
                  {s.desc}
                </p>
              </div>
            ))}
          </div>
        </section>

        <section aria-label={t.landing.screenshotsTitle}>
          <h2 className="text-lg font-bold text-slate-900 sm:text-xl">
            {t.landing.screenshotsTitle}
          </h2>
          <div className="mt-4 grid gap-4 sm:grid-cols-3">
            {[
              {
                label: t.landing.screenshot1Label,
                lines: ["Unit 3 · Particles", "Exam in 42 days", "Today: 5 min goal"],
              },
              {
                label: t.landing.screenshot2Label,
                lines: ["猫は寝る。", "မြောင်သည် အိပ်နေသည်။", "「は」 = topic marker"],
              },
              {
                label: t.landing.screenshot3Label,
                lines: ["Vocabulary 82%", "Grammar 64%", "Mock test ready"],
              },
            ].map((shot) => (
              <figure key={shot.label} className="mx-auto w-full max-w-[240px]">
                <div className="rounded-[28px] border-4 border-slate-800 bg-white p-4 shadow-sm">
                  <div className="mx-auto mb-3 h-1.5 w-16 rounded-full bg-slate-200" />
                  <div className="space-y-2">
                    {shot.lines.map((line, i) => (
                      <p
                        key={line}
                        className={
                          i === 0
                            ? "rounded-xl bg-green-50 px-3 py-2 text-sm font-bold text-slate-900"
                            : "rounded-xl bg-slate-50 px-3 py-2 text-xs text-slate-600"
                        }
                      >
                        {line}
                      </p>
                    ))}
                  </div>
                </div>
                <figcaption className="mt-2 text-center text-xs font-medium text-slate-600">
                  {shot.label}
                </figcaption>
              </figure>
            ))}
          </div>
        </section>

        <section
          id="waitlist"
          className="rounded-3xl border border-slate-200 bg-white p-6 shadow-sm sm:p-8"
        >
          <h2 className="text-xl font-bold text-slate-900">
            {t.landing.waitlistTitle}
          </h2>
          <p className="mt-1.5 text-sm text-slate-600">
            {t.landing.waitlistSubtitle}
          </p>
          <form
            onSubmit={handleWaitlist}
            className="mt-4 flex flex-col gap-3 sm:flex-row"
          >
            <input
              type="email"
              required
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder={t.landing.emailPlaceholder}
              className="flex-1 rounded-2xl border border-slate-300 px-4 py-3 text-sm focus:border-green-600 focus:outline-none"
            />
            <button
              type="submit"
              disabled={submitting}
              className="rounded-2xl bg-green-700 px-6 py-3 text-sm font-bold text-white hover:bg-green-800 disabled:opacity-50"
            >
              {submitting ? t.landing.joining : t.landing.ctaWaitlist}
            </button>
          </form>
          {feedback && (
            <p
              className={`mt-3 rounded-xl px-3 py-2 text-sm ${
                feedback.kind === "success"
                  ? "bg-green-50 text-green-800"
                  : "bg-red-50 text-red-700"
              }`}
            >
              {feedback.text}
            </p>
          )}
        </section>
      </main>

      <footer className="border-t border-slate-200 bg-white">
        <div className="mx-auto flex max-w-5xl flex-wrap items-center justify-between gap-3 px-4 py-5 text-xs text-slate-500 sm:px-6">
          <span className="font-semibold text-slate-700">{t.appTitle}</span>
          <nav className="flex gap-4">
            <a href="#waitlist" className="hover:text-green-700">
              {t.landing.ctaWaitlist}
            </a>
            <a href="/admin/login" className="hover:text-green-700">
              {t.landing.goToAdmin}
            </a>
          </nav>
          <span>© {new Date().getFullYear()} {t.appTitle}</span>
        </div>
      </footer>
    </div>
  );
}
