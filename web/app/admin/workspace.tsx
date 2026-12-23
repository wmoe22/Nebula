"use client";

import { NebulaLogo } from "@/components/NebulaLogo";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { useEffect, useRef, useState, type FormEvent } from "react";
import { Modal } from "@/components/Modal";
import {
  FORMAT_LABELS, STATUS_LABELS, SUBJECTS, SUBJECT_LABELS, editorItemDetails, emptySpecification,
  exportItem, freshItem, matchingReasons, parseDraftBatch, type EditorialRow, type EditorIdentity, type PreviewReference,
  type Skills, type SpecificationRow, type Subject,
} from "@/lib/gedAdmin";
import { getSupabaseClient } from "@/lib/supabase";
import { exportFigure, getEditor, insertDraftBatch, loadEditorialRows, loadSpecifications, saveEditorialRow, saveSpecification } from "./data";
import { Field, ItemEditor } from "./item-editor";
import styles from "./workspace.module.css";

const NAVIGATION = [
  { id: "blueprint", label: "Blueprint" },
  { id: "bank", label: "Question bank" },
  { id: "references", label: "Missing references" },
  { id: "review", label: "Review queue" },
] as const;
type Section = (typeof NAVIGATION)[number]["id"];
type WorkspaceData = {
  actor: EditorIdentity;
  rows: EditorialRow[];
  specs: SpecificationRow[];
};
type LoadState =
  | { kind: "loading" }
  | { kind: "error"; message: string }
  | { kind: "ready"; data: WorkspaceData };
type EditorState =
  | { kind: "item"; row: EditorialRow }
  | { kind: "spec"; row: SpecificationRow; title: string }
  | { kind: "export" }
  | { kind: "import" };

function saveDownload(blob: Blob, name: string) {
  const url = URL.createObjectURL(blob);
  const link = document.createElement("a");
  link.href = url;
  link.download = name;
  link.click();
  window.setTimeout(() => URL.revokeObjectURL(url), 30_000);
}

export function GedWorkspace({ skills, references }: { skills: Skills; references: PreviewReference[] }) {
  const router = useRouter();
  const [loading, setLoading] = useState<LoadState>({ kind: "loading" });
  const [reload, setReload] = useState(0);

  useEffect(() => {
    const controller = new AbortController();
    Promise.all([getEditor(), loadEditorialRows(controller.signal), loadSpecifications(controller.signal)])
      .then(([actor, rows, specs]) => {
        if (!controller.signal.aborted) setLoading({ kind: "ready", data: { actor, rows, specs } });
      })
      .catch((reason: unknown) => {
        if (!controller.signal.aborted) {
          setLoading({ kind: "error", message: reason instanceof Error ? reason.message : "Could not load the GED workspace." });
        }
      });
    return () => controller.abort();
  }, [reload]);

  function retry() {
    setLoading({ kind: "loading" });
    setReload((revision) => revision + 1);
  }

  async function signOut() {
    const { error } = await getSupabaseClient().auth.signOut();
    if (error) {
      setLoading({ kind: "error", message: error.message });
      return;
    }
    router.replace("/admin/login");
  }

  return (
    <div className={styles.workspace} lang="en">
      <a className={styles.skip} href="#ged-main">Skip to content</a>
      {loading.kind === "ready" ? (
        <EditorialWorkspace initial={loading.data} skills={skills} references={references} onSignOut={signOut} />
      ) : (
        <div className={styles.pending}>
          <h1>GED Prep Admin</h1>
          {loading.kind === "error" ? (
            <>
              <p role="alert">{loading.message}</p>
              <div className={styles.actions}>
                <button type="button" className={styles.primary} onClick={retry}>Retry</button>
          <Link href="/admin/calibration">Blind review</Link>
                <Link href="/admin/jlpt">JLPT console</Link>
                <button type="button" onClick={signOut}>Sign out</button>
              </div>
            </>
          ) : <p role="status">Loading question bank…</p>}
        </div>
      )}
    </div>
  );
}

