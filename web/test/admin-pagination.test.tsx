import { fireEvent, render, screen, within } from "@testing-library/react";
import { expect, it, vi } from "vitest";
import AdminPage from "@/app/admin/jlpt/page";
import { I18nProvider } from "@/lib/i18n";
import type { Lesson, Question, Unit } from "@/lib/types";

const { replace, questionRanges } = vi.hoisted(() => ({
  replace: vi.fn(),
  questionRanges: vi.fn(),
}));

vi.mock("next/navigation", () => {
  const router = { replace };
  return { useRouter: () => router };
});

const unit: Unit = {
  id: "unit",
  sort_order: 1,
  level: "N5",
  title_ja: "First unit",
  title_my: "",
  published: true,
  version: 1,
};

const lessons: Lesson[] = ["First lesson", "Second lesson"].map((title, i) => ({
  id: `lesson-${i}`,
  unit_id: unit.id,
  sort_order: i + 1,
  title_ja: title,
  title_my: "",
}));

const makeQuestion = (n: number): Question => ({
  id: `question-${n}`,
  lesson_id: lessons[1].id,
  sort_order: n,
  type: "multiple_choice",
  skill: "vocab",
  grammar_tag: "",
  prompt_ja: `Server result ${n}`,
  prompt_my: "Prompt",
  options: ["one", "two"],
  correct_answer: "one",
  explanation_my: "Explanation",
  audio_path: null,
  status: "draft",
});

function queryTable(table: string) {
  let fields = "";
  let lessonId: string | undefined;
  let start = 0;
  let end = 0;
  const query = {
    select(columns: string) {
      fields = columns;
      return query;
    },
    eq(column: string, value: string) {
      if (column === "lesson_id") lessonId = value;
      return query;
    },
    order: () => query,
    not: () => query,
    limit: () => query,
    abortSignal: () => query,
    range(from: number, to: number) {
      start = from;
      end = to;
      return query;
    },
    single: async () => ({ data: { role: "admin" }, error: null }),
    then(resolve: (value: { data: unknown[]; count: number; error: null }) => void) {
      if (table === "questions" && fields === "*" && lessonId === lessons[1].id) {
        questionRanges(start, end);
        resolve({ data: [makeQuestion(start + 1)], count: 1_001, error: null });
      } else {
        const data = table === "units" ? [unit] : table === "lessons" ? lessons : [];
        resolve({ data, count: data.length, error: null });
      }
    },
  };
  return query;
}

vi.mock("@/lib/supabase", () => ({
  getSupabaseClient: () => ({
    from: queryTable,
    auth: {
      getSession: async () => ({ data: { session: { user: { id: "admin" } } } }),
      getUser: async () => ({ data: { user: { id: "admin" } }, error: null }),
    },
  }),
  getAudioPublicUrl: () => null,
}));

it("browses beyond 1,000 questions using filtered-scope server pages", async () => {
  render(<I18nProvider initialLocale="en"><AdminPage /></I18nProvider>);
  expect(await screen.findByRole("heading", { name: "Overview" })).toBeVisible();
  fireEvent.click(screen.getByRole("button", { name: "Curriculum" }));
  fireEvent.click(await screen.findByRole("button", { name: /Second lesson/ }));
  expect(await screen.findByText("Server result 1")).toBeInTheDocument();
  expect(screen.getByRole("heading", { name: "Questions (1001)" })).toBeInTheDocument();
  for (let page = 1; page <= 20; page += 1) {
    fireEvent.click(screen.getByRole("button", { name: "Next" }));
    expect(await screen.findByText(`Server result ${page * 50 + 1}`)).toBeInTheDocument();
  }
  expect(questionRanges).toHaveBeenLastCalledWith(1000, 1049);
  fireEvent.click(screen.getByRole("button", { name: "Reports" }));
  expect(screen.getByRole("heading", { name: "Reports" })).toBeVisible();
  expect(screen.queryByRole("heading", { name: "Questions (1001)" })).not.toBeInTheDocument();
  fireEvent.click(screen.getByRole("button", { name: "Curriculum" }));
  expect(screen.getByText("Server result 1001")).toBeVisible();
  const secondLesson = screen.getByRole("button", { name: /Second lesson/ });
  expect(secondLesson).toHaveAttribute("aria-current", "true");
  expect(within(secondLesson).getByText(/Second lesson/)).toBeVisible();
});
