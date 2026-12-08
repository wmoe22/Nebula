"use client";

import { useCallback, useEffect, useState } from "react";
import { ConfirmDialog, Modal } from "@/components/Modal";
import { getSupabaseClient } from "@/lib/supabase";

type GuideCategory =
  | "elimination"
  | "distractor_patterns"
  | "time_management"
  | "guessing"
  | "skip_strategy"
  | "section_tips";

interface StudyGuideRow {
  id: string;
  slug: string;
  category: GuideCategory;
  title_en: string;
  title_my: string;
  summary_en: string;
  summary_my: string;
  body_md_en: string;
  body_md_my: string;
  sort_order: number;
  is_published: boolean;
}

interface MiniLessonRow {
  concept_id: string;
  prerequisite_concepts: string[];
  title_en: string;
  title_my: string;
  body_md_en: string;
  body_md_my: string;
  is_published: boolean;
}

const CATEGORIES: GuideCategory[] = [
  "elimination",
  "distractor_patterns",
  "time_management",
  "guessing",
  "skip_strategy",
  "section_tips",
];

export function TutorContentCmsSection() {
  const [guides, setGuides] = useState<StudyGuideRow[]>([]);
  const [lessons, setLessons] = useState<MiniLessonRow[]>([]);
  const [lessonSearch, setLessonSearch] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [savingGuide, setSavingGuide] = useState(false);
  const [savingLesson, setSavingLesson] = useState(false);
  const [busyKey, setBusyKey] = useState<string | null>(null);
  const [deleteGuideTarget, setDeleteGuideTarget] = useState<StudyGuideRow | null>(null);
  const [deleteLessonTarget, setDeleteLessonTarget] = useState<MiniLessonRow | null>(null);

  const [guideOpen, setGuideOpen] = useState(false);
  const [editingGuide, setEditingGuide] = useState<StudyGuideRow | null>(null);
  const [gSlug, setGSlug] = useState("");
  const [gCategory, setGCategory] = useState<GuideCategory>("elimination");
  const [gTitleEn, setGTitleEn] = useState("");
  const [gTitleMy, setGTitleMy] = useState("");
  const [gSummaryEn, setGSummaryEn] = useState("");
  const [gSummaryMy, setGSummaryMy] = useState("");
  const [gBodyEn, setGBodyEn] = useState("");
  const [gBodyMy, setGBodyMy] = useState("");
  const [gOrder, setGOrder] = useState(1);
  const [gPublished, setGPublished] = useState(true);

  const [lessonOpen, setLessonOpen] = useState(false);
  const [editingLesson, setEditingLesson] = useState<MiniLessonRow | null>(null);
  const [lConceptId, setLConceptId] = useState("");
  const [lPrereqs, setLPrereqs] = useState("");
  const [lTitleEn, setLTitleEn] = useState("");
  const [lTitleMy, setLTitleMy] = useState("");
  const [lBodyEn, setLBodyEn] = useState("");
  const [lBodyMy, setLBodyMy] = useState("");
  const [lPublished, setLPublished] = useState(true);

  const loadAll = useCallback(async () => {
    const supabase = getSupabaseClient();
    const [
      { data: guideData, error: guideError },
      { data: lessonData, error: lessonError },
    ] = await Promise.all([
      supabase
        .from("study_guides")
        .select("*")
        .order("sort_order", { ascending: true }),
      supabase
        .from("mini_lessons")
        .select("concept_id,prerequisite_concepts,title_en,title_my,body_md_en,body_md_my,is_published")
        .order("concept_id", { ascending: true })
        .limit(250),
    ]);
    const firstError = guideError ?? lessonError;
    setError(firstError ? firstError.message : null);
    setGuides((guideData as StudyGuideRow[]) ?? []);
    setLessons((lessonData as MiniLessonRow[]) ?? []);
  }, []);

  useEffect(() => {
    let cancelled = false;
    const timer = setTimeout(() => {
      if (!cancelled) void loadAll();
    }, 0);
    return () => {
      cancelled = true;
      clearTimeout(timer);
    };
  }, [loadAll]);

  const openGuideModal = (g: StudyGuideRow | null) => {
    setEditingGuide(g);
    setGSlug(g?.slug ?? "");
    setGCategory(g?.category ?? "elimination");
    setGTitleEn(g?.title_en ?? "");
    setGTitleMy(g?.title_my ?? "");
    setGSummaryEn(g?.summary_en ?? "");
    setGSummaryMy(g?.summary_my ?? "");
    setGBodyEn(g?.body_md_en ?? "");
    setGBodyMy(g?.body_md_my ?? "");
    setGOrder(g?.sort_order ?? guides.length + 1);
    setGPublished(g?.is_published ?? true);
    setGuideOpen(true);
  };

  const saveGuide = async (e: React.FormEvent) => {
    e.preventDefault();
    if (savingGuide) return;
    setSavingGuide(true);
    setError(null);
    try {
      const supabase = getSupabaseClient();
      const payload = {
        slug: gSlug.trim(),
        category: gCategory,
        title_en: gTitleEn.trim(),
        title_my: gTitleMy.trim(),
        summary_en: gSummaryEn.trim(),
        summary_my: gSummaryMy.trim(),
        body_md_en: gBodyEn.trim(),
        body_md_my: gBodyMy.trim(),
        sort_order: gOrder,
        is_published: gPublished,
        updated_at: new Date().toISOString(),
      };
      const { error: dbError } = editingGuide
        ? await supabase.from("study_guides").update(payload).eq("id", editingGuide.id)
        : await supabase.from("study_guides").insert(payload);
      if (dbError) {
        setError(dbError.message);
        return;
      }
      setGuideOpen(false);
      await loadAll();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Save failed");
    } finally {
      setSavingGuide(false);
    }
  };

  const deleteGuide = async (id: string) => {
    setBusyKey(`guide-${id}`);
    setError(null);
    try {
      const supabase = getSupabaseClient();
      const { error: dbError } = await supabase.from("study_guides").delete().eq("id", id);
      if (dbError) {
        setError(dbError.message);
        return;
      }
      setDeleteGuideTarget(null);
      await loadAll();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Delete failed");
    } finally {
      setBusyKey(null);
    }
  };

  const deleteLesson = async (conceptId: string) => {
    setBusyKey(`lesson-${conceptId}`);
    setError(null);
    try {
      const supabase = getSupabaseClient();
      const { error: dbError } = await supabase
        .from("mini_lessons")
        .delete()
        .eq("concept_id", conceptId);
      if (dbError) {
        setError(dbError.message);
        return;
      }
      setDeleteLessonTarget(null);
      await loadAll();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Delete failed");
    } finally {
      setBusyKey(null);
    }
  };

  const openLessonModal = (ml: MiniLessonRow | null) => {
    setEditingLesson(ml);
    setLConceptId(ml?.concept_id ?? "");
    setLPrereqs((ml?.prerequisite_concepts ?? []).join(", "));
    setLTitleEn(ml?.title_en ?? "");
    setLTitleMy(ml?.title_my ?? "");
    setLBodyEn(ml?.body_md_en ?? "");
    setLBodyMy(ml?.body_md_my ?? "");
    setLPublished(ml?.is_published ?? true);
    setLessonOpen(true);
  };

  const saveLesson = async (e: React.FormEvent) => {
    e.preventDefault();
    if (savingLesson) return;
    setSavingLesson(true);
    setError(null);
    try {
      const supabase = getSupabaseClient();
      const prereqArr = lPrereqs
        .split(",")
        .map((s) => s.trim())
        .filter(Boolean);
      const payload = {
        concept_id: lConceptId.trim(),
        prerequisite_concepts: prereqArr,
        title_en: lTitleEn.trim(),
        title_my: lTitleMy.trim(),
        body_md_en: lBodyEn.trim(),
        body_md_my: lBodyMy.trim(),
        is_published: lPublished,
        updated_at: new Date().toISOString(),
      };
      const { error: dbError } = await supabase
        .from("mini_lessons")
        .upsert(payload, { onConflict: "concept_id" });
      if (dbError) {
        setError(dbError.message);
        return;
      }
      setLessonOpen(false);
      await loadAll();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Save failed");
    } finally {
      setSavingLesson(false);
    }
  };

  const knownConceptIds = new Set(lessons.map((l) => l.concept_id));
  const unknownPrereqs = lPrereqs
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean)
    .filter((id) => !knownConceptIds.has(id) && id !== lConceptId.trim());

  const filteredLessons = lessons.filter((ml) => {
    if (!lessonSearch.trim()) return true;
    const q = lessonSearch.toLowerCase();
    return (
      ml.concept_id.toLowerCase().includes(q) ||
      ml.title_en.toLowerCase().includes(q) ||
      ml.title_my.toLowerCase().includes(q)
    );
  });

  return (
    <section className="grid gap-6 lg:grid-cols-12">
      {error && (
        <p role="alert" className="rounded-xl bg-red-50 px-3 py-2 text-sm text-red-700 lg:col-span-12">
          {error}
        </p>
      )}
      {/* Study Guides (Test-Taking Strategies) */}
      <div className="rounded-2xl border border-slate-200 bg-white p-4 lg:col-span-6">
        <div className="flex items-center justify-between">
          <div>
            <h2 className="text-base font-bold text-slate-900">
              Test-Taking Strategy Guides ({guides.length})
            </h2>
            <p className="text-xs text-slate-500">
              Elimination, distractor traps, pacing, and guessing rules synced to mobile Study Hub.
            </p>
          </div>
          <button
            type="button"
            onClick={() => openGuideModal(null)}
            className="rounded-xl bg-emerald-700 px-3 py-1.5 text-xs font-semibold text-white"
          >
            + Add Guide
          </button>
        </div>

        <div className="mt-3 space-y-2">
          {guides.map((g) => (
            <div
              key={g.id}
              className="flex items-start justify-between gap-3 rounded-xl border border-slate-200 p-3"
            >
              <div className="space-y-1">
                <div className="flex items-center gap-2">
                  <span className="rounded-md bg-emerald-50 px-2 py-0.5 text-[11px] font-semibold text-emerald-800">
                    {g.category}
                  </span>
                  <span className="text-[11px] text-slate-600">#{g.sort_order}</span>
                  {!g.is_published && (
                    <span className="rounded bg-amber-100 px-1.5 py-0.5 text-[10px] text-amber-800">
                      Draft
                    </span>
                  )}
                </div>
                <p className="text-sm font-semibold text-slate-900">{g.title_en}</p>
                <p className="text-xs text-slate-600">{g.title_my}</p>
                <p className="text-xs text-slate-500">{g.summary_en}</p>
              </div>
              <div className="flex shrink-0 gap-1">
                <button
                  type="button"
                  onClick={() => openGuideModal(g)}
                  className="rounded-lg border border-slate-200 px-2 py-1 text-xs text-slate-700 hover:bg-slate-50"
                >
                  Edit
                </button>
                <button
                  type="button"
                  disabled={busyKey !== null}
                  onClick={() => setDeleteGuideTarget(g)}
                  className="rounded-lg px-2 py-1 text-xs text-red-600 hover:bg-red-50 disabled:opacity-50"
                >
                  Delete
                </button>
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* Just-in-Time Mini-Lessons & Concept Dependencies */}
      <div className="rounded-2xl border border-slate-200 bg-white p-4 lg:col-span-6">
        <div className="flex items-center justify-between gap-2">
          <div>
            <h2 className="text-base font-bold text-slate-900">
              Concept Mini-Lessons ({lessons.length >= 250 ? `${lessons.length}+` : lessons.length})
            </h2>
            <p className="text-xs text-slate-500">
              Just-in-time grammar & skill remediation cards with prerequisite concept chains.
            </p>
          </div>
          <button
            type="button"
            onClick={() => openLessonModal(null)}
            className="rounded-xl bg-indigo-600 px-3 py-1.5 text-xs font-semibold text-white"
          >
            + Add Concept
          </button>
        </div>

        <input
          type="text"
          value={lessonSearch}
          onChange={(e) => setLessonSearch(e.target.value)}
          placeholder="Filter by concept_id or pattern..."
          className="mt-3 w-full rounded-xl border border-slate-300 px-3 py-1.5 text-xs"
        />

        <div className="mt-3 max-h-96 space-y-2 overflow-y-auto pr-1">
          {filteredLessons.slice(0, 60).map((ml) => (
            <div
              key={ml.concept_id}
              className="flex items-start justify-between gap-3 rounded-xl border border-slate-200 p-2.5"
            >
              <div className="min-w-0 space-y-0.5">
                <p className="truncate font-mono text-[11px] font-semibold text-indigo-700">
                  {ml.concept_id}
                </p>
                <p className="truncate text-xs font-semibold text-slate-900">{ml.title_en}</p>
                {ml.prerequisite_concepts.length > 0 && (
                  <p className="truncate text-[11px] text-slate-500">
                    Prereqs: {ml.prerequisite_concepts.join(", ")}
                  </p>
                )}
              </div>
              <div className="flex shrink-0 gap-1">
                <button
                  type="button"
                  onClick={() => openLessonModal(ml)}
                  className="shrink-0 rounded-lg border border-slate-200 px-2 py-1 text-xs text-slate-700 hover:bg-slate-50"
                >
                  Edit
                </button>
                <button
                  type="button"
                  disabled={busyKey !== null}
                  onClick={() => setDeleteLessonTarget(ml)}
                  className="shrink-0 rounded-lg border border-slate-200 px-2 py-1 text-xs text-red-600 hover:bg-red-50 disabled:opacity-50"
                >
                  Delete
                </button>
              </div>
            </div>
          ))}
        </div>
        <p className="mt-2 text-[11px] text-slate-600">
          Showing {Math.min(60, filteredLessons.length)} of {filteredLessons.length} matching
          {lessons.length >= 250 ? " (first 250 loaded)" : ""} — refine the filter to see others.
        </p>
      </div>

      {/* Study Guide Modal */}
      {guideOpen && (
        <Modal
          title={editingGuide ? "Edit Strategy Guide" : "New Strategy Guide"}
          onClose={() => { if (!savingGuide) setGuideOpen(false); }}
          maxWidthClass="max-w-xl"
          footer={
            <div className="flex justify-end gap-2">
              <button type="button" disabled={savingGuide} onClick={() => setGuideOpen(false)} className="rounded-xl border border-slate-300 px-3 py-1.5 text-xs disabled:opacity-50">
                Cancel
              </button>
              <button type="submit" form="guide-form" disabled={savingGuide} className="rounded-xl bg-emerald-700 px-4 py-1.5 text-xs font-semibold text-white disabled:opacity-50">
                {savingGuide ? "Saving..." : "Save Guide"}
              </button>
            </div>
          }
        >
          <form
            id="guide-form"
            onSubmit={(e) => void saveGuide(e)}
            className="space-y-3"
          >
            <div className="grid gap-3 sm:grid-cols-2">
              <input
                required
                value={gSlug}
                onChange={(e) => setGSlug(e.target.value)}
                placeholder="slug (e.g. particle-traps)"
                className="rounded-xl border border-slate-300 px-3 py-2 text-xs"
              />
              <select
                value={gCategory}
                onChange={(e) => setGCategory(e.target.value as GuideCategory)}
                className="rounded-xl border border-slate-300 px-3 py-2 text-xs"
              >
                {CATEGORIES.map((c) => (
                  <option key={c} value={c}>
                    {c}
                  </option>
                ))}
              </select>
            </div>
            <div className="grid gap-3 sm:grid-cols-2">
              <input
                required
                value={gTitleEn}
                onChange={(e) => setGTitleEn(e.target.value)}
                placeholder="Title (English)"
                className="rounded-xl border border-slate-300 px-3 py-2 text-xs"
              />
              <input
                required
                value={gTitleMy}
                onChange={(e) => setGTitleMy(e.target.value)}
                placeholder="Title (Burmese)"
                className="rounded-xl border border-slate-300 px-3 py-2 text-xs"
              />
            </div>
            <div className="grid gap-3 sm:grid-cols-2">
              <input
                required
                value={gSummaryEn}
                onChange={(e) => setGSummaryEn(e.target.value)}
                placeholder="Summary (English)"
                className="rounded-xl border border-slate-300 px-3 py-2 text-xs"
              />
              <input
                required
                value={gSummaryMy}
                onChange={(e) => setGSummaryMy(e.target.value)}
                placeholder="Summary (Burmese)"
                className="rounded-xl border border-slate-300 px-3 py-2 text-xs"
              />
            </div>
            <textarea
              required
              rows={6}
              value={gBodyEn}
              onChange={(e) => setGBodyEn(e.target.value)}
              placeholder="Markdown Body (English)"
              className="w-full rounded-xl border border-slate-300 px-3 py-2 text-xs"
            />
            <textarea
              required
              rows={6}
              value={gBodyMy}
              onChange={(e) => setGBodyMy(e.target.value)}
              placeholder="Markdown Body (Burmese)"
              className="w-full rounded-xl border border-slate-300 px-3 py-2 text-xs"
            />
            <div className="flex items-center justify-between">
              <label className="flex items-center gap-2 text-xs text-slate-700">
                <input
                  type="checkbox"
                  checked={gPublished}
                  onChange={(e) => setGPublished(e.target.checked)}
                />
                Published
              </label>
              <input
                type="number"
                value={gOrder}
                onChange={(e) => setGOrder(Number(e.target.value))}
                className="w-20 rounded-xl border border-slate-300 px-2 py-1 text-xs"
              />
            </div>
          </form>
        </Modal>
      )}

      {/* Mini Lesson Modal */}
      {lessonOpen && (
        <Modal
          title={editingLesson ? `Edit Concept: ${editingLesson.concept_id}` : "New Concept Mini-Lesson"}
          onClose={() => { if (!savingLesson) setLessonOpen(false); }}
          maxWidthClass="max-w-xl"
          footer={
            <div className="flex justify-end gap-2">
              <button type="button" disabled={savingLesson} onClick={() => setLessonOpen(false)} className="rounded-xl border border-slate-300 px-3 py-1.5 text-xs disabled:opacity-50">
                Cancel
              </button>
              <button type="submit" form="mini-lesson-form" disabled={savingLesson} className="rounded-xl bg-indigo-600 px-4 py-1.5 text-xs font-semibold text-white disabled:opacity-50">
                {savingLesson ? "Saving..." : "Save Mini-Lesson"}
              </button>
            </div>
          }
        >
          <form
            id="mini-lesson-form"
            onSubmit={(e) => void saveLesson(e)}
            className="space-y-3"
          >
            <input
              required
              disabled={Boolean(editingLesson)}
              value={lConceptId}
              onChange={(e) => setLConceptId(e.target.value)}
              placeholder="concept_id (e.g. means_of_transport_particle_de)"
              className="w-full rounded-xl border border-slate-300 px-3 py-2 font-mono text-xs disabled:bg-slate-100"
            />
            <input
              value={lPrereqs}
              onChange={(e) => setLPrereqs(e.target.value)}
              placeholder="Prerequisite concept_ids (comma-separated)"
              className="w-full rounded-xl border border-slate-300 px-3 py-2 font-mono text-xs"
            />
            {unknownPrereqs.length > 0 && (
              <p role="alert" className="rounded-lg bg-amber-50 px-2.5 py-1.5 text-[11px] text-amber-800">
                Unknown prerequisite concept(s): {unknownPrereqs.join(", ")} — check spelling or create them first.
              </p>
            )}
            <div className="grid gap-3 sm:grid-cols-2">
              <input
                required
                value={lTitleEn}
                onChange={(e) => setLTitleEn(e.target.value)}
                placeholder="Pattern / Title (English)"
                className="rounded-xl border border-slate-300 px-3 py-2 text-xs"
              />
              <input
                value={lTitleMy}
                onChange={(e) => setLTitleMy(e.target.value)}
                placeholder="Title (Burmese)"
                className="rounded-xl border border-slate-300 px-3 py-2 text-xs"
              />
            </div>
            <textarea
              required
              rows={6}
              value={lBodyEn}
              onChange={(e) => setLBodyEn(e.target.value)}
              placeholder="Explanation Markdown (English)"
              className="w-full rounded-xl border border-slate-300 px-3 py-2 text-xs"
            />
            <textarea
              rows={6}
              value={lBodyMy}
              onChange={(e) => setLBodyMy(e.target.value)}
              placeholder="Explanation Markdown (Burmese)"
              className="w-full rounded-xl border border-slate-300 px-3 py-2 text-xs"
            />
            <label className="flex items-center gap-2 text-xs text-slate-700">
              <input
                type="checkbox"
                checked={lPublished}
                onChange={(e) => setLPublished(e.target.checked)}
              />
              Published
            </label>
          </form>
        </Modal>
      )}

      <ConfirmDialog
        open={Boolean(deleteGuideTarget)}
        title="Delete strategy guide"
        message={`Delete “${deleteGuideTarget?.title_en ?? ""}”? This cannot be undone.`}
        confirmLabel="Delete"
        danger
        busy={busyKey !== null}
        onConfirm={() => { if (deleteGuideTarget) void deleteGuide(deleteGuideTarget.id); }}
        onCancel={() => setDeleteGuideTarget(null)}
      />
      <ConfirmDialog
        open={Boolean(deleteLessonTarget)}
        title="Delete concept mini-lesson"
        message={`Delete “${deleteLessonTarget?.concept_id ?? ""}”? Concepts that depend on it will keep a dangling prerequisite. This cannot be undone.`}
        confirmLabel="Delete"
        danger
        busy={busyKey !== null}
        onConfirm={() => { if (deleteLessonTarget) void deleteLesson(deleteLessonTarget.concept_id); }}
        onCancel={() => setDeleteLessonTarget(null)}
      />
    </section>
  );
}