function EditorialWorkspace({
  initial, skills, references, onSignOut,
}: {
  initial: WorkspaceData;
  skills: Skills;
  references: PreviewReference[];
  onSignOut: () => Promise<void>;
}) {
  const { actor } = initial;
  const [rows, setRows] = useState(initial.rows);
  const [specs, setSpecs] = useState(initial.specs);
  const [selected, setSelected] = useState<Section>("blueprint");
  const [subject, setSubject] = useState<Subject | "all">("all");
  const [query, setQuery] = useState("");
  const [page, setPage] = useState(0);
  const [status, setStatus] = useState<"all" | keyof typeof STATUS_LABELS>("all");
  const [editor, setEditor] = useState<EditorState | null>(null);
  const [teachingDrafts, setTeachingDrafts] = useState<unknown>(null);
  const teachingFile = useRef<HTMLInputElement>(null);

  async function loadTeachingDrafts(file: File) {
    try {
      const parsed: unknown = JSON.parse(await file.text());
      const count = rows.filter(row => matchingReasons(row, parsed)).length;
      setTeachingDrafts(count ? parsed : null);
      setNotice(`${count} matching questions. Open a draft to apply explanations. No questions have been saved.`);
    } catch {
      setTeachingDrafts(null);
      setNotice("Choose a valid teaching drafts JSON file.");
    }
  }

  const [notice, setNotice] = useState("");
  const heading = useRef<HTMLHeadingElement>(null);
  const current = NAVIGATION.find(({ id }) => id === selected)?.label;
  const reviewItems = rows.filter(({ item }) => item.status === "in_review");
  const approved = rows.filter(({ item }) => item.status === "approved");
  const byReference = new Map(rows.filter(({ source_key }) => source_key).map((row) => [row.source_key, row]));
  const openReferences = references.filter(({ key }) => {
    const status = byReference.get(key)?.item.status;
    return status !== "approved" && status !== "retired";
  });
  const visibleSubjects = subject === "all" ? SUBJECTS : [subject];
  const needle = query.trim().toLowerCase();
  const bank = rows.filter((row) => (subject === "all" || row.item.subject === subject)
    && (status === "all" || row.item.status === status)
    && (!needle || `${row.id} ${row.item.prompt} ${row.item.skill}`.toLowerCase().includes(needle)));
  const visibleReferences = references.filter((reference) => subject === "all" || reference.subject === subject);

  function openSection(section: Section) {
    setPage(0);
    setSelected(section);
    setNotice("");
    requestAnimationFrame(() => heading.current?.focus());
  }

  function newQuestion(reference?: PreviewReference) {
    const type = reference?.subject ?? (subject === "all" ? "math" : subject);
    const id = `ged.${type.toLowerCase()}.${crypto.randomUUID()}`;
    const item = freshItem(actor, type, skills);
    setEditor({
      kind: "item",
      row: {
        id, revision: 0, source_key: reference?.key ?? null,
        item: { ...item, variantGroup: id, missingComponent: reference?.component ?? "" },
      },
    });
  }

  function openItem(row: EditorialRow) {
    setNotice("");
    setEditor({ kind: "item", row });
  }

  function openSpec(subject: Subject, skill: string, label: string) {
    const id = `${subject}/${skill}`;
    setEditor({
      kind: "spec", title: label,
      row: specs.find((spec) => spec.id === id) ?? { id, revision: 0, spec: emptySpecification() },
    });
  }

  async function saveItem(row: EditorialRow) {
    const saved = await saveEditorialRow(row);
    setRows((current) => [...current.filter((existing) => existing.id !== saved.id), saved]
      .sort((first, second) => first.id.localeCompare(second.id)));
    setNotice(saved.item.status === "draft" ? "Draft saved." : `Question ${STATUS_LABELS[saved.item.status].toLowerCase()}.`);
    return saved;
  }

  async function saveSpec(row: SpecificationRow) {
    const saved = await saveSpecification(row);
    setSpecs((current) => [...current.filter((existing) => existing.id !== saved.id), saved]);
    setNotice("Blueprint specification saved.");
    setEditor(null);
  }

  const descriptions: Record<Section, string> = {
    blueprint: "Set targets and item-writing rules by skill. Track the approved questions available for practice and reserved tests.",
    bank: "Write and edit original GED questions, answer keys, and worked explanations.",
    references: "Replace incomplete prototype questions with original material, or retire them from the queue.",
    review: "Solve a draft before comparing the key. Another editor must approve the question.",
  };
  const stats = [
    [rows.filter(({ item }) => item.status === "draft").length, "Draft questions"],
    [reviewItems.length, "Awaiting review"],
    [approved.length, "Approved questions"],
    [openReferences.length, "Missing references"],
  ] as const;

  return (
    <div className={styles.layout}>
      <aside className={styles.sidebar}>
        <div className={styles.brand}>
          <NebulaLogo className={styles.mark} alt="Nebula" size={52} />
          <div><strong>GED Prep</strong><small>Content admin</small></div>
        </div>
        <nav aria-label="Content workspace" className={styles.navigation}>
          {NAVIGATION.map(({ id, label }) => (
            <button key={id} type="button" aria-current={id === selected ? "page" : undefined} onClick={() => openSection(id)}>
              {label}
              {id === "review" && reviewItems.length > 0 && <span>{reviewItems.length}</span>}
            </button>
          ))}
        </nav>
        <div className={styles.account}>
          <p title={actor.label}>{actor.label}</p>
          <Link href="/admin/calibration">Blind review</Link>
          <Link href="/admin/jlpt">JLPT console <span aria-hidden="true">↗</span></Link>
          <button type="button" onClick={onSignOut}>Sign out</button>
        </div>
      </aside>
      <main id="ged-main" className={styles.main}>
        <header className={styles.pageHeader}>
          <div>
            <h1 ref={heading} tabIndex={-1}>{current}</h1>
            <p>{descriptions[selected]}</p>
          </div>
          <div className={styles.actions}>
            {selected === "blueprint" && specs.length > 0 && (
              <button type="button" onClick={() => saveDownload(
                new Blob([JSON.stringify(specs, null, 2)], { type: "application/json" }),
                "ged-blueprint.json",
              )}>Export specifications</button>
            )}
            {selected === "bank" && (
              <>
                <input hidden ref={teachingFile} type="file" accept=".json" aria-label="Teaching drafts file"
                  onChange={(event) => {
                    const file = event.target.files?.[0];
                    event.target.value = "";
                    if (file) void loadTeachingDrafts(file);
                  }} />
                <button type="button" onClick={() => teachingFile.current?.click()}>Load explanations</button>
                <button type="button" onClick={() => setEditor({ kind: "import" })}>Import drafts</button>
                <button type="button" onClick={() => setEditor({ kind: "export" })}>Export approved</button>
                <button className={styles.primary} type="button" onClick={() => newQuestion()}>New question</button>
              </>
            )}
          </div>
        </header>
        {notice && <p role="status" className={styles.notice}>{notice}</p>}

        {selected === "blueprint" && <div className={styles.stats} aria-label="Question bank status">
          {stats.map(([value, label]) => <div key={label}><strong>{value}</strong><span>{label}</span></div>)}
        </div>}
        <div className={styles.filters}>
          <Field label="Subject">
            <select aria-label="Filter by subject" value={subject} onChange={(e) => {
              setPage(0);
              setSubject(SUBJECTS.find((value) => value === e.target.value) ?? "all");
            }}>
              <option value="all">All subjects</option>
              {SUBJECTS.map((value) => <option value={value} key={value}>{SUBJECT_LABELS[value]}</option>)}
            </select>
          </Field>
          {selected === "bank" && <>
            <Field label="Status"><select value={status} onChange={(e) => {
              const value = e.target.value;
              setPage(0);
              if (value === "draft" || value === "in_review" || value === "approved" || value === "retired") setStatus(value);
              else setStatus("all");
            }}>
              <option value="all">All statuses</option>
              {Object.entries(STATUS_LABELS).map(([value, label]) => <option value={value} key={value}>{label}</option>)}
            </select></Field>
            <Field label="Search questions"><input type="search" value={query} onChange={(e) => { setPage(0); setQuery(e.target.value); }} /></Field>
          </>}
        </div>

        {selected === "blueprint" && (
          <div className={styles.subjectGroups}>
            {visibleSubjects.map((value) => (
              <section className={styles.panel} key={value} aria-label={SUBJECT_LABELS[value]}>
                <header className={styles.panelHeader}><h2>{SUBJECT_LABELS[value]}</h2></header>
                <div className={styles.tableScroll}>
                  <table className={styles.coverage}>
                    <thead><tr><th scope="col">Skill</th><th scope="col">Practice</th><th scope="col">Reserved</th><th scope="col">Drafts</th><th scope="col"><span className={styles.srOnly}>Specification</span></th></tr></thead>
                    <tbody>
                      {Object.entries(skills[value]).map(([key, title]) => {
                        const scoped = rows.filter(({ item }) => item.subject === value && item.skill === key);
                        const practice = scoped.filter(({ item }) => item.status === "approved" && item.placement === "practice").length;
                        const reserve = scoped.filter(({ item }) => item.status === "approved" && item.placement === "reserve").length;
                        const drafts = scoped.filter(({ item }) => item.status === "draft" || item.status === "in_review").length;
                        const spec = specs.find((record) => record.id === `${value}/${key}`);
                        return <tr key={key}>
                          <th scope="row">{title}<small>{key}</small></th>
                          <td>{spec?.spec.practiceTarget ? `${practice} / ${spec.spec.practiceTarget}` : practice}</td>
                          <td>{spec?.spec.reserveTarget ? `${reserve} / ${spec.spec.reserveTarget}` : reserve}</td>
                          <td>{drafts}</td>
                          <td><button type="button" aria-label={`Edit specification for ${key}`} onClick={() => openSpec(value, key, title)}>Edit spec</button></td>
                        </tr>;
                      })}
                    </tbody>
                  </table>
                </div>
              </section>
            ))}
          </div>
        )}
        {selected === "bank" && (
          <QuestionList rows={bank} empty={rows.length === 0 ? "Create a question to start the bank." : "No questions match these filters."} onOpen={openItem} page={page} onPage={setPage} />
        )}
        {selected === "review" && (
          <QuestionList rows={reviewItems.filter(({ item }) => subject === "all" || item.subject === subject)}
            empty="No questions are awaiting review for this selection." onOpen={openItem} page={page} onPage={setPage} />
        )}
        {selected === "references" && (
          <section className={styles.panel} aria-label="Prototype reference checklist">
            <div className={styles.panelHeader}><h2>Prototype reference checklist</h2><p>{openReferences.length} unresolved of {references.length}</p></div>
            {visibleReferences.length === 0 ? <p className={styles.empty}>No incomplete prototype questions for this subject.</p> : (
              <ul className={styles.referenceList}>
                {visibleReferences.map((reference) => {
                  const row = byReference.get(reference.key);
                  return <li key={reference.key}>
                    <div>
                      <p className={styles.rowTitle}>{reference.component}</p>
                      <p className={styles.rowMeta}>{SUBJECT_LABELS[reference.subject]} · Question {reference.number} · PDF page {reference.questionPage}</p>
                    </div>
                    <span className={styles.tag} data-status={row?.item.status ?? "missing"}>{row ? STATUS_LABELS[row.item.status] : "Missing"}</span>
                    <button type="button" onClick={() => row ? openItem(row) : newQuestion(reference)}>
                      {row ? "Open item" : "Create replacement"}
                    </button>
                  </li>;
                })}
              </ul>
            )}
          </section>
        )}
      </main>
      {editor?.kind === "item" && <ItemEditor
        key={editor.row.id} initial={editor.row} teachingDrafts={teachingDrafts} actor={actor} skills={skills}
        reference={references.find(({ key }) => key === editor.row.source_key)}
        onSave={saveItem} onClose={() => setEditor(null)}
      />}
      {editor?.kind === "spec" && <SpecificationEditor
        key={editor.row.id} initial={editor.row} title={editor.title}
        onSave={saveSpec} onClose={() => setEditor(null)}
      />}
      {editor?.kind === "export" && <ExportModal approved={approved} skills={skills} onClose={() => setEditor(null)} />}
      {editor?.kind === "import" && <ImportModal actor={actor} skills={skills}
        onClose={() => setEditor(null)}
        onImport={(imported) => {
          setRows((current) => [...current, ...imported].sort((first, second) => first.id.localeCompare(second.id)));
          setNotice(`${imported.length} ${imported.length === 1 ? "draft" : "drafts"} imported.`);
          setEditor(null);
        }}
      />}
    </div>
  );
}

