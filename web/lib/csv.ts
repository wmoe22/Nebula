import { validateQuestionInput } from "./questionValidation";
import type { QuestionStatus, QuestionType, SkillType } from "./types";

export interface ParsedQuestionRow {
  lesson_id: string;
  sort_order: number;
  type: QuestionType;
  skill: SkillType;
  grammar_tag: string;
  prompt_ja: string;
  prompt_my: string;
  options: string[];
  correct_answer: string;
  explanation_my: string;
  audio_path: string | null;
  status: QuestionStatus;
}

export interface SkippedRow {
  line: number;
  reason: string;
}

export interface CsvParseResult {
  rows: ParsedQuestionRow[];
  skipped: SkippedRow[];
}

export const QUESTION_TYPES: QuestionType[] = [
  "multiple_choice",
  "fill_in_blank",
  "sentence_reorder",
  "listening",
  "kanji_draw",
];

export const SKILL_TYPES: SkillType[] = ["vocab", "grammar", "reading", "listening"];

export function splitCsvLine(line: string): string[] {
  const cells: string[] = [];
  let current = "";
  let inQuotes = false;
  for (let i = 0; i < line.length; i += 1) {
    const ch = line[i];
    if (ch === '"') {
      if (inQuotes && line[i + 1] === '"') {
        current += '"';
        i += 1;
      } else {
        inQuotes = !inQuotes;
      }
    } else if (ch === "," && !inQuotes) {
      cells.push(current.trim());
      current = "";
    } else {
      current += ch;
    }
  }
  cells.push(current.trim());
  return cells;
}

export function csvTemplate(): string {
  const header =
    "type,skill,grammar_tag,prompt_ja,prompt_my,options,correct_answer,explanation_my,audio_path";
  const sample =
    'multiple_choice,grammar,wa_particle,猫は寝る。,မြောင်သည် အိပ်နေသည်။,猫は寝る。|犬は寝る。,猫は寝る。,「は」topic particle...,';
  return `${header}\n${sample}\n`;
}

export function parseCsvQuestions(
  text: string,
  lessonId: string,
  startSortOrder: number,
): CsvParseResult {
  const lines = text.split(/\r?\n/);
  if (lines.length < 2) {
    throw new Error("CSV needs a header row and at least one data row.");
  }

  const headers = splitCsvLine(lines[0]).map((h) => h.trim());
  const idx = (name: string) => headers.indexOf(name);
  const required = ["type", "prompt_ja", "prompt_my", "correct_answer", "explanation_my"];
  const missing = required.filter((name) => idx(name) < 0);
  if (missing.length > 0) {
    throw new Error(`Missing required column(s): ${missing.join(", ")}`);
  }

  const rows: ParsedQuestionRow[] = [];
  const skipped: SkippedRow[] = [];

  for (let i = 1; i < lines.length; i += 1) {
    if (!lines[i].trim()) continue;
    const lineNumber = i + 1;
    const cols = splitCsvLine(lines[i]);
    const get = (name: string) => {
      const colIdx = idx(name);
      return colIdx >= 0 ? (cols[colIdx] ?? "") : "";
    };

    const fail = (reason: string) => skipped.push({ line: lineNumber, reason });

    const typeRaw = get("type").trim() || "multiple_choice";
    const type = QUESTION_TYPES.find((item) => item === typeRaw);
    if (!type) {
      fail(`Unknown type "${typeRaw}"`);
      continue;
    }
    const skillRaw = get("skill").trim() || "vocab";
    const skill = SKILL_TYPES.find((item) => item === skillRaw);
    if (!skill) {
      fail(`Unknown skill "${skillRaw}"`);
      continue;
    }

    const promptJa = get("prompt_ja").trim();
    const promptMy = get("prompt_my").trim();
    const correctAnswer = get("correct_answer").trim();
    const explanationMy = get("explanation_my").trim();
    const rawOptions = get("options").trim();
    let options: string[] = [];
    try {
      if (rawOptions.startsWith("[")) {
        const parsed: unknown = JSON.parse(rawOptions);
        if (!Array.isArray(parsed) || parsed.some((o) => typeof o !== "string")) {
          fail("options JSON must be an array of strings");
          continue;
        }
        options = parsed;
      } else if (rawOptions) {
        options = rawOptions.split("|");
      }
    } catch {
      fail("options JSON is malformed");
      continue;
    }

    const validation = validateQuestionInput({
      type,
      promptJa,
      promptMy,
      options,
      correctAnswer,
      explanationMy,
    });
    if (!validation.valid) {
      fail(Object.values(validation.errors).join(" "));
      continue;
    }

    rows.push({
      lesson_id: lessonId,
      sort_order: startSortOrder + rows.length,
      type,
      skill,
      grammar_tag: get("grammar_tag").trim(),
      prompt_ja: promptJa,
      prompt_my: promptMy,
      options: validation.cleanedOptions,
      correct_answer: correctAnswer,
      explanation_my: explanationMy,
      audio_path: get("audio_path").trim() || null,
      // Imports always land as drafts; publishing happens via review flow.
      status: "draft",
    });
  }

  return { rows, skipped };
}
