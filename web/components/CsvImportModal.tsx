"use client";

import { useRef, useState, type ChangeEvent } from "react";
import { Modal } from "@/components/Modal";
import { csvTemplate, parseCsvQuestions, type ParsedQuestionRow, type SkippedRow } from "@/lib/csv";
import { getSupabaseClient } from "@/lib/supabase";
import { useI18n } from "@/lib/i18n";

interface CsvImportModalProps {
  lessonId: string;
  startSortOrder: number;
  onImported: () => Promise<void>;
  onClose: () => void;
}

const MAX_FILE_BYTES = 2 * 1024 * 1024;
const INSERT_CHUNK = 100;

export function CsvImportModal({
  lessonId,
  startSortOrder,
  onImported,
  onClose,
}: CsvImportModalProps) {
  const { t } = useI18n();
  const [rows, setRows] = useState<(ParsedQuestionRow & { id: string })[]>([]);
  const [skipped, setSkipped] = useState<SkippedRow[]>([]);
  const [fileName, setFileName] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [importing, setImporting] = useState(false);
  const [doneCount, setDoneCount] = useState(0);
  const processing = useRef(false);
  const [reading, setReading] = useState(false);

  const clearFile = () => {
    setRows([]);
    setSkipped([]);
    setFileName(null);
    setError(null);
    setDoneCount(0);
  };

  const handleFile = async (e: ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    e.target.value = "";
    if (!file || processing.current) return;
    clearFile();
    setError(null);
    if (file.size > MAX_FILE_BYTES) {
      setError(`${t.csvImport.parseError} (max 2 MB)`);
      return;
    }
    processing.current = true;
    setReading(true);
    try {
      const text = await file.text();
      const result = parseCsvQuestions(text, lessonId, startSortOrder);
      if (result.rows.length === 0) {
        setSkipped(result.skipped);
        setError(t.csvImport.parseError);
        return;
      }
      setRows(result.rows.map((row) => ({ ...row, id: crypto.randomUUID() })));
      setSkipped(result.skipped);
      setFileName(file.name);
    } catch (err) {
      setError(err instanceof Error ? err.message : t.csvImport.parseError);
    } finally {
      processing.current = false;
      setReading(false);
    }
  };

  const downloadTemplate = () => {
    const blob = new Blob([csvTemplate()], { type: "text/csv;charset=utf-8" });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = "questions_template.csv";
    a.click();
    URL.revokeObjectURL(url);
  };

  const handleImport = async () => {
    if (rows.length === 0 || processing.current) return;
    processing.current = true;
    setImporting(true);
    setError(null);
    let imported = doneCount;
    try {
      const supabase = getSupabaseClient();
      while (imported < rows.length) {
        const chunk = rows.slice(imported, imported + INSERT_CHUNK);
        // Keep row IDs across retries, including timeouts after a committed write.
        const { error: dbError } = await supabase
          .from("questions")
          .upsert(chunk, { onConflict: "id", ignoreDuplicates: true });
        if (dbError) throw new Error(dbError.message);
        imported += chunk.length;
        setDoneCount(imported);
      }
      await onImported();
    } catch (err) {
      const message = err instanceof Error ? err.message : t.common.saveFailed;
      setError(`${message} (${imported}/${rows.length})`);
    } finally {
      processing.current = false;
      setImporting(false);
    }
  };

  return (
    <Modal
      title={t.csvImport.title}
      onClose={importing ? () => {} : onClose}
      maxWidthClass="max-w-xl"
      footer={
        <div className="flex flex-wrap items-center justify-between gap-2">
          <button
            type="button"
            onClick={downloadTemplate}
            className="text-xs font-semibold text-green-700 hover:underline"
          >
            {t.csvImport.downloadTemplate}
          </button>
          <div className="flex gap-2">
            <button
              type="button"
              onClick={onClose}
              disabled={importing}
              className="rounded-xl border border-slate-300 px-4 py-2 text-sm font-medium text-slate-700 disabled:opacity-50"
            >
              {t.common.cancel}
            </button>
            <button
              type="button"
              onClick={handleImport}
              disabled={rows.length === 0 || reading || importing}
              className="rounded-xl bg-green-700 px-5 py-2 text-sm font-semibold text-white hover:bg-green-800 disabled:opacity-50"
            >
              {importing
                ? `${t.csvImport.importing} ${doneCount}/${rows.length}`
                : `${t.csvImport.importNow} (${rows.length - doneCount})`}
            </button>
          </div>
        </div>
      }
    >
      <p className="text-xs leading-relaxed text-slate-600">{t.csvImport.instructions}</p>
      <p className="mt-1 text-xs leading-relaxed text-slate-500">{t.csvImport.draftNote}</p>

      <div className="mt-4 flex flex-wrap items-center gap-3">
        <label className="inline-flex cursor-pointer rounded-xl border border-slate-300 bg-slate-50 px-4 py-2 text-sm font-medium text-slate-700 hover:bg-slate-100 focus-within:outline-2 focus-within:outline-offset-2">
          {t.csvImport.selectFile}
          <input
            type="file"
            accept=".csv,text/csv"
            onChange={handleFile}
            disabled={reading || importing}
            className="sr-only"
          />
        </label>
        {fileName && (
          <span className="flex items-center gap-2 text-xs text-slate-600">
            <span className="max-w-[220px] truncate font-medium">{fileName}</span>
            <button
              type="button"
              onClick={clearFile}
              disabled={importing}
              className="font-semibold text-red-600 hover:underline disabled:opacity-50"
            >
              {t.csvImport.clearFile}
            </button>
          </span>
        )}
      </div>

      {rows.length > 0 && (
        <p className="mt-3 rounded-xl bg-green-50 px-3 py-2 text-sm font-medium text-green-800">
          {rows.length} {t.csvImport.rowsReady}
          {skipped.length > 0 && (
            <span className="text-amber-700">
              {" "}· {skipped.length} {t.csvImport.skippedRows}
            </span>
          )}
        </p>
      )}

      {skipped.length > 0 && (
        <div className="mt-3 max-h-32 overflow-y-auto rounded-xl border border-amber-200 bg-amber-50 px-3 py-2">
          <ul className="space-y-0.5 text-xs text-amber-800">
            {skipped.map((s) => (
              <li key={s.line}>
                Line {s.line}: {s.reason}
              </li>
            ))}
          </ul>
        </div>
      )}

      {rows.length > 0 && (
        <div className="mt-3 max-h-44 space-y-1.5 overflow-y-auto">
          {rows.slice(0, 8).map((r, i) => (
            <div key={i} className="rounded-lg bg-slate-50 px-3 py-1.5 text-xs">
              <span className="font-semibold text-slate-800">#{r.sort_order}</span>{" "}
              <span className="text-slate-500">{r.type} · {r.skill}</span>{" "}
              <span className="text-slate-800">{r.prompt_ja}</span>
            </div>
          ))}
          {rows.length > 8 && (
            <p className="text-[11px] text-slate-600">… +{rows.length - 8} more</p>
          )}
        </div>
      )}

      {error && (
        <p role="alert" className="mt-3 rounded-xl bg-red-50 px-3 py-2 text-sm text-red-700">
          {error}
        </p>
      )}
    </Modal>
  );
}
