"use client";

import { useEffect, useState, type FormEvent, type ReactNode } from "react";
import { Modal } from "@/components/Modal";
import {
  DIFFICULTIES, FORMATS, FORMAT_LABELS, PLACEMENTS, STATUS_LABELS, SUBJECTS, SUBJECT_LABELS,
  editorItemDetails, matchingReasons, referenceLink,
  type EditorIdentity, type EditorialItem, type EditorialRow, type PreviewReference, type Skills,
} from "@/lib/gedAdmin";
import { signedFigure, uploadFigure } from "./data";
import styles from "./workspace.module.css";

type EditorProps = {
  initial: EditorialRow;
  teachingDrafts?: unknown;
  actor: EditorIdentity;
  skills: Skills;
  reference?: PreviewReference;
  onSave: (row: EditorialRow) => Promise<EditorialRow>;
  onClose: () => void;
};

export function Field({ label, children, full = false }: { label: string; children: ReactNode; full?: boolean }) {
  return <label className={full ? styles.fullField : styles.field}><span>{label}</span>{children}</label>;
}

const lines = (value: string[]) => value.map((line) => line.trim()).filter(Boolean);

function FigurePreview({ figure }: { figure: NonNullable<EditorialItem["figure"]> }) {
  const [url, setUrl] = useState("");
  const [error, setError] = useState("");
  useEffect(() => {
    let current = true;
    signedFigure(figure.path).then(
      (link) => { if (current) setUrl(link); },
      () => { if (current) setError("The figure preview is unavailable."); },
    );
    return () => { current = false; };
  }, [figure.path]);
  return (
    <figure className={styles.figure}>
      {error ? <p role="status">{error}</p> : url ? (
        // The private asset uses a short-lived signed URL.
        // eslint-disable-next-line @next/next/no-img-element
        <img src={url} alt={figure.description} />
      ) : <p role="status">Loading figure…</p>}
    </figure>
  );
}

function LearnerPreview({ item, label = "Learner preview" }: { item: EditorialItem; label?: string }) {
  return (
    <section className={styles.preview} aria-label={label}>
      <h3>{label}</h3>
      {item.passage.trim() && <blockquote>{item.passage}</blockquote>}
      {item.figure?.path && <FigurePreview key={item.figure.path} figure={item.figure} />}
      {item.missingComponent.trim() && <div className={styles.missing}>{item.missingComponent}</div>}
      <p className={styles.previewPrompt}>{item.prompt.trim() || "Add a prompt to preview the question."}</p>
      {["choice", "dropdown", "select-area"].includes(item.format) && lines(item.choices).length > 0 && (
        <ol>{lines(item.choices).map((choice, index) => <li key={index}>{choice}</li>)}</ol>
      )}
      {item.format === "drag-drop" && <ul>{lines(item.orderOptions).map((option, index) => <li key={index}>{option}</li>)}</ul>}
      {["short", "essay"].includes(item.format) && <div className={styles.answerPlaceholder}>Learner response</div>}
    </section>
  );
}

