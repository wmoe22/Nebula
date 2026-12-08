import type { QuestionType } from "./types";

export interface QuestionInput {
  type: QuestionType;
  promptJa: string;
  promptMy: string;
  options: string[];
  correctAnswer: string;
  explanationMy: string;
}

export type QuestionFieldErrors = Partial<
  Record<"promptJa" | "promptMy" | "options" | "correctAnswer" | "explanationMy", string>
>;

export interface QuestionValidation {
  errors: QuestionFieldErrors;
  cleanedOptions: string[];
  droppedBlankOptions: number;
  valid: boolean;
}

const CHOICE_TYPES: QuestionType[] = ["multiple_choice", "listening"];

/**
 * Single source of truth for question validity, shared by the editor UI
 * (per-field messages) and unit tests. Rules mirror mobile grading:
 * choice types need ≥2 distinct options with the correct answer among them;
 * sentence_reorder's correct answer must be buildable from the tokens.
 */
export function validateQuestionInput(input: QuestionInput): QuestionValidation {
  const errors: QuestionFieldErrors = {};
  const cleanedOptions = input.options.map((o) => o.trim()).filter(Boolean);
  const droppedBlankOptions = input.options.length - cleanedOptions.length;
  const correct = input.correctAnswer.trim();

  if (!input.promptJa.trim()) errors.promptJa = "Japanese prompt is required.";
  if (!input.promptMy.trim()) errors.promptMy = "Burmese prompt is required.";
  if (!correct) errors.correctAnswer = "Correct answer is required.";
  if (!input.explanationMy.trim())
    errors.explanationMy = "Burmese explanation is required.";

  if (input.type !== "sentence_reorder" && new Set(cleanedOptions).size !== cleanedOptions.length) {
    errors.options = "Options contain duplicates.";
  }

  if (CHOICE_TYPES.includes(input.type)) {
    if (cleanedOptions.length < 2) {
      errors.options = "At least 2 options are required for this exercise type.";
    } else if (correct && !cleanedOptions.includes(correct)) {
      errors.correctAnswer = "Correct answer must be one of the options.";
    }
  }

  if (input.type === "sentence_reorder" && correct) {
    const available = new Map<string, number>();
    for (const token of cleanedOptions) {
      available.set(token, (available.get(token) ?? 0) + 1);
    }
    const missing: string[] = [];
    for (const token of correct.split(/\s+/)) {
      const remaining = available.get(token) ?? 0;
      if (remaining === 0) missing.push(token);
      else available.set(token, remaining - 1);
    }
    if (missing.length > 0) {
      errors.correctAnswer = `Correct answer uses word(s) not in options: ${missing.join(", ")}`;
    }
  }

  return {
    errors,
    cleanedOptions,
    droppedBlankOptions,
    valid: Object.keys(errors).length === 0,
  };
}
