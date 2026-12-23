"""Lock blind responses before the reveal. Aggregate every assigned slot."""

import argparse
from collections import Counter
import json
import check as c


def indexed(name, labels):
    rows = c.load(name)
    by_label = {r["label"]: r for r in rows}
    if len(rows) != len(by_label) or set(by_label) != set(labels):
        raise ValueError(name)
    return by_label


def lock(name, files):
    c.save(name, {f: c.digest(c.RUN / f) for f in files})


def reveal():
    _, mapping = c.blind()
    items = c.drafts()
    solves = indexed("blind.json", mapping)
    for label, s in solves.items():
        if (
            s["difficulty"] not in ("easy", "medium", "hard")
            or s["answer"] not in [0, 1, 2, 3, None]
            or not s["reason"]
            or not s["shortcut"]
            or not s["ambiguity"]
        ):
            raise ValueError(label)
        if len(s["inputs"]) != dict(C=2, P=4, E=3)[mapping[label]["id"][0]]:
            raise ValueError(label)
        list(map(c.number, s["inputs"]))
    lock(
        "blind-lock.json", ["freeze.json", "learner.json", "mapping.json", "blind.json"]
    )
    packet = []
    for label, m in mapping.items():
        item = items[m["author"]][m["id"]]
        packet.append(
            dict(
                label=label,
                key=m["order"].index(item["key"]),
                explanation=item["explanation"],
            )
        )
    c.save("reveal.json", packet)
    return mapping, items, solves


def summarize(rows):
    return dict(
        n=len(rows),
        **{
            field: sum(bool(r.get(field)) for r in rows)
            for field in (
                "practice",
                "medium",
                "usable_medium",
                "feature",
                "weak",
                "bypass",
                "arithmetic",
                "reader_match",
            )
        },
    )


def results():
    mapping, items, solves = reveal()
    editorial = indexed("editorial.json", mapping)
    keys = indexed("reveal.json", mapping)
    rows = []
    for label, m in mapping.items():
        author, slot = m["author"], m["id"]
        item = items[author][slot]
        s, e = solves[label], editorial[label]
        flags = ["ambiguous", "bypass", "off_task", "unsound", "weak"]
        if not e["reason"] or any(type(e[f]) is not bool for f in flags):
            raise ValueError(label)
        try:
            exact = c.score(item, s["inputs"])
        except (ValueError, ZeroDivisionError):
            exact = dict(arithmetic=False, feature=False, distinct=False, matches=[])
        try:
            metadata = list(map(c.number, item["check"])) == list(
                map(c.number, s["inputs"])
            )
        except (ValueError, ZeroDivisionError):
            metadata = False
        match = keys[label]["key"] == s["answer"]
        practice = exact["arithmetic"] and not any(e[f] for f in flags[:-1])
        if practice and not match:
            raise ValueError("Unresolved blind disagreement " + label)
        medium = s["difficulty"] == "medium"
        rows.append(
            dict(
                **e,
                **exact,
                author=author,
                slot=slot,
                metadata=metadata,
                reader_match=match,
                medium=medium,
                difficulty=s["difficulty"],
                practice=practice,
                usable_medium=practice and medium,
            )
        )
    for a, absent in c.load("freeze.json")["invalid_or_missing"].items():
        for slot in absent:
            rows.append(
                dict(author=a, slot=slot, practice=False, reason="invalid_or_missing")
            )
    for r in rows:
        r["arm"] = c.ARMS[r["author"]][c.OPS.index(r["slot"][0])]
    if len(rows) != 18 or Counter(r["arm"] for r in rows) != dict(B=6, M=6, P=6):
        raise ValueError("Rotation")
    summary = {
        arm: {
            op: summarize(
                [r for r in rows if r["arm"] == arm and r["slot"].startswith(op)]
            )
            for op in ("", *c.OPS)
        }
        for arm in "BMP"
    }
    lock("editorial-lock.json", ["blind-lock.json", "reveal.json", "editorial.json"])
    c.save("results.json", rows)
    c.save("summary.json", summary)
    print(json.dumps(summary))
    return rows


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("stage", choices=["reveal", "results"])
    args = parser.parse_args()
    (reveal if args.stage == "reveal" else results)()
