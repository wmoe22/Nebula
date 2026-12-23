import { fireEvent, render, screen, within } from "@testing-library/react";
import { beforeEach, expect, it, vi } from "vitest";
import { GedWorkspace } from "@/app/admin/workspace";
import { I18nProvider } from "@/lib/i18n";
import { exportItem, freshItem, matchingReasons, parseDraftBatch, type EditorialRow, type Skills } from "@/lib/gedAdmin";

const storage = vi.hoisted(() => ({
  getEditor: vi.fn(),
  loadEditorialRows: vi.fn(),
  loadSpecifications: vi.fn(),
  saveEditorialRow: vi.fn(),
  saveSpecification: vi.fn(),
}));

vi.mock("@/app/admin/data", () => storage);
vi.mock("next/navigation", () => ({ useRouter: () => ({ replace: vi.fn() }) }));

const skills: Skills = {
  math: { "unit-rates": "Rates and percentages" },
  languageArts: { evidence: "Evidence" },
  science: { "test-design": "Test design" },
  socialStudies: { civics: "Civics" },
};
const actor = { id: "editor-id", label: "author@prep.test" };

function workspace() {
  return render(
    <I18nProvider initialLocale="en">
      <GedWorkspace skills={skills} references={[
        { key: "math.4", subject: "math", number: 4, questionPage: 36, component: "Fence diagram" },
      ]} />
    </I18nProvider>,
  );
}

beforeEach(() => {
  vi.resetAllMocks();
  storage.getEditor.mockResolvedValue(actor);
  storage.loadEditorialRows.mockResolvedValue([]);
  storage.loadSpecifications.mockResolvedValue([]);
  storage.saveEditorialRow.mockImplementation(async (row: EditorialRow) => ({ ...row, revision: row.revision + 1 }));
  storage.saveSpecification.mockResolvedValue({ id: "math/unit-rates", revision: 1, spec: {} });
});

it("saves the item-writing and review rules against the selected blueprint skill", async () => {
  workspace();
  fireEvent.click(await screen.findByRole("button", { name: "Edit specification for unit-rates" }));
  fireEvent.change(screen.getByLabelText("Practice target"), { target: { value: "20" } });
  fireEvent.change(screen.getByLabelText("Generation instructions"), { target: { value: "Check units." } });
  fireEvent.change(screen.getByLabelText("Review criteria"), { target: { value: "Solve the prompt blind." } });
  fireEvent.click(screen.getByRole("button", { name: "Save specification" }));
  expect(await screen.findByRole("status")).toHaveTextContent("Blueprint specification saved.");
  expect(storage.saveSpecification).toHaveBeenCalledWith({
    id: "math/unit-rates", revision: 0,
    spec: { practiceTarget: 20, reserveTarget: 0, instructions: "Check units.", criteria: "Solve the prompt blind.", revisionNotes: "" },
  });
});

it("round trips a batch with optional difficulty observations", () => {
  const labels = [undefined, null, "", "easy", "medium", "hard"];
  const batch = labels.map((difficulty, i) => ({
    ...freshItem(actor, "math", skills), id: `ged.math.fixture${i}`, difficulty,
  }));
  const rows = parseDraftBatch(JSON.stringify(batch), actor, skills);
  expect(rows.map((row) => exportItem(row).difficulty)).toEqual(labels.map((label) => label || undefined));
  expect(exportItem(rows[0])).not.toHaveProperty("difficulty");
});

it("creates and retires a private replacement draft for a missing prototype reference", async () => {
  workspace();
  fireEvent.click(await screen.findByRole("button", { name: "Missing references" }));
  expect(screen.getByText(/Question 4 · PDF page 36/)).toBeVisible();
  fireEvent.click(screen.getByRole("button", { name: "Create replacement" }));
  const field = screen.getByLabelText("Difficulty (optional)");
  expect(field).toHaveValue("");
  fireEvent.change(field, { target: { value: "hard" } });
  expect(field).toHaveValue("hard");
  fireEvent.change(field, { target: { value: "" } });
  expect(field).toHaveValue("");
  expect(screen.getByLabelText("Missing component")).toHaveValue("Fence diagram");
  fireEvent.click(screen.getByRole("button", { name: "Save draft" }));
  expect(await screen.findByRole("status")).toHaveTextContent("Draft saved.");
  expect(storage.saveEditorialRow).toHaveBeenCalledWith(expect.objectContaining({
    source_key: "math.4",
    item: expect.objectContaining({ status: "draft", origin: "in-house", missingComponent: "Fence diagram" }),
  }));
  fireEvent.click(screen.getByRole("button", { name: "Open item" }));
  fireEvent.click(screen.getByRole("button", { name: "Retire item" }));
  expect(await screen.findByText("0 unresolved of 1")).toBeVisible();
  expect(storage.saveEditorialRow).toHaveBeenLastCalledWith(expect.objectContaining({
    revision: 1,
    item: expect.objectContaining({ status: "retired" }),
  }));
});

