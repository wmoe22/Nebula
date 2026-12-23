import { existsSync } from "node:fs";
import { copyFile, mkdir, mkdtemp, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { expect, test } from "vitest";
import { openSession } from "../app/admin/calibration/storage";
import { subjects, type Entry } from "../app/admin/calibration/model";

const file = "ged-reference-impact-04/results.json";
const source = path.resolve("../work", file);

test.skipIf(!existsSync(source))("private calibration saves first responses per account and withholds keys until completion", async () => {
  const root = await mkdtemp(path.join(tmpdir(), "ged-calibration-"));
  try {
    await mkdir(path.dirname(path.join(root, file)));
    await copyFile(source, path.join(root, file));
    const { questions, submit } = await openSession("first", root);
    expect(new Set(questions.map(q => q.id)).size).toBe(32);
    for (const subject of subjects) expect(questions.filter(q => q.subject === subject)).toHaveLength(8);
    for (const q of questions) expect(Object.keys(q).sort()).toEqual(["choices", "id", "stem", "subject"]);
    const entry: Entry = { id: questions[0].id, choice: null, confidence: null, verdict: "Unsure", flags: [], note: "", seconds: 4 };
    await expect(submit({ ...entry, choice: 4, confidence: "Guessing" })).rejects.toThrow();
    await expect(submit({ ...entry, id: "../invalid" })).rejects.toThrow();
    await submit(entry);
    const repeated = await submit({ ...entry, choice: 1, confidence: "Guessing" });
    expect(repeated.saved[0].choice).toBeNull();
    expect((await (await openSession("second", root)).progress()).saved).toEqual([]);
    for (const q of questions.slice(1, -1)) {
      expect((await submit({ ...entry, id: q.id })).results).toBeNull();
    }
    const done = await submit({ ...entry, id: questions[31].id });
    expect(done.results).toHaveLength(32);
    expect(new Set(done.results?.map(r => r.archiveId)).size).toBe(32);
    expect(await (await openSession("first", root)).progress()).toEqual(done);
  } finally {
    await rm(root, { recursive: true, force: true });
  }
});
