"use client";

import { useState } from "react";
import { Modal } from "@/components/Modal";
import { getAudioPublicUrl } from "@/lib/supabase";
import { useI18n } from "@/lib/i18n";
import type { Question, StudyCard } from "@/lib/types";

interface LessonPreviewModalProps {
  lessonTitle: string;
  studyCards?: StudyCard[];
  questions: Question[];
  onClose: () => void;
}

export function LessonPreviewModal({
  lessonTitle,
  studyCards = [],
  questions,
  onClose,
}: LessonPreviewModalProps) {
  const { t } = useI18n();
  const [phase, setPhase] = useState<"learn" | "practice">(
    studyCards.length > 0 ? "learn" : "practice",
  );
  const [cardIndex, setCardIndex] = useState(0);
  const [index, setIndex] = useState(0);
  const [selected, setSelected] = useState<string>("");
  const [pickedIndices, setPickedIndices] = useState<number[]>([]);
  const [checked, setChecked] = useState(false);
  const [isCorrect, setIsCorrect] = useState(false);
  const [score, setScore] = useState(0);
  const [finished, setFinished] = useState(false);

  const current = questions[index];

  const resetForNext = (nextIndex: number) => {
    if (nextIndex >= questions.length) {
      setFinished(true);
      return;
    }
    setIndex(nextIndex);
    setSelected("");
    setPickedIndices([]);
    setChecked(false);
    setIsCorrect(false);
  };

  const handleCheck = () => {
    if (!current) return;
    const answer =
      current.type === "sentence_reorder"
        ? pickedIndices.map((i) => current.options[i]).join(" ")
        : selected;
    const ok = answer.trim() === current.correct_answer.trim();
    setChecked(true);
    setIsCorrect(ok);
    if (ok) {
      setScore((prev) => prev + 1);
    }
  };

  const toggleWord = (optionIndex: number) => {
    if (checked) return;
    setPickedIndices((prev) =>
      prev.includes(optionIndex)
        ? prev.filter((i) => i !== optionIndex)
        : [...prev, optionIndex],
    );
  };

  const audioUrl = current ? getAudioPublicUrl(current.audio_path) : null;
  const canCheck =
    current?.type === "sentence_reorder"
      ? pickedIndices.length > 0
      : selected.length > 0;
  const draftCount = questions.filter((q) => q.status === "draft").length;

  return (
    <Modal
      title={
        <span>
          <span className="block text-xs font-semibold uppercase tracking-wide text-green-700">
            {t.preview.title}
          </span>
          {lessonTitle}
          {draftCount > 0 && (
            <span className="mt-1 block text-xs font-normal text-amber-700">
              {draftCount} draft question{draftCount === 1 ? "" : "s"} included in this preview
            </span>
          )}
        </span>
      }
      onClose={onClose}
      maxWidthClass="max-w-lg"
    >
      <div>

        {studyCards.length > 0 && (
          <div className="mt-3 flex gap-2">
            <button
              type="button"
              onClick={() => setPhase("learn")}
              className={`rounded-xl px-3 py-1.5 text-xs font-semibold ${
                phase === "learn"
                  ? "bg-sky-700 text-white"
                  : "border border-slate-200 text-slate-600"
              }`}
            >
              Learn Cards ({studyCards.length})
            </button>
            <button
              type="button"
              onClick={() => setPhase("practice")}
              className={`rounded-xl px-3 py-1.5 text-xs font-semibold ${
                phase === "practice"
                  ? "bg-green-700 text-white"
                  : "border border-slate-200 text-slate-600"
              }`}
            >
              Practice ({questions.length})
            </button>
          </div>
        )}

        {phase === "learn" && studyCards.length > 0 ? (
          <div className="mt-4">
            <div className="mb-3 flex items-center justify-between text-xs text-slate-500">
              <span className="rounded-md bg-sky-100 px-2 py-0.5 font-semibold text-sky-800">
                {studyCards[cardIndex].card_type}
              </span>
              <span>
                {cardIndex + 1} / {studyCards.length}
              </span>
            </div>
            <div className="rounded-2xl border border-slate-200 bg-slate-50 p-4">
              <p className="text-lg font-bold text-slate-900">
                {studyCards[cardIndex].title_ja}
              </p>
              <p className="mt-1 text-sm font-semibold text-sky-800">
                {studyCards[cardIndex].title_my}
              </p>
              {studyCards[cardIndex].grammar_pattern && (
                <p className="mt-2 inline-block rounded-lg bg-white px-2.5 py-1 font-mono text-xs text-slate-800">
                  {studyCards[cardIndex].grammar_pattern}
                </p>
              )}
              <p className="mt-3 text-sm leading-relaxed text-slate-700">
                {studyCards[cardIndex].body_my}
              </p>
              {(studyCards[cardIndex].examples ?? []).length > 0 && (
                <div className="mt-3 space-y-2 border-t border-slate-200 pt-3">
                  {studyCards[cardIndex].examples!.map((ex, i) => (
                    <div key={i} className="rounded-xl bg-white p-2.5 text-xs">
                      <p className="font-semibold text-slate-900">{ex.ja}</p>
                      <p className="mt-0.5 text-slate-600">{ex.my}</p>
                    </div>
                  ))}
                </div>
              )}
              {(studyCards[cardIndex].items ?? []).length > 0 && (
                <div className="mt-3 grid grid-cols-2 gap-2 border-t border-slate-200 pt-3">
                  {studyCards[cardIndex].items!.map((item, i) => (
                    <div key={i} className="rounded-xl bg-white p-2 text-xs">
                      <p className="font-bold text-slate-900">
                        {item.ja} ({item.reading})
                      </p>
                      <p className="text-slate-600">{item.my}</p>
                    </div>
                  ))}
                </div>
              )}
            </div>
            <div className="mt-4 flex justify-between">
              <button
                type="button"
                disabled={cardIndex === 0}
                onClick={() => setCardIndex((i) => Math.max(0, i - 1))}
                className="rounded-xl border border-slate-300 px-4 py-2 text-xs font-semibold text-slate-700 disabled:opacity-40"
              >
                Previous
              </button>
              {cardIndex + 1 < studyCards.length ? (
                <button
                  type="button"
                  onClick={() => setCardIndex((i) => i + 1)}
                  className="rounded-xl bg-sky-700 px-5 py-2 text-xs font-semibold text-white"
                >
                  Next Card
                </button>
              ) : (
                <button
                  type="button"
                  onClick={() => setPhase("practice")}
                  className="rounded-xl bg-green-700 px-5 py-2 text-xs font-semibold text-white"
                >
                  Start Practice
                </button>
              )}
            </div>
          </div>
        ) : questions.length === 0 ? (
          <p className="py-10 text-center text-sm text-slate-600">
            {t.preview.noQuestions}
          </p>
        ) : finished ? (
          <div className="py-10 text-center">
            <p className="text-2xl font-bold text-green-700">
              {t.preview.completed}
            </p>
            <p className="mt-2 text-lg font-semibold text-slate-800">
              {t.preview.score}: {score} / {questions.length}
            </p>
            <button
              type="button"
              onClick={onClose}
              className="mt-6 rounded-2xl bg-green-700 px-6 py-2.5 text-sm font-semibold text-white"
            >
              {t.common.close}
            </button>
          </div>
        ) : (
          <div className="mt-4">
            <div className="mb-4 flex items-center gap-3">
              <div className="h-2.5 flex-1 overflow-hidden rounded-full bg-slate-200">
                <div
                  className="h-full rounded-full bg-green-700 transition-all"
                  style={{
                    width: `${((index + 1) / questions.length) * 100}%`,
                  }}
                />
              </div>
              <span className="text-xs font-medium text-slate-600">
                {index + 1} / {questions.length}
              </span>
            </div>

            <div className="rounded-2xl border border-slate-200 bg-slate-50 p-4">
              <p className="text-lg font-bold text-slate-900">
                {current.prompt_ja}
              </p>
              <p className="mt-1 text-sm text-slate-700">{current.prompt_my}</p>

              {current.type === "listening" && (
                <div className="mt-3">
                  {audioUrl ? (
                    <audio controls src={audioUrl} className="h-9 w-full" />
                  ) : (
                    <p className="text-xs text-amber-700">{t.preview.noAudio}</p>
                  )}
                </div>
              )}
            </div>

            {current.type === "kanji_draw" ? (
              <div className="mt-4 rounded-2xl border border-dashed border-slate-300 bg-slate-50 p-4 text-center">
                <p className="text-xs font-semibold text-slate-500">
                  Target Kanji (Handwriting Canvas on Mobile)
                </p>
                <p className="mt-2 text-5xl font-bold text-slate-900">
                  {current.correct_answer}
                </p>
                <div className="mt-4 flex justify-center gap-2">
                  <button
                    type="button"
                    disabled={checked}
                    onClick={() => setSelected(current.correct_answer)}
                    className={`rounded-xl border px-4 py-2 text-xs font-semibold ${
                      selected === current.correct_answer
                        ? "border-green-600 bg-green-50 text-green-800"
                        : "border-slate-300 bg-white text-slate-700"
                    }`}
                  >
                    Simulate Match
                  </button>
                  <button
                    type="button"
                    disabled={checked}
                    onClick={() => setSelected("__mismatch__")}
                    className={`rounded-xl border px-4 py-2 text-xs font-semibold ${
                      selected === "__mismatch__"
                        ? "border-red-600 bg-red-50 text-red-800"
                        : "border-slate-300 bg-white text-slate-700"
                    }`}
                  >
                    Simulate Mismatch
                  </button>
                </div>
              </div>
            ) : current.type === "sentence_reorder" ? (
              <div className="mt-4">
                <p className="text-xs text-slate-500">{t.preview.tapWordsHint}</p>
                <div className="mt-2 min-h-12 rounded-2xl border border-dashed border-slate-300 bg-slate-50 p-3 text-sm font-semibold text-slate-900">
                  {pickedIndices.map((i) => current.options[i]).join(" ")}
                </div>
                <div className="mt-3 flex flex-wrap gap-2">
                  {current.options.map((word, optionIndex) => {
                    const picked = pickedIndices.includes(optionIndex);
                    return (
                      <button
                        key={optionIndex}
                        type="button"
                        disabled={checked}
                        onClick={() => toggleWord(optionIndex)}
                        className={`rounded-xl border px-3 py-2 text-sm font-medium ${
                          picked
                            ? "border-green-600 bg-green-50 text-green-800"
                            : "border-slate-300 bg-white text-slate-800"
                        }`}
                      >
                        {word}
                      </button>
                    );
                  })}
                </div>
                {!checked && pickedIndices.length > 0 && (
                  <button
                    type="button"
                    onClick={() => setPickedIndices([])}
                    className="mt-2 text-xs text-slate-500 underline"
                  >
                    {t.preview.clearWords}
                  </button>
                )}
              </div>
            ) : current.type === "fill_in_blank" ? (
              <div className="mt-4">
                <label htmlFor="preview-fill-answer" className="block text-xs font-medium text-slate-600">
                  {t.questionEditor.correctAnswer}
                </label>
                <input
                  id="preview-fill-answer"
                  type="text"
                  value={selected}
                  disabled={checked}
                  onChange={(e) => setSelected(e.target.value)}
                  className="mt-1 w-full rounded-xl border border-slate-300 px-3 py-2 text-sm disabled:bg-slate-100"
                />
              </div>
            ) : (
              <div className="mt-4 space-y-2">
                {current.options.map((opt) => (
                  <button
                    key={opt}
                    type="button"
                    disabled={checked}
                    onClick={() => setSelected(opt)}
                    className={`w-full rounded-2xl border px-4 py-3 text-left text-sm font-medium transition ${
                      selected === opt
                        ? "border-green-600 bg-green-50 text-green-900"
                        : "border-slate-200 bg-white text-slate-800 hover:bg-slate-50"
                    }`}
                  >
                    {opt}
                  </button>
                ))}
              </div>
            )}

            {checked && (
              <div
                className={`mt-4 rounded-2xl p-3 text-sm ${
                  isCorrect
                    ? "bg-green-50 text-green-900"
                    : "bg-red-50 text-red-900"
                }`}
              >
                <p className="font-bold">
                  {isCorrect ? t.preview.correct : t.preview.incorrect}
                </p>
                {!isCorrect && (
                  <p className="mt-1 text-xs leading-relaxed">
                    {current.explanation_my}
                  </p>
                )}
              </div>
            )}

            <div className="mt-5 flex justify-end">
              {!checked ? (
                <button
                  type="button"
                  disabled={!canCheck}
                  onClick={handleCheck}
                  className="rounded-2xl bg-green-700 px-6 py-2.5 text-sm font-semibold text-white disabled:opacity-40"
                >
                  {t.preview.check}
                </button>
              ) : (
                <button
                  type="button"
                  onClick={() => resetForNext(index + 1)}
                  className="rounded-2xl bg-slate-900 px-6 py-2.5 text-sm font-semibold text-white"
                >
                  {index + 1 >= questions.length
                    ? t.preview.finish
                    : t.preview.next}
                </button>
              )}
            </div>
          </div>
        )}
      </div>
    </Modal>
  );
}