export function ItemEditor({ initial, teachingDrafts, actor, skills, reference, onSave, onClose }: EditorProps) {
  const [row, setRow] = useState(initial);
  const [working, setWorking] = useState(false);
  const [uploading, setUploading] = useState(false);
  const [error, setError] = useState("");
  const [reviewAnswer, setReviewAnswer] = useState("");
  const [revealed, setRevealed] = useState(false);
  const [confirmClose, setConfirmClose] = useState(false);
  const [regions, setRegions] = useState(initial.item.regions.map((region) => region.join(", ")).join("\n"));
  const item = row.item;
  const draft = item.status === "draft";
  const reviewing = item.status === "in_review";
  const canReview = reviewing && item.authorId !== actor.id;
  const answerMatches = item.format === "essay"
    ? reviewAnswer.trim().length > 0
    : (item.format === "short" ? item.solution.accepted : [item.solution.answer]).includes(reviewAnswer.trim());
  const busy = working || uploading;
  const baseChanged = JSON.stringify(row) !== JSON.stringify(initial) ||
    regions !== initial.item.regions.map((region) => region.join(", ")).join("\n");
  const title = row.revision === 0 ? "New question" : draft ? "Edit draft" : reviewing ? "Review question" : "Question details";

  function edit(update: Partial<EditorialItem>) {
    setRow((current) => ({ ...current, item: { ...current.item, ...update } }));
  }

  function changeSubject(value: string) {
    const subject = SUBJECTS.find((candidate) => candidate === value);
    if (!subject) return;
    setRow((current) => ({
      ...current,
      id: current.id.replace(/^ged\.[^.]+\./, `ged.${subject.toLowerCase()}.`),
      item: { ...current.item, subject, skill: Object.keys(skills[subject])[0] ?? "" },
    }));
  }

  function chooseFormat(value: string) {
    const format = FORMATS.find((candidate) => candidate === value);
    if (format) edit({ format });
  }

  function clearReview() {
    setReviewAnswer("");
    setRevealed(false);
  }

  function close() {
    if (busy) return;
    if (draft && baseChanged && !confirmClose) {
      setConfirmClose(true);
      return;
    }
    onClose();
  }

  async function attach(file: File) {
    setUploading(true);
    setError("");
    try {
      const attachment = await uploadFigure(file);
      setRow((current) => ({
        ...current,
        item: {
          ...current.item,
          figure: { ...attachment, description: current.item.figure?.description ?? "" },
        },
      }));
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : "The figure upload failed.");
    } finally {
      setUploading(false);
    }
  }

  function normalizedDraft() {
    const reasons = Object.fromEntries(wrongChoices.map((choice) =>
      [choice, reasonFor(choice).trim()]).filter(([, reason]) => reason));
    return {
      ...row,
      id: row.id.trim(),
      item: {
        ...item,
        choices: lines(item.choices),
        orderOptions: lines(item.orderOptions),
        regions: regions.split("\n").filter((line) => line.trim()).map(
          (line) => line.split(",").map((part) => part.trim() ? Number(part) : Number.NaN),
        ),
        solution: {
          ...item.solution,
          wrongReasons: Object.keys(reasons).length ? reasons : undefined,
          answer: item.solution.answer.trim(), accepted: lines(item.solution.accepted),
        },
        variantGroup: item.variantGroup.trim(),
        passageGroup: item.passageGroup.trim(),
        referenceUrl: item.referenceUrl.trim(),
      },
    };
  }

  async function persist(update: EditorialRow) {
    setWorking(true);
    setError("");
    try {
      const saved = await onSave(update);
      clearReview();
      onClose();
      return saved;
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : "The question could not be saved.");
    } finally {
      setWorking(false);
    }
  }

  function draftForSave() {
    const update = normalizedDraft();
    if (!new RegExp(`^ged\\.${item.subject.toLowerCase()}\\.[a-z0-9]+([-.][a-z0-9]+)*$`).test(update.id)) {
      setError(`Use a question ID beginning with ged.${item.subject.toLowerCase()}.`);
      return;
    }
    if (update.item.regions.some((region) => region.length !== 4 || region.some((coordinate) => !Number.isFinite(coordinate)))) {
      setError("Enter four numeric coordinates on each selection rectangle line.");
      return;
    }
    return update;
  }

  function saveDraft(event: FormEvent) {
    event.preventDefault();
    const update = draftForSave();
    if (update) void persist(update);
  }

  function submitReview() {
    const update = draftForSave();
    if (!update) return;
    const issues = editorItemDetails(update, skills);
    if (issues.length > 0) {
      setError(issues.join(" "));
      return;
    }
    void persist({ ...update, item: { ...update.item, status: "in_review" } });
  }

  function changeStatus(status: "draft" | "retired") {
    void persist({ ...initial, item: { ...initial.item, status, reviewerId: null, reviewer: null, independentAnswer: null } });
  }

  function approve() {
    if (!canReview || !revealed || !answerMatches) return;
    const issues = editorItemDetails(row, skills);
    if (issues.length > 0) {
      setError(issues.join(" "));
      return;
    }
    void persist({
      ...row,
      item: { ...item, status: "approved", reviewerId: actor.id, reviewer: actor.label, independentAnswer: reviewAnswer.trim() },
    });
  }

  const choiceFormat = ["choice", "dropdown", "select-area"].includes(item.format);
  const wrongChoices = choiceFormat && lines(item.choices).includes(item.solution.answer.trim())
    ? [...new Set(lines(item.choices))].filter((choice) => choice !== item.solution.answer.trim()) : [];
  const reasonFor = (choice: string) => {
    const reasons = item.solution.wrongReasons;
    return reasons && Object.hasOwn(reasons, choice) ? reasons[choice] : "";
  };
  const suggestions = draft && !item.solution.wrongReasons && matchingReasons(row, teachingDrafts);
  const url = referenceLink(item.referenceUrl);

  return (
    <Modal
      title={title} onClose={close} closeLabel="Close"
      maxWidthClass="max-w-6xl"
      footer={
        <div className={styles.modalButtons}>
          {confirmClose ? <>
            <span>Discard unsaved changes?</span>
            <button onClick={() => setConfirmClose(false)} type="button">Keep editing</button>
            <button className={styles.primary} onClick={onClose} type="button">Discard changes</button>
          </> : draft ? <>
            <button type="button" onClick={close} disabled={busy}>Cancel</button>
            {row.revision > 0 && <>
              <button type="button" onClick={() => changeStatus("retired")} disabled={busy || baseChanged}>Retire item</button>
              <button type="button" onClick={submitReview} disabled={busy}>Send to review</button>
            </>}
            <button className={styles.primary} form="ged-item-form" type="submit" disabled={busy}>
              {working ? "Saving…" : "Save draft"}
            </button>
          </> : <>
            {item.status !== "retired" && (
              <button type="button" onClick={() => changeStatus("retired")} disabled={busy}>Retire item</button>
            )}
            <button type="button" onClick={() => changeStatus("draft")} disabled={busy}>Reopen draft</button>
            {canReview && revealed && answerMatches && item.placement !== "reserve" && (
              <span>Approval makes this question available to learners online.</span>
            )}
            {canReview && revealed && answerMatches && (
              <button type="button" className={styles.primary} onClick={approve} disabled={busy}>Approve item</button>
            )}
          </>}
        </div>
      }
    >
      {reference && (
        <p className={styles.notice}>{SUBJECT_LABELS[reference.subject]} · prototype question {reference.number} · PDF page {reference.questionPage}</p>
      )}
      {error && <p className={styles.error} role="alert">{error}</p>}
      <div className={styles.editorLayout}>
        {draft ? (
          <form className={styles.editorForm} id="ged-item-form" onSubmit={saveDraft}>
            <fieldset className={styles.formGrid} disabled={busy}>
              <legend>Classification</legend>
              <Field label="Subject">
                <select value={item.subject} onChange={(e) => changeSubject(e.target.value)} disabled={row.revision > 0 || Boolean(reference)}>
                  {SUBJECTS.map((subject) => <option key={subject} value={subject}>{SUBJECT_LABELS[subject]}</option>)}
                </select>
              </Field>
              <Field label="Skill">
                <select value={item.skill} onChange={(e) => edit({ skill: e.target.value })}>
                  {Object.entries(skills[item.subject]).map(([key, name]) => <option key={key} value={key}>{name} · {key}</option>)}
                </select>
              </Field>
              <Field label="Response format">
                <select value={item.format} onChange={(e) => chooseFormat(e.target.value)}>
                  {FORMATS.map((format) => <option value={format} key={format}>{FORMAT_LABELS[format]}</option>)}
                </select>
              </Field>
              <Field label="Difficulty (optional)">
                <select value={item.difficulty ?? ""} onChange={(e) => {
                  const difficulty = DIFFICULTIES.find((value) => value === e.target.value);
                  edit({ difficulty });
                }}>
                  <option value="">Unspecified</option>
                  {DIFFICULTIES.map((difficulty) => <option value={difficulty} key={difficulty}>{difficulty}</option>)}
                </select>
              </Field>
              <Field label="Placement">
                <select value={item.placement} onChange={(e) => {
                  const placement = PLACEMENTS.find((value) => value === e.target.value);
                  if (placement) edit({ placement });
                }}>
                  {PLACEMENTS.map((placement) => <option value={placement} key={placement}>{placement}</option>)}
                </select>
              </Field>
              <Field label="Expected seconds">
                <input type="number" min="1" value={item.expectedSeconds || ""} onChange={(e) => edit({ expectedSeconds: Number(e.target.value) || 0 })} />
              </Field>
              <Field label="Question ID" full>
                <input value={row.id} readOnly={row.revision > 0} onChange={(e) => setRow({ ...row, id: e.target.value })} />
              </Field>
              <Field label="Variant group">
                <input value={item.variantGroup} onChange={(e) => edit({ variantGroup: e.target.value })} />
              </Field>
              <Field label="Passage group">
                <input value={item.passageGroup} onChange={(e) => edit({ passageGroup: e.target.value })} />
              </Field>
            </fieldset>

            <fieldset className={styles.formGrid} disabled={busy}>
              <legend>Question</legend>
              <Field label="Prompt" full><textarea rows={4} value={item.prompt} onChange={(e) => edit({ prompt: e.target.value })} /></Field>
              {choiceFormat && <Field label="Choices (one per line)" full>
                <textarea rows={4} value={item.choices.join("\n")} onChange={(e) => edit({ choices: e.target.value.split("\n") })} />
              </Field>}
              {item.format === "drag-drop" && <Field label="Reorderable options (one per line)" full>
                <textarea rows={4} value={item.orderOptions.join("\n")} onChange={(e) => edit({ orderOptions: e.target.value.split("\n") })} />
              </Field>}
              {item.format === "select-area" && <Field label="Selection rectangles (x, y, width, height per line, from 0 to 1)" full>
                <textarea rows={4} value={regions} onChange={(e) => setRegions(e.target.value)} />
              </Field>}
              <Field label={item.format === "essay" ? "Model response" : "Answer key"} full>
                <textarea rows={2} value={item.solution.answer} onChange={(e) => edit({ solution: { ...item.solution, answer: e.target.value } })} />
              </Field>
              {item.format === "short" && <Field label="Accepted answers (one per line)" full>
                <textarea rows={3} value={item.solution.accepted.join("\n")} onChange={(e) => edit({ solution: { ...item.solution, accepted: e.target.value.split("\n") } })} />
              </Field>}
              <Field label="Worked explanation" full>
                <textarea rows={4} value={item.solution.explanation} onChange={(e) => edit({ solution: { ...item.solution, explanation: e.target.value } })} />
              </Field>
              {suggestions && <button type="button" onClick={() => edit({
                solution: { ...item.solution, wrongReasons: suggestions },
              })}>Apply draft explanations</button>}
              {wrongChoices.map((choice) => (
                <Field key={choice} label={`Why “${choice}” is incorrect`} full>
                  <textarea rows={2} value={reasonFor(choice)} onChange={(e) => edit({
                    solution: { ...item.solution, wrongReasons: { ...item.solution.wrongReasons, [choice]: e.target.value } },
                  })} />
                </Field>
              ))}
            </fieldset>

            <fieldset className={styles.formGrid} disabled={busy}>
              <legend>References</legend>
              <Field label="Passage" full><textarea rows={4} value={item.passage} onChange={(e) => edit({ passage: e.target.value })} /></Field>
              <Field label="Source or permission URL" full>
                <input type="url" value={item.referenceUrl} onChange={(e) => edit({ referenceUrl: e.target.value })} />
              </Field>
              <Field label={uploading ? "Uploading figure…" : "Upload PNG figure"} full>
                <input type="file" accept="image/png" onChange={(e) => {
                  const file = e.target.files?.[0];
                  if (file) void attach(file);
                }} />
              </Field>
              {item.figure && <>
                <Field label="Figure description" full>
                  <textarea rows={2} value={item.figure.description} onChange={(e) => {
                    if (item.figure) edit({ figure: { ...item.figure, description: e.target.value } });
                  }} />
                </Field>
                <button type="button" onClick={() => edit({ figure: null })}>Remove figure from draft</button>
              </>}
              <Field label="Missing component" full>
                <input value={item.missingComponent} onChange={(e) => edit({ missingComponent: e.target.value })} />
              </Field>
              <Field label="Editorial notes" full>
                <textarea rows={3} value={item.notes} onChange={(e) => edit({ notes: e.target.value })} />
              </Field>
            </fieldset>
          </form>
        ) : (
          <div className={styles.editorForm}>
            <section className={styles.reviewBox}>
              <h3>{STATUS_LABELS[item.status]}</h3>
              <p>{SUBJECT_LABELS[item.subject]} · {FORMAT_LABELS[item.format]} · {row.id}</p>
              <p>Authored by {item.author}</p>
              {item.reviewer && <p>Reviewed by {item.reviewer}</p>}
              {url && <a href={url} target="_blank" rel="noreferrer">Open reference source ↗</a>}
              {item.notes.trim() && <p>{item.notes}</p>}
              {reviewing && !canReview && <p>Another editor must solve and approve this question.</p>}
              {canReview && (
                <>
                  <Field label="Solve the question before opening the key">
                    <textarea value={reviewAnswer} readOnly={revealed} onChange={(e) => setReviewAnswer(e.target.value)} rows={3} />
                  </Field>
                  {!revealed && <button type="button" onClick={() => setRevealed(true)} disabled={!reviewAnswer.trim()}>Compare with key</button>}
                </>
              )}
              {(revealed || item.status === "approved") && (
                <div className={styles.key}>
                  <p><strong>Answer key</strong> {item.solution.answer}</p>
                  <p>{item.solution.explanation}</p>
                  {wrongChoices.map((choice) => reasonFor(choice) && (
                    <p key={choice}><strong>{choice}</strong> {reasonFor(choice)}</p>
                  ))}
                  {canReview && <p role="status">{answerMatches ? "Your response matches the review rules." : "The independent answer and key disagree. Reopen the draft to resolve it."}</p>}
                </div>
              )}
            </section>
          </div>
        )}
        <LearnerPreview item={item} />
      </div>
    </Modal>
  );
}
