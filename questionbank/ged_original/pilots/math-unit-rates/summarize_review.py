"""Write first-pass records and tally the frozen pair judgments."""
from collections import Counter
import json
from pathlib import Path
import sys

from review_tools import PILOT, RUNS, SLOTS, read, write

DIMENSIONS = ("demand", "clarityStimulus", "answerDesign", "explanation")
RULES = ("skill", "correctness", "answerDesign", "stimulusFormat", "explanation", "originality")


def summarize(name):
    run = PILOT / "runs" / name
    review = run / "review"
    rows = {item["id"]: item for item in read(run / "bank/batches/submission.json")}
    slot_map = {entry["slot"]: entry["itemId"] for entry in read(run / "author-notes.json")}
    blind = read(review / "blind/solves.json")
    order = read(review / "source-order.json")
    anchors = read(PILOT / "benchmark-private/anchors.json")
    judgments = read(review / "criteria-input.json")
    internal = []
    pairs = []
    for slot in SLOTS:
        draft = rows.get(slot_map.get(slot))
        note = judgments["notes"][slot]
        failed = note.get("fails", [])
        assert set(failed) <= set(RULES), (name, slot, failed)
        item_id = draft["id"] if draft else None
        record = {
            "slot": slot, "itemId": item_id,
            "variantGroup": draft["variantGroup"] if draft else None,
            "blindSolve": blind.get(slot, {}).get(order.get(slot)),
            "timedSolve": "pending",
            "rules": {rule: "fail" if rule in failed else "pass" for rule in RULES}
            if draft else {},
            "validated": note.get("validated", draft is not None),
            "accepted": draft is not None and not failed and note.get("validated", True),
            "critical": note.get("critical", False),
            "finding": note["finding"],
            "causes": note.get("causes", []),
        }
        internal.append(record)
        anchor = anchors["slots"][slot]
        pair = {
            "benchmark": anchors["version"], "brief": name.split("-")[0],
            "batch": name, "slot": slot, "itemId": item_id,
            "anchorId": anchor.get("id"),
        }
        if not draft:
            pair.update(verdict="missing draft")
        elif "gap" in anchor:
            pair.update(verdict="unmatched", evidence=anchor["gap"])
        else:
            ratings, evidence = judgments["pairs"][slot]
            assert len(ratings) == len(DIMENSIONS)
            result = {"W": "weaker", "C": "comparable", "S": "stronger"}
            if "W" in ratings:
                verdict = "weaker"
            elif "S" in ratings:
                verdict = "stronger"
            else:
                verdict = "comparable"
            pair.update(verdict=verdict,
                        dimensions=dict(zip(DIMENSIONS, map(result.__getitem__, ratings))),
                        evidence=evidence)
        pairs.append(pair)
    aggregate = {
        "batch": name, "slots": len(SLOTS),
        "acceptances": sum(row["accepted"] for row in internal),
        "criticalFailures": sum(row["critical"] for row in internal),
        "pairVerdicts": dict(Counter(pair["verdict"] for pair in pairs)),
        "failureCauses": dict(Counter(cause for row in internal for cause in row["causes"])),
    }
    write(review / "first-pass.json", internal)
    write(review / "reference-pairs.json", pairs)
    write(review / "summary.json", aggregate)
    print(json.dumps(aggregate))


if __name__ == "__main__":
    if len(sys.argv) != 2 or sys.argv[1] not in RUNS:
        raise SystemExit("Supply one pilot run name.")
    summarize(sys.argv[1])
