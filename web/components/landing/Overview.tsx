import Image from "next/image";
import Link from "next/link";
import { email } from "./Site";
import styles from "@/app/landing.module.css";

const steps = [
  ["#subjects", "globe", "Pick a subject", "Try a sample here, or take the free diagnostic in the app to find out which skills to practice."],
  ["#lesson", "pencil", "Practice a skill", "Try a unit rate question and see how Nebula explains each answer."],
  ["#study", "graduation-cap", "Plan your week", "Use your scores to decide what to study first. In the app, you can set reminders for study sessions."],
];

export function GettingStarted() {
  return (
    <section id="how" className={styles.steps}>
      <div className={styles.wrap}>
        <h2>How Nebula works.</h2>
        <ol>
          {steps.map(([href, icon, title, detail]) => (
            <li key={href}>
              <a href={href}>
                <Image src={`/landing/${icon}.webp`} width={100} height={100} alt="" unoptimized />
                <h3>{title} ↗</h3>
                <p>{detail}</p>
              </a>
            </li>
          ))}
        </ol>
        <div className={styles.feedback}>
          <Link href="/study-guide">Read the four-day study guide ↗</Link>
          <a href={`mailto:${email}?subject=Nebula%20practice%20feedback`}>Share feedback ↗</a>
        </div>
      </div>
    </section>
  );
}

const plans = [
  {
    name: "Free",
    price: "$0",
    period: "One diagnostic test",
    benefits: ["Take the test at your own pace", "See your results", "Review your answers"],
  },
  {
    name: "Nebula Pro",
    price: "$9.99",
    period: "per month or $79.99 per year",
    benefits: ["Practice all four subjects", "Take timed tests", "Review mistakes and retry questions", "Follow study guides"],
  },
];

export function Pricing() {
  return (
    <section id="pricing" className={styles.pricing}>
      <div className={styles.wrap}>
        <h2>Free and Pro plans.</h2>
        <p>Sign in to the app for a free diagnostic test. The Nebula Pro prices and billing periods shown here are examples.</p>
        <div className={styles.plans}>
          {plans.map(plan => (
            <div className={styles.ticket} key={plan.name}>
              <h3>{plan.name}</h3>
              <strong>{plan.price}</strong>
              <span>{plan.period}</span>
              <ul>{plan.benefits.map(feature => <li key={feature}>{feature}</li>)}</ul>
            </div>
          ))}
        </div>
        <p><a href="#subjects">Try a free sample question ↑</a> No account or payment required.</p>
      </div>
    </section>
  );
}

const questions = [
  ["Do I need an account?", "You can use everything on this page for free without signing up. Sign in to the app to take the diagnostic and save your progress."],
  ["Which parts are in Burmese?", "The practice questions on this page are in English. The graph example includes Burmese notes for every step."],
  ["Can I retry a question?", "Yes. If you miss a question, select “Retry question” to try it again. You can also switch subjects and come back to it."],
  ["Will my answers be saved?", "Switching subjects or refreshing the page clears your sample answer. In the app, you can return to questions you missed."],
  ["Can the planner predict my exam score?", "No. It uses the practice scores you enter to suggest what to study next. Only the official testing service can issue an exam score."],
];

export function Questions() {
  return (
    <section id="faq" className={styles.split}>
      <div className={styles.wrap}>
        <div>
          <h2>Common questions.</h2>
          <Link href="/support">Visit support ↗</Link>
        </div>
        <div>
          {questions.map(([question, answer]) => (
            <details key={question} name="faq">
              <summary>{question}</summary>
              <p>{answer}</p>
            </details>
          ))}
        </div>
      </div>
    </section>
  );
}

export function Closing() {
  return (
    <section className={styles.closing}>
      <div className={styles.wrap}>
        <h2>Which subject <em>will you try?</em></h2>
        <p>Pick a question and check your answer. No account needed.</p>
        <a className={styles.button} href="#subjects">Choose a subject ↑</a>
      </div>
    </section>
  );
}
