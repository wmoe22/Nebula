"""Score editorial reviews and check frozen V1 evidence from the repository root."""
import argparse
import csv
import hashlib
import json
from pathlib import Path

BASE = Path(__file__).resolve().parents[2]
V1 = BASE / "improve/question-generation/v1"
V1_WEIGHTS = dict(accuracy=15, alignment=15, reasoning=15, difficulty=10, response=10,
                  clarity=10, explanation=10, originality=5, realism=5, presentation=5)
WEIGHTS = {k: v for k, v in V1_WEIGHTS.items() if k != "difficulty"}
WEIGHTS.update(reasoning=20, response=15)
BLOCKERS = {"wrong-key", "ambiguous", "missing-data", "false-claim", "copy",
            "misleading-visual", "invalid-scoring", "bypass"}


CRITERIA = ("accuracy", "reasoning", "alignment", "response", "clarity",
            "dependency", "explanation", "originality")
CRITICAL = BLOCKERS | {"leakage", "duplicate", "wrong-skill", "unanswerable"}


REFERENCE_FIELDS = {"reference_id", "reference_verdict", "reference_evidence",
                    "architecture_evidence"}


def reference_action(row):
    """Apply the production comparison without changing the editorial total."""
    if not REFERENCE_FIELDS.intersection(row):
        return "PASS"  # Historical 2.0 sheet
    if not REFERENCE_FIELDS.issubset(row):
        raise ValueError("Incomplete reference review header")
    verdict = (row["reference_verdict"] or "").strip()
    if verdict not in {"", "ABOVE", "COMPARABLE", "BELOW", "UNMATCHED"}:
        raise ValueError("Unknown reference verdict")
    if not verdict or not (row["reference_evidence"] or "").strip():
        return "HOLD"
    if verdict == "UNMATCHED":
        return "PASS" if (row["architecture_evidence"] or "").strip() else "HOLD"
    if not (row["reference_id"] or "").strip():
        return "HOLD"
    return "REPAIR" if verdict == "BELOW" else "PASS"


ROUTE_FIELDS = {"dependency_result", "reasoning_pattern", "repeat_reason"}
ROUTE_NOTES = ("subject", "reasoning_pattern", "reasoning_steps", "required_inputs",
               "stimulus_dependency")


def route_action(row):
    if not ROUTE_FIELDS.intersection(row):
        return "PASS"  # Earlier sheets
    if not (ROUTE_FIELDS | REFERENCE_FIELDS | set(ROUTE_NOTES)).issubset(row):
        raise ValueError("Incomplete reasoning review header")
    result = (row["dependency_result"] or "").strip()
    if result == "bypass":
        return "REJECT"
    if result not in {"essential", "standalone", "unresolved", ""}:
        raise ValueError("Unknown dependency result")
    if result in {"", "unresolved"} or any(
        (row[k] or "").strip().casefold() in {"", "none", "n/a"} for k in ROUTE_NOTES
    ):
        return "HOLD"
    return "PASS"


with (V1.parent / "review.csv").open(newline="") as template:
    CURRENT_FIELDS = frozenset(next(csv.reader(template)))


def score(row, *, historical=False):
    if not historical and not CURRENT_FIELDS.issubset(row):
        raise ValueError("Current review template required. Missing " +
                         ", ".join(sorted(CURRENT_FIELDS.difference(row))))
    result = rubric_score(row)
    if historical or result[1] != "PASS":
        return result
    required = ["subject", "skill", "slot", "revision", "brief_ref", "blind_ref",
                "operation_id", "family_check"]
    if row["dependency_result"].strip() == "essential":
        required.append("surviving_rival")
    if row["revision"] != "1":
        required.append("repair_note")
    if any((row[k] or "").strip().casefold() in {"", "none", "n/a", "pending", "unresolved"}
           for k in required):
        return result[0], "HOLD"
    if not row["revision"].isdecimal() or int(row["revision"]) < 1:
        raise ValueError("Invalid revision")
    return result


