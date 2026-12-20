import type { Metadata } from "next";
import Link from "next/link";
import { GettingStarted, Pricing, Questions, Closing } from "@/components/landing/Overview";
import { Brand, SiteFooter } from "@/components/landing/Site";
import { SampleQuestion, StudyGoals } from "@/components/landing/sample-question";
import { WorkedExample } from "@/components/landing/WorkedExample";
import styles from "./landing.module.css";

const title = "Nebula GED Prep for Burmese speakers";
const description = "Try a free question in each GED subject, follow a math example in English and Burmese, and use your practice scores to plan what to study next.";

export const metadata: Metadata = {
  title, description,
  robots: { index: true, follow: true },
  openGraph: { title, description, type: "website" },
  other: { "page-type": "software", "site-kind": "software" },
};

function Graph() {
  return (
    <svg className={styles.graph} viewBox="0 0 288 165" aria-hidden="true">
      <defs>
        <pattern id="grid" width="40" height="30" patternUnits="userSpaceOnUse" x="24" y="17">
          <path d="M0 30V0H40" fill="none" stroke="var(--brand-line)" strokeWidth="1.6" />
        </pattern>
      </defs>
      <path fill="url(#grid)" d="M24 17h241v120H24z" />
      <path d="M24 12v125h247" stroke="currentColor" fill="none" />
      <path d="M24 137 264 17v120H24z" fill="var(--brand-success)" opacity=".09" />
      <path d="M24 137 264 17" stroke="var(--brand-success)" strokeWidth="3" strokeLinecap="round" />
      <g fill="currentColor" fontSize="11" textAnchor="middle">
        {[0, 1, 2, 3, 4].map(i => <text key={i} x="12" y={141-i*30}>{i*3}</text>)}
        {[1, 2, 3, 4, 5, 6].map(i => <text key={i} x={24+i*40} y="154">{i}</text>)}
        <text x="105" y="81" fontWeight="600" fontSize="13">(2, 4)</text>
        <text x="184" y="31" fontWeight="600" fontSize="13">(4, 8)</text>
      </g>
      <g stroke="var(--brand-surface)" fill="var(--brand-success)" strokeWidth="2">
        <circle cx="104" cy="97" r="5.5" /><circle cx="184" cy="57" r="5.5" />
      </g>
    </svg>
  );
}

function PracticePreview() {
  return (
    <div className={styles.art} data-visual role="img" aria-label="GED math practice in Nebula. A graph passes through (2, 4) and (4, 8). The slope is 2 because y increases by 4 as x increases by 2.">
      <div className={`app-frame ${styles.device}`} aria-hidden="true">
        <div className={styles.status}>9:41<i />
          <svg width="57" height="13" viewBox="0 0 57 13" fill="currentColor">
            <path d="M0 12V9h3v3zm4 0V6h3v6zm4 0V4h3v8zm4 0V1h3v11zM18 4Q25-2 32 4l-1.5 1.5q-5.5-4.5-11 0zm3 3q4-4 8 0l-1.5 1.5q-2.5-2-5 0zm2.5 2.5q1.5-1.5 3 0L25 12z"/>
            <rect x="36" y="2" width="18" height="9" rx="2" fill="none" stroke="currentColor"/><rect x="37.5" y="3.5" width="15" height="6" rx="1"/><path d="M55 5h1v3h-1z"/>
          </svg>
        </div>
        <div className={styles.bar}><span>‹</span>Math practice<svg width="16" height="20" viewBox="0 0 16 20"><path d="M2 2h12v16l-6-4-6 4Z" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinejoin="round"/></svg></div>
        <div className={styles.progress}>Question 4 of 10<div /></div>
        <strong>What is the slope of the line?</strong>
        <Graph />
        <div className={styles.options}>
          {["½", "2", "4", "8"].map((n, i) => <div key={n}><span>{"ABCD"[i]}</span>{n}{i === 1 && <b>✓</b>}</div>)}
        </div>
      </div>
      <div className={styles.note} aria-hidden="true">
        <strong><span>✓</span> Correct</strong>
        <p>Move 2 units to the right and the line rises 4 units.</p>
        <div>Slope = 4 ÷ 2 = 2</div>
      </div>
    </div>
  );
}

export default function Home() {
  return (
    <div className={styles.landing} id="top" lang="en" data-type="software">
      <a className={styles.skip} href="#main">Skip to content</a>
      <header className={`nav ${styles.header} ${styles.homeHeader}`}>
        <div className={`wrap ${styles.wrap}`}>
          <Brand wordmark />
          <nav aria-label="Main navigation">
            <a href="#subjects">Subjects</a>
            <a href="#how">How it works</a>
            <a href="#pricing">Pricing</a>
            <a href="#faq">FAQ</a>
            <Link href="/support">Support</Link>
          </nav>
          <a className={styles.navAction} href="#practice">Try a question <span aria-hidden="true">↓</span></a>
        </div>
      </header>
      <main id="main">
        <section className={`hero hero--collage ${styles.hero}`} data-enter aria-labelledby="hero-title">
          <div className={`wrap ${styles.wrap}`}>
            <div className={`hero-text ${styles.heroGrid}`}>
              <div className={styles.copy}>
                <h1 id="hero-title">GED prep for <em>Burmese speakers.</em></h1>
                <p>Practice all four GED subjects in English. Check your answers instantly or follow a math example step by step in Burmese.</p>
                <a className={styles.button} href="#practice">Try a free question <span aria-hidden="true">↓</span></a>
                <div lang="my">
                  <a href="#review">သင်္ချာနမူနာကို မြန်မာလို ကြည့်ပါ <span aria-hidden="true">↓</span></a>
                </div>
              </div>
              <PracticePreview />
            </div>
          </div>
        </section>
        <SampleQuestion />
        <WorkedExample />
        <div className={styles.wrap}><StudyGoals /></div>
        <GettingStarted />
        <Pricing />
        <Questions />
        <Closing />
      </main>
      <SiteFooter />
    </div>
  );
}
