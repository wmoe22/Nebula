"use client";

import { useMemo, useState, type ChangeEvent } from "react";
import { ConfirmDialog, Modal } from "@/components/Modal";
import { getSupabaseClient } from "@/lib/supabase";
import { useI18n } from "@/lib/i18n";
import { validateStudyCards } from "@/lib/studyCards";
import type { StudyCard } from "@/lib/types";

interface StudyCardsModalProps {
  lessonId: string;
  lessonTitle: string;
  initialCards: StudyCard[];
  onSaved: () => Promise<void>;
  onClose: () => void;
}

export function StudyCardsModal({
  lessonId,
  lessonTitle,
  initialCards,
  onSaved,
  onClose,
}: StudyCardsModalProps) {
  const { t } = useI18n();
  const [jsonText, setJsonText] = useState(
    JSON.stringify(initialCards, null, 2),
  );
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);
  const [confirmOverwrite, setConfirmOverwrite] = useState(false);
  const [confirmClear, setConfirmClear] = useState(false);
  const [clearIntent, setClearIntent] = useState(false);

  const parsed = useMemo(() => {
    try {
      return validateStudyCards(JSON.parse(jsonText) as unknown);
    } catch {
      return null;
    }
  }, [jsonText]);

  const dirty = jsonText !== JSON.stringify(initialCards, null, 2);

  const attemptClose = () => {
    if (saving) return;
    if (dirty && !window.confirm(t.common.discardChangesMessage)) return;
    onClose();
  };

  const handleFile = async (e: ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    e.target.value = "";
    if (!file) return;
    setError(null);
    setClearIntent(false);
    try {
      const result = validateStudyCards(
        JSON.parse(await file.text()) as unknown,
      );
      if (result.cards.length === 0) {
        setError(
          result.errors.length
            ? result.errors.join(" ")
            : "No study cards found in JSON.",
        );
        return;
      }
      setJsonText(JSON.stringify(result.cards, null, 2));
      if (result.errors.length > 0) {
        setError(result.errors.join(" "));
      }
    } catch {
      setError("Invalid JSON file.");
    }
  };

  const persist = async (cards: StudyCard[]) => {
    setSaving(true);
    setError(null);
    try {
      const supabase = getSupabaseClient();
      const { error: dbError } = await supabase
        .from("lessons")
        .update({ study_cards: cards })
        .eq("id", lessonId);
      if (dbError) {
        setError(dbError.message);
        return;
      }
      await onSaved();
    } catch (err) {
      setError(err instanceof Error ? err.message : t.common.saveFailed);
    } finally {
      setSaving(false);
    }
  };

  const handleSave = () => {
    if (saving) return;
    if (!parsed) {
      setError("Invalid JSON syntax.");
      return;
    }
    if (parsed.errors.length > 0) {
      setError(parsed.errors.join(" "));
      return;
    }
    if (parsed.cards.length === 0 && !clearIntent) {
      setError("No valid cards — saving an empty list would erase the lesson’s cards. Use “Clear all cards” if that is intended.");
      return;
    }
    if (initialCards.length > 0 && parsed.cards.length > 0) {
      setConfirmOverwrite(true);
      return;
    }
    void persist(parsed.cards);
  };

  const downloadCurrent = () => {
    const blob = new Blob([JSON.stringify(initialCards, null, 2)], {
      type: "application/json",
    });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = "learn_cards.json";
    a.click();
    URL.revokeObjectURL(url);
  };

  return (
    <>
      <Modal
        title={
          <span>
            {t.studyCards.title}
            <span className="block text-xs font-normal text-slate-500">{lessonTitle}</span>
          </span>
        }
        onClose={attemptClose}
        maxWidthClass="max-w-2xl"
        footer={
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div className="flex items-center gap-3">
              <button
                type="button"
                onClick={downloadCurrent}
                disabled={saving}
                className="text-xs font-semibold text-sky-700 hover:underline disabled:opacity-50"
              >
                {t.studyCards.downloadCurrent}
              </button>
              {initialCards.length > 0 && (
                <button
                  type="button"
                  disabled={saving}
                  onClick={() => setConfirmClear(true)}
                  className="text-xs font-semibold text-red-600 hover:underline disabled:opacity-50"
                >
                  {t.studyCards.clearCards}
                </button>
              )}
            </div>
            <div className="flex gap-2">
              <button
                type="button"
                onClick={attemptClose}
                disabled={saving}
                className="rounded-xl border border-slate-300 px-4 py-2 text-sm text-slate-700 disabled:opacity-50"
              >
                {t.common.cancel}
              </button>
              <button
                type="button"
                disabled={saving}
                onClick={handleSave}
                className="rounded-xl bg-sky-700 px-4 py-2 text-sm font-semibold text-white disabled:opacity-50"
              >
                {saving ? t.common.saving : t.studyCards.save}
              </button>
            </div>
          </div>
        }
      >
        <div className="space-y-3">
          <div>
            <label htmlFor="study-cards-file" className="block text-xs font-semibold text-slate-700">
              {t.studyCards.importLabel}
            </label>
            <input
              id="study-cards-file"
              type="file"
              accept=".json,application/json"
              onChange={handleFile}
              disabled={saving}
              className="mt-1 block w-full text-xs text-slate-600"
            />
          </div>

          <label htmlFor="study-cards-json" className="block text-xs font-semibold text-slate-700">
            JSON
          </label>
          <textarea
            id="study-cards-json"
            rows={12}
            value={jsonText}
            onChange={(e) => {
              setJsonText(e.target.value);
              setClearIntent(false);
            }}
            disabled={saving}
            className="w-full rounded-xl border border-slate-300 bg-slate-50 p-3 font-mono text-xs text-slate-800"
          />

          {parsed && (
            <p className="text-xs text-slate-600">
              {parsed.cards.length} {t.studyCards.cardsReady}
              {parsed.cards[0] && (
                <span className="text-slate-600"> · first: {parsed.cards[0].title_ja}</span>
              )}
              {initialCards.length > 0 && (
                <span className="text-slate-600"> · current: {initialCards.length}</span>
              )}
            </p>
          )}
          {parsed && parsed.errors.length > 0 && (
            <ul role="alert" className="max-h-28 space-y-0.5 overflow-y-auto rounded-xl bg-red-50 px-3 py-2 text-xs text-red-700">
              {parsed.errors.map((e, i) => (
                <li key={i}>{e}</li>
              ))}
            </ul>
          )}

          {error && (
            <p role="alert" className="rounded-xl bg-red-50 px-3 py-2 text-xs text-red-700">
              {error}
            </p>
          )}
        </div>
      </Modal>

      <ConfirmDialog
        open={confirmOverwrite}
        title={t.common.discardChanges}
        message={t.studyCards.overwriteConfirm}
        confirmLabel={t.common.save}
        busy={saving}
        onConfirm={() => {
          setConfirmOverwrite(false);
          if (parsed) void persist(parsed.cards);
        }}
        onCancel={() => setConfirmOverwrite(false)}
      />
      <ConfirmDialog
        open={confirmClear}
        title={t.studyCards.clearCards}
        message={t.studyCards.clearConfirm}
        confirmLabel={t.common.delete}
        danger
        busy={saving}
        onConfirm={() => {
          setConfirmClear(false);
          setClearIntent(true);
          void persist([]);
        }}
        onCancel={() => setConfirmClear(false)}
      />
    </>
  );
}
