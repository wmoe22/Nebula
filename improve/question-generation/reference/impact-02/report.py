"""Publish only neutral IDs, aggregate evidence and coded decisions under improve/."""
import csv
import io
from collections import Counter
from pathlib import Path

from packet import ROOT, read
from results import ARMS, results, summarize
from sensitivity import diagnostics


def report(rows):
    diag = diagnostics()
    buffer = io.StringIO()
    writer = csv.writer(buffer, lineterminator="\n")
    writer.writerow(["slot", "arm", "label", "author", "accepted", "flags", "automatic",
                     "feature1", "feature2", "reader_passes", "correct_solves",
                     "reasoning_a", "reasoning_b", "originality_a", "originality_b",
                     "response_a", "response_b", "equation_overlap", "grid_singleton"])
    for r in sorted(rows, key=lambda x: (x["slot"], x["arm"])):
        a = r["audit"]
        d = diag.get(r["label"], {})
        readers = r["readers"]
        writer.writerow([r["slot"], r["arm"], r["label"], r["author"], int(r["passed"]),
                         " ".join(r["critical"]), " ".join(a["flags"]), *map(int, a["features"]),
                         sum(v["passed"] for v in readers), sum(v["correct"] for v in readers),
                         *(v[k] for k in ("reasoning", "originality", "response") for v in readers),
                         d.get("overlap", ""), int(1 in d["grid_counts"]) if "grid_counts" in d else ""])
    path = Path(__file__).with_name("decisions.csv")
    if path.exists():
        assert path.read_text() == buffer.getvalue()
    else:
        path.write_text(buffer.getvalue())
    for arm in ARMS:
        part = [r for r in rows if r["arm"] == arm]
        print(arm, "exclusion sensitivity", end=" ")
        for field in ("overlap", "grid_counts"):
            print(sum(r["passed"] and (not diag.get(r["label"], {}).get("overlap") if field == "overlap"
                      else 1 not in diag.get(r["label"], {}).get("grid_counts", [])) for r in part), end=" ")
        print("flags", Counter(f for r in part for f in r["critical"]))
        print("reader critical", [sum(v["critical"] != "none" for v in r["readers"]) for r in part])
        print("features", [sum(r["audit"]["features"][i] for r in part) for i in range(2)])
    assert read(ROOT / "results.json") == rows


if __name__ == "__main__":
    data = results()
    summarize(data)
    report(data)
