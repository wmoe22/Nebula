"""Summaries from locked decisions. Does not modify primary scores."""

from collections import Counter
from setup import I, W, V, read

data = read(W / "results.json")
bad = {r["context"] for r in data.values() if r.get("format_invalid")}
for arm in "mhx":
    group = [v for v in data.values() if v["context"][0] == arm]
    print(
        arm,
        "editorial only / reject malformed batches / author bytes",
        sum(all(r["passed"] for r in v["votes"]) for v in group),
        sum(v["passed"] and v["context"] not in bad for v in group),
        sum(p.stat().st_size for p in (W / "authors").glob(arm + "?.json")),
    )
    print("subject splits", Counter(v["slot"][0] for v in group if v["split"]))
    print(
        "double rejects", sum(not any(r["passed"] for r in v["votes"]) for v in group)
    )
    print(
        "format only",
        [
            (v["context"], v["slot"])
            for v in group
            if v.get("format_invalid") and all(r["passed"] for r in v["votes"])
        ],
    )
for p in range(6):
    group = [v for v in data.values() if v["panel"] == p]
    print(
        "panel",
        p,
        "passes by reader",
        *[sum(v["votes"][i]["passed"] for v in group) for i in (0, 1)],
    )
for root in (W, V):
    end = max(f.stat().st_mtime for f in (root / "blind").glob("*.judge.json"))
    freeze = (I.parents[1] / "reviewer-calibration/freeze.sha256").stat().st_mtime
    if root == W:
        print(
            "author window",
            max(f.stat().st_mtime for f in (W / "authors").glob("*.json")) - freeze,
        )
        freeze = (root / "packets.lock").stat().st_mtime
    print(root, "review window", end - freeze)
    print(
        "bytes",
        [
            sum(f.stat().st_size for f in (root / "blind").glob(pat))
            for pat in ("??.json", "*.solve.json", "*.key.json", "*.judge.json")
        ],
    )
for k, v in sorted(read(V / "results.json").items(), key=lambda x: x[1]["family"]):
    print(
        k,
        v["family"],
        v["expected"],
        sum(r["passed"] for r in v["votes"]),
        sum(v["pairs"]),
        v["agree"],
        int(v["repeat"]),
    )
