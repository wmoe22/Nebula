import { NebulaLogo } from "@/components/NebulaLogo";
import Link from "next/link";
import styles from "@/app/landing.module.css";

export function Brand({ wordmark = false }: { wordmark?: boolean }) {
  return (
    <Link className={styles.brand} href="/" aria-label="Nebula home">
      <NebulaLogo size={82} />
      {wordmark && "Nebula"}
    </Link>
  );
}

export function SiteFooter() {
  return (
    <footer className={styles.footer}>
      <div className={styles.wrap}>
        <div className={styles.columns}>
          <Brand />
          <nav aria-label="Study">
            <strong>Study</strong>
            <Link href="/study-guide">Study guide</Link>
            <Link href="/#subjects">Subjects</Link>
            <Link href="/#lesson">Mistake review</Link>
            <Link href="/#review">Worked example</Link>
            <Link href="/#study">Study planner</Link>
          </nav>
          <nav aria-label="Help">
            <strong>Help</strong>
            <Link href="/support">Support</Link>
            <Link href="/#pricing">Pricing</Link>
            <Link href="/#faq">FAQ</Link>
          </nav>
          <nav aria-label="Legal">
            <strong>Legal</strong>
            <Link href="/privacy">Privacy policy</Link>
            <Link href="/terms">Terms of service</Link>
          </nav>
        </div>
        <div className={styles.legal}>
          <span>© {new Date().getFullYear()} Nebula GED Prep. All rights reserved.</span>
          <a href="#top">Back to top ↑</a>
        </div>
      </div>
    </footer>
  );
}

export const email = "nebulaGEDsupport@gmail.com";

export function SupportEmail() {
  return <a href={`mailto:${email}`}>{email}</a>;
}

export function InfoPage({ title, children }: { title: string; children: React.ReactNode }) {
  return (
    <div className={styles.landing} id="top" lang="en">
      <a className={styles.skip} href="#main">Skip to content</a>
      <header className={styles.header}>
        <div className={`wrap ${styles.wrap}`}>
          <Brand />
            <Link href="/">Home ↗</Link>
        </div>
      </header>
      <main id="main" className={styles.document}>
        <p className={styles.eyebrow}><span /> NEBULA GED PREP</p>
        <h1>{title}</h1>
        {children}
      </main>
      <SiteFooter />
    </div>
  );
}
