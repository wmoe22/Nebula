import { describe, expect, it } from "vitest";
import { csvTemplate, parseCsvQuestions, splitCsvLine } from "./csv";

const HEADER =
  "type,skill,grammar_tag,prompt_ja,prompt_my,options,correct_answer,explanation_my,audio_path,status";

describe("splitCsvLine", () => {
  it("handles quoted commas and escaped quotes", () => {
    expect(splitCsvLine('a,"b,c","d""e"')).toEqual(["a", "b,c", 'd"e']);
  });
});

describe("parseCsvQuestions", () => {
  it("parses a valid row and forces draft status", () => {
    const csv = [
      HEADER,
      'multiple_choice,grammar,wa,猫は寝る。,မြောင် အိပ်သည်।,"[""猫は寝る。"",""犬は寝る。""]",猫は寝る。,topic は,,published',
    ].join("\n");
    const { rows, skipped } = parseCsvQuestions(csv, "lesson-1", 5);
    expect(skipped).toEqual([]);
    expect(rows).toHaveLength(1);
    expect(rows[0].sort_order).toBe(5);
    expect(rows[0].status).toBe("draft"); // CSV said published — must be ignored
    expect(rows[0].options).toHaveLength(2);
    expect(rows[0].lesson_id).toBe("lesson-1");
  });

  it("skips rows with missing required fields and reports line numbers", () => {
    const csv = [
      HEADER,
      "multiple_choice,vocab,,あ,က,,あ,expl,,draft",
      "multiple_choice,vocab,,い,ခ,い|う,い,expl,,draft",
    ].join("\n");
    const { rows, skipped } = parseCsvQuestions(csv, "l", 1);
    // Row 2 (line 2): MC with no options.
    // Row 3 (line 3): valid.
    expect(rows).toHaveLength(1);
    expect(rows[0].correct_answer).toBe("い");
    expect(skipped).toEqual([
      { line: 2, reason: "At least 2 options are required for this exercise type." },
    ]);
  });

  it("rejects unknown enums instead of blindly casting them", () => {
    const csv = [
      HEADER,
      "bogus_type,vocab,,あ,က,あ|い,あ,expl,,draft",
      "multiple_choice,telepathy,,あ,က,あ|い,あ,expl,,draft",
    ].join("\n");
    const { rows, skipped } = parseCsvQuestions(csv, "l", 1);
    expect(rows).toHaveLength(0);
    expect(skipped.map((s) => s.reason)).toEqual([
      'Unknown type "bogus_type"',
      'Unknown skill "telepathy"',
    ]);
  });

  it("rejects duplicate options and correct answer not in options", () => {
    const dup = [
      HEADER,
      "multiple_choice,vocab,,あ,က,あ|あ,あ,expl,,draft",
    ].join("\n");
    expect(parseCsvQuestions(dup, "l", 1).skipped[0].reason).toBe("Options contain duplicates.");

    const notInOptions = [
      HEADER,
      "multiple_choice,vocab,,あ,က,あ|い,う,expl,,draft",
    ].join("\n");
    expect(parseCsvQuestions(notInOptions, "l", 1).skipped[0].reason).toBe(
      "Correct answer must be one of the options.",
    );
  });

  it("shares reorder token rules with the editor and keeps physical row numbers", () => {
    const csv = [
      HEADER,
      "sentence_reorder,grammar,,猫は猫。,က,猫|は|猫,猫 は 猫,expl,,draft",
      "",
      "sentence_reorder,grammar,,猫は猫。,က,猫|は,猫 は 猫,expl,,draft",
    ].join("\n");
    const { rows, skipped } = parseCsvQuestions(csv, "l", 1);
    expect(rows).toHaveLength(1);
    expect(skipped).toEqual([
      { line: 4, reason: "Correct answer uses word(s) not in options: 猫" },
    ]);
  });

  it("reports malformed JSON options", () => {
    const csv = [
      HEADER,
      'multiple_choice,vocab,,あ,က,"[broken",あ,expl,,draft',
    ].join("\n");
    const { rows, skipped } = parseCsvQuestions(csv, "l", 1);
    expect(rows).toHaveLength(0);
    expect(skipped[0].line).toBe(2);
  });

  it("throws when required columns are missing", () => {
    expect(() => parseCsvQuestions("a,b\n1,2", "l", 1)).toThrow(/Missing required column/);
    expect(() => parseCsvQuestions("type,prompt_ja", "l", 1)).toThrow();
  });

  it("template round-trips through the parser", () => {
    const { rows, skipped } = parseCsvQuestions(csvTemplate(), "l", 1);
    expect(skipped).toEqual([]);
    expect(rows).toHaveLength(1);
  });
});
