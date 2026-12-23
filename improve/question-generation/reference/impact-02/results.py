"""Replay all blind locks and aggregate the prospectively specified comparison."""
import sys
from collections import Counter
from math import comb
from pathlib import Path
from statistics import mean

from audit import audit
from packet import ARMS, D, ROOT, lock, read, records, reveal, save

sys.path.insert(0, str(Path(__file__).resolve().parents[4]))
from scripts.benchmarking.ged_quality import WEIGHTS, score


def decision(solve, judge, key):
    marks = judge["marks"]
    row = dict(zip(WEIGHTS, map(str, marks), strict=True))
    total, action = score(dict(row, critical=judge["critical"], evidence=judge["evidence"], first_pass="new"))
    assert isinstance(judge["usable"], bool) and judge["evidence"].strip()
    correct = solve["answer"] == key
    passed = correct and judge["usable"] and action in ("human review", "human check")
    return dict(passed=passed, correct=correct, total=total, critical=judge["critical"],
                reasoning=marks[2], response=marks[3], originality=marks[6], evidence=judge["evidence"])


def results():
    checks = audit()
    mapping = read(ROOT / "mapping.json")
    rows = []
    for panel in range(4):
        reveal(panel)
        lock(f"judgments{panel}", [D / f"{panel}{s}.judge.json" for s in "ab"])
        data = [(records(panel, s, "solve"), records(panel, s, "judge")) for s in "ab"]
        for label, v in mapping.items():
            if v["panel"] != panel:
                continue
            readers = [decision(s[label], j[label], v["answer"]) for s, j in data]
            check = checks[label]
            flags = set(check["flags"]) | {r["critical"] for r in readers} - {"none"}
            rows.append(dict(label=label, slot=v["slot"], author=v["author"], arm=v["author"][0],
                             passed=not flags and all(r["passed"] for r in readers),
                             critical=sorted(flags), readers=readers, audit=check))
    save(ROOT / "results.json", rows)
    return rows


def compare(a, b):
    win = sum(a[s] and not b[s] for s in b)
    loss = sum(b[s] and not a[s] for s in b)
    n = win + loss
    p = min(1, 2 * sum(comb(n, k) for k in range(min(win, loss)+1)) / 2**n)
    return win, loss, 12-n, p


def summarize(rows):
    passed = {}
    totals = {}
    for arm in ARMS:
        part = [r for r in rows if r["arm"] == arm]
        passed[arm] = {r["slot"]: r["passed"] for r in part}
        assert len(passed[arm]) == len(part) == 12
        totals[arm] = sum(passed[arm].values())
        readers = [x for r in part for x in r["readers"]]
        print(arm, totals[arm], "critical", sum(bool(r["critical"]) for r in part),
              "verified", sum(bool(r["audit"]["flags"]) for r in part),
              "full", sum(all(r["audit"]["features"]) for r in part),
              "features", sum(sum(r["audit"]["features"]) for r in part),
              "marks", [round(mean(v[k] for v in readers), 3) for k in ("reasoning", "originality", "response")],
              "disagree", sum(r["readers"][0]["passed"] != r["readers"][1]["passed"] for r in part),
              "reader passes", sum(x["passed"] for x in readers),
              "correct", sum(x["correct"] for x in readers))
        print("by task", Counter(r["slot"][0] for r in part if r["passed"]),
              "by author", Counter(r["author"] for r in part if r["passed"]),
              "vs B", compare(passed[arm], passed["B"]))
        print("effort", [sum(p.stat().st_size for p in (ROOT/"authors").glob(f"{arm}?.{ext}"))
                         for ext in ("txt", "json")])
        for r in sorted(part, key=lambda x: x["slot"]):
            if not r["passed"]:
                print(r["slot"], r["label"], r["critical"],
                      [v["evidence"] for v in r["readers"] if not v["passed"]])
    b, c, r, t = [totals[k] / 12 for k in ARMS]
    print("cue, reasoning, interaction", (c-b+t-r)/2, (r-b+t-c)/2, t-r-c+b)


if __name__ == "__main__":
    summarize(results())
