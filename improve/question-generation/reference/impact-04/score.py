"""Shared blinded rating aggregation."""

import sys
from collections import Counter
from statistics import mean
from itertools import combinations
from setup import I, V, W, save, read
from panels import records, reveal, lock

sys.path.insert(0, str(I.resolve().parents[3]))
from scripts.benchmarking.ged_quality import WEIGHTS, score


def aggregate(root):
    sides = "ab" if root == W else "abcd"
    data = read(root / "map.json")
    for p in range(6 if root == W else 2):
        reveal(root, p)
        lock(
            root, f"ratings{p}", [root / "blind" / f"{p}{s}.judge.json" for s in sides]
        )
        for s in sides:
            sols = records(root, f"{p}{s}", "solve")
            ratings = records(root, f"{p}{s}", "judge")
            for k, j in ratings.items():
                v = data[k]
                assert type(j["weak"]) is type(j["usable"]) is bool
                assert all(type(a) is int for a in j["marks"])
                fields = dict(zip(WEIGHTS, map(str, j["marks"]), strict=True))
                total, action = score(
                    dict(
                        fields,
                        first_pass="new",
                        critical=j["critical"],
                        evidence=j["evidence"],
                    )
                )
                correct = sols[k]["answer"] == v["key"]
                passed = (
                    correct
                    and j["usable"]
                    and not j["weak"]
                    and action.startswith("human")
                )
                v.setdefault("votes", []).append(
                    dict(j, correct=correct, total=total, passed=passed)
                )
    return data


def calibration():
    data = aggregate(V)
    for v in data.values():
        a, b, c, d = [r["passed"] for r in v["votes"]]
        v.update(
            pairs=[a and b, c and d],
            agree=int(a == b) + int(c == d),
            repeat=(a and b) == (c and d),
        )
    save(V / "results.json", data)
    for k, v in data.items():
        print(
            k,
            v["family"],
            v["expected"],
            "".join(str(int(r["passed"])) for r in v["votes"]),
            [r["critical"] for r in v["votes"]],
        )
    print(
        "agreement",
        sum(r["agree"] for r in data.values()),
        "repeat",
        sum(r["repeat"] for r in data.values()),
    )
    for truth in (True, False, None):
        rows = [v for v in data.values() if v["expected"] is truth]
        print(
            truth,
            len(rows),
            sum(r["passed"] for v in rows for r in v["votes"]),
            sum(sum(v["pairs"]) for v in rows),
        )


if __name__ == "__main__" and sys.argv[1] == "c":
    calibration()


def impact():
    import csv
    import io
    import re
    from arithmetic import checks

    data = aggregate(W)
    auto = checks(data)
    stems = Counter(
        re.sub(r"[^\w+*/=-]", "", r["stem"].casefold().replace("−", "-"))
        for r in data.values()
    )
    print("repeated normalized stems", sum(n > 1 for n in stems.values()))
    for k, v in data.items():
        a, b = v["votes"]
        flags = auto.get(k, [])
        if v.get("format_invalid"):
            flags.append("format")
        if len(set(t.strip().casefold() for t in v["choices"])) < 4:
            flags.append("invalid-scoring")
        critical = sorted(
            ((set(flags) - {"format"}) | {a["critical"], b["critical"]}) - {"none"}
        )
        v.update(
            auto=flags,
            criticals=critical,
            split=a["passed"] != b["passed"],
            weak=a["weak"] or b["weak"],
            passed=a["passed"] and b["passed"] and not flags,
            relaxed=not flags
            and a["correct"]
            and b["correct"]
            and (a["passed"] or b["passed"]),
        )
    save(W / "results.json", data)
    buf = io.StringIO()
    writer = csv.writer(buf, lineterminator="\n")
    writer.writerow(
        "id,context,slot,panel,pass,relaxed,automatic,critical,weak,split,correct,pass_a,pass_b,marks_a,marks_b".split(
            ","
        )
    )
    for k, v in data.items():
        votes = v["votes"]
        writer.writerow(
            [
                k,
                v["context"],
                v["slot"],
                v["panel"],
                int(v["passed"]),
                int(v["relaxed"]),
                " ".join(v["auto"]),
                " ".join(v["criticals"]),
                int(v["weak"]),
                int(v["split"]),
                sum(r["correct"] for r in votes),
                *[int(r["passed"]) for r in votes],
                *[" ".join(map(str, r["marks"])) for r in votes],
            ]
        )
    path = I / "decisions.csv"
    if path.exists():
        assert path.read_text() == buf.getvalue()
    else:
        path.write_text(buf.getvalue())
    passed = {}
    for arm in ["medium", "high", "xhigh"]:
        group = [r for r in data.values() if r["effort"] == arm]
        passed[arm] = {v["slot"] for v in group if v["passed"]}
        print(
            arm,
            len(group),
            len(passed[arm]),
            [sum(v[field] for v in group) for field in ["relaxed", "weak", "split"]],
            sum(bool(v["criticals"]) for v in group),
            Counter(c for v in group for c in v["criticals"]),
            mean(r["marks"][6] for v in group for r in v["votes"]),
            sum(r["correct"] for v in group for r in v["votes"]),
            Counter(s[0] for s in passed[arm]),
            Counter(v["context"] for v in group if v["passed"]),
        )
    for a, b in combinations(passed, 2):
        print(
            b,
            a,
            len(passed[b] - passed[a]),
            len(passed[a] - passed[b]),
            32 - len(passed[a] ^ passed[b]),
        )


if __name__ == "__main__" and sys.argv[1] == "i":
    impact()
