"""Replay diagnostics and intervals from completed evidence."""

from collections import Counter, defaultdict
from statistics import mean
from math import sqrt
import sys
import re
import csv
import io
from intake import D, OLD, read, lock
from study import path, write


def interval(n, d):
    z = 1.96
    p = n / d
    center = p + z * z / (2 * d)
    half = z * sqrt(p * (1 - p) / d + z * z / (4 * d * d))
    return [
        round(100 * (center + sign * half) / (1 + z * z / d), 1) for sign in [-1, 1]
    ]


def compare(a, b, total):
    return len(a - b), len(b - a), total - len(a ^ b)


def stage(t):
    root = path(t)
    data = read(root / f"{t}.results.json")
    reports = read(root / f"{t}.validation.json")
    print(
        t,
        "assigned,raw,valid",
        len(data),
        *[sum(len(v[field]) for v in reports.values()) for field in ["raw", "valid"]],
    )
    rows = [v for v in data.values() if not v.get("absent")]
    print(
        "agreement",
        sum(not v["split"] for v in rows),
        len(rows),
        interval(sum(not v["split"] for v in rows), len(rows)),
    )
    print(
        "solves correct",
        sum(r["correct"] for v in rows for r in v["votes"]),
        2 * len(rows),
    )
    start = (D / ("retry.sha256" if t == "s" else "freeze.sha256")).stat().st_mtime
    end = max((root / "authors" / (n + ".json")).stat().st_mtime for n in reports)
    review = (root / f"{t}.packets.lock").stat().st_mtime
    last = max(p.stat().st_mtime for p in (root / "blind").glob(t + "??.judge.json"))
    print("windows", round(end - start, 1), round(last - review, 1))
    for a in sorted({v["arm"] for v in rows}):
        group = [v for v in rows if v["arm"] == a]
        passed = [v for v in group if v["passed"]]
        print(
            a,
            len(group),
            len(passed),
            Counter(c for v in group for c in v["criticals"]),
            "weak split originality",
            sum(v["weak"] for v in group),
            sum(v["split"] for v in group),
            round(mean(r["marks"][6] for v in group for r in v["votes"]), 3),
            Counter(v["slot"][0] for v in passed),
            Counter(v["context"] for v in passed),
        )
    return data


def fresh():
    data = stage("f")
    wins = {
        a: {k[1:] for k, v in data.items() if k[0] == a and v["passed"]} for a in "ABCD"
    }
    for a, b in ["BA", "CA", "DB", "DC", "DA"]:
        print(a + b, compare(wins[a], wins[b], 24))
    a, b, c, d = map(len, wins.values())
    print(
        "marginal shortcut, distractor, interaction pp",
        [
            (b - a + d - c) * 50 / 24,
            (c - a + d - b) * 50 / 24,
            (d - b - c + a) * 100 / 24,
        ],
    )
    print("intervals", [interval(n, 24) for n in (a, b, c, d)])


def repairs():
    prev = read(OLD / "results.json")
    cumulative = {"m": set(), "x": set()}
    for t in "rs":
        data = stage(t)
        if t == "s":
            assert set(data) == {
                k for k, v in prev.items() if not v["passed"] and not v.get("absent")
            }
        for k, v in data.items():
            old = prev[k[1:] if t == "r" else k]
            if v["passed"]:
                assert k[1:] not in cumulative[k[0]]
                cumulative[k[0]].add(k[1:])
            if not v.get("absent"):
                new = set(v["criticals"]) - set(old["criticals"])
                if new or (v["weak"] and not old["weak"]):
                    print(
                        "new flag", t, k, new, "newweak", v["weak"] and not old["weak"]
                    )
        for a, s in cumulative.items():
            print(
                t,
                a,
                len(s),
                74 + len(s),
                interval(len(s), 22),
                interval(74 + len(s), 96),
            )
        print("paired", compare(cumulative["x"], cumulative["m"], 22))
        prev = data
    print("quarantine", [k for k, v in prev.items() if not v["passed"]])


def audits():
    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerow(["group", "assignment", "critical", "original", "unresolved"])
    for t in "ofc":
        root = path(t)
        mapping = read(root / f"{t}.audit-map.json")
        files = sorted((root / "audit").glob(t + "?.audit.json"))
        records = {}
        for p in files:
            rows = read(p)
            assert sorted(v["id"] for v in rows) == sorted(
                v["id"] for v in read(p.with_name(p.name.replace(".audit", "")))
            )
            for v in rows:
                assert (
                    type(v["original"]) is type(v["unresolved"]) is bool
                    and v["evidence"].strip()
                )
                k = mapping[v["id"]]
                assert k not in records
                records[k] = v
                w.writerow(
                    [p.name[:2], k, v["critical"], v["original"], v["unresolved"]]
                )
                if v["critical"] != "none" or not v["original"] or v["unresolved"]:
                    print(t, k, v)
        assert set(records) == set(mapping.values())
        lock(root, t + ".audits", files)
        print(
            t,
            len(records),
            Counter(v["critical"] for v in records.values()),
            Counter(k[0] for k in records),
        )
    write(D / "audits.csv", buf.getvalue())


def overlap():
    seen = defaultdict(set)
    old = read(OLD / "results.json")
    for t in ["f", "r", "s"]:
        for k, v in read(path(t) / f"{t}.results.json").items():
            if not v.get("absent"):
                stem = re.sub(r"[^\w+*/=-]", "", v["stem"].casefold().replace("−", "-"))
                seen[stem].add(t + v["slot"] if t == "f" else old[v["parent"]]["slot"])
    print("unrelated exact stems", sum(len(x) > 1 for x in seen.values()))


if __name__ == "__main__":
    for op in sys.argv[1:]:
        {"fresh": fresh, "repairs": repairs, "audits": audits, "overlap": overlap}[op]()
