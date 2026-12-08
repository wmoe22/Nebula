"use client";

import { useMemo, useState, type ChangeEvent, type FormEvent } from "react";
import { ConfirmDialog, Modal } from "@/components/Modal";
import { getAudioPublicUrl, getSupabaseClient } from "@/lib/supabase";
import { useI18n } from "@/lib/i18n";
import { validateQuestionInput } from "@/lib/questionValidation";
import type {
  Question,
  QuestionStatus,
  QuestionType,
  SkillType,
} from "@/lib/types";

interface QuestionEditorProps {
  lessonId: string;
  initialQuestion: Question | null;
  nextSortOrder: number;
  onSave: () => Promise<void>;
  onCancel: () => void;
}

const MAX_AUDIO_BYTES = 10 * 1024 * 1024;
const CHOICE_TYPES: QuestionType[] = ["multiple_choice", "listening"];

export function QuestionEditor({
  lessonId,
  initialQuestion,
  nextSortOrder,
  onSave,
  onCancel,
}: QuestionEditorProps) {
  const { t } = useI18n();
  const [type, setType] = useState<QuestionType>(
    initialQuestion?.type ?? "multiple_choice",
  );
  const [skill, setSkill] = useState<SkillType>(initialQuestion?.skill ?? "vocab");
  const [grammarTag, setGrammarTag] = useState(initialQuestion?.grammar_tag ?? "");
  const [sortOrder, setSortOrder] = useState(
    initialQuestion?.sort_order ?? nextSortOrder,
  );
  const [status, setStatus] = useState<QuestionStatus>(
    initialQuestion?.status ?? "draft",
  );
  const [promptJa, setPromptJa] = useState(initialQuestion?.prompt_ja ?? "");
  const [promptMy, setPromptMy] = useState(initialQuestion?.prompt_my ?? "");
  const [options, setOptions] = useState<string[]>(
    initialQuestion?.options?.length ? initialQuestion.options : ["", ""],
  );
  const [correctAnswer, setCorrectAnswer] = useState(
    initialQuestion?.correct_answer ?? "",
  );
  const [explanationMy, setExplanationMy] = useState(
    initialQuestion?.explanation_my ?? "",
  );
  const [audioPath, setAudioPath] = useState<string | null>(
    initialQuestion?.audio_path ?? null,
  );
  const [audioName, setAudioName] = useState<string | null>(null);
  const [uploadingAudio, setUploadingAudio] = useState(false);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [fieldErrors, setFieldErrors] = useState<Record<string, string>>({});
  const [discardOpen, setDiscardOpen] = useState(false);
  const [submitted, setSubmitted] = useState(false);

  const validation = useMemo(
    () =>
      validateQuestionInput({
        type,
        promptJa,
        promptMy,
        options,
        correctAnswer,
        explanationMy,
      }),
    [type, promptJa, promptMy, options, correctAnswer, explanationMy],
  );

  const dirty = useMemo(() => {
    const current = JSON.stringify({
      type, skill, grammarTag, sortOrder, status, promptJa, promptMy,
      options, correctAnswer, explanationMy, audioPath,
    });
    const initial = JSON.stringify({
      type: initialQuestion?.type ?? "multiple_choice",
      skill: initialQuestion?.skill ?? "vocab",
      grammarTag: initialQuestion?.grammar_tag ?? "",
      sortOrder: initialQuestion?.sort_order ?? nextSortOrder,
      status: initialQuestion?.status ?? "draft",
      promptJa: initialQuestion?.prompt_ja ?? "",
      promptMy: initialQuestion?.prompt_my ?? "",
      options: initialQuestion?.options?.length ? initialQuestion.options : ["", ""],
      correctAnswer: initialQuestion?.correct_answer ?? "",
      explanationMy: initialQuestion?.explanation_my ?? "",
      audioPath: initialQuestion?.audio_path ?? null,
    });
    return current !== initial;
  }, [
    type, skill, grammarTag, sortOrder, status, promptJa, promptMy,
    options, correctAnswer, explanationMy, audioPath,
    initialQuestion, nextSortOrder,
  ]);

  const attemptClose = () => {
    if (saving || uploadingAudio) return;
    if (dirty) setDiscardOpen(true);
    else onCancel();
  };

  const handleAudioUpload = async (e: ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    e.target.value = "";
    if (!file) return;
    if (file.size > MAX_AUDIO_BYTES) {
      setError(t.questionEditor.audioTooLarge);
      return;
    }
    setUploadingAudio(true);
    setError(null);
    try {
      const supabase = getSupabaseClient();
      const safeName = file.name.replace(/[^a-zA-Z0-9._-]/g, "_");
      const objectPath = `${lessonId}/${Date.now()}_${safeName}`;
      const { error: uploadError } = await supabase.storage
        .from("audio")
        .upload(objectPath, file, { upsert: true });
      if (uploadError) {
        setError(uploadError.message);
        return;
      }
      setAudioPath(objectPath);
      setAudioName(file.name);
    } catch (err) {
      setError(err instanceof Error ? err.message : t.common.saveFailed);
    } finally {
      setUploadingAudio(false);
    }
  };

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault();
    if (saving || uploadingAudio) return;
    setSubmitted(true);
    setError(null);
    if (!validation.valid) {
      setFieldErrors(validation.errors);
      return;
    }
    setFieldErrors({});

    setSaving(true);
    try {
      const supabase = getSupabaseClient();
      const payload = {
        lesson_id: lessonId,
        sort_order: sortOrder,
        type,
        skill,
        grammar_tag: grammarTag.trim(),
        prompt_ja: promptJa.trim(),
        prompt_my: promptMy.trim(),
        options: validation.cleanedOptions,
        correct_answer: correctAnswer.trim(),
        explanation_my: explanationMy.trim(),
        audio_path: audioPath,
        status,
      };

      const { error: dbError } = initialQuestion
        ? await supabase
            .from("questions")
            .update(payload)
            .eq("id", initialQuestion.id)
        : await supabase.from("questions").insert(payload);

      if (dbError) {
        setError(dbError.message);
        return;
      }
      await onSave();
    } catch (err) {
      setError(err instanceof Error ? err.message : t.common.saveFailed);
    } finally {
      setSaving(false);
    }
  };

  const audioUrl = getAudioPublicUrl(audioPath);
  const isChoice = CHOICE_TYPES.includes(type);
  const showErrors = submitted || Object.keys(fieldErrors).length > 0;
  const fieldError = (key: "promptJa" | "promptMy" | "options" | "correctAnswer" | "explanationMy") =>
    showErrors ? (fieldErrors[key] ?? (submitted ? validation.errors[key] : undefined)) : undefined;

  const inputClass = (invalid?: string) =>
    `mt-1 w-full rounded-xl border px-3 py-2 text-sm ${
      invalid ? "border-red-400 bg-red-50" : "border-slate-300"
    }`;

  const friendlyAudioName =
    audioName ??
    (audioPath ? audioPath.split("/").pop()?.replace(/^\d+_/, "") ?? audioPath : null);

  return (
    <>
      <Modal
        title={initialQuestion ? t.admin.editQuestion : t.admin.addQuestion}
        onClose={attemptClose}
        maxWidthClass="max-w-2xl"
        footer={
          <div className="flex items-center justify-between gap-2">
            <p className="text-xs text-slate-600">
              {validation.droppedBlankOptions > 0
                ? `${validation.droppedBlankOptions} ${t.questionEditor.blankOptionsDropped}`
                : ""}
            </p>
            <div className="flex gap-2">
              <button
                type="button"
                onClick={attemptClose}
                disabled={saving || uploadingAudio}
                className="rounded-xl border border-slate-300 px-4 py-2 text-sm font-medium text-slate-700 disabled:opacity-50"
              >
                {t.common.cancel}
              </button>
              <button
                type="submit"
                form="question-editor-form"
                disabled={saving || uploadingAudio}
                className="rounded-xl bg-green-700 px-5 py-2 text-sm font-semibold text-white hover:bg-green-800 disabled:opacity-50"
              >
                {saving
                  ? t.common.saving
                  : uploadingAudio
                    ? t.questionEditor.uploading
                    : t.common.save}
              </button>
            </div>
          </div>
        }
      >
        <form id="question-editor-form" onSubmit={handleSubmit} className="space-y-4" noValidate>
          <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
            <div>
              <label htmlFor="q-type" className="block text-xs font-medium text-slate-600">
                {t.questionEditor.type}
              </label>
              <select
                id="q-type"
                value={type}
                onChange={(e) => setType(e.target.value as QuestionType)}
                className="mt-1 w-full rounded-xl border border-slate-300 px-2.5 py-2 text-sm"
              >
                <option value="multiple_choice">multiple_choice</option>
                <option value="fill_in_blank">fill_in_blank</option>
                <option value="sentence_reorder">sentence_reorder</option>
                <option value="listening">listening</option>
                <option value="kanji_draw">kanji_draw</option>
              </select>
            </div>
            <div>
              <label htmlFor="q-skill" className="block text-xs font-medium text-slate-600">
                {t.questionEditor.skill}
              </label>
              <select
                id="q-skill"
                value={skill}
                onChange={(e) => setSkill(e.target.value as SkillType)}
                className="mt-1 w-full rounded-xl border border-slate-300 px-2.5 py-2 text-sm"
              >
                <option value="vocab">vocab</option>
                <option value="grammar">grammar</option>
                <option value="reading">reading</option>
                <option value="listening">listening</option>
              </select>
            </div>
            <div>
              <label htmlFor="q-status" className="block text-xs font-medium text-slate-600">
                {t.admin.status}
              </label>
              <select
                id="q-status"
                value={status}
                onChange={(e) => setStatus(e.target.value as QuestionStatus)}
                className="mt-1 w-full rounded-xl border border-slate-300 px-2.5 py-2 text-sm"
              >
                <option value="draft">{t.admin.draft}</option>
                <option value="reviewed">{t.admin.reviewed}</option>
                <option value="published">{t.admin.published}</option>
              </select>
            </div>
            <div>
              <label htmlFor="q-sort" className="block text-xs font-medium text-slate-600">
                {t.admin.sortOrder}
              </label>
              <input
                id="q-sort"
                type="number"
                value={sortOrder}
                onChange={(e) => setSortOrder(Number(e.target.value))}
                className="mt-1 w-full rounded-xl border border-slate-300 px-2.5 py-2 text-sm"
              />
            </div>
          </div>

          <div>
            <label htmlFor="q-tag" className="block text-xs font-medium text-slate-600">
              {t.questionEditor.grammarTag}
            </label>
            <input
              id="q-tag"
              type="text"
              value={grammarTag}
              onChange={(e) => setGrammarTag(e.target.value)}
              placeholder="wa_particle"
              className="mt-1 w-full rounded-xl border border-slate-300 px-3 py-2 text-sm"
            />
          </div>

          <div>
            <label htmlFor="q-prompt-ja" className="block text-xs font-medium text-slate-600">
              {t.questionEditor.promptJa}
            </label>
            <textarea
              id="q-prompt-ja"
              rows={2}
              value={promptJa}
              onChange={(e) => setPromptJa(e.target.value)}
              aria-invalid={Boolean(fieldError("promptJa"))}
              className={inputClass(fieldError("promptJa"))}
            />
            {fieldError("promptJa") && (
              <p role="alert" className="mt-1 text-xs text-red-600">{fieldError("promptJa")}</p>
            )}
          </div>

          <div>
            <label htmlFor="q-prompt-my" className="block text-xs font-medium text-slate-600">
              {t.questionEditor.promptMy}
            </label>
            <textarea
              id="q-prompt-my"
              rows={2}
              value={promptMy}
              onChange={(e) => setPromptMy(e.target.value)}
              aria-invalid={Boolean(fieldError("promptMy"))}
              className={inputClass(fieldError("promptMy"))}
            />
            {fieldError("promptMy") && (
              <p role="alert" className="mt-1 text-xs text-red-600">{fieldError("promptMy")}</p>
            )}
          </div>

          <div>
            <div className="flex items-center justify-between">
              <span className="block text-xs font-medium text-slate-600">
                {t.questionEditor.options}
              </span>
              <button
                type="button"
                disabled={uploadingAudio || saving}
                onClick={() => setOptions((prev) => [...prev, ""])}
                className="text-xs font-semibold text-green-700 hover:underline disabled:opacity-50"
              >
                + {t.questionEditor.addOption}
              </button>
            </div>
            <div className="mt-1.5 space-y-2">
              {options.map((opt, idx) => (
                <div key={idx} className="flex items-center gap-2">
                  {isChoice && (
                    <input
                      type="radio"
                      name="correct-option"
                      aria-label={t.questionEditor.correctOption}
                      checked={correctAnswer.trim() !== "" && correctAnswer.trim() === opt.trim()}
                      onChange={() => setCorrectAnswer(opt)}
                      className="h-4 w-4 shrink-0 accent-green-600"
                    />
                  )}
                  <input
                    type="text"
                    value={opt}
                    aria-label={`${t.questionEditor.options} ${idx + 1}`}
                    onChange={(e) => {
                      const next = options.map((item, i) =>
                        i === idx ? e.target.value : item,
                      );
                      setOptions(next);
                      if (isChoice && correctAnswer.trim() === opt.trim()) {
                        setCorrectAnswer(e.target.value);
                      }
                    }}
                    className={`flex-1 rounded-xl border px-3 py-1.5 text-sm ${
                      fieldError("options") ? "border-red-400 bg-red-50" : "border-slate-300"
                    }`}
                  />
                  <button
                    type="button"
                    disabled={options.length <= 1}
                    onClick={() => {
                      setOptions((prev) => prev.filter((_, i) => i !== idx));
                      if (correctAnswer.trim() === opt.trim()) setCorrectAnswer("");
                    }}
                    className="rounded-xl border border-slate-200 px-2.5 py-1.5 text-xs text-red-600 hover:bg-red-50 disabled:opacity-40"
                  >
                    {t.common.delete}
                  </button>
                </div>
              ))}
            </div>
            {fieldError("options") && (
              <p role="alert" className="mt-1 text-xs text-red-600">{fieldError("options")}</p>
            )}
          </div>

          <div>
            <label htmlFor="q-correct" className="block text-xs font-medium text-slate-600">
              {t.questionEditor.correctAnswer}
            </label>
            <input
              id="q-correct"
              type="text"
              value={correctAnswer}
              onChange={(e) => setCorrectAnswer(e.target.value)}
              aria-invalid={Boolean(fieldError("correctAnswer"))}
              className={inputClass(fieldError("correctAnswer"))}
            />
            {fieldError("correctAnswer") && (
              <p role="alert" className="mt-1 text-xs text-red-600">{fieldError("correctAnswer")}</p>
            )}
          </div>

          <div>
            <label htmlFor="q-explanation" className="block text-xs font-medium text-slate-600">
              {t.questionEditor.explanationMy}
            </label>
            <textarea
              id="q-explanation"
              rows={2}
              value={explanationMy}
              onChange={(e) => setExplanationMy(e.target.value)}
              aria-invalid={Boolean(fieldError("explanationMy"))}
              className={inputClass(fieldError("explanationMy"))}
            />
            {fieldError("explanationMy") && (
              <p role="alert" className="mt-1 text-xs text-red-600">{fieldError("explanationMy")}</p>
            )}
          </div>

          <div className="rounded-2xl border border-slate-200 bg-slate-50 p-3">
            <span className="block text-xs font-medium text-slate-600">
              {t.questionEditor.audioFile}
            </span>
            <p className="mt-0.5 text-[11px] text-slate-600">{t.questionEditor.audioHint}</p>
            <div className="mt-2 flex flex-wrap items-center gap-3">
              <label
                className={`rounded-xl border border-slate-300 bg-white px-3 py-1.5 text-xs font-medium text-slate-700 ${
                  uploadingAudio || saving ? "pointer-events-none opacity-50" : "cursor-pointer hover:bg-slate-100"
                }`}
              >
                {uploadingAudio ? t.questionEditor.uploading : t.questionEditor.uploadAudio}
                <input
                  type="file"
                  accept="audio/*,.mp3,.wav,.m4a,.ogg"
                  disabled={uploadingAudio || saving}
                  onChange={handleAudioUpload}
                  className="hidden"
                />
              </label>
              {friendlyAudioName && (
                <span className="flex items-center gap-2 text-xs text-slate-700">
                  <span className="max-w-[260px] truncate">{friendlyAudioName}</span>
                  <button
                    type="button"
                    disabled={uploadingAudio}
                    onClick={() => {
                      setAudioPath(null);
                      setAudioName(null);
                    }}
                    className="font-semibold text-red-600 hover:underline disabled:opacity-50"
                  >
                    {t.questionEditor.removeAudio}
                  </button>
                </span>
              )}
            </div>
            {audioUrl && (
              <audio controls src={audioUrl} className="mt-2 h-9 w-full" />
            )}
          </div>

          {error && (
            <p role="alert" className="rounded-xl bg-red-50 px-3 py-2 text-sm text-red-700">
              {error}
            </p>
          )}
        </form>
      </Modal>

      <ConfirmDialog
        open={discardOpen}
        title={t.common.discardChanges}
        message={t.common.discardChangesMessage}
        confirmLabel={t.common.delete}
        danger
        onConfirm={() => {
          setDiscardOpen(false);
          onCancel();
        }}
        onCancel={() => setDiscardOpen(false)}
      />
    </>
  );
}
