import type { StudyCard } from "./types";

export interface StudyCardValidation {
  cards: StudyCard[];
  errors: string[];
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

function isStringArrayOfRecords(
  value: unknown,
  fields: string[],
): boolean {
  return (
    Array.isArray(value) &&
    value.every(
      (item) =>
        isRecord(item) &&
        fields.every((f) => typeof item[f] === "string" && (item[f] as string).trim() !== ""),
    )
  );
}

/**
 * Validates untrusted JSON (file import or pasted textarea) into study cards.
 * Cards missing required fields are reported per-card and excluded;
 * a card with only optional-field shape problems is also rejected so the
 * mobile Learn phase never crashes on malformed rows.
 */
export function validateStudyCards(raw: unknown): StudyCardValidation {
  const list = Array.isArray(raw)
    ? raw
    : isRecord(raw) && Array.isArray(raw.cards)
      ? raw.cards
      : null;
  if (!list) {
    return { cards: [], errors: ["JSON must be an array of study cards or { cards: [...] }."] };
  }

  const cards: StudyCard[] = [];
  const errors: string[] = [];

  list.forEach((item, i) => {
    const label = `Card ${i + 1}`;
    if (!isRecord(item)) {
      errors.push(`${label}: not an object`);
      return;
    }
    const titleJa = item.title_ja;
    const titleMy = item.title_my;
    const bodyMy = item.body_my;
    if (typeof titleJa !== "string" || !titleJa.trim()) {
      errors.push(`${label}: missing title_ja`);
      return;
    }
    if (typeof titleMy !== "string" || !titleMy.trim()) {
      errors.push(`${label}: missing title_my`);
      return;
    }
    if (typeof bodyMy !== "string" || !bodyMy.trim()) {
      errors.push(`${label}: missing body_my`);
      return;
    }
    if (item.examples !== undefined && !isStringArrayOfRecords(item.examples, ["ja", "my"])) {
      errors.push(`${label}: examples must be [{ja, my}]`);
      return;
    }
    if (
      item.items !== undefined &&
      !isStringArrayOfRecords(item.items, ["ja", "reading", "my"])
    ) {
      errors.push(`${label}: items must be [{ja, reading, my}]`);
      return;
    }
    cards.push(item as unknown as StudyCard);
  });

  return { cards, errors };
}
