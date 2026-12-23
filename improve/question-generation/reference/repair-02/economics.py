"""Compare original and repaired decisions with fixed denominators."""

from collections import Counter
from packet import ARMS, ROOT, OLD, read


def economics():
    original = {r["label"]: r for r in read(OLD / "results.json")}
    m = read(ROOT / "mapping.json")
    rows = read(ROOT / "results.json")
    assert {r["parent"] for r in rows} == {
        k for k, v in original.items() if not v["passed"]
    }
    authors = Counter(v["author"] for v in m.values())
    panels = Counter(v["panel"] for v in m.values())
    for arm in ARMS:
        group = [r for r in rows if r["arm"] == arm]
        initial = 12 - len(group)
        passed = sum(r["passed"] for r in group)
        final = initial + passed
        turns = sum(
            1 / authors[r["author"]] + 4 / panels[m[r["label"]]["panel"]] for r in group
        )
        print(
            arm,
            "initial/recovered/final",
            initial,
            passed,
            final,
            "attempts",
            12 + len(group),
            "added turns, total turns/pass, touches/pass",
            round(turns, 4),
            round((6 + turns) / final, 4),
            round(5 * (12 + len(group)) / final, 4),
        )
        for critical in (False, True):
            cases = [
                r for r in group if bool(original[r["parent"]]["critical"]) == critical
            ]
            print(
                "critical" if critical else "other",
                sum(r["passed"] for r in cases),
                len(cases),
            )
    for r in sorted(rows, key=lambda r: r["parent"]):
        old = original[r["parent"]]
        new = set(r["critical"]) - set(old["critical"])
        newweak = (
            r["weak"]
            and bool(old["critical"])
            and r["parent"] not in ("N01", "N21", "N34")
        )
        if (
            not r["passed"]
            or r["checks"]["strict"]
            or r["parent"] in ("N11", "N01", "N25")
        ):
            print(
                r["parent"],
                r["label"],
                r["arm"],
                r["passed"],
                r["critical"],
                "new",
                sorted(new),
                "weak",
                r["weak"],
                "newweak",
                newweak,
                "strict",
                r["checks"]["strict"],
            )
    print("turns", len(authors), 4 * len(panels))
    print("total calls", 8 + 16 + len(authors) + 4 * len(panels))


if __name__ == "__main__":
    economics()
