"use client";

import { useRef, useState } from "react";
import { SubjectShelf } from "./SubjectShelf";
import styles from "@/app/landing.module.css";

const examples = [
  {
    subject: "Math",
    topic: "Unit rates",
    feedback: ["$24 pays for 80 flyers at this rate.", "$28 falls short. Each extra group of 10 costs $3.", "", "$36 buys twice as many flyers as $18, which is 120 flyers."],
    prompt: "A print shop charges $18 for 60 flyers. At the same rate, how much would 100 flyers cost?",
    options: ["$24", "$28", "$30", "$36"],
    answer: 2,
    why: "Divide $18 by 60 to find the cost of one flyer. Each costs $0.30, so 100 flyers cost $30.",
  },
  {
    subject: "Language Arts",
    topic: "Transitions",
    feedback: ["", "“Therefore” introduces a result. Arriving early was unexpected.", "“Similarly” compares two things that are alike.", "“For example” introduces an illustration of an idea."],
    prompt: "Which transition best connects these ideas? “The bus was late. ___, we arrived before the doors opened.”",
    options: ["However", "Therefore", "Similarly", "For example"],
    answer: 0,
    why: "A late bus usually means a late arrival. “However” signals the contrast between what you expect and what happened.",
  },
  {
    subject: "Science",
    topic: "Experiments",
    feedback: ["Changing the soil tests the effect of soil type.", "", "Changing the water would test a different variable.", "Pot size can affect growth independently of light."],
    prompt: "A student tests how light affects plant growth. Which factor should change between the two groups of plants?",
    options: ["Soil type", "Hours of light", "Amount of water", "Pot size"],
    answer: 1,
    why: "Vary only the hours of light. Keeping soil, water and pot size the same helps isolate the effect of light.",
  },
  {
    subject: "Social Studies",
    topic: "Primary sources",
    feedback: ["A recent textbook summarizes earlier records.", "A film based on an event can recreate it years later.", "A historian’s podcast interprets evidence about the meeting.", ""],
    prompt: "Which source gives a firsthand account of a town meeting held in 1932?",
    options: ["A recent history textbook", "A film based on the meeting", "A historian’s podcast", "A diary entry by an attendee"],
    answer: 3,
    why: "An attendee recorded what they personally saw and heard. That makes their diary a primary source.",
  },
];

export function SampleQuestion() {
  const [index, setIndex] = useState(0);
  const [choice, setChoice] = useState<number>();
  const [checked, setChecked] = useState(false);
  const prompt = useRef<HTMLLegendElement>(null);
  const item = examples[index];
  function chooseSubject(next: number) {
    setIndex(next);
    setChoice(undefined);
    setChecked(false);
  }

  function restartQuestion(next: number) {
    chooseSubject(next);
    requestAnimationFrame(() => {
      prompt.current?.focus({ preventScroll: true });
      prompt.current?.scrollIntoView({ block: "nearest" });
    });
  }

  return (
    <>
      <SubjectShelf subjects={examples} onPick={chooseSubject} />
      <section tabIndex={-1} id="practice" className={styles.practice} aria-labelledby="practice-title">
        <div className={`wrap ${styles.wrap}`}>
          <div>
            <h2 id="practice-title">Try a question.</h2>
            <p>Choose an answer, then select “Check answer” to see the explanation.</p>
            <div className={styles.subjects} role="group" aria-label="Practice subject">
              {examples.map(({ subject }, i) => (
                <button key={subject} type="button" aria-pressed={index === i} onClick={() => chooseSubject(i)}>
                  {subject} <span aria-hidden="true">↗</span>
                </button>
              ))}
            </div>
          </div>
          <form className={styles.quiz} data-visual onSubmit={event => {
            event.preventDefault();
            if (checked) restartQuestion((index + 1) % examples.length);
            else if (choice !== undefined) setChecked(true);
          }}>
            <fieldset disabled={checked}>
              <legend ref={prompt} tabIndex={-1}><span className={styles.quizTopic}>{item.subject} · {item.topic}</span>{item.prompt}</legend>
              {item.options.map((option, i) => (
                <label key={option} data-result={checked && i === item.answer ? "correct" : checked && choice === i ? "wrong" : undefined}>
                  <input type="radio" name="answer" checked={choice === i} onChange={() => setChoice(i)} />
                  {option}
                  {checked && i === item.answer && <b aria-hidden="true">✓</b>}
                </label>
              ))}
            </fieldset>
            <div role="status">
              {checked && <p><strong>{choice === item.answer ? "Correct. " : "The answer is " + item.options[item.answer] + ". "}</strong>{item.why}</p>}
            </div>
            {checked && choice !== undefined && choice !== item.answer && (
              <div className={styles.correction}>
                <strong>Why {item.options[choice]} doesn’t work</strong>
                <p>{item.feedback[choice]}</p>
                <button type="button" onClick={() => restartQuestion(index)}>Retry question</button>
                {index === 0 && <a href="#lesson">Study unit rates ↓</a>}
              </div>
            )}
            <button className={styles.button} disabled={choice === undefined}>{checked ? "Next subject" : "Check answer"}</button>
          </form>
        </div>
      </section>
      <MistakeReview />
    </>
  );
}

