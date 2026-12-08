"use client";

import { useCallback, useEffect, useMemo, useRef, useState } from "react";
import { useRouter } from "next/navigation";
import { CsvImportModal } from "@/components/CsvImportModal";
import { ConfirmDialog, Modal } from "@/components/Modal";
import { LessonPreviewModal } from "@/components/LessonPreviewModal";
import { QuestionEditor } from "@/components/QuestionEditor";
import { StudyCardsModal } from "@/components/StudyCardsModal";
import { TutorContentCmsSection } from "@/components/TutorContentCmsSection";
import { useI18n } from "@/lib/i18n";
import { getSupabaseClient } from "@/lib/supabase";
import { validateQuestionInput } from "@/lib/questionValidation";
import type {
  AdminDashboardStats,
  Lesson,
  Question,
  QuestionReport,
  QuestionStatus,
  QuestionType,
  SkillType,
  Unit,
} from "@/lib/types";

const ALL_LESSONS_ID = "__all__";
const PAGE_SIZE = 50;
const METADATA_PAGE_SIZE = 500;
const EMPTY_LESSONS: Lesson[] = [];
const EMPTY_QUESTIONS: Question[] = [];

function questionSearchFilter(needle: string) {
  const literalRegex = needle.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
  const value = JSON.stringify(literalRegex);
  const fields = ["prompt_ja", "prompt_my", "grammar_tag", "explanation_my", "correct_answer"];
  return fields.map((field) => `${field}.imatch.${value}`).join(",");
}

type DeleteTarget =
  | { kind: "unit"; id: string; label: string }
  | { kind: "lesson"; id: string; label: string }
  | { kind: "question"; id: string; label: string };

