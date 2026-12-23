"""Exercise two known shortcut failures and verify the V2 comparison inventory."""
import sys
import csv
import json
import re
from collections import Counter
from fractions import Fraction
from statistics import median
from pathlib import Path

# Support direct execution through the original CLI path.
if not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from scripts.benchmarking.ged_quality import BASE, V1, verify


def versions(row):
    root = (BASE / row["source"]).parent
    for name in ["bank/batches/submission.json", "repairs/bank/batches/attempt-1.json"]:
        data = json.loads((root / name).read_text())
        matches = [q for q in data if q["id"] == row["item_id"]]
        if len(matches) != 1:
            raise ValueError(f"Missing unique revision for {row['item_id']}")
        yield matches[0]


def median_probe(item):
    rows = [tuple(map(int, re.findall(r"\d+", line))) for line in item["passage"].splitlines()]
    value = median([day for day, count in rows for _ in range(count)])
    if float(item["solution"]["answer"].split()[0]) != value:
        raise ValueError("DP4 key mismatch")
    return value, median([day for day, _ in rows])


def market_probe(item):
    data = {}
    for month in ["May", "July"]:
        line = next(line for line in item["passage"].splitlines() if line.startswith(month))
        cedar, moss = map(int, re.findall(r"\d+", line))
        data[month] = cedar - moss
    expected = f"from {-data['May']} stalls to {data['July']} stall, with Cedar Market moving ahead"
    if expected not in item["solution"]["answer"]:
        raise ValueError("ID3 key mismatch")
    return sum("Cedar Market moving ahead" in choice for choice in item["choices"])


def joint_probability_probe(choices, key, marginal, *, strict=False):
    """Check one event alone. Use exact values and justify strict containment separately."""
    bound = Fraction(marginal)
    options = [Fraction(value) for value in choices]
    answer = Fraction(key)
    if not 0 <= bound <= 1 or options.count(answer) != 1:
        raise ValueError("Check marginal and unique key")
    viable = [v for v in options if 0 <= v <= bound and not (strict and v == bound)]
    if answer not in viable:
        raise ValueError("Key violates the stated probability bound")
    return "bypass" if len(viable) == 1 else None


def comparison_results(pairs, mappings):
    results = {"target": Counter(), "control": Counter()}
    seen = set()
    for row in pairs:
        slot = row["slot"]
        family = slot[:2]
        label = row["blind_side_v1"]
        if not re.fullmatch("[1-6][AB]", label):
            raise ValueError(f"Missing blind label for {slot}")
        other = label[0] + ("B" if label[1] == "A" else "A")
        for version, side in enumerate((label, other), 1):
            entry = mappings[family][side]
            if (entry["slot"], entry["version"], entry["id"]) != (
                slot, version, row[f"v{version}_id"]
            ):
                raise ValueError(f"Blind mapping mismatch for {slot} {side}")
        winner = row["blind_winner"]
        if winner not in {"A", "B", "Tie", "Tradeoff", "Unresolved"}:
            raise ValueError(f"Invalid verdict for {slot}")
        if not row["reason"].strip() or not row["reviewer"].strip() or row["v2_id"] in seen:
            raise ValueError(f"Missing review or reused draft for {slot}")
        seen.add(row["v2_id"])
        if winner in {"A", "B"}:
            winner = "V1" if winner == label[1] else "V2"
        results[row["focus"]][winner] += 1
    return results


def load_mappings(rows):
    mappings = {}
    for family, run in {
        "DP": "math-data-and-probability/runs/v2-data-01",
        "SE": "sci-scientific-evidence/runs/v2-evidence-01",
        "RE": "lan-reading-evidence/runs/v2-reading-01",
        "SA": "social-source-analysis/runs/v2-source-01",
    }.items():
        root = BASE / "questionbank/ged_original/pilots" / run
        mapping = json.loads((root / "review/mapping.json").read_text())
        if family == "SE":
            # The first experiment stored slot number, version and key only.
            drafts = json.loads((root / "bank/batches/submission.json").read_text())
            baseline = {r["slot"]: key for key, r in rows.items() if r["slot"].startswith("SE")}
            for side, (number, version, _) in mapping.items():
                slot = f"SE{number}"
                key = baseline[slot] if version == 1 else drafts[number - 1]["id"]
                mapping[side] = dict(slot=slot, version=version, id=key)
        mappings[family] = mapping
    return mappings


def check():
    verify()
    with (V1 / "ratings.csv").open() as stream:
        rows = {row["item_id"]: row for row in csv.DictReader(stream)}
    for key, probe, expected in [
        ("ged.math.maintenance-response-frequency-median", median_probe, [(3, 3), (2, 3)]),
        ("ged.socialstudies.seasonal-market-stall-gap", market_probe, [1, 3]),
    ]:
        observed = [probe(q) for q in versions(rows[key])]
        if observed != expected:
            raise ValueError(f"Inspect {key}: {observed}")
        print(key, observed)
    with (V1.parent / "v2/pairs.csv").open() as stream:
        pairs = list(csv.DictReader(stream))
    expected = {f"{code}{i}" for code in ("DP", "RE", "SE", "SA") for i in range(1, 7)}
    if len(pairs) != len(expected) or {r["slot"] for r in pairs} != expected:
        raise ValueError("Incomplete comparison inventory")
    for pair in pairs:
        if rows[pair["v1_id"]]["slot"] != pair["slot"]:
            raise ValueError(pair["slot"])
    results = comparison_results(pairs, load_mappings(rows))
    print("Verified 24 comparisons against the blind mappings.")
    for group, counts in results.items():
        print(group, dict(counts))


if __name__ == "__main__":
    check()
