"use client";

import { useState, type FormEvent } from "react";
import { confidence, flags, subjects, verdicts, type Entry, type Progress, type Question, type Result } from "./model";
import s from "./review.module.css";

type Props = {
  questions: Question[];
  initial: Progress;
  save: (entry: Entry) => Promise<Progress>;
};

function eventTime() { return performance.now(); }

function download(data: unknown) {
  const url = URL.createObjectURL(new Blob([JSON.stringify(data, null, 2)], { type: "application/json" }));
  const a = document.createElement("a");
  a.href = url;
  a.download = "ged-owner-review-v1.json";
  a.click();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
}

export function Review({ questions, initial, save }: Props) {
  const [progress, setProgress] = useState(initial);
  const [active, setActive] = useState<Question | null>(null);
  const [started, setStarted] = useState(0);
  const [pending, setPending] = useState(false);
  const [error, setError] = useState("");
  const { saved, results } = progress;
  function open(question: Question | null) {
    setActive(question);
    setStarted(eventTime());
    setError("");
    window.scrollTo(0, 0);
    requestAnimationFrame(() => document.getElementById("review-title")?.focus());
  }
  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    if (!active || pending) return;
    const form = new FormData(event.currentTarget);
    const skipped = form.get("choice") === "skip";
    const entry: Entry = {
      id: active.id,
      choice: skipped ? null : Number(form.get("choice")),
      confidence: skipped ? null : form.get("confidence") as Entry["confidence"],
      verdict: form.get("verdict") as Entry["verdict"],
      flags: form.getAll("flags") as Entry["flags"],
      note: String(form.get("note")),
      seconds: Math.max(0, Math.round((eventTime() - started) / 1000)),
    };
    setPending(true);
    try {
      const next = await save(entry);
      setProgress(next);
      open(questions.find(q => q.subject === active.subject && !next.saved.some(r => r.id === q.id)) ?? null);
    } catch {
      setError("Could not confirm the save. Check your connection and sign-in, then try again. Saved answers cannot be overwritten.");
    } finally {
      setPending(false);
    }
  }

  if (active) {
    const set = questions.filter(q => q.subject === active.subject);
    const position = set.indexOf(active) + 1;
    return <form key={active.id} onSubmit={submit}>
      <div className={s.bar}>
        <h1 id="review-title" tabIndex={-1}>{active.subject}</h1>
        <span>{position} / {set.length}</span>
      </div>
      <progress value={position - 1} max={set.length} aria-label="Set progress" />
      <fieldset disabled={pending}>
        <div className={s.card}>
          <p className={s.stem}>{active.stem}</p>
          <Choices question={active} />
        </div>
        <div className={s.card}>
          <fieldset>
            <legend>Would you use this for GED practice?</legend>
            <p>Consider clarity, fairness and usefulness. An easy question can still be useful.</p>
            <div className={s.options}>{verdicts.map(v => <label key={v}>
              <input type="radio" name="verdict" value={v} required />{v}
            </label>)}</div>
          </fieldset>
          <fieldset>
            <legend>Flags (optional)</legend>
            <div className={s.options}>{flags.map(flag => <label key={flag}>
              <input type="checkbox" name="flags" value={flag} />{flag}
            </label>)}</div>
          </fieldset>
          <label htmlFor="note">Notes (optional)</label>
          <textarea id="note" rows={3} name="note" maxLength={1500} placeholder="What would you change, if anything?" />
        </div>
        {error && <p role="alert">{error}</p>}
        <p>Saving locks this response. Returning to sets discards only this unsaved page.</p>
        <footer className={s.bar}>
          <button type="button" onClick={() => open(null)}>Back to sets</button>
          <button className={s.primary}>{pending ? "Saving…" : position === set.length ? "Save & finish set" : "Save & next"}</button>
        </footer>
      </fieldset>
    </form>;
  }

  return <>
    <h1 className={s.title} id="review-title" tabIndex={-1}>{results ? "Review complete" : "Blind question review"}</h1>
    <p>{results ? "These are archived keys and AI judgments. Your feedback stays separate from bank decisions." :
      "Take one subject at a time. Answer as yourself, then judge the question. You can skip the answer and still give feedback. Keys and AI reviews unlock after all four sets."}</p>
    <div className={s.bar}>
      <strong role="status">{saved.length} of {questions.length} saved</strong>
      <span>Untimed</span>
    </div>
    <progress value={saved.length} max={questions.length} aria-label="Overall progress" />
    <div className={s.grid}>{subjects.map((subject, i) => {
      const set = questions.filter(q => q.subject === subject);
      const todo = set.filter(q => !saved.some(r => r.id === q.id));
      return <section className={s.card} key={subject}>
        <small>SET 0{i + 1} · {set.length - todo.length} / {set.length}</small>
        <h2>{subject}</h2>
        {todo.length ? <button className={s.primary} onClick={() => open(todo[0])}>
          {todo.length === set.length ? "Start" : "Resume"} {subject}
        </button> : <strong>✓ Set complete</strong>}
      </section>;
    })}</div>
    <p>Your choice, confidence, feedback and elapsed time are saved on this local server under your admin account. Time includes breaks. Leave personal details out of notes.</p>
    {saved.length > 0 && <button onClick={() => download({ study: "owner-v1", entries: results ?? saved })}>Download responses (JSON)</button>}
    {results && <Summary questions={questions} results={results} />}
  </>;
}

function Choices({ question }: { question: Question }) {
  const [skip, setSkip] = useState(false);
  return <>
    <fieldset>
      <legend>Your answer</legend>
      {question.choices.map((text, i) => <label key={i} className={s.choice}>
        <input type="radio" name="choice" value={i} required onChange={() => setSkip(false)} />
        <strong>{"ABCD"[i]}.</strong> {text}
      </label>)}
      <label className={s.choice}><input type="radio" name="choice" value="skip" required onChange={() => setSkip(true)} />Skip answer</label>
    </fieldset>
    {!skip && <fieldset>
      <legend>How sure are you?</legend>
      <div className={s.options}>{confidence.map(c => <label key={c}>
        <input type="radio" name="confidence" value={c} required />{c}
      </label>)}</div>
    </fieldset>}
  </>;
}

function Summary({ questions, results }: { questions: Question[]; results: Result[] }) {
  const answered = results.filter(r => r.choice !== null);
  return <section className={s.card}>
    <h2>Compare your reviews</h2>
    <p>{answered.filter(r => r.choice === r.answer).length} of {answered.length} answers matched the archived key. {results.length - answered.length} skipped. This is a question review, not a GED score.</p>
    {results.map((r, i) => {
      const q = questions.find(q => q.id === r.id)!;
      return <details key={r.id}>
        <summary>{i + 1}. {q.subject} · You — {r.verdict} · AI — {r.panel}</summary>
        <p className={s.stem}>{q.stem}</p>
        <p>Your answer — {r.choice === null ? "Skipped" : q.choices[r.choice]} {r.confidence && `(${r.confidence})`}</p>
        <p>Archived answer — {q.choices[r.answer]}</p>
        <p>{r.explanation}</p>
        <p>{r.flags.join(" · ")}</p><p>{r.note}</p>
      </details>;
    })}
  </section>;
}