const ridePrices = [
  ["$0.67", "You divided rides by dollars. That tells you how many rides a dollar buys. Reverse the order to find dollars per ride."],
  ["$1.50", "Correct. Dividing $12 by 8 gives $1.50 per ride. Multiply by 8 to check that you get $12."],
  ["$4.00", "Subtracting 8 from 12 mixes rides and dollars. Divide the total cost among 8 rides instead."],
];

function MistakeReview() {
  const [pick, setPick] = useState<number>();
  return (
    <section id="lesson" className={styles.followup}>
      <div className={styles.wrap}>
        <div>
          <h2>How much is one ride?</h2>
          <p>A unit rate tells you the cost of one item. Try this bus fare problem and you’ll get a hint or an explanation as soon as you choose an answer.</p>
          <details>
            <summary>Show a hint</summary>
            <p>Read “per” as “for one.” For dollars per ride, put dollars on top and rides underneath. Check your result by multiplying it by the number of rides.</p>
          </details>
        </div>
        <div className={styles.quiz}>
          <div className={styles.eyebrow}>GUIDED PRACTICE · UNIT RATES</div>
          <fieldset>
            <legend>A pass covers 8 bus rides for $12. What is the cost per ride?</legend>
            {ridePrices.map(([price], i) => (
              <label key={price} data-result={pick === i ? i === 1 ? "correct" : "wrong" : undefined}>
                <input type="radio" name="ride-price" checked={pick === i} onChange={() => setPick(i)} />
                {price}
              </label>
            ))}
          </fieldset>
          <div role="status">{pick !== undefined && <p>{ridePrices[pick][1]}</p>}</div>
          {pick !== undefined && <button className={styles.button} onClick={() => setPick(undefined)}>Try again</button>}
        </div>
      </div>
    </section>
  );
}

const sampleScores = [138, 168, 153, 142];
const passingScore = 145;

export function StudyGoals() {
  const [scores, setScores] = useState(sampleScores);
  const lowest = Math.min(...scores);
  const focus = examples[scores.indexOf(lowest)];
  const ready = scores.filter(score => score >= passingScore).length;
  return (
    <section id="study" className={styles.study} aria-labelledby="study-title">
      <div>
        <h2 id="study-title">What should you study next?</h2>
        <p>You need at least 145 in each GED subject. Move the sliders to match your practice scores and see which subject to review first.</p>
        <a href="#subjects" className={styles.button}>Choose a subject ↑</a>
      </div>
      <div className={styles.plan}>
        <div className={styles.eyebrow}>PRACTICE SCORES · EXAMPLE</div>
        <div className={styles.readiness} aria-live="polite">
          <strong>{ready} of 4 at 145 or above</strong>
          <p>{lowest < passingScore
            ? `Start with ${focus.subject}. Your practice score is ${passingScore - lowest} ${passingScore - lowest === 1 ? "point" : "points"} short of 145.`
            : "All four meet the practice target. Try a timed test or review your recent mistakes."}</p>
        </div>
        {examples.map(({ subject }, i) => (
          <div className={styles.target} key={subject}>
            <label htmlFor={`score-${i}`}>{subject}</label>
            <strong>{scores[i]}</strong>
            <input id={`score-${i}`} type="range" min="100" max="200" value={scores[i]}
              aria-valuetext={`${scores[i]} points, ${scores[i] < passingScore ? "below" : "at or above"} 145`}
              onChange={event => setScores(scores.map((score, j) => i === j ? event.target.valueAsNumber : score))} />
          </div>
        ))}
        <div className={styles.limits}><span>100</span><span>145 to pass</span><span>200</span></div>
        <button className={styles.reset} onClick={() => setScores(sampleScores)}>Reset example</button>
      </div>
    </section>
  );
}