function QuestionList({ rows, empty, onOpen, page, onPage }: {
  rows: EditorialRow[];
  empty: string;
  onOpen: (row: EditorialRow) => void;
  page: number;
  onPage: (page: number) => void;
}) {
  if (rows.length === 0) return <p className={`${styles.panel} ${styles.empty}`}>{empty}</p>;
  const size = 25;
  const currentPage = Math.min(page, Math.ceil(rows.length / size) - 1);
  const start = currentPage * size;
  return (
    <div className={styles.panel}>
      <ul className={styles.referenceList}>
      {rows.slice(start, start + size).map((row) => <li key={row.id}>
        <div><p className={styles.rowTitle}>{row.item.prompt || "Untitled question"}</p>
          <p className={styles.rowMeta}>{SUBJECT_LABELS[row.item.subject]} · {FORMAT_LABELS[row.item.format]} · {row.id}</p>
          {row.item.missingComponent && <p className={styles.questionMissing}>{row.item.missingComponent}</p>}
        </div>
        <span className={styles.tag} data-status={row.item.status}>{STATUS_LABELS[row.item.status]}</span>
        <button type="button" onClick={() => onOpen(row)}>Open item</button>
      </li>)}
      </ul>
      {rows.length > size && <nav className={styles.pagination} aria-label="Question pages">
        <span>{start + 1}–{Math.min(start + size, rows.length)} of {rows.length}</span>
        <button type="button" disabled={start === 0} onClick={() => onPage(currentPage - 1)}>Previous</button>
        <button type="button" disabled={start + size >= rows.length} onClick={() => onPage(currentPage + 1)}>Next</button>
      </nav>}
    </div>
  );
}

