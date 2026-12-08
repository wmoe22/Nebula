"use client";

import { useRef, useState, type FormEvent } from "react";
import Image from "next/image";
import { useRouter } from "next/navigation";
import { getSupabaseClient } from "@/lib/supabase";
import { useI18n } from "@/lib/i18n";

export default function AdminLoginPage() {
  const router = useRouter();
  const { locale, t, toggleLocale } = useI18n();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [passwordVisible, setPasswordVisible] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [submitting, setSubmitting] = useState(false);
  const submittingRef = useRef(false);

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault();
    if (submittingRef.current) return;
    submittingRef.current = true;
    setError(null);
    setSubmitting(true);

    try {
      const supabase = getSupabaseClient();
      const { data, error: signInError } = await supabase.auth.signInWithPassword({
        email: email.trim(),
        password,
      });

      if (signInError || !data.user) {
        setError(t.auth.invalidCredentials);
        return;
      }

      const { data: profile, error: profileError } = await supabase
        .from("profiles")
        .select("role")
        .eq("id", data.user.id)
        .single();

      if (profileError || profile?.role !== "admin") {
        await supabase.auth.signOut();
        setError(t.auth.adminRequired);
        return;
      }

      router.replace("/admin");
    } catch {
      setError(t.auth.signInFailed);
    } finally {
      submittingRef.current = false;
      setSubmitting(false);
    }
  };

  return (
    <main className="admin-login grid min-h-dvh grid-cols-[minmax(0,1fr)] grid-rows-[auto_1fr] px-5 py-5 sm:px-8 sm:py-6">
      <div className="mx-auto flex w-full max-w-7xl items-center justify-end">
        <button
          type="button"
          onClick={toggleLocale}
          lang={locale === "en" ? "my" : "en"}
          className="admin-login-secondary min-h-11 rounded-lg border px-3 text-sm font-medium"
        >
          {t.common.languageToggle}
        </button>
      </div>
      <div className="grid grid-cols-[minmax(0,1fr)] place-items-center pb-10 pt-6 sm:pb-16">
        <div className="admin-login-card w-full max-w-md rounded-2xl border bg-white p-6 sm:p-9">
          <div className="mb-7 flex items-center gap-3">
            <Image src="/nebula-mark.svg" alt="" width={38} height={38} className="rounded-lg" />
            <span className="text-lg font-semibold tracking-tight">Nebula</span>
          </div>
          <h1 className="text-2xl font-semibold tracking-tight sm:text-[1.75rem]">{t.auth.loginTitle}</h1>
          <p className="admin-login-muted mt-2 text-sm">{t.auth.loginSubtitle}</p>

          <form onSubmit={handleSubmit} className="mt-7 space-y-5" aria-busy={submitting}>
            <div>
              <label htmlFor="admin-email" className="block text-sm font-medium">
                {t.auth.email}
              </label>
              <input
                id="admin-email"
                name="email"
                type="email"
                autoComplete="username"
                required
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                className="admin-login-input mt-1.5 min-h-11 w-full rounded-lg border px-3 text-sm"
              />
            </div>
            <div>
              <label htmlFor="admin-password" className="block text-sm font-medium">
                {t.auth.password}
              </label>
              <div className="mt-1.5 flex items-stretch gap-2">
                <input
                  id="admin-password"
                  name="password"
                  type={passwordVisible ? "text" : "password"}
                  autoComplete="current-password"
                  required
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  className="admin-login-input min-h-11 min-w-0 flex-1 rounded-lg border px-3 text-sm"
                />
                <button
                  type="button"
                  aria-controls="admin-password"
                  onClick={() => setPasswordVisible((visible) => !visible)}
                  className="admin-login-secondary shrink-0 rounded-lg border px-3 text-sm font-medium"
                >
                  {passwordVisible ? t.auth.hidePassword : t.auth.showPassword}
                </button>
              </div>
            </div>

            {error && (
              <p role="alert" className="rounded-lg bg-red-50 px-3 py-2 text-sm text-red-800">
                {error}
              </p>
            )}

            <button
              type="submit"
              disabled={submitting}
              className="admin-login-submit min-h-12 w-full rounded-lg px-4 py-2.5 text-sm font-semibold disabled:opacity-60"
            >
              {submitting ? t.auth.signingIn : t.auth.signIn}
            </button>
          </form>
        </div>
      </div>
    </main>
  );
}