def rubric_score(row):
    if "dependency" not in row:
        if "realism" not in row or "presentation" not in row:
            raise ValueError("Incomplete rubric header")
        return _score(row, WEIGHTS)
    if "realism" in row or "presentation" in row:
        raise ValueError("Mixed rubric versions")
    route = route_action(row)
    if route == "REJECT" or row["critical"] in CRITICAL:
        return None, "REJECT"
    if row["critical"] not in {"none", ""}:
        raise ValueError("Unknown critical code")
    marks = [row[k] for k in CRITERIA]
    if any(mark not in {"", "0", "1", "2", "3", "4", "5"} for mark in marks):
        raise ValueError("Use whole marks 0–5 or leave pending fields empty")
    if "" in marks or not row["critical"] or not row["evidence"].strip():
        return None, "HOLD"
    points = sum(map(int, marks))
    if points < 30:
        return points, "REJECT"
    if points < 36 or min(map(int, marks)) < 3 or row["first_pass"] == "repair":
        return points, "REPAIR"
    comparison = reference_action(row)
    return points, route if comparison == "PASS" else comparison


def _score(row, weights):
    marks = [row[k] for k in weights]
    if any(x not in {"", "0", "1", "2", "3", "4", "5"} for x in marks):
        raise ValueError("Use whole marks 0–5 or leave pending fields empty")
    if row["critical"] not in BLOCKERS | {"none", ""}:
        raise ValueError("Unknown critical code")
    if row["critical"] in BLOCKERS:
        return None, "block"
    if "" in marks or not row["critical"] or not row["evidence"].strip():
        return None, "pending"
    total = sum(int(row[k]) * w for k, w in weights.items()) // 5
    if min(map(int, marks)) < 3 or total < 75 or row["first_pass"] == "repair":
        return total, "revise"
    return total, "human review" if total >= 85 else "human check"


def repeated_routes(items, field="reasoning_pattern"):
    groups = {}
    for row in items:
        key = tuple(" ".join((row.get(k) or "").casefold().split())
                    for k in ("subject", field))
        if all(key):
            groups.setdefault(key, []).append(row["item_id"])
    return {key: ids for key, ids in groups.items() if len(ids) > 1}


def evaluate(path, *, report=None, historical=False):
    with path.open(newline="", encoding="utf-8-sig") as stream:
        reader = csv.DictReader(stream)
        fields = reader.fieldnames or []
        if not historical and (len(fields) != len(set(fields)) or set(fields) != CURRENT_FIELDS):
            raise ValueError("Use the complete current review.csv header exactly once per field")
        items = list(reader)
        if not historical and any(None in r or None in r.values() for r in items):
            raise ValueError("Review row length does not match header")
    # Only the archived inventory uses the original rubric, regardless of CSV headers.
    archived = path.resolve() == (V1 / "ratings.csv").resolve()
    repeats = repeated_routes(items)
    if not historical:
        for (subject, name), ids in repeated_routes(items, "operation_id").items():
            repeats.setdefault((subject, "operation " + name), []).extend(ids)
    if report is not None:
        report.update(repeats)
    repeated = {item for ids in repeats.values() for item in ids}
    seen = set()
    for row in items:
        key = row["item_id"]
        if not key.strip() or key in seen or row["first_pass"] not in {"pass", "repair", "new"}:
            raise ValueError(f"Check ID or verdict for {key}")
        seen.add(key)
        result = _score(row, V1_WEIGHTS) if archived else score(row, historical=historical)
        if key in repeated and result[1] == "PASS" and not (row["repeat_reason"] or "").strip():
            result = result[0], "HOLD"
        yield key, *result
    if not seen:
        raise ValueError("Empty review")


def verify():
    manifest = json.loads((V1 / "manifest.json").read_text())
    for path, expected in manifest["files"].items():
        if hashlib.sha256((BASE / path).read_bytes()).hexdigest() != expected:
            raise ValueError(f"Frozen evidence changed: {path}")
    with (V1 / "ratings.csv").open(newline="") as stream:
        rows = list(csv.DictReader(stream))
    if [r["item_id"] for r in rows] != manifest["items"]:
        raise ValueError("V1 item inventory changed")
    return len(manifest["files"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("review", type=Path, nargs="?")
    parser.add_argument("--historical", action="store_true", help="Replay old sheets only")
    args = parser.parse_args()
    if not args.review:
        print(f"Verified {verify()} frozen files")
    from collections import Counter
    repeats = {}
    historical = args.historical or args.review is None
    if args.historical:
        print("HISTORICAL REPLAY ONLY — ineligible for production")
    results = list(evaluate(args.review or V1 / "ratings.csv", report=repeats,
                            historical=historical))
    for (subject, pattern), ids in repeats.items():
        print("Repeated route", subject, pattern, ", ".join(ids), sep="\t")
    for key, points, action in results:
        print(key, points if points is not None else "—", action, sep="\t")
    print(dict(Counter(action for _, _, action in results)))
