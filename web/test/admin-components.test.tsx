import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { beforeEach, describe, expect, it, vi } from "vitest";
import { CsvImportModal } from "@/components/CsvImportModal";
import { QuestionEditor } from "@/components/QuestionEditor";
import { I18nProvider } from "@/lib/i18n";

const insertMock = vi.fn(async () => ({ error: null }));
const upsertMock = vi.fn<(rows: unknown, options: unknown) => Promise<{ error: { message: string } | null }>>(async () => ({ error: null }));
const updateMock = vi.fn(async () => ({ error: null }));

vi.mock("@/lib/supabase", () => ({
  getSupabaseClient: () => ({
    from: () => ({
      insert: insertMock,
      upsert: upsertMock,
      update: () => ({ eq: updateMock }),
    }),
    storage: () => ({
      from: () => ({
        upload: vi.fn(async () => ({ error: null })),
      }),
    }),
  }),
  getAudioPublicUrl: () => null,
}));

function wrapper(ui: React.ReactNode) {
  return render(<I18nProvider>{ui}</I18nProvider>);
}

beforeEach(() => {
  insertMock.mockClear();
  updateMock.mockClear();
  upsertMock.mockClear();
});

describe("QuestionEditor validation", () => {
  it("shows per-field errors and does not save an empty question", async () => {
    const onSave = vi.fn(async () => {});
    wrapper(
      <QuestionEditor
        lessonId="lesson-1"
        initialQuestion={null}
        nextSortOrder={1}
        onSave={onSave}
        onCancel={() => {}}
      />,
    );
    fireEvent.click(document.querySelector('button[type="submit"]')!);
    expect(await screen.findAllByRole("alert")).not.toHaveLength(0);
    expect(onSave).not.toHaveBeenCalled();
    expect(insertMock).not.toHaveBeenCalled();
  });

  it("saves a valid question with cleaned options", async () => {
    const onSave = vi.fn(async () => {});
    const { container } = wrapper(
      <QuestionEditor
        lessonId="lesson-1"
        initialQuestion={null}
        nextSortOrder={1}
        onSave={onSave}
        onCancel={() => {}}
      />,
    );
    const set = (sel: string, value: string) =>
      fireEvent.change(container.querySelector(sel)!, {
        target: { value },
      });
    set("#q-prompt-ja", "猫は寝る。");
    set("#q-prompt-my", "မြောင် အိပ်သည်။");
    set("#q-explanation", "「は」 topic");

    const textInputs = container.querySelectorAll('input[type="text"]');
    // [grammarTag, option1, option2, correctAnswer]
    fireEvent.change(textInputs[1], { target: { value: "猫は寝る。" } });
    fireEvent.change(textInputs[2], { target: { value: "犬は寝る。" } });

    // Pick option 1 as the correct answer via its radio.
    const radio = container.querySelector<HTMLInputElement>(
      'input[name="correct-option"]',
    )!;
    fireEvent.click(radio);

    fireEvent.click(document.querySelector('button[type="submit"]')!);
    await waitFor(() => expect(onSave).toHaveBeenCalledTimes(1));
    const payload = (insertMock.mock.calls as unknown as [unknown][]).at(-1)?.[0] as {
      options: string[];
      correct_answer: string;
      status: string;
    };
    expect(payload.options).toEqual(["猫は寝る。", "犬は寝る。"]);
    expect(payload.correct_answer).toBe("猫は寝る。");
    expect(payload.status).toBe("draft");
  });
});

describe("CsvImportModal", () => {
  const HEADER =
    "type,skill,grammar_tag,prompt_ja,prompt_my,options,correct_answer,explanation_my,audio_path,status";

  it("previews valid rows, lists skipped rows, imports as draft", async () => {
    const onImported = vi.fn(async () => {});
    wrapper(
      <CsvImportModal
        lessonId="lesson-1"
        startSortOrder={3}
        onImported={onImported}
        onClose={() => {}}
      />,
    );
    const csv = [
      HEADER,
      "multiple_choice,vocab,,あ,က,あ|い,あ,expl,,published",
      "multiple_choice,vocab,,missing,,x|y,x,expl,,draft",
    ].join("\n");
    const input = document.querySelector<HTMLInputElement>('input[type="file"]')!;
    fireEvent.change(input, {
      target: { files: [new File([csv], "q.csv", { type: "text/csv" })] },
    });

    expect(await screen.findByText(/ထည့်သွင်းရန် အသင့်ဖြစ်ပါသည်/)).toBeInTheDocument();
    expect(screen.getByText(/Line 3/)).toBeInTheDocument();

    fireEvent.click(screen.getByRole("button", { name: /\(1\)/ }));
    await waitFor(() => expect(onImported).toHaveBeenCalledTimes(1));
    const rows = upsertMock.mock.lastCall?.[0] as {
      status: string;
      sort_order: number;
    }[];
    expect(rows[0].status).toBe("draft");
    expect(rows[0].sort_order).toBe(3);
  });

  it("resumes a partial import and reuses the failed chunk's row IDs", async () => {
    upsertMock
      .mockResolvedValueOnce({ error: null })
      .mockResolvedValueOnce({ error: { message: "Request interrupted" } });
    const onImported = vi.fn(async () => {});
    const { container } = wrapper(
      <CsvImportModal
        lessonId="lesson-1"
        startSortOrder={3}
        onImported={onImported}
        onClose={() => {}}
      />,
    );
    const row = "multiple_choice,vocab,,あ,က,あ|い,あ,expl,,draft";
    const csv = [HEADER, ...Array<string>(101).fill(row)].join("\n");
    fireEvent.change(container.querySelector('input[type="file"]')!, {
      target: { files: [new File([csv], "q.csv", { type: "text/csv" })] },
    });
    fireEvent.click(await screen.findByRole("button", { name: /\(101\)/ }));
    expect(await screen.findByRole("alert")).toHaveTextContent("100/101");
    expect(onImported).not.toHaveBeenCalled();

    fireEvent.click(screen.getByRole("button", { name: /\(1\)/ }));
    await waitFor(() => expect(onImported).toHaveBeenCalledTimes(1));
    expect(upsertMock).toHaveBeenCalledTimes(3);
    expect(upsertMock.mock.calls[2]).toEqual(upsertMock.mock.calls[1]);
    expect(upsertMock.mock.calls[2][1]).toEqual({ onConflict: "id", ignoreDuplicates: true });
  });
});
