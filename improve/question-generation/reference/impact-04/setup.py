import csv
import json
import random
from pathlib import Path

I = Path(__file__).parent
C = I.parents[1] / "reviewer-calibration"
W = Path("work/ged-reference-impact-04")
V = Path("work/ged-reviewer-calibration")
MODEL = "gpt-6.2-sol"


def save(p, x):
    body = json.dumps(x, ensure_ascii=False, indent=2) + "\n"
    if p.exists():
        assert p.read_text() == body
    else:
        with p.open("x") as f:
            f.write(body)


def read(p):
    return json.loads(p.read_text())


def assign():
    briefs = (I / "briefs.txt").read_text().splitlines()
    for folder, panels, sides in [(I, 6, "ab"), (C, 2, "abcd")]:
        with (folder / "assignments.csv").open("x") as f:
            out = csv.writer(f, lineterminator="\n")
            out.writerow("context model effort slot panel".split())
            if folder == I:
                for arm, effort in enumerate(["medium", "high", "xhigh"]):
                    for b in range(4):
                        name = f"{'mhx'[arm]}{b}"
                        batch = briefs[b::4]
                        (W / "authors" / (name + ".txt")).write_text(
                            (I / "author.txt").read_text() + "\n".join(batch) + "\n"
                        )
                        for t in batch:
                            k = briefs.index(t)
                            panel = 3 * (k % 2) + (k // 2 + arm) % 3
                            out.writerow([name, MODEL, effort, t.split()[0], panel])
            for p in range(panels):
                for s in sides:
                    out.writerow([str(p) + s, MODEL, "high", "*", p])


def mask(root, rows, seed, sides):
    rng = random.Random(seed)
    rng.shuffle(rows)
    mapping = {}
    for n, row in enumerate(rows):
        tag = f"U{n+1:03}"
        perm = rng.sample(range(4), 4)
        mapping[tag] = dict(row, perm=perm, key=perm.index(row["answer"]))
    save(root / "map.json", mapping)
    for p in sorted({r["panel"] for r in rows}):
        packet = [dict(id=k, stem=r["stem"], choices=[r["choices"][i] for i in r["perm"]])
                  for k, r in mapping.items() if r["panel"] == p]
        for side in sides:
            if side in "ac":
                rng.shuffle(packet)
            else:
                packet.reverse()
            save(root / "blind" / f"{p}{side}.json", packet)


if __name__ == "__main__":
    assign()
