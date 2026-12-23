"""Read-only audit of four-option GED questions and proposed draft key positions."""
import argparse
import hashlib
import json
from collections import defaultdict
from pathlib import Path

LETTERS = "ABCD"


def audit(rows, displayed=None):
    groups = defaultdict(list)
    expected = set()
    for item in rows:
        if item["format"] != "choice" or len(item["choices"]) != 4:
            continue
        ident = item["id"]
        choices = item["choices"]
        answer = item["solution"]["answer"]
        if ident in expected or len(set(choices)) != 4 or answer not in choices:
            raise ValueError(f"Invalid or duplicate question {ident}")
        expected.add(ident)
        stored = choices.index(answer)
        shown = None
        if displayed is not None:
            view = displayed.get(ident, {})
            order = view.get("choices")
            if not isinstance(order, list) or sorted(order) != sorted(choices):
                raise ValueError(f"Missing or changed displayed options for {ident}")
            shown = order.index(answer)
            if view.get("key") != LETTERS[shown]:
                raise ValueError(f"Displayed key mismatch for {ident}")
            reasons = item["solution"].get("wrongReasons") or {}
            if reasons and view.get("wrongReasons") != {
                LETTERS[i]: reasons[text] for i, text in enumerate(order) if text != answer
            }:
                raise ValueError(f"Displayed feedback mismatch for {ident}")
        groups[item["status"], item["subject"], item["placement"]].append((ident, stored, shown))
    if displayed is not None and set(displayed) != expected:
        raise ValueError("Unexpected displayed question IDs")

    results = []
    for (status, subject, placement), entries in sorted(groups.items()):
        counts = [sum(pos == i for _, pos, _ in entries) for i in range(4)]
        record = dict(status=status, subject=subject, placement=placement, total=len(entries),
                      stored=dict(zip(LETTERS, counts)), displayed=None, suggestions=[])
        if displayed is not None:
            record["displayed"] = {letter: sum(pos == i for _, _, pos in entries)
                                   for i, letter in enumerate(LETTERS)}
        if status == "draft":
            # Break ties by item hash so the plan does not encode submission order.
            pools = [[] for _ in LETTERS]
            for ident, pos, _ in sorted(entries, key=lambda e: hashlib.sha256(e[0].encode()).digest()):
                pools[pos].append(ident)
            while max(counts) - min(counts) > 1:
                src, dest = counts.index(max(counts)), counts.index(min(counts))
                record["suggestions"].append(dict(item_id=pools[src].pop(),
                                                  stored=LETTERS[src], proposed=LETTERS[dest]))
                counts[src] -= 1
                counts[dest] += 1
        results.append(record)
    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("snapshot", type=Path)
    parser.add_argument("--displayed", type=Path)
    args = parser.parse_args()
    data = json.loads(args.snapshot.read_text())
    rows = [dict(row["item"], id=row["id"]) for row in data["rows"]]
    view = json.loads(args.displayed.read_text()) if args.displayed else None
    print(json.dumps(audit(rows, view), indent=2))
