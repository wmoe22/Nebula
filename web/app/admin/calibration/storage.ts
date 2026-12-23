import { createHash, randomUUID } from "node:crypto";
import { link, mkdir, readFile, unlink, writeFile } from "node:fs/promises";
import path from "node:path";
import { confidence, flags, subjects, verdicts, type Entry, type Question, type Saved, type Progress } from "./model";

const hash = (text: string) => createHash("sha256").update(text).digest("hex");
const sourceHash = "7d98612641189f408875d8de22497ac9b6e0ff1c4927b7de9a871fd62cd656ba";
// One original per brief. IDs, answers and prior judgments stay on the server.
const selection = [
  [57, 29, 42, 33, 45, 48, 65, 50],
  [64, 41, 94, 17, 44, 49, 15, 13],
  [24, 38, 92, 14, 76, 47, 7, 51],
  [55, 9, 70, 22, 73, 23, 11, 61],
];
type Archive = Pick<Question, "stem" | "choices"> & {
  answer: number; explanation: string; split: boolean; passed: boolean; slot: string;
};

export async function openSession(user: string, root = path.resolve(process.cwd(), "../work")) {
  const raw = await readFile(path.join(root, "ged-reference-impact-04/results.json"), "utf8");
  if (hash(raw) !== sourceHash) throw new Error("Unexpected archive revision");
  const archive: Record<string, Archive> = JSON.parse(raw);
  const records = selection.flatMap((row, index) => row.map((number, position) => {
    const archiveId = "U" + String(number).padStart(3, "0");
    const item = archive[archiveId];
    if (!item.slot.startsWith("MSLH"[index])) throw new Error("Subject mismatch");
    const question: Question = {
      id: `v1-${index + 1}-${position + 1}`, subject: subjects[index], stem: item.stem,
      choices: item.choices,
    };
    return { question, archiveId, item };
  }));
  const directory = path.join(root, "ged-owner-review/v1", hash(user));
  const filename = (q: Question) => path.join(directory, q.id + ".json");

  async function progress(): Promise<Progress> {
    const rows = await Promise.all(records.map(async ({ question }) => {
      try {
        return JSON.parse(await readFile(filename(question), "utf8")) as Saved;
      } catch (error) {
        if ((error as NodeJS.ErrnoException).code === "ENOENT") return null;
        throw error;
      }
    }));
    const saved = rows.filter((row): row is Saved => row !== null);
    const results = saved.length === records.length ? records.map(({ archiveId, item }, i) => ({
      ...saved[i], archiveId, answer: item.answer, explanation: item.explanation,
      panel: item.split ? "Split" : item.passed ? "Both accepted" : "Both rejected",
    })) : null;
    return { saved, results };
  }

  async function submit(entry: Entry) {
    const question = records.find(r => r.question.id === entry?.id)?.question;
    const { choice, confidence: rating, verdict, flags: issues, note, seconds } = entry;
    if (!question || !verdicts.includes(verdict) || typeof note !== "string" || note.length > 1500 ||
      !Number.isSafeInteger(seconds) || seconds < 0 || !Array.isArray(issues) ||
      issues.length > flags.length || !issues.every(flag => flags.includes(flag)) ||
      (choice === null ? rating !== null : !Number.isInteger(choice) || choice < 0 ||
        choice >= question.choices.length || !rating || !confidence.includes(rating))) {
      throw new Error("Invalid feedback");
    }
    const row: Saved = { id: question.id, choice, confidence: rating, verdict,
      flags: [...new Set(issues)], note: note.trim(), seconds, submittedAt: new Date().toISOString() };
    await mkdir(directory, { recursive: true, mode: 0o700 });
    // Publish the complete first response atomically, even if two tabs submit.
    const temp = path.join(directory, randomUUID());
    await writeFile(temp, JSON.stringify(row), { flag: "wx", mode: 0o600 });
    try {
      await link(temp, filename(question));
    } catch (error) {
      if ((error as NodeJS.ErrnoException).code !== "EEXIST") throw error;
    } finally {
      await unlink(temp);
    }
    return progress();
  }
  return { questions: records.map(r => r.question), progress, submit };
}
