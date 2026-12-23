"use client";

import { useState } from "react";
import styles from "@/app/landing.module.css";

const steps = [
  {
    title: "Start with two points.",
    body: "Find A (2, 4) and B (4, 8) on the graph. To find the slope, divide the vertical change (rise) by the horizontal change (run).",
    formula: "A (2, 4)  →  B (4, 8)",
    my: "မျဉ်းပေါ်က အမှတ်နှစ်ခုကို အရင်ရှာပါ။",
  },
  {
    title: "Count the rise.",
    body: "Read the vertical axis. The line goes from 4 to 8, so it rises by 4 units. This change in y goes on top of the fraction.",
    formula: "8 − 4 = 4",
    my: "ဒေါင်လိုက် အပေါ်ကို ၄ ယူနစ် တက်ပါတယ်။",
  },
  {
    title: "Count the run.",
    body: "Read the horizontal axis. Moving from 2 to 4 takes 2 units to the right. This change in x goes on the bottom.",
    formula: "4 − 2 = 2",
    my: "အလျားလိုက် ညာဘက်ကို ၂ ယူနစ် ရွေ့ပါတယ်။",
  },
  {
    title: "Divide rise by run.",
    body: "For every unit you move to the right, the line climbs 2 units. That’s what a slope of 2 means.",
    formula: "4 ÷ 2 = 2",
    my: "ဒေါင်လိုက် တက်သွားတဲ့ ပမာဏကို အလျားလိုက် ရွေ့သွားတဲ့ ပမာဏနဲ့ စားပါ။",
  },
];

export function WorkedExample() {
  const [step, setStep] = useState(0);
  const current = steps[step];
  return (
    <section id="review" className={styles.review} aria-labelledby="review-title">
      <div className={`wrap ${styles.wrap}`}>
        <h2 id="review-title">Why is the slope 2?</h2>
        <div className={styles.workbench}>
          <div className={styles.plot} data-visual>
            <svg viewBox="0 0 440 320" role="img" aria-label="A line through A at (2, 4) and B at (4, 8). The vertical rise is 4 and the horizontal run is 2.">
              <g stroke="currentColor" strokeOpacity=".16">
                {Array.from({length: 7}, (_, i) => <path key={i} d={`M${52+i*57} 20V284`} />)}
                {Array.from({length: 13}, (_, i) => <path key={i} d={`M52 ${284-i*22}h342`} />)}
              </g>
              <g fill="currentColor" fontSize="13" textAnchor="middle">
                {[0,1,2,3,4,5,6].map(i => <text key={i} x={52+57*i} y="306">{i}</text>)}
                {[2,4,6,8,10,12].map(i => <text key={i} x="34" y={288-i*22}>{i}</text>)}
              </g>
              <path d="M52 20V284H394" fill="none" stroke="currentColor" />
              <path d="M52 284 394 20" fill="none" stroke="currentColor" strokeWidth="3" />
              {step >= 1 && <path className={styles.trace} d="M166 196V108" pathLength="1" />}
              {step >= 2 && <path className={styles.trace} d="M166 108H280" pathLength="1" />}
              <g fill="currentColor" fontSize="15" fontWeight="600">
                <circle cx="166" cy="196" r="6" /><text x="180" y="216">A (2, 4)</text>
                <circle cx="280" cy="108" r="6" /><text x="294" y="128">B (4, 8)</text>
                {step >= 1 && <text x="104" y="157">Rise 4</text>}
                {step >= 2 && <text x="198" y="94">Run 2</text>}
              </g>
            </svg>
            <div className={styles.formula}>{current.formula}</div>
          </div>
          <div className={styles.lesson}>
            <div className={styles.stepTrack} aria-hidden="true">{steps.map((s,i) => <span key={s.title} data-active={i <= step} />)}</div>
            <div aria-live="polite" aria-atomic="true">
              <p>English & Burmese · Step {step + 1} of {steps.length}</p>
              <h3>{current.title}</h3>
              <p>{current.body}</p>
              <p lang="my">{current.my}</p>
            </div>
            <div className={styles.controls}>
              <button type="button" disabled={!step} onClick={() => setStep(step - 1)} aria-label="Previous step">←</button>
              <button type="button" className={styles.button} onClick={() => setStep((step + 1) % steps.length)}>
                {step === steps.length - 1 ? "Start again" : "Next step"} <span aria-hidden="true">{step === steps.length - 1 ? "↺" : "→"}</span>
              </button>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