function SpecificationEditor({ initial, title, onSave, onClose }: {
  initial: SpecificationRow;
  title: string;
  onSave: (row: SpecificationRow) => Promise<void>;
  onClose: () => void;
}) {
  const [spec, setSpec] = useState(initial.spec);
  const [working, setWorking] = useState(false);
  const [error, setError] = useState("");
  async function submit(event: FormEvent) {
    event.preventDefault();
    setWorking(true);
    setError("");
    try {
      await onSave({ ...initial, spec });
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : "Could not save the specification.");
    } finally {
      setWorking(false);
    }
  }
  return (
    <Modal title={title} onClose={() => { if (!working) onClose(); }} closeLabel="Close" maxWidthClass="max-w-2xl"
      footer={<div className={styles.modalButtons}>
        <button type="button" onClick={onClose} disabled={working}>Cancel</button>
        <button type="submit" form="ged-blueprint-form" className={styles.primary} disabled={working}>{working ? "Saving…" : "Save specification"}</button>
      </div>}
    >
      {initial.revision > 0 && <p className={styles.rowMeta}>Saved revision {initial.revision}</p>}
      {error && <p className={styles.error} role="alert">{error}</p>}
      <form id="ged-blueprint-form" onSubmit={submit}>
        <fieldset className={styles.formGrid} disabled={working}>
          <legend>Item specification</legend>
          <Field label="Practice target"><input type="number" min="0" value={spec.practiceTarget} onChange={(e) => setSpec({ ...spec, practiceTarget: e.target.valueAsNumber || 0 })} /></Field>
          <Field label="Reserved target"><input type="number" min="0" value={spec.reserveTarget} onChange={(e) => setSpec({ ...spec, reserveTarget: e.target.valueAsNumber || 0 })} /></Field>
          <Field label="Generation instructions" full><textarea rows={5} value={spec.instructions} onChange={(e) => setSpec({ ...spec, instructions: e.target.value })} /></Field>
          <Field label="Review criteria" full><textarea rows={4} value={spec.criteria} onChange={(e) => setSpec({ ...spec, criteria: e.target.value })} /></Field>
          <Field label="Revision notes" full><textarea rows={3} value={spec.revisionNotes} onChange={(e) => setSpec({ ...spec, revisionNotes: e.target.value })} /></Field>
        </fieldset>
      </form>
    </Modal>
  );
}

