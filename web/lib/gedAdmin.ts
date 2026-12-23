export const SUBJECTS = ["math", "languageArts", "science", "socialStudies"] as const;
export const SUBJECT_LABELS = {
  math: "Mathematical Reasoning",
  languageArts: "Language Arts",
  science: "Science",
  socialStudies: "Social Studies",
} satisfies Record<Subject, string>;

export type Subject = (typeof SUBJECTS)[number];
export type Skills = Readonly<Record<Subject, Readonly<Record<string, string>>>>;

export const FORMATS = ["choice", "short", "essay", "dropdown", "select-area", "drag-drop"] as const;
export const FORMAT_LABELS = {
  choice: "Multiple choice",
  short: "Short answer",
  essay: "Extended response",
  dropdown: "Dropdown",
  "select-area": "Select an area",
  "drag-drop": "Drag and drop",
} satisfies Record<Format, string>;
type Format = (typeof FORMATS)[number];
export const DIFFICULTIES = ["easy", "medium", "hard"] as const;
export const PLACEMENTS = ["practice", "diagnostic", "reserve"] as const;
export const STATUS_LABELS = { draft: "Draft", in_review: "In review", approved: "Approved", retired: "Retired" };

export type PreviewReference = {
  key: string;
  subject: Subject;
  number: number;
  questionPage: number;
  component: string;
};

export type EditorialItem = {
  subject: Subject;
  skill: string;
  format: Format;
  difficulty?: (typeof DIFFICULTIES)[number];
  placement: (typeof PLACEMENTS)[number];
  expectedSeconds: number;
  status: keyof typeof STATUS_LABELS;
  origin: "in-house";
  author: string;
  authorId: string;
  reviewer: string | null;
  reviewerId: string | null;
  independentAnswer: string | null;
  prompt: string;
  choices: string[];
  orderOptions: string[];
  regions: number[][];
  solution: { answer: string; explanation: string; wrongReasons?: Record<string, string>; accepted: string[] };
  variantGroup: string;
  passageGroup: string;
  passage: string;
  figure: { file: string; path: string; description: string } | null;
  referenceUrl: string;
  missingComponent: string;
  notes: string;
};

export type EditorialRow = {
  id: string;
  source_key: string | null;
  revision: number;
  item: EditorialItem;
};

export type Specification = {
  practiceTarget: number;
  reserveTarget: number;
  instructions: string;
  criteria: string;
  revisionNotes: string;
};

export type SpecificationRow = { id: string; revision: number; spec: Specification };

export type EditorIdentity = { id: string; label: string };

function isOption<T extends string>(options: readonly T[], value: unknown): value is T {
  return options.some((option) => option === value);
}

