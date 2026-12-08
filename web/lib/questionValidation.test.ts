import { describe, expect, it } from "vitest";
import { validateQuestionInput } from "./questionValidation";

const base = {
  type: "multiple_choice" as const,
  promptJa: "猫は寝る。",
  promptMy: "မြောင် အိပ်သည်။",
  options: ["猫は寝る。", "犬は寝る。"],
  correctAnswer: "猫は寝る。",
  explanationMy: "「は」",
};

describe("validateQuestionInput", () => {
  it("accepts a valid multiple-choice question", () => {
    const result = validateQuestionInput(base);
    expect(result.valid).toBe(true);
    expect(result.errors).toEqual({});
  });

  it("requires prompt/explanation/correct fields", () => {
    const result = validateQuestionInput({
      ...base,
      promptJa: " ",
      explanationMy: "",
    });
    expect(result.valid).toBe(false);
    expect(result.errors.promptJa).toBeTruthy();
    expect(result.errors.explanationMy).toBeTruthy();
  });

  it("choice types need at least 2 options", () => {
    const result = validateQuestionInput({ ...base, options: ["only"] });
    expect(result.valid).toBe(false);
    expect(result.errors.options).toContain("At least 2 options");
  });

  it("choice types need correct answer among options", () => {
    const result = validateQuestionInput({ ...base, correctAnswer: "鳥は飛ぶ。" });
    expect(result.valid).toBe(false);
    expect(result.errors.correctAnswer).toContain("one of the options");
  });

  it("rejects duplicate options", () => {
    const result = validateQuestionInput({ ...base, options: ["a", "a"] });
    expect(result.errors.options).toContain("duplicates");
  });

  it("counts dropped blank options", () => {
    const result = validateQuestionInput({
      ...base,
      options: ["猫は寝る。", "", "犬は寝る。", "  "],
    });
    expect(result.droppedBlankOptions).toBe(2);
    expect(result.cleanedOptions).toHaveLength(2);
  });

  it("sentence_reorder correct answer must be buildable from tokens", () => {
    const ok = validateQuestionInput({
      ...base,
      type: "sentence_reorder",
      options: ["猫", "は", "寝る"],
      correctAnswer: "猫 は 寝る",
    });
    expect(ok.valid).toBe(true);

    const bad = validateQuestionInput({
      ...base,
      type: "sentence_reorder",
      options: ["猫", "は"],
      correctAnswer: "猫 は 飛ぶ",
    });
    expect(bad.valid).toBe(false);
    expect(bad.errors.correctAnswer).toContain("飛ぶ");
  });

  it("fill_in_blank allows a free-text correct answer", () => {
    const result = validateQuestionInput({
      ...base,
      type: "fill_in_blank",
      options: [],
      correctAnswer: "です",
    });
    expect(result.valid).toBe(true);
  });
});