function ExportModal({ approved, skills, onClose }: { approved: EditorialRow[]; skills: Skills; onClose: () => void }) {
  const [working, setWorking] = useState(false);
  const [error, setError] = useState("");
  const block = approved.find((row) => editorItemDetails(row, skills).length > 0);
  const figures = new Map(approved.flatMap(({ item }) => item.figure ? [[item.figure.file, item.figure.path]] : []));
  async function downloadFigure(name: string, path: string) {
    setError("");
    setWorking(true);
    try {
      saveDownload(await exportFigure(path), name);
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : "The PNG could not be downloaded.");
    } finally {
      setWorking(false);
    }
  }
  return (
    <Modal title="Export approved questions" onClose={onClose} closeLabel="Close">
      <div className={styles.export}>
        {!approved.length ? <p>No approved items are ready to export.</p> : (
          <>
            <p>{approved.length} approved {approved.length === 1 ? "question" : "questions"} for the original GED bank.</p>
            {block && <p className={styles.error} role="alert">{block.id} needs corrections before export.</p>}
            <button className={styles.primary} disabled={Boolean(block)} type="button" onClick={() =>
              saveDownload(new Blob([JSON.stringify(approved.map(exportItem), null, 2)], { type: "application/json" }), "ged-admin-approved.json")
            }>Download JSON</button>
            <p>Export a copy for your records. The app loads approved practice and diagnostic questions directly from Supabase.</p>
            {figures.size > 0 && <>
              <p>Save the linked PNG files under <code>questionbank/ged_original/media/</code>.</p>
              <ul>{[...figures].map(([name, path]) => <li key={name}>
                <button type="button" disabled={working} onClick={() => downloadFigure(name, path)}>Download {name}</button>
              </li>)}</ul>
            </>}
          </>
        )}
        {error && <p className={styles.error} role="alert">{error}</p>}
      </div>
    </Modal>
  );
}

