"""Replay locked panels, combine independent decisions, emit coded data only."""

import csv
import io
from collections import Counter
from pathlib import Path
import sys
from statistics import mean

sys.path.append(str(Path(__file__).resolve().parents[1] / "impact-03"))
from checks import digest, verify
from packet import ROOT, D, ARMS, read, records, reveal, lock, save

sys.path.insert(0, str(Path(__file__).resolve().parents[4]))
from scripts.benchmarking.ged_quality import WEIGHTS, score

REPAIR = "repair" in ROOT.name
OLD = Path("work/ged-reference-impact-02")


def voter(s, j, key):
    row = dict(zip(WEIGHTS, map(str, j["marks"]), strict=True))
    total, action = score(
        dict(row, critical=j["critical"], first_pass="new", evidence=j["evidence"])
    )
    assert isinstance(j["usable"], bool) and j["evidence"].strip()
    correct = s["answer"] == key
    return dict(
        passed=correct and j["usable"] and action in {"human review", "human check"},
        correct=correct,
        critical=j["critical"],
        total=total,
        marks=j["marks"],
        weak=j.get("weak", False),
        evidence=j["evidence"],
    )


def inventory():
    file = ROOT / "prior.json"
    if not file.exists():
        hashes = set(read(OLD / "prior-stems.json"))
        for p in (OLD / "authors").glob("??.json"):
            hashes.update(digest(q["stem"]) for q in read(p))
        if REPAIR:
            for p in Path("work/ged-reference-impact-03/authors").glob("??.json"):
                hashes.update(digest(q["stem"]) for q in read(p))
        save(file, sorted(hashes))
    return set(read(file))


def evaluate():
    prior = inventory()
    m = read(ROOT / "mapping.json")
    source = ROOT / "inputs.txt"
    lock("inputs", [source])
    nums = {}
    for line in source.read_text().splitlines():
        author, *fields = line.split()
        originals = read(ROOT / "authors" / (author + ".json"))
        for item, field in zip(originals, fields, strict=True):
            nums[author, item["slot"]] = field
    panels = sorted(set(v["panel"] for v in m.values()))
    learner = {q["label"]: q for p in panels for q in read(D / f"{p}a.json")}
    stems = Counter(digest(q["stem"]) for q in learner.values())
    out = []
    for p in panels:
        reveal(p)
        lock(f"judgments{p}", [D / f"{p}{s}.judge.json" for s in "ab"])
        data = [(records(p, s, "solve"), records(p, s, "judge")) for s in "ab"]
        for label, v in m.items():
            if v["panel"] != p:
                continue
            q = learner[label]
            votes = [voter(s[label], j[label], v["answer"]) for s, j in data]
            slot = v.get("task", v["slot"])
            field = nums[v["author"], v["slot"]]
            flags, checks = verify(
                slot[0], field.rstrip("*"), q["choices"], v["answer"]
            )
            if checks["strict"] and not REPAIR and "bypass" not in flags:
                flags.append("bypass")
            stem = digest(q["stem"])
            own = REPAIR and stem == v["parent_hash"]
            if stems[stem] > 1 or (stem in prior and not own):
                flags.append("copy")
            critical = set(flags) | ({r["critical"] for r in votes} - {"none"})
            row = dict(
                label=label,
                slot=slot,
                author=v["author"],
                arm=v.get("arm", v["author"][0]),
                passed=not critical and all(r["passed"] for r in votes),
                critical=sorted(critical),
                auto=flags,
                checks=checks,
                votes=votes,
                structure=not field.endswith("*"),
                weak=any(r["weak"] for r in votes),
                parent=v.get("parent", ""),
            )
            out.append(row)
    assert len(out) == (30 if REPAIR else 48)
    save(ROOT / "results.json", out)
    return out


def export(rows):
    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerow(
        "label,parent,arm,slot,author,pass,critical,automatic,weak,structure,strict,relations,bounds,counts,reader_passes,correct,marks_a,marks_b,critical_a,critical_b".split(
            ","
        )
    )
    for r in sorted(rows, key=lambda x: (x["arm"], x["slot"])):
        readers = r["votes"]
        w.writerow(
            [
                r["label"],
                r["parent"],
                r["arm"],
                r["slot"],
                r["author"],
                int(r["passed"]),
                " ".join(r["critical"]),
                " ".join(r["auto"]),
                int(r["weak"]),
                int(r["structure"]),
                int(r["checks"]["strict"]),
                *[
                    " ".join(map(str, r["checks"].get(k, [])))
                    for k in ("relations", "bounds", "counts")
                ],
                sum(v["passed"] for v in readers),
                sum(v["correct"] for v in readers),
                *[" ".join(map(str, v["marks"])) for v in readers],
                *[v["critical"] for v in readers],
            ]
        )
    p = Path(__file__).with_name("decisions.csv")
    if p.exists():
        assert p.read_text() == buf.getvalue()
    else:
        p.write_text(buf.getvalue())


def summary(rows):
    verdicts = {}
    for arm in ARMS:
        group = [r for r in rows if r["arm"] == arm]
        votes = [v for r in group for v in r["votes"]]
        verdicts[arm] = {r["slot"]: r["passed"] for r in group}
        print(
            arm,
            len(group),
            sum(verdicts[arm].values()),
            "critical,auto,both,weak,structure,split,correct",
            sum(bool(r["critical"]) for r in group),
            sum(bool(r["auto"]) for r in group),
            sum(all(v["critical"] != "none" for v in r["votes"]) for r in group),
            sum(r["weak"] for r in group),
            sum(r["structure"] for r in group),
            sum(r["votes"][0]["passed"] != r["votes"][1]["passed"] for r in group),
            sum(v["correct"] for v in votes),
        )
        print(
            "reasoning originality response",
            [round(mean(v["marks"][i] for v in votes), 3) for i in (2, 6, 3)],
        )
        print(
            "passes",
            Counter(r["slot"][0] for r in group if r["passed"]),
            Counter(r["author"] for r in group if r["passed"]),
            "flags",
            Counter(c for r in group for c in r["critical"]),
        )
    if not REPAIR:
        for x, y in ("BA", "DC", "CA", "DB"):
            print(
                x,
                y,
                Counter(int(verdicts[x][k]) - int(verdicts[y][k]) for k in verdicts[x]),
            )


if __name__ == "__main__":
    rows = evaluate()
    export(rows)
    summary(rows)
