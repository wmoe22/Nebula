import { describe, expect, it } from "vitest";
import { validateStudyCards } from "./studyCards";

const validCard = {
  id: "c1",
  card_type: "grammar",
  title_ja: "猫は寝る。",
  title_my: "မြောင် အိပ်သည်။",
  body_my: "「は」 topic marker",
};

describe("validateStudyCards", () => {
  it("accepts a valid card array", () => {
    const result = validateStudyCards([validCard]);
    expect(result.errors).toEqual([]);
    expect(result.cards).toHaveLength(1);
  });

  it("accepts the {cards: [...]} wrapper shape", () => {
    const result = validateStudyCards({ cards: [validCard] });
    expect(result.cards).toHaveLength(1);
  });

  it("reports each bad card by index and keeps good ones", () => {
    const result = validateStudyCards([
      validCard,
      { title_ja: "x" },
      "nope",
      { ...validCard, body_my: "  " },
    ]);
    expect(result.cards).toHaveLength(1);
    expect(result.errors).toEqual([
      "Card 2: missing title_my",
      "Card 3: not an object",
      "Card 4: missing body_my",
    ]);
  });

  it("rejects malformed examples/items shapes", () => {
    const badExamples = validateStudyCards([
      { ...validCard, examples: [{ ja: "x" }] },
    ]);
    expect(badExamples.errors[0]).toContain("examples must be");
    const badItems = validateStudyCards([{ ...validCard, items: [{ ja: "x" }] }]);
    expect(badItems.errors[0]).toContain("items must be");
  });

  it("empty array is valid-but-empty (caller must guard against accidental wipe)", () => {
    expect(validateStudyCards([])).toEqual({ cards: [], errors: [] });
  });

  it("rejects non-array input", () => {
    expect(validateStudyCards(42).errors).toHaveLength(1);
    expect(validateStudyCards(null).errors).toHaveLength(1);
  });
});