function isObject(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

const plainText = (value: unknown) => typeof value === "string" ? value : "";
const nullableText = (value: unknown) => typeof value === "string" ? value : null;
const count = (value: unknown) => typeof value === "number" && Number.isSafeInteger(value) && value >= 0 ? value : 0;
const stringList = (value: unknown): string[] => Array.isArray(value) ? value.filter((value): value is string => typeof value === "string") : [];

export function parseEditorialRow(value: unknown): EditorialRow {
  if (!isObject(value) || typeof value.id !== "string" || !count(value.revision) || !isObject(value.item)) {
    throw new Error("The question bank returned an invalid record.");
  }
  const item = value.item;
  const difficulty = item.difficulty == null || item.difficulty === "" ? undefined : item.difficulty;
  if (!isOption(SUBJECTS, item.subject) || !isOption(FORMATS, item.format)
      || (difficulty !== undefined && !isOption(DIFFICULTIES, difficulty)) || !isOption(PLACEMENTS, item.placement)
      || !isOption(Object.keys(STATUS_LABELS).filter((key): key is keyof typeof STATUS_LABELS => Object.hasOwn(STATUS_LABELS, key)), item.status)
      || item.origin !== "in-house" || !isObject(item.solution)) {
    throw new Error(`Question ${value.id} has invalid metadata.`);
  }
  const figure = isObject(item.figure) ? {
    file: plainText(item.figure.file),
    path: plainText(item.figure.path),
    description: plainText(item.figure.description),
  } : null;
  return {
    id: value.id,
    source_key: nullableText(value.source_key),
    revision: count(value.revision),
    item: {
      subject: item.subject,
      format: item.format,
      difficulty,
      placement: item.placement,
      status: item.status,
      origin: "in-house",
      expectedSeconds: count(item.expectedSeconds),
      skill: plainText(item.skill),
      author: plainText(item.author),
      authorId: plainText(item.authorId),
      reviewer: nullableText(item.reviewer),
      reviewerId: nullableText(item.reviewerId),
      independentAnswer: nullableText(item.independentAnswer),
      prompt: plainText(item.prompt),
      choices: stringList(item.choices),
      orderOptions: stringList(item.orderOptions),
      regions: Array.isArray(item.regions) ? item.regions.filter(
        (region): region is number[] => Array.isArray(region) && region.every((value) => typeof value === "number" && Number.isFinite(value)),
      ) : [],
      solution: {
        answer: plainText(item.solution.answer),
        explanation: plainText(item.solution.explanation),
        ...(isObject(item.solution.wrongReasons) && {
          wrongReasons: Object.fromEntries(Object.entries(item.solution.wrongReasons)
            .map(([choice, reason]) => [choice, plainText(reason)])),
        }),
        accepted: stringList(item.solution.accepted),
      },
      variantGroup: plainText(item.variantGroup),
      passageGroup: plainText(item.passageGroup),
      passage: plainText(item.passage),
      figure,
      referenceUrl: plainText(item.referenceUrl),
      missingComponent: plainText(item.missingComponent),
      notes: plainText(item.notes),
    },
  };
}

export function emptySpecification(): Specification {
  return { practiceTarget: 0, reserveTarget: 0, instructions: "", criteria: "", revisionNotes: "" };
}

export function parseSpecificationRow(value: unknown): SpecificationRow {
  if (!isObject(value) || typeof value.id !== "string" || !count(value.revision) || !isObject(value.spec)) {
    throw new Error("The blueprint returned an invalid specification.");
  }
  return {
    id: value.id,
    revision: count(value.revision),
    spec: {
      practiceTarget: count(value.spec.practiceTarget),
      reserveTarget: count(value.spec.reserveTarget),
      instructions: plainText(value.spec.instructions),
      criteria: plainText(value.spec.criteria),
      revisionNotes: plainText(value.spec.revisionNotes),
    },
  };
}

export function freshItem(actor: EditorIdentity, subject: Subject, skills: Skills): EditorialItem {
  return {
    subject, skill: Object.keys(skills[subject])[0] ?? "", format: "choice",
    placement: "practice", expectedSeconds: 120,
    status: "draft", origin: "in-house", author: actor.label, authorId: actor.id,
    reviewer: null, reviewerId: null, independentAnswer: null,
    prompt: "", choices: [], orderOptions: [], regions: [],
    solution: { answer: "", explanation: "", accepted: [] },
    variantGroup: "", passageGroup: "", passage: "", figure: null,
    referenceUrl: "", missingComponent: "", notes: "",
  };
}

export const ITEM_KEY = /^[a-z0-9]+(?:[-.][a-z0-9]+)*$/;
const FIGURE_FILE = /^[a-z0-9-]+\.png$/;

export function editorItemDetails(row: EditorialRow, skills: Skills): string[] {
  const { id, item } = row;
  const issues: string[] = [];
  if (!ITEM_KEY.test(id) || !id.startsWith(`ged.${item.subject.toLowerCase()}.`)) {
    issues.push(`Use a stable ID beginning with ged.${item.subject.toLowerCase()}.`);
  }
  if (!Object.hasOwn(skills[item.subject], item.skill)) issues.push("Choose a blueprint skill.");
  if (!item.prompt.trim()) issues.push("Add a prompt.");
  if (!item.author.trim()) issues.push("Add an author.");
  if (!item.solution.answer.trim()) issues.push("Add an answer key or model response.");
  if (!item.solution.explanation.trim()) issues.push("Add a worked explanation.");
  if (item.expectedSeconds <= 0) issues.push("Set the expected response time.");
  if (!ITEM_KEY.test(item.variantGroup)) issues.push("Enter a valid variant group.");
  if (item.missingComponent.trim()) issues.push("Resolve the remaining reference or question part.");
  if (item.referenceUrl && !referenceLink(item.referenceUrl)) issues.push("Use an HTTPS reference URL.");
  if (item.placement === "diagnostic" && item.format !== "choice") issues.push("Diagnostics require multiple choice.");
  if (item.format === "essay" && (item.subject !== "languageArts" || item.skill !== "extended-response")) {
    issues.push("Extended response belongs to the Language Arts extended-response skill.");
  }
  if (["choice", "dropdown", "select-area"].includes(item.format)) {
    if (item.choices.length < 2 || new Set(item.choices.map((choice) => choice.trim().toLowerCase())).size !== item.choices.length) {
      issues.push("Provide at least two distinct answer choices.");
    }
    const reasons = item.solution.wrongReasons;
    if (reasons && (Object.keys(reasons).length !== item.choices.length - 1 ||
      item.choices.some((choice) => choice !== item.solution.answer &&
        (!Object.hasOwn(reasons, choice) || !reasons[choice].trim())))) {
      issues.push("Explain each incorrect choice before submitting for review.");
    }
    if (!item.choices.includes(item.solution.answer)) issues.push("The answer key must match a choice exactly.");
  }
  if (item.format === "short" && !item.solution.accepted.includes(item.solution.answer)) {
    issues.push("Include the keyed answer in the accepted answers.");
  }
  if (item.format === "drag-drop" && (item.orderOptions.length < 2 ||
      item.orderOptions.some((option) => option.includes("→")) ||
      new Set(item.orderOptions).size !== item.orderOptions.length ||
      [...item.orderOptions].sort().join("\u0000") !== item.solution.answer.split(" → ").sort().join("\u0000"))) {
    issues.push("Give distinct reorderable options and join the correct order with “ → ”.");
  }
  if ((item.passage.trim() || item.figure) && !ITEM_KEY.test(item.passageGroup)) {
    issues.push("Assign a passage group to the stimulus.");
  }
  if (item.passageGroup && !item.passage.trim() && !item.figure) issues.push("Add a passage or figure to this passage group.");
  if (item.figure && (!FIGURE_FILE.test(item.figure.file) || !item.figure.path || !item.figure.description.trim())) {
    issues.push("Upload a PNG figure and describe it in text.");
  }
  if (item.format === "select-area") {
    if (!item.figure || item.regions.length !== item.choices.length || item.regions.some((region) =>
      region.length !== 4 || region[0] < 0 || region[1] < 0 || region[2] <= 0 || region[3] <= 0 ||
      region[0] + region[2] > 1 || region[1] + region[3] > 1)) {
      issues.push("Give each choice a rectangle within the uploaded figure.");
    } else if (item.regions.some(([x, y, w, h], i) => item.regions.slice(0, i).some(
      ([a, b, c, d]) => x < a + c && a < x + w && y < b + d && b < y + h))) {
      issues.push("Keep selection rectangles from overlapping.");
    }
  }
  return issues;
}

export function referenceLink(value: string) {
  try {
    const link = new URL(value);
    return link.protocol === "https:" ? link.href : null;
  } catch {
    return null;
  }
}

export function exportItem(row: EditorialRow) {
  const { id, item } = row;
  return {
    id, subject: item.subject, skill: item.skill, variantGroup: item.variantGroup,
    passageGroup: item.passageGroup || null, passage: item.passage || null,
    figure: item.figure ? { file: item.figure.file, description: item.figure.description } : null,
    ...(item.difficulty ? { difficulty: item.difficulty } : {}), format: item.format, expectedSeconds: item.expectedSeconds,
    placement: item.placement, origin: item.origin, author: item.author, status: item.status,
    reviewer: item.reviewer, independentAnswer: item.independentAnswer,
    prompt: item.prompt, choices: item.choices, orderOptions: item.orderOptions, regions: item.regions,
    solution: item.format === "short" ? item.solution : {
      answer: item.solution.answer, explanation: item.solution.explanation,
      ...(item.solution.wrongReasons && { wrongReasons: item.solution.wrongReasons }),
    },
  };
}

export function parseDraftBatch(input: string, actor: EditorIdentity, skills: Skills) {
  let batch: unknown;
  try {
    batch = JSON.parse(input);
  } catch {
    throw new Error("Choose a valid JSON batch.");
  }
  if (!Array.isArray(batch) || batch.length === 0 || batch.length > 200) {
    throw new Error("A batch must be a JSON array with 1–200 questions.");
  }

  const ids = new Set<string>();
  return batch.map((entry: unknown, index) => {
    try {
      if (!isObject(entry)) throw new Error("Expected a question object.");
      const { item, id } = parseEditorialRow({
        id: entry.id, revision: 1, item: {
          ...entry, status: "draft",
          author: actor.label, authorId: actor.id, reviewer: null, reviewerId: null, independentAnswer: null,
          figure: isObject(entry.figure) ? { ...entry.figure, path: "" } : null,
        },
      });
      if (!ITEM_KEY.test(id) || !id.startsWith(`ged.${item.subject.toLowerCase()}.`)) throw new Error("Invalid stable ID.");
      if (!Object.hasOwn(skills[item.subject], item.skill)) throw new Error("Unknown skill.");
      if (ids.has(id)) throw new Error("The ID occurs twice in this batch.");
      ids.add(id);
      return { id, item, source_key: null, revision: 0 } satisfies EditorialRow;
    } catch (cause) {
      throw new Error(`Question ${index + 1}: ${cause instanceof Error ? cause.message : "Invalid draft."}`);
    }
  });
}

// Keep draft suggestions local to the editor until an author explicitly applies them.
export function matchingReasons(row: EditorialRow, drafts: unknown): Record<string, string> | undefined {
  if (!isObject(drafts) || !Object.hasOwn(drafts, row.id)) return;
  const draft = drafts[row.id];
  const { item } = row;
  if (!isObject(draft) || item.format !== "choice" ||
      draft.prompt !== item.prompt || draft.answer !== item.solution.answer ||
      draft.passage !== item.passage || draft.figure !== (item.figure?.path ?? "") ||
      !item.choices.includes(item.solution.answer)) return;
  const reasons = draft.wrongReasons;
  const wrong = item.choices.filter(choice => choice !== item.solution.answer);
  if (!isObject(reasons) || !wrong.length || wrong.length !== Object.keys(reasons).length ||
      wrong.some(choice => !Object.hasOwn(reasons, choice) || !plainText(reasons[choice]).trim())) return;
  return Object.fromEntries(wrong.map(choice => [choice, plainText(reasons[choice])]));
}