it("unlocks the key after an independent answer and approves the stored review revision", async () => {
  storage.loadEditorialRows.mockResolvedValue([{
    id: "ged.math.fixture", revision: 2, source_key: null,
    item: {
      ...freshItem({ id: "other-editor", label: "other@prep.test" }, "math", skills),
      status: "in_review", prompt: "Review fixture", choices: ["A", "B"],
      solution: { answer: "B", explanation: "Worked fixture", accepted: [] }, variantGroup: "fixture",
    },
  } satisfies EditorialRow]);
  workspace();
  fireEvent.click(await screen.findByRole("button", { name: /Review queue/ }));
  fireEvent.click(screen.getByRole("button", { name: "Open item" }));
  const review = screen.getByRole("dialog");
  expect(within(review).queryByText("Answer key")).not.toBeInTheDocument();
  expect(within(review).getByRole("button", { name: "Compare with key" })).toBeDisabled();
  fireEvent.change(within(review).getByLabelText("Solve the question before opening the key"), { target: { value: "B" } });
  fireEvent.click(within(review).getByRole("button", { name: "Compare with key" }));
  expect(within(review).getByText("Answer key")).toBeVisible();
  fireEvent.click(within(review).getByRole("button", { name: "Approve item" }));
  expect(await screen.findByText("Question approved.")).toHaveAttribute("role", "status");
  expect(storage.saveEditorialRow).toHaveBeenLastCalledWith(expect.objectContaining({
    revision: 2,
    item: expect.objectContaining({
      status: "approved", reviewerId: actor.id, independentAnswer: "B", authorId: "other-editor",
    }),
  }));
});

it("imports a generated batch as unreviewed drafts owned by the current editor", () => {
  const entry = {
    ...freshItem(actor, "math", skills), id: "ged.math.fixture", status: "approved",
    authorId: "other-editor", reviewer: "someone", figure: { file: "demo.png", path: "other", description: "Demo" },
  };
  const [draft] = parseDraftBatch(JSON.stringify([entry]), actor, skills);
  expect(draft).toMatchObject({
    id: "ged.math.fixture", revision: 0,
    item: { status: "draft", authorId: actor.id, reviewer: null, figure: { file: "demo.png", path: "" } },
  });
  expect(() => parseDraftBatch(JSON.stringify([entry, entry]), actor, skills)).toThrow(/occurs twice/);
});

it("keeps teaching notes attached to their choice through import, reordering and export", () => {
  const item = freshItem(actor, "math", skills);
  const [row] = parseDraftBatch(JSON.stringify([{
    ...item, id: "ged.math.rate", choices: ["12", "6"],
    solution: { answer: "6", explanation: "Divide by two.", wrongReasons: { "12": "This is the total." } },
  }]), actor, skills);
  row.item.choices.reverse();
  expect(exportItem(row).solution.wrongReasons).toEqual({ "12": "This is the total." });
});

it("rejects explanations for a different stem, passage, key, figure or option", () => {
  const item = freshItem(actor, "math", skills);
  item.prompt = "Rate?";
  item.solution.answer = "6";
  item.choices = ["6", "12"];
  const row = { id: "ged.math.rate", item, source_key: null, revision: 1 };
  const draft = { prompt: item.prompt, answer: "6", figure: "", passage: "", wrongReasons: { "12": "Total." } };
  expect(matchingReasons(row, { [row.id]: draft })).toEqual(draft.wrongReasons);
  for (const change of [{ prompt: "Total?" }, { answer: "12" }, { figure: "old" },
    { passage: "changed" }, { wrongReasons: { "13": "Old." } }]) {
    expect(matchingReasons(row, { [row.id]: { ...draft, ...change } })).toBeUndefined();
  }
});

it("loads suggestions locally and saves them only when applied to a draft", async () => {
  const id = "ged.math.rate";
  const item = freshItem(actor, "math", skills);
  item.prompt = "Rate?";
  item.solution.answer = "6";
  item.choices = ["12", "6"];
  storage.loadEditorialRows.mockResolvedValue([{ id, item, revision: 1, source_key: null }]);
  const draft = { prompt: item.prompt, answer: "6", figure: "", passage: "", wrongReasons: { "12": "Total." } };
  workspace();
  fireEvent.click(await screen.findByRole("button", { name: /Question bank/ }));
  const file = { text: async () => JSON.stringify({ [id]: draft }) };
  fireEvent.change(screen.getByLabelText("Teaching drafts file"), { target: { files: [file] } });
  expect(await screen.findByText(/1 matching/)).toBeVisible();
  fireEvent.click(screen.getByRole("button", { name: "Open item" }));
  fireEvent.click(screen.getByRole("button", { name: "Apply draft explanations" }));
  expect(screen.getByLabelText("Why “12” is incorrect")).toHaveValue("Total.");
  expect(storage.saveEditorialRow).not.toHaveBeenCalled();
  fireEvent.click(screen.getByRole("button", { name: "Save draft" }));
  expect(await screen.findByText("Draft saved.")).toBeVisible();
  expect(storage.saveEditorialRow.mock.calls[0][0].item.solution.wrongReasons).toEqual(draft.wrongReasons);
});