export default function AdminPage() {
  const router = useRouter();
  const { t, toggleLocale } = useI18n();

  const [checkingAuth, setCheckingAuth] = useState(true);
  const [stats, setStats] = useState<AdminDashboardStats>({
    totalUsers: 0,
    lessonsCompleted: 0,
    mostMissed: [],
  });
  const [openReports, setOpenReports] = useState<QuestionReport[]>([]);
  const [openReportsTotal, setOpenReportsTotal] = useState(0);
  const [units, setUnits] = useState<Unit[]>([]);
  const [lessonResult, setLessonResult] = useState<{ unitId: string; rows: Lesson[]; error?: string } | null>(null);
  const [lessonRevision, setLessonRevision] = useState(0);
  const [questionResult, setQuestionResult] = useState<{
    key: string;
    rows: Question[];
    total: number;
    error?: string;
  } | null>(null);
  const [questionMetadata, setQuestionMetadata] = useState<{
    key: string;
    nextSortOrder: number;
    tags: string[];
  } | null>(null);
  const [questionRevision, setQuestionRevision] = useState(0);
  const [page, setPage] = useState(0);

  const [toast, setToast] = useState<{ kind: "success" | "error"; text: string } | null>(null);
  const [busyKey, setBusyKey] = useState<string | null>(null);
  const busyRef = useRef(false);
  const [formError, setFormError] = useState<string | null>(null);
  const [deleteTarget, setDeleteTarget] = useState<DeleteTarget | null>(null);
  const [discardOpen, setDiscardOpen] = useState<"unit" | "lesson" | null>(null);

  const [selectedUnitId, setSelectedUnitId] = useState<string | null>(null);
  const [lessonChoice, setLessonChoice] = useState<{ unitId: string; id: string } | null>(null);
  const [statusFilter, setStatusFilter] = useState<"all" | QuestionStatus>("all");
  const [skillFilter, setSkillFilter] = useState<"all" | SkillType>("all");
  const [typeFilter, setTypeFilter] = useState<"all" | QuestionType>("all");
  const [tagFilter, setTagFilter] = useState<string>("all");
  const [searchQuery, setSearchQuery] = useState("");

  const [unitFormOpen, setUnitFormOpen] = useState(false);
  const [editingUnit, setEditingUnit] = useState<Unit | null>(null);
  const [unitTitleJa, setUnitTitleJa] = useState("");
  const [unitTitleMy, setUnitTitleMy] = useState("");
  const [unitOrder, setUnitOrder] = useState(1);
  const [unitVersion, setUnitVersion] = useState(1);
  const [unitPublished, setUnitPublished] = useState(false);

  const [lessonFormOpen, setLessonFormOpen] = useState(false);
  const [editingLesson, setEditingLesson] = useState<Lesson | null>(null);
  const [lessonTitleJa, setLessonTitleJa] = useState("");
  const [lessonTitleMy, setLessonTitleMy] = useState("");
  const [lessonOrder, setLessonOrder] = useState(1);

  const [editorOpen, setEditorOpen] = useState(false);
  const [editingQuestion, setEditingQuestion] = useState<Question | null>(null);
  const [csvOpen, setCsvOpen] = useState(false);
  const [preview, setPreview] = useState<{lesson: Lesson; questions: Question[]} | null>(null);
  const [studyCardsOpen, setStudyCardsOpen] = useState(false);

  const currentLessons = lessonResult?.unitId === selectedUnitId ? lessonResult : null;
  const lessons = currentLessons?.rows ?? EMPTY_LESSONS;
  const selectedLessonId = lessonChoice?.unitId === selectedUnitId &&
    (lessonChoice.id === ALL_LESSONS_ID || lessons.some(({ id }) => id === lessonChoice.id))
    ? lessonChoice.id
    : lessons[0]?.id ?? null;
  const lessonScopeKey = JSON.stringify([selectedUnitId, selectedLessonId, questionRevision]);
  const questionQueryKey = JSON.stringify([
    lessonScopeKey, statusFilter, skillFilter, typeFilter, tagFilter, searchQuery, page,
  ]);
  const currentQuestionPage = questionResult?.key === questionQueryKey ? questionResult : null;
  const questions = currentQuestionPage?.rows ?? EMPTY_QUESTIONS;
  const questionsTotal = currentQuestionPage?.total ?? 0;
  const metadata = questionMetadata?.key === lessonScopeKey ? questionMetadata : null;
  const lessonsLoading = selectedUnitId !== null && currentLessons === null;


  const loadDashboard = useCallback(async () => {
    const supabase = getSupabaseClient();
    const [
      { count: userCount, error: usersError },
      { count: lessonCount, error: lessonsError },
      { data: misses, error: missesError },
      { data: reportRows, error: reportsError },
      { count: reportsCount, error: reportsCountError },
    ] =
      await Promise.all([
        supabase.from("profiles").select("id", { count: "exact", head: true }),
        supabase
          .from("lesson_results")
          .select("id", { count: "exact", head: true }),
        supabase
          .from("question_attempts")
          .select("question_id, questions!question_id(prompt_ja)")
          .not("question_id", "is", null)
          .eq("correct", false)
          .order("attempted_at", { ascending: false })
          .limit(200),
        supabase
          .from("question_reports")
          .select("id, question_id, bank_question_id, question_prompt_ja, reason, note, status, created_at, questions!question_id(*)")
          .eq("status", "open")
          .order("created_at", { ascending: false })
          .limit(30),
        supabase
          .from("question_reports")
          .select("id", { count: "exact", head: true })
          .eq("status", "open"),
      ]);

    const firstError =
      usersError ?? lessonsError ?? missesError ?? reportsError ?? reportsCountError;
    if (firstError) {
      setToast({ kind: "error", text: firstError.message });
    }

    const missMap = new Map<string, { prompt_ja: string; count: number }>();
    for (const row of misses ?? []) {
      const qId = String(row.question_id);
      const qRel = row.questions as
        | { prompt_ja?: string }
        | Array<{ prompt_ja?: string }>
        | null;
      const promptJa = Array.isArray(qRel)
        ? (qRel[0]?.prompt_ja ?? qId)
        : (qRel?.prompt_ja ?? qId);
      const existing = missMap.get(qId);
      missMap.set(qId, {
        prompt_ja: promptJa,
        count: (existing?.count ?? 0) + 1,
      });
    }

    const mostMissed = Array.from(missMap.entries())
      .map(([question_id, val]) => ({
        question_id,
        prompt_ja: val.prompt_ja,
        miss_count: val.count,
      }))
      .sort((a, b) => b.miss_count - a.miss_count)
      .slice(0, 5);

    setStats({
      totalUsers: userCount ?? 0,
      lessonsCompleted: lessonCount ?? 0,
      mostMissed,
    });
    const normalizedReports = (reportRows ?? []).map((r) => {
      const rel = r.questions as Question | Question[] | null;
      return {
        id: String(r.id),
        question_id: String(r.question_id ?? r.bank_question_id),
        question_prompt_ja: r.question_prompt_ja,
        reason: String(r.reason),
        note: String(r.note ?? ""),
        status: r.status as QuestionReport["status"],
        created_at: String(r.created_at),
        questions: Array.isArray(rel) ? (rel[0] ?? null) : rel,
      };
    });
    setOpenReports(normalizedReports);
    setOpenReportsTotal(reportsCount ?? normalizedReports.length);
  }, []);

  const loadUnits = useCallback(async () => {
    const supabase = getSupabaseClient();
    const { data, error } = await supabase
      .from("units")
      .select("*")
      .order("sort_order", { ascending: true });
    if (error) {
      setToast({ kind: "error", text: error.message });
      return;
    }
    const list = (data as Unit[]) ?? [];
    setUnits(list);
    setSelectedUnitId((current) => list.find(({ id }) => id === current)?.id ?? list[0]?.id ?? null);
  }, []);

  const refreshQuestions = () => setQuestionRevision((value) => value + 1);
  const refreshLessons = () => setLessonRevision((value) => value + 1);

  useEffect(() => {
    if (!selectedUnitId) return;
    const controller = new AbortController();

    const load = async () => {
      const { data, error } = await getSupabaseClient()
        .from("lessons")
        .select("*")
        .eq("unit_id", selectedUnitId)
        .order("sort_order")
        .order("id")
        .abortSignal(controller.signal);
      if (controller.signal.aborted) return;
      setLessonResult({ unitId: selectedUnitId, rows: data ?? [], error: error?.message });
    };

    void load();
    return () => controller.abort();
  }, [selectedUnitId, lessonRevision]);

  useEffect(() => {
    if (!selectedUnitId || !selectedLessonId) return;
    const controller = new AbortController();
    const load = async () => {
      const table = getSupabaseClient().from("questions");
      const query = selectedLessonId === ALL_LESSONS_ID
        ? table.select("*,lessons!inner(unit_id)", { count: "exact" }).eq("lessons.unit_id", selectedUnitId)
        : table.select("*", { count: "exact" }).eq("lesson_id", selectedLessonId);
      if (statusFilter !== "all") query.eq("status", statusFilter);
      if (skillFilter !== "all") query.eq("skill", skillFilter);
      if (typeFilter !== "all") query.eq("type", typeFilter);
      if (tagFilter !== "all") query.eq("grammar_tag", tagFilter);
      const needle = searchQuery.trim();
      if (needle) query.or(questionSearchFilter(needle));

      const offset = page * PAGE_SIZE;
      const { data, count, error } = await query
        .order("sort_order")
        .order("id")
        .range(offset, offset + PAGE_SIZE - 1)
        .abortSignal(controller.signal);
      if (controller.signal.aborted) return;
      if (error?.code === "PGRST103" && page > 0) {
        setPage(0);
        return;
      }
      setQuestionResult({
        key: questionQueryKey,
        rows: data ?? [],
        total: count ?? 0,
        error: error?.message,
      });
    };

    const timer = setTimeout(() => void load(), searchQuery.trim() ? 200 : 0);
    return () => {
      clearTimeout(timer);
      controller.abort();
    };
  }, [selectedUnitId, selectedLessonId, page, questionQueryKey, searchQuery, skillFilter, statusFilter, tagFilter, typeFilter]);

  useEffect(() => {
    if (!selectedUnitId || !selectedLessonId) return;
    const controller = new AbortController();
    const load = async () => {
      const tags = new Set<string>();
      let maxSortOrder = 0;

      for (let offset = 0; ; offset += METADATA_PAGE_SIZE) {
        const table = getSupabaseClient().from("questions");
        const query = selectedLessonId === ALL_LESSONS_ID
          ? table.select("grammar_tag,sort_order,lessons!inner(unit_id)").eq("lessons.unit_id", selectedUnitId)
          : table.select("grammar_tag,sort_order").eq("lesson_id", selectedLessonId);
        const { data, error } = await query
          .order("id")
          .range(offset, offset + METADATA_PAGE_SIZE - 1)
          .abortSignal(controller.signal);
        if (controller.signal.aborted) return;
        if (error) {
          setToast({ kind: "error", text: error.message });
          return;
        }
        for (const row of data ?? []) {
          if (row.grammar_tag) tags.add(row.grammar_tag);
          maxSortOrder = Math.max(maxSortOrder, row.sort_order);
        }
        if (!data || data.length < METADATA_PAGE_SIZE) break;
      }

      setQuestionMetadata({
        key: lessonScopeKey,
        nextSortOrder: maxSortOrder + 1,
        tags: Array.from(tags).sort((a, b) => a.localeCompare(b)),
      });
    };
    void load();
    return () => controller.abort();
  }, [selectedUnitId, selectedLessonId, lessonScopeKey]);

  const openPreview = async (lesson: Lesson) => {
    await runBusy("preview", async () => {
      const rows: Question[] = [];
      const supabase = getSupabaseClient();
      for (let offset = 0; ; offset += METADATA_PAGE_SIZE) {
        const { data, error } = await supabase.from("questions")
          .select("*")
          .eq("lesson_id", lesson.id)
          .order("sort_order")
          .order("id")
          .range(offset, offset + METADATA_PAGE_SIZE - 1);
        if (error) throw new Error(error.message);
        rows.push(...(data ?? []));
        if (!data || data.length < METADATA_PAGE_SIZE) break;
      }
      setPreview({ lesson, questions: rows });
    });
  };

  useEffect(() => {
    const verifyAdmin = async () => {
      const supabase = getSupabaseClient();
      const { data: { user }, error } = await supabase.auth.getUser();
      if (error || !user) {
        router.replace("/admin/login");
        return;
      }
      const { data: profile } = await supabase
        .from("profiles")
        .select("role")
        .eq("id", user.id)
        .single();
      if (profile?.role !== "admin") {
        await supabase.auth.signOut();
        router.replace("/admin/login");
        return;
      }
      setCheckingAuth(false);
      await loadDashboard();
      await loadUnits();
    };
    void verifyAdmin();
  }, [loadDashboard, loadUnits, router]);

  const lessonById = useMemo(() => {
    return new Map(lessons.map((l) => [l.id, l]));
  }, [lessons]);

  const hasActiveFilters =
    statusFilter !== "all" ||
    skillFilter !== "all" ||
    typeFilter !== "all" ||
    tagFilter !== "all" ||
    searchQuery.trim() !== "";

  const resetFilters = () => {
    setPage(0);
    setStatusFilter("all");
    setSkillFilter("all");
    setTypeFilter("all");
    setTagFilter("all");
    setSearchQuery("");
  };

  const openUnitForm = (unit: Unit | null) => {
    setEditingUnit(unit);
    setUnitTitleJa(unit?.title_ja ?? "");
    setUnitTitleMy(unit?.title_my ?? "");
    setUnitOrder(unit?.sort_order ?? units.length + 1);
    setUnitVersion(unit?.version ?? 1);
    setUnitPublished(unit?.published ?? false);
    setFormError(null);
    setUnitFormOpen(true);
  };

  const unitDirty =
    unitTitleJa !== (editingUnit?.title_ja ?? "") ||
    unitTitleMy !== (editingUnit?.title_my ?? "") ||
    unitOrder !== (editingUnit?.sort_order ?? units.length + 1) ||
    unitVersion !== (editingUnit?.version ?? 1) ||
    unitPublished !== (editingUnit?.published ?? false);

  const lessonDirty =
    lessonTitleJa !== (editingLesson?.title_ja ?? "") ||
    lessonTitleMy !== (editingLesson?.title_my ?? "") ||
    lessonOrder !== (editingLesson?.sort_order ?? lessons.length + 1);

  const runBusy = async (key: string, fn: () => Promise<void>) => {
    if (busyRef.current) return;
    busyRef.current = true;
    setBusyKey(key);
    try {
      await fn();
    } catch (err) {
      setToast({
        kind: "error",
        text: err instanceof Error ? err.message : t.common.saveFailed,
      });
    } finally {
      busyRef.current = false;
      setBusyKey(null);
    }
  };

  const saveUnit = async () => {
    if (!unitTitleJa.trim() || !unitTitleMy.trim()) {
      setFormError(t.admin.unitRequired);
      return;
    }
    setFormError(null);
    await runBusy("save-unit", async () => {
      const supabase = getSupabaseClient();
      const payload = {
        level: "N5",
        title_ja: unitTitleJa.trim(),
        title_my: unitTitleMy.trim(),
        sort_order: unitOrder,
        version: unitVersion,
        published: unitPublished,
      };
      const { error } = editingUnit
        ? await supabase.from("units").update(payload).eq("id", editingUnit.id)
        : await supabase.from("units").insert(payload);
      if (error) throw new Error(error.message);
      setUnitFormOpen(false);
      setToast({ kind: "success", text: t.common.saved });
      await loadUnits();
    });
  };

  const performDelete = async () => {
    if (!deleteTarget) return;
    const target = deleteTarget;
    await runBusy(`delete-${target.kind}`, async () => {
      const supabase = getSupabaseClient();
      const table =
        target.kind === "unit" ? "units" : target.kind === "lesson" ? "lessons" : "questions";
      const { error } = await supabase.from(table).delete().eq("id", target.id);
      if (error) throw new Error(error.message);
      setDeleteTarget(null);
      setToast({ kind: "success", text: t.common.saved });
      if (target.kind === "unit") {
        if (selectedUnitId === target.id) {
          setSelectedUnitId(null);
          setLessonChoice(null);
          resetFilters();
        }
        await loadUnits();
      } else if (target.kind === "lesson") {
        refreshLessons();
        refreshQuestions();
        setPage(0);
      } else {
        refreshQuestions();
      }
    });
  };

  const openLessonForm = (lesson: Lesson | null) => {
    setEditingLesson(lesson);
    setLessonTitleJa(lesson?.title_ja ?? "");
    setLessonTitleMy(lesson?.title_my ?? "");
    setLessonOrder(lesson?.sort_order ?? lessons.length + 1);
    setFormError(null);
    setLessonFormOpen(true);
  };

  const saveLesson = async () => {
    if (!selectedUnitId) return;
    if (!lessonTitleJa.trim() || !lessonTitleMy.trim()) {
      setFormError(t.admin.lessonRequired);
      return;
    }
    setFormError(null);
    await runBusy("save-lesson", async () => {
      const supabase = getSupabaseClient();
      const payload = {
        unit_id: selectedUnitId,
        title_ja: lessonTitleJa.trim(),
        title_my: lessonTitleMy.trim(),
        sort_order: lessonOrder,
      };
      const { error } = editingLesson
        ? await supabase.from("lessons").update(payload).eq("id", editingLesson.id)
        : await supabase.from("lessons").insert(payload);
      if (error) throw new Error(error.message);
      setLessonFormOpen(false);
      setToast({ kind: "success", text: t.common.saved });
      refreshLessons();
    });
  };

  const updateQuestionStatus = async (question: Question, status: QuestionStatus) => {
    await runBusy(`question-${question.id}`, async () => {
      if (status === "published") {
        const validation = validateQuestionInput({
          type: question.type,
          promptJa: question.prompt_ja,
          promptMy: question.prompt_my,
          options: question.options,
          correctAnswer: question.correct_answer,
          explanationMy: question.explanation_my,
        });
        if (!validation.valid) {
          throw new Error(Object.values(validation.errors).join(" "));
        }
      }
      const supabase = getSupabaseClient();
      const { error } = await supabase.from("questions").update({ status }).eq("id", question.id);
      if (error) throw new Error(error.message);
      setToast({ kind: "success", text: t.common.saved });
      refreshQuestions();
    });
  };

  const updateReportStatus = async (
    reportId: string,
    status: "resolved" | "dismissed",
  ) => {
    await runBusy(`report-${reportId}`, async () => {
      const supabase = getSupabaseClient();
      const { error } = await supabase
        .from("question_reports")
        .update({ status, resolved_at: new Date().toISOString() })
        .eq("id", reportId);
      if (error) throw new Error(error.message);
      setToast({ kind: "success", text: t.common.saved });
      await loadDashboard();
    });
  };

  const handleSignOut = async () => {
    const supabase = getSupabaseClient();
    await supabase.auth.signOut();
    router.replace("/admin/login");
  };

  if (checkingAuth) {
    return (
      <main className="flex min-h-screen items-center justify-center">
        <p className="text-sm text-slate-600">{t.common.loading}</p>
      </main>
    );
  }

  const isSpecificLesson =
    Boolean(selectedLessonId) && selectedLessonId !== ALL_LESSONS_ID;
  const activeLesson = isSpecificLesson
    ? (lessons.find((l) => l.id === selectedLessonId) ?? null)
    : null;
  const pageCount = Math.max(1, Math.ceil(questionsTotal / PAGE_SIZE));

  return (
    <div className="min-h-screen bg-slate-50">
      <header className="border-b border-slate-200 bg-white">
        <div className="mx-auto flex max-w-7xl items-center justify-between px-6 py-4">
          <h1 className="text-xl font-bold text-slate-900">{t.admin.title}</h1>
          <div className="flex items-center gap-3">
            <button
              type="button"
              onClick={toggleLocale}
              className="rounded-xl border border-slate-300 px-3 py-1.5 text-sm font-medium text-slate-700"
            >
              {t.common.languageToggle}
            </button>
            <button
              type="button"
              onClick={handleSignOut}
              className="rounded-xl border border-slate-300 px-3 py-1.5 text-sm font-medium text-slate-700 hover:bg-slate-100"
            >
              {t.common.signOut}
            </button>
          </div>
        </div>
      </header>

      <main className="mx-auto max-w-7xl space-y-6 px-6 py-6">
        {toast && (
          <div
            role={toast.kind === "error" ? "alert" : "status"}
            className={`flex items-center justify-between gap-3 rounded-xl px-4 py-2.5 text-sm ${
              toast.kind === "error"
                ? "bg-red-50 text-red-800"
                : "bg-green-50 text-green-800"
            }`}
          >
            <span>{toast.text}</span>
            <button
              type="button"
              onClick={() => setToast(null)}
              aria-label={t.common.close}
              className="shrink-0 rounded px-1.5 py-0.5 text-xs font-semibold hover:bg-white/60"
            >
              ×
            </button>
          </div>
        )}
        <section>
          <h2 className="mb-3 text-sm font-bold uppercase tracking-wide text-slate-500">
            {t.admin.dashboard}
          </h2>
          <div className="grid gap-4 sm:grid-cols-3">
            <div className="rounded-2xl border border-slate-200 bg-white p-4">
              <p className="text-xs font-medium text-slate-500">
                {t.admin.totalUsers}
              </p>
              <p className="mt-1 text-2xl font-bold text-slate-900">
                {stats.totalUsers}
              </p>
            </div>
            <div className="rounded-2xl border border-slate-200 bg-white p-4">
              <p className="text-xs font-medium text-slate-500">
                {t.admin.lessonsCompleted}
              </p>
              <p className="mt-1 text-2xl font-bold text-slate-900">
                {stats.lessonsCompleted}
              </p>
            </div>
            <div className="rounded-2xl border border-slate-200 bg-white p-4">
              <p className="text-xs font-medium text-slate-500">
                {t.admin.mostMissed}
              </p>
              <p className="mt-0.5 text-[11px] text-slate-600">{t.admin.mostMissedNote}</p>
              {stats.mostMissed.length === 0 ? (
                <p className="mt-2 text-xs text-slate-500">
                  {t.admin.noMissedYet}
                </p>
              ) : (
                <ul className="mt-2 space-y-1 text-xs text-slate-700">
                  {stats.mostMissed.map((m) => (
                    <li key={m.question_id} className="flex justify-between gap-2">
                      <span className="truncate">{m.prompt_ja}</span>
                      <span className="shrink-0 font-semibold text-red-600">
                        {m.miss_count} {t.admin.missesCount}
                      </span>
                    </li>
                  ))}
                </ul>
              )}
            </div>
          </div>
        </section>

        <section className="rounded-2xl border border-slate-200 bg-white p-4">
          <div className="flex items-center justify-between">
            <h2 className="text-sm font-bold uppercase tracking-wide text-slate-500">
              {t.admin.openReports} ({openReportsTotal >= 30 ? `${openReportsTotal}` : openReports.length})
            </h2>
          </div>
          {openReportsTotal >= 30 && (
            <p className="mt-1 text-[11px] text-slate-600">{t.admin.reportsMoreNote}</p>
          )}
          {openReports.length === 0 ? (
            <p className="mt-2 text-xs text-slate-500">{t.admin.noOpenReports}</p>
          ) : (
            <div className="mt-3 space-y-2">
              {openReports.map((rep) => (
                <div
                  key={rep.id}
                  className="flex flex-wrap items-start justify-between gap-2 rounded-xl border border-amber-200 bg-amber-50/40 p-3"
                >
                  <div className="max-w-2xl space-y-1">
                    <div className="flex flex-wrap items-center gap-1.5 text-[11px] font-semibold">
                      <span className="rounded-md bg-red-100 px-2 py-0.5 text-red-800">
                        {rep.reason}
                      </span>
                      {rep.questions?.grammar_tag && (
                        <span className="rounded-md bg-violet-100 px-2 py-0.5 font-mono text-violet-800">
                          #{rep.questions.grammar_tag}
                        </span>
                      )}
                    </div>
                    <p className="text-sm font-semibold text-slate-900">
                      {rep.questions?.prompt_ja ?? rep.question_prompt_ja ?? rep.question_id}
                    </p>
                    {rep.note && (
                      <p className="text-xs text-slate-700">{rep.note}</p>
                    )}
                  </div>
                  <div className="flex flex-wrap gap-1.5">
                    {rep.questions && (
                      <button
                        type="button"
                        onClick={() => {
                          setEditingQuestion(rep.questions);
                          setEditorOpen(true);
                        }}
                        className="rounded-lg border border-slate-300 bg-white px-2.5 py-1 text-xs font-medium text-slate-700 hover:bg-slate-50"
                      >
                        {t.common.edit}
                      </button>
                    )}
                    <button
                      type="button"
                      disabled={busyKey !== null}
                      onClick={() => void updateReportStatus(rep.id, "resolved")}
                      className="rounded-lg bg-green-700 px-2.5 py-1 text-xs font-medium text-white disabled:opacity-50"
                    >
                      {t.admin.resolveReport}
                    </button>
                    <button
                      type="button"
                      disabled={busyKey !== null}
                      onClick={() => void updateReportStatus(rep.id, "dismissed")}
                      className="rounded-lg border border-slate-200 bg-white px-2.5 py-1 text-xs text-slate-600 disabled:opacity-50"
                    >
                      {t.admin.dismissReport}
                    </button>
                  </div>
                </div>
              ))}
            </div>
          )}
        </section>

        <section className="grid gap-6 lg:grid-cols-12">
          <div className="rounded-2xl border border-slate-200 bg-white p-4 lg:col-span-4">
            <div className="flex items-center justify-between">
              <h2 className="text-base font-bold text-slate-900">
                {t.admin.units}
              </h2>
              <button
                type="button"
                onClick={() => openUnitForm(null)}
                className="rounded-xl bg-green-700 px-3 py-1.5 text-xs font-semibold text-white"
              >
                + {t.admin.addUnit}
              </button>
            </div>
            <div className="mt-3 space-y-2">
              {units.map((u) => (
                <div
                  key={u.id}
                  className={`flex items-start gap-1 rounded-xl border p-3 ${
                    selectedUnitId === u.id
                      ? "border-green-600 bg-green-50"
                      : "border-slate-200 hover:bg-slate-50"
                  }`}
                >
                  <button
                    type="button"
                    aria-current={selectedUnitId === u.id ? "true" : undefined}
                    onClick={() => {
                      if (selectedUnitId === u.id) return;
                      setSelectedUnitId(u.id);
                      setLessonChoice(null);
                      resetFilters();
                    }}
                    className="min-w-0 flex-1 text-left"
                  >
                    <span className="block text-sm font-semibold text-slate-900">
                      {u.sort_order}. {u.title_ja}
                    </span>
                    <span className="block text-xs text-slate-600">{u.title_my}</span>
                    <span className="mt-1 block text-[11px] text-slate-500">
                      v{u.version} · {u.published ? t.admin.published : t.admin.draft}
                    </span>
                  </button>
                  <div className="flex shrink-0 gap-1">
                    <button
                      type="button"
                      onClick={() => openUnitForm(u)}
                      className="rounded-lg px-2 py-1 text-xs text-slate-600 hover:bg-white"
                    >
                      {t.common.edit}
                    </button>
                    <button
                      type="button"
                      disabled={busyKey !== null}
                      onClick={() =>
                        setDeleteTarget({
                          kind: "unit",
                          id: u.id,
                          label: `${u.sort_order}. ${u.title_ja}${selectedUnitId === u.id ? ` (${lessons.length} ${t.admin.lessons.toLowerCase()})` : ""}`,
                        })
                      }
                      className="rounded-lg px-2 py-1 text-xs text-red-600 hover:bg-white disabled:opacity-50"
                    >
                      {t.common.delete}
                    </button>
                  </div>
                </div>
              ))}
            </div>

            <div className="mt-6 border-t border-slate-200 pt-4">
              <div className="flex items-center justify-between">
                <h2 className="text-base font-bold text-slate-900">
                  {t.admin.lessons}
                </h2>
                {selectedUnitId && (
                  <button
                    type="button"
                    onClick={() => openLessonForm(null)}
                    className="rounded-xl bg-sky-700 px-3 py-1.5 text-xs font-semibold text-white"
                  >
                    + {t.admin.addLesson}
                  </button>
                )}
              </div>
              {!selectedUnitId ? (
                <p className="mt-2 text-xs text-slate-500">
                  {t.admin.selectUnitPrompt}
                </p>
              ) : lessonsLoading ? (
                <p role="status" className="mt-2 text-xs text-slate-500">{t.common.loading}</p>
              ) : currentLessons?.error ? (
                <div className="mt-2 text-xs text-slate-500">
                  <p role="alert">{currentLessons.error}</p>
                  <button type="button" className="mt-2 underline" onClick={refreshLessons}>{t.common.retry}</button>
                </div>
              ) : (
                <div className="mt-3 space-y-2">
                  {lessons.length > 0 && (
                    <button
                      type="button"
                      aria-current={selectedLessonId === ALL_LESSONS_ID ? "true" : undefined}
                      onClick={() => {
                        if (selectedLessonId === ALL_LESSONS_ID) return;
                        setLessonChoice({ unitId: selectedUnitId, id: ALL_LESSONS_ID });
                        resetFilters();
                      }}
                      className={`w-full cursor-pointer rounded-xl border p-3 text-left ${
                        selectedLessonId === ALL_LESSONS_ID
                          ? "border-sky-600 bg-sky-50"
                          : "border-slate-200 hover:bg-slate-50"
                      }`}
                    >
                      <span className="text-sm font-semibold text-slate-900">
                        {t.admin.allLessonsInUnit}
                      </span>
                    </button>
                  )}
                  {lessons.map((l) => (
                    <div
                      key={l.id}
                      className={`flex items-start gap-1 rounded-xl border p-3 ${
                        selectedLessonId === l.id
                          ? "border-sky-600 bg-sky-50"
                          : "border-slate-200 hover:bg-slate-50"
                      }`}
                    >
                      <button
                        type="button"
                        aria-current={selectedLessonId === l.id ? "true" : undefined}
                        onClick={() => {
                          if (selectedLessonId === l.id) return;
                          setLessonChoice({ unitId: selectedUnitId, id: l.id });
                          resetFilters();
                        }}
                        className="min-w-0 flex-1 text-left"
                      >
                        <span className="block text-sm font-semibold text-slate-900">
                          {l.sort_order}. {l.title_ja}
                        </span>
                        <span className="block text-xs text-slate-600">{l.title_my}</span>
                      </button>
                      <div className="flex shrink-0 gap-1">
                        <button
                          type="button"
                          onClick={() => openLessonForm(l)}
                          className="rounded-lg px-2 py-1 text-xs text-slate-600 hover:bg-white"
                        >
                          {t.common.edit}
                        </button>
                        <button
                          type="button"
                          disabled={busyKey !== null}
                          onClick={() =>
                            setDeleteTarget({
                              kind: "lesson",
                              id: l.id,
                              label: `${l.sort_order}. ${l.title_ja}`,
                            })
                          }
                          className="rounded-lg px-2 py-1 text-xs text-red-600 hover:bg-white disabled:opacity-50"
                        >
                          {t.common.delete}
                        </button>
                      </div>
                    </div>
                  ))}
                </div>
              )}
            </div>
          </div>

          <div className="rounded-2xl border border-slate-200 bg-white p-4 lg:col-span-8">
            <div className="space-y-3 border-b border-slate-200 pb-3">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <h2 className="text-base font-bold text-slate-900">
                  {t.admin.questions} {currentQuestionPage && !currentQuestionPage.error && `(${questionsTotal})`}
                </h2>
                {isSpecificLesson && (
                  <div className="flex flex-wrap gap-2">
                    <button
                      type="button"
                      onClick={() => setStudyCardsOpen(true)}
                      className="rounded-xl border border-sky-300 bg-sky-50 px-3 py-1.5 text-xs font-semibold text-sky-800 hover:bg-sky-100"
                    >
                      {t.admin.learnCardsButton} ({activeLesson?.study_cards?.length ?? 0})
                    </button>
                    <button
                      type="button"
                      disabled={busyKey !== null}
                      onClick={() => activeLesson && void openPreview(activeLesson)}
                      className="rounded-xl border border-slate-300 px-3 py-1.5 text-xs font-semibold text-slate-700 hover:bg-slate-50"
                    >
                      {t.admin.previewLesson}
                    </button>
                    <button
                      type="button"
                      disabled={!metadata}
                      onClick={() => setCsvOpen(true)}
                      className="rounded-xl border border-slate-300 px-3 py-1.5 text-xs font-semibold text-slate-700 hover:bg-slate-50"
                    >
                      {t.admin.importCsv}
                    </button>
                    <button
                      type="button"
                      disabled={!metadata}
                      onClick={() => {
                        setEditingQuestion(null);
                        setEditorOpen(true);
                      }}
                      className="rounded-xl bg-green-700 px-3 py-1.5 text-xs font-semibold text-white"
                    >
                      + {t.admin.addQuestion}
                    </button>
                  </div>
                )}
              </div>
              {selectedLessonId && (
                <div className="flex flex-wrap items-center gap-2">
                  <select
                    aria-label={t.admin.allSkills}
                    value={skillFilter}
                    onChange={(e) => {
                      setPage(0);
                      setSkillFilter(e.target.value as "all" | SkillType);
                    }}
                    className="rounded-xl border border-slate-300 px-2.5 py-1 text-xs"
                  >
                    <option value="all">{t.admin.allSkills}</option>
                    <option value="vocab">vocab</option>
                    <option value="grammar">grammar</option>
                    <option value="reading">reading</option>
                    <option value="listening">listening</option>
                  </select>
                  <select
                    aria-label={t.admin.allTypes}
                    value={typeFilter}
                    onChange={(e) => {
                      setPage(0);
                      setTypeFilter(e.target.value as "all" | QuestionType);
                    }}
                    className="rounded-xl border border-slate-300 px-2.5 py-1 text-xs"
                  >
                    <option value="all">{t.admin.allTypes}</option>
                    <option value="multiple_choice">multiple_choice</option>
                    <option value="fill_in_blank">fill_in_blank</option>
                    <option value="sentence_reorder">sentence_reorder</option>
                    <option value="listening">listening</option>
                    <option value="kanji_draw">kanji_draw</option>
                  </select>
                  <select
                    aria-label={t.admin.allStatuses}
                    value={statusFilter}
                    onChange={(e) => {
                      setPage(0);
                      setStatusFilter(e.target.value as "all" | QuestionStatus);
                    }}
                    className="rounded-xl border border-slate-300 px-2.5 py-1 text-xs"
                  >
                    <option value="all">{t.admin.allStatuses}</option>
                    <option value="draft">{t.admin.draft}</option>
                    <option value="reviewed">{t.admin.reviewed}</option>
                    <option value="published">{t.admin.published}</option>
                  </select>
                  <select
                    aria-label={t.admin.allTags}
                    value={tagFilter}
                    onChange={(e) => {
                      setPage(0);
                      setTagFilter(e.target.value);
                    }}
                    className="max-w-[220px] rounded-xl border border-slate-300 px-2.5 py-1 text-xs"
                  >
                    <option value="all">{t.admin.allTags}</option>
                    {(metadata?.tags ?? (tagFilter === "all" ? [] : [tagFilter])).map((tag) => (
                      <option key={tag} value={tag}>
                        {tag}
                      </option>
                    ))}
                  </select>
                  <input
                    type="search"
                    value={searchQuery}
                    maxLength={120}
                    onChange={(e) => {
                      setPage(0);
                      setSearchQuery(e.target.value);
                    }}
                    aria-label={t.admin.searchQuestions}
                    placeholder={t.admin.searchQuestions}
                    className="min-w-[180px] flex-1 rounded-xl border border-slate-300 px-2.5 py-1 text-xs"
                  />
                  {hasActiveFilters && (
                    <button
                      type="button"
                      onClick={resetFilters}
                      className="rounded-xl border border-slate-200 px-2.5 py-1 text-xs font-medium text-slate-600 hover:bg-slate-100"
                    >
                      {t.admin.clearFilters}
                    </button>
                  )}
                </div>
              )}
            </div>

            {!selectedLessonId ? (
              <p className="py-12 text-center text-sm text-slate-500">
                {t.admin.selectLessonPrompt}
              </p>
              ) : !currentQuestionPage ? (
                <p role="status" className="py-12 text-center text-sm text-slate-500">{t.common.loading}</p>
              ) : currentQuestionPage.error ? (
                <div className="py-12 text-center text-sm text-slate-500">
                  <p role="alert">{currentQuestionPage.error}</p>
                  <button type="button" className="mt-3 underline" onClick={refreshQuestions}>{t.common.retry}</button>
                </div>
              ) : questions.length === 0 ? (
                <div className="py-12 text-center text-sm text-slate-500">
                  <p>{hasActiveFilters ? t.admin.noMatchingQuestions : t.admin.noQuestionsYet}</p>
                  {hasActiveFilters && (
                    <button
                      type="button"
                      onClick={resetFilters}
                      className="mt-3 rounded-xl border border-slate-300 px-3 py-1.5 text-xs font-semibold text-slate-700 hover:bg-white"
                    >
                      {t.admin.clearFilters}
                    </button>
                  )}
                </div>
              ) : (
                <>
                <div className="mt-3 space-y-2">
                  {questions.map((q) => {
                  const parentLesson = lessonById.get(q.lesson_id);
                  return (
                  <div
                    key={q.id}
                    className="rounded-xl border border-slate-200 p-3 hover:bg-slate-50"
                  >
                    <div className="flex flex-wrap items-start justify-between gap-2">
                      <div className="max-w-xl">
                        <div className="flex flex-wrap items-center gap-1.5 text-[11px] font-semibold">
                          {selectedLessonId === ALL_LESSONS_ID && parentLesson && (
                            <span className="rounded-md bg-indigo-50 px-2 py-0.5 text-indigo-700">
                              L{parentLesson.sort_order}: {parentLesson.title_ja}
                            </span>
                          )}
                          <span className="rounded-md bg-slate-100 px-2 py-0.5 text-slate-700">
                            #{q.sort_order} · {q.type}
                          </span>
                          <span className="rounded-md bg-sky-100 px-2 py-0.5 text-sky-800">
                            {q.skill}
                          </span>
                          {q.grammar_tag && (
                            <button
                              type="button"
                              onClick={() => {
                                setPage(0);
                                setTagFilter((prev) => prev === q.grammar_tag ? "all" : q.grammar_tag);
                              }}
                              title={q.grammar_tag}
                              className={`rounded-md px-2 py-0.5 font-mono text-[11px] transition ${
                                tagFilter === q.grammar_tag
                                  ? "bg-violet-600 text-white"
                                  : "bg-violet-100 text-violet-800 hover:bg-violet-200"
                              }`}
                            >
                              #{q.grammar_tag}
                            </button>
                          )}
                          <span
                            className={`rounded-md px-2 py-0.5 ${
                              q.status === "published"
                                ? "bg-green-100 text-green-800"
                                : q.status === "reviewed"
                                  ? "bg-amber-100 text-amber-800"
                                  : "bg-slate-200 text-slate-700"
                            }`}
                          >
                            {q.status}
                          </span>
                        </div>
                        <p className="mt-1.5 text-sm font-semibold text-slate-900">
                          {q.prompt_ja}
                        </p>
                        <p className="text-xs text-slate-600">{q.prompt_my}</p>
                      </div>
                      <div className="flex flex-wrap gap-1.5">
                        {q.status === "draft" && (
                          <button
                            type="button"
                            disabled={busyKey !== null}
                            onClick={() =>
                              void updateQuestionStatus(q, "reviewed")
                            }
                            className="rounded-lg bg-amber-100 px-2.5 py-1 text-xs font-medium text-amber-900 disabled:opacity-50"
                          >
                            {t.admin.markReviewed}
                          </button>
                        )}
                        {q.status === "reviewed" && (
                          <button
                            type="button"
                            disabled={busyKey !== null}
                            onClick={() =>
                              void updateQuestionStatus(q, "published")
                            }
                            className="rounded-lg bg-green-100 px-2.5 py-1 text-xs font-medium text-green-900 disabled:opacity-50"
                          >
                            {t.admin.publish}
                          </button>
                        )}
                        {q.status !== "draft" && (
                          <button
                            type="button"
                            disabled={busyKey !== null}
                            onClick={() =>
                              void updateQuestionStatus(q, "draft")
                            }
                            className="rounded-lg border border-slate-200 px-2 py-1 text-xs text-slate-600 disabled:opacity-50"
                          >
                            {t.admin.backToDraft}
                          </button>
                        )}
                        <button
                          type="button"
                          disabled={busyKey !== null}
                          onClick={() => {
                            setEditingQuestion(q);
                            setEditorOpen(true);
                          }}
                          className="rounded-lg border border-slate-200 px-2.5 py-1 text-xs text-slate-700 disabled:opacity-50"
                        >
                          {t.common.edit}
                        </button>
                        <button
                          type="button"
                          disabled={busyKey !== null}
                          onClick={() =>
                            setDeleteTarget({
                              kind: "question",
                              id: q.id,
                              label: `#${q.sort_order} ${q.prompt_ja}`,
                            })
                          }
                          className="rounded-lg border border-slate-200 px-2.5 py-1 text-xs text-red-600 disabled:opacity-50"
                        >
                          {t.common.delete}
                        </button>
                      </div>
                    </div>
                  </div>
                  );
                  })}
                </div>
                {pageCount > 1 && (
                  <div className="mt-4 flex items-center justify-between text-xs text-slate-600">
                    <span>
                      {page * PAGE_SIZE + 1}–
                      {Math.min((page + 1) * PAGE_SIZE, questionsTotal)}{" "}
                      {t.admin.showingOf} {questionsTotal}
                    </span>
                    <div className="flex gap-2">
                      <button
                        type="button"
                        disabled={page === 0}
                        onClick={() => setPage(page - 1)}
                        className="rounded-lg border border-slate-300 px-3 py-1.5 font-medium disabled:opacity-40"
                      >
                        {t.admin.previousPage}
                      </button>
                      <button
                        type="button"
                        disabled={page >= pageCount - 1}
                        onClick={() => setPage(page + 1)}
                        className="rounded-lg border border-slate-300 px-3 py-1.5 font-medium disabled:opacity-40"
                      >
                        {t.admin.nextPage}
                      </button>
                    </div>
                  </div>
                )}
                </>
              )}
          </div>
        </section>

        <TutorContentCmsSection />
      </main>

      {unitFormOpen && (
        <Modal
          title={editingUnit ? t.admin.editUnit : t.admin.addUnit}
          onClose={() => {
            if (busyKey) return;
            if (unitDirty) setDiscardOpen("unit");
            else setUnitFormOpen(false);
          }}
          maxWidthClass="max-w-md"
          footer={
            <div className="flex justify-end gap-2">
              <button
                type="button"
                disabled={busyKey !== null}
                onClick={() => {
                  if (unitDirty) setDiscardOpen("unit");
                  else setUnitFormOpen(false);
                }}
                className="rounded-xl border border-slate-300 px-4 py-2 text-sm disabled:opacity-50"
              >
                {t.common.cancel}
              </button>
              <button
                type="button"
                disabled={busyKey !== null}
                onClick={() => void saveUnit()}
                className="rounded-xl bg-green-700 px-4 py-2 text-sm font-semibold text-white disabled:opacity-50"
              >
                {busyKey === "save-unit" ? t.common.saving : t.common.save}
              </button>
            </div>
          }
        >
          <div className="space-y-3">
            <div>
              <label htmlFor="unit-title-ja" className="block text-xs font-medium text-slate-600">{t.admin.unitTitleJa}</label>
              <input id="unit-title-ja" type="text" value={unitTitleJa} onChange={(e) => setUnitTitleJa(e.target.value)} className="mt-1 w-full rounded-xl border border-slate-300 px-3 py-2 text-sm" />
            </div>
            <div>
              <label htmlFor="unit-title-my" className="block text-xs font-medium text-slate-600">{t.admin.unitTitleMy}</label>
              <input id="unit-title-my" type="text" value={unitTitleMy} onChange={(e) => setUnitTitleMy(e.target.value)} className="mt-1 w-full rounded-xl border border-slate-300 px-3 py-2 text-sm" />
            </div>
            <div className="grid grid-cols-2 gap-3">
              <div>
                <label htmlFor="unit-order" className="block text-xs font-medium text-slate-600">{t.admin.sortOrder}</label>
                <input id="unit-order" type="number" value={unitOrder} onChange={(e) => setUnitOrder(Number(e.target.value))} className="mt-1 w-full rounded-xl border border-slate-300 px-3 py-2 text-sm" />
              </div>
              <div>
                <label htmlFor="unit-version" className="block text-xs font-medium text-slate-600">{t.admin.version}</label>
                <input id="unit-version" type="number" value={unitVersion} onChange={(e) => setUnitVersion(Number(e.target.value))} className="mt-1 w-full rounded-xl border border-slate-300 px-3 py-2 text-sm" />
              </div>
            </div>
            <label className="flex items-center gap-2 text-sm text-slate-700">
              <input type="checkbox" checked={unitPublished} onChange={(e) => setUnitPublished(e.target.checked)} />
              {t.admin.published}
            </label>
            {formError && (
              <p role="alert" className="rounded-xl bg-red-50 px-3 py-2 text-sm text-red-700">{formError}</p>
            )}
          </div>
        </Modal>
      )}

      {lessonFormOpen && (
        <Modal
          title={editingLesson ? t.admin.editLesson : t.admin.addLesson}
          onClose={() => {
            if (busyKey) return;
            if (lessonDirty) setDiscardOpen("lesson");
            else setLessonFormOpen(false);
          }}
          maxWidthClass="max-w-md"
          footer={
            <div className="flex justify-end gap-2">
              <button
                type="button"
                disabled={busyKey !== null}
                onClick={() => {
                  if (lessonDirty) setDiscardOpen("lesson");
                  else setLessonFormOpen(false);
                }}
                className="rounded-xl border border-slate-300 px-4 py-2 text-sm disabled:opacity-50"
              >
                {t.common.cancel}
              </button>
              <button
                type="button"
                disabled={busyKey !== null}
                onClick={() => void saveLesson()}
                className="rounded-xl bg-sky-700 px-4 py-2 text-sm font-semibold text-white disabled:opacity-50"
              >
                {busyKey === "save-lesson" ? t.common.saving : t.common.save}
              </button>
            </div>
          }
        >
          <div className="space-y-3">
            <div>
              <label htmlFor="lesson-title-ja" className="block text-xs font-medium text-slate-600">{t.admin.lessonTitleJa}</label>
              <input id="lesson-title-ja" type="text" value={lessonTitleJa} onChange={(e) => setLessonTitleJa(e.target.value)} className="mt-1 w-full rounded-xl border border-slate-300 px-3 py-2 text-sm" />
            </div>
            <div>
              <label htmlFor="lesson-title-my" className="block text-xs font-medium text-slate-600">{t.admin.lessonTitleMy}</label>
              <input id="lesson-title-my" type="text" value={lessonTitleMy} onChange={(e) => setLessonTitleMy(e.target.value)} className="mt-1 w-full rounded-xl border border-slate-300 px-3 py-2 text-sm" />
            </div>
            <div>
              <label htmlFor="lesson-order" className="block text-xs font-medium text-slate-600">{t.admin.sortOrder}</label>
              <input id="lesson-order" type="number" value={lessonOrder} onChange={(e) => setLessonOrder(Number(e.target.value))} className="mt-1 w-full rounded-xl border border-slate-300 px-3 py-2 text-sm" />
            </div>
            {formError && (
              <p role="alert" className="rounded-xl bg-red-50 px-3 py-2 text-sm text-red-700">{formError}</p>
            )}
          </div>
        </Modal>
      )}

      {editorOpen && editingQuestion && (isSpecificLesson || selectedLessonId === ALL_LESSONS_ID || openReports.some((r) => r.questions?.id === editingQuestion.id)) && (
        <QuestionEditor
          lessonId={editingQuestion.lesson_id}
          initialQuestion={editingQuestion}
          nextSortOrder={editingQuestion.sort_order}
          onSave={async () => {
            setEditorOpen(false);
            refreshQuestions();
            await loadDashboard();
          }}
          onCancel={() => setEditorOpen(false)}
        />
      )}

      {editorOpen && !editingQuestion && isSpecificLesson && selectedLessonId && (
        <QuestionEditor
          lessonId={selectedLessonId}
          initialQuestion={null}
          nextSortOrder={metadata?.nextSortOrder ?? 1}
          onSave={async () => {
            setEditorOpen(false);
            refreshQuestions();
          }}
          onCancel={() => setEditorOpen(false)}
        />
      )}

      {csvOpen && isSpecificLesson && selectedLessonId && (
        <CsvImportModal
          lessonId={selectedLessonId}
          startSortOrder={metadata?.nextSortOrder ?? 1}
          onImported={async () => {
            setCsvOpen(false);
            refreshQuestions();
          }}
          onClose={() => setCsvOpen(false)}
        />
      )}

      {preview && (
        <LessonPreviewModal
          lessonTitle={`${preview.lesson.title_ja} — ${preview.lesson.title_my}`}
          studyCards={preview.lesson.study_cards ?? []}
          questions={preview.questions}
          onClose={() => setPreview(null)}
        />
      )}

      {studyCardsOpen && activeLesson && (
        <StudyCardsModal
          lessonId={activeLesson.id}
          lessonTitle={`${activeLesson.title_ja} — ${activeLesson.title_my}`}
          initialCards={activeLesson.study_cards ?? []}
          onSaved={async () => {
            setStudyCardsOpen(false);
            refreshLessons();
          }}
          onClose={() => setStudyCardsOpen(false)}
        />
      )}
      <ConfirmDialog
        open={Boolean(deleteTarget)}
        title={
          deleteTarget?.kind === "unit"
            ? t.admin.deleteUnitTitle
            : deleteTarget?.kind === "lesson"
              ? t.admin.deleteLessonTitle
              : t.admin.deleteQuestionTitle
        }
        message={
          deleteTarget?.kind === "unit"
            ? `${t.admin.deleteUnitMessage} (${deleteTarget?.label ?? ""})`
            : deleteTarget?.kind === "lesson"
              ? `${t.admin.deleteLessonMessage} (${deleteTarget?.label ?? ""})`
              : `${t.admin.deleteQuestionMessage} (${deleteTarget?.label ?? ""})`
        }
        confirmLabel={t.common.delete}
        danger
        busy={busyKey !== null}
        onConfirm={() => void performDelete()}
        onCancel={() => setDeleteTarget(null)}
      />

      <ConfirmDialog
        open={Boolean(discardOpen)}
        title={t.common.discardChanges}
        message={t.common.discardChangesMessage}
        confirmLabel={t.common.delete}
        danger
        onConfirm={() => {
          if (discardOpen === "unit") setUnitFormOpen(false);
          if (discardOpen === "lesson") setLessonFormOpen(false);
          setDiscardOpen(null);
        }}
        onCancel={() => setDiscardOpen(null)}
      />
    </div>
  );
}
