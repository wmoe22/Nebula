"""Compare sealed editorial predictions to private owner feedback. Run after reveal."""

import argparse
import json
from collections import Counter
from pathlib import Path

DECISIONS = ("Keep", "Revise", "Remove")


def recommendation(prediction, *, checks, critical, material, coordinator_hold):
    """Private editorial advice. Inventory, sibling status and difficulty stay separate."""
    if prediction["decision"] not in DECISIONS or type(prediction["edit"]) is not bool:
        raise ValueError("Invalid editorial prediction")
    if len(checks) != 3 or not set(checks) <= {"PASS", "HOLD", "BLOCK"}:
        raise ValueError("Expected task, source and feedback decisions")
    if "BLOCK" in checks or critical or material or coordinator_hold:
        return "Revise"
    if "HOLD" in checks:
        return "Check evidence"
    if prediction["decision"] == "Remove":
        return "Consider replacement"
    if prediction["edit"] or prediction["decision"] == "Revise":
        return "Revise"
    return "Keep"


def unique(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f"Duplicate field or label {key}")
        result[key] = value
    return result


def compare(mapping, predictions, feedback):
    if not mapping or set(mapping) != set(predictions):
        raise ValueError("Predict every learner label exactly once")
    slots = set(mapping.values())
    if len(slots) != len(mapping):
        raise ValueError("Each label must map to a distinct slot")
    owner = {row["slot"]: row for row in feedback}
    if len(owner) != len(feedback) or slots != set(owner):
        raise ValueError("Feedback must cover the same unique slots")
    rows = []
    counts = Counter()
    matches = Counter()
    for label, slot in mapping.items():
        actual = owner[slot]["decision"]
        note = owner[slot]["note"].strip()
        prediction = predictions[label]
        guess = prediction["decision"]
        if actual not in (*DECISIONS, "Pending") or guess not in DECISIONS:
            raise ValueError(f"Invalid decision for {label}")
        if type(prediction["edit"]) is not bool or not prediction["reason"].strip():
            raise ValueError(f"Missing edit flag or reason for {label}")
        if actual != "Pending":
            counts[actual] += 1
            matches[actual] += actual == guess
        rows.append(dict(slot=slot, label=label, predicted=guess, owner=actual,
                         edit=prediction["edit"], reason=prediction["reason"], note=note))
    return {
        "decided": sum(counts.values()),
        "exact": sum(matches.values()),
        "always_keep": counts["Keep"],
        "by_decision": {k: [matches[k], counts[k]] for k in DECISIONS},
        "notes_to_compare": [r for r in rows if r["note"]],
        "other_disagreements": [r for r in rows if not r["note"]
                                and r["owner"] not in ("Pending", r["predicted"])],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("label_to_slot", "predictions", "feedback"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    data = [json.loads(path.read_text(), object_pairs_hook=unique)
            for path in (args.label_to_slot, args.predictions, args.feedback)]
    print(json.dumps(compare(*data), indent=2, ensure_ascii=False))