function ImportModal({ actor, skills, onImport, onClose }: {
  actor: EditorIdentity;
  skills: Skills;
  onImport: (rows: EditorialRow[]) => void;
  onClose: () => void;
}) {
  const [working, setWorking] = useState(false);
  const [error, setError] = useState("");
  const [file, setFile] = useState<File | null>(null);

  async function submit(event: FormEvent) {
    event.preventDefault();
    if (!file) return;
    setWorking(true);
    setError("");
    try {
      if (file.size > 2 * 1024 * 1024) throw new Error("Choose a JSON batch under 2 MB.");
      const drafts = parseDraftBatch(await file.text(), actor, skills);
      onImport(await insertDraftBatch(drafts));
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : "The batch could not be imported.");
    } finally {
      setWorking(false);
    }
  }

  return (
    <Modal title="Import draft questions" onClose={() => { if (!working) onClose(); }} closeLabel="Close">
      <form className={styles.export} onSubmit={submit}>
        <p>Use an original GED batch in the question bank JSON format. Each item starts as a draft. Upload figures from the question editor after import.</p>
        <Field label="JSON batch"><input type="file" accept="application/json,.json" disabled={working} onChange={(event) => setFile(event.target.files?.[0] ?? null)} /></Field>
        {error && <p className={styles.error} role="alert">{error}</p>}
        <button type="submit" className={styles.primary} disabled={!file || working}>{working ? "Importing…" : "Import batch"}</button>
      </form>
    </Modal>
  );
}
