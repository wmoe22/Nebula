"""Verify original submission integrity and review coverage across the pilot."""
from collections import Counter
import hashlib
import subprocess
import sys

from review_tools import PILOT, ROOT, RUNS, SLOTS, read

DIFFICULTIES = "easy easy medium medium easy medium medium hard easy medium medium hard".split()
FORMATS = "choice short choice short choice choice choice short choice choice short choice".split()
TIMES = (60, 60, 90, 90, 60, 90, 90, 120, 60, 90, 90, 120)


def check_manifest(manifest, directory):
    for line in manifest.read_text().splitlines():
        expected, relative = line.split("  ", 1)
        actual = hashlib.sha256((directory / relative).read_bytes()).hexdigest()
        assert actual == expected, relative


def verify():
    check_manifest(PILOT / "benchmark-private/frozen.sha256", PILOT)
    check_manifest(PILOT / "briefs/frozen.sha256", PILOT)
    benchmarks = read(PILOT / "benchmark-private/anchors.json")["slots"]
    ids = set()
    families = set()
    for name in RUNS:
        run = PILOT / "runs" / name
        check_manifest(run / "review/original.sha256", run)
        subprocess.run(
            [sys.executable, str(ROOT / "scripts/ged_bank.py"), "--bank", str(run / "bank")],
            check=True, capture_output=True,
        )
        items = read(run / "bank/batches/submission.json")
        mapping = read(run / "author-notes.json")
        blind = read(run / "review/blind/solves.json")
        first_pass = read(run / "review/first-pass.json")
        pairs = read(run / "review/reference-pairs.json")
        summary = read(run / "review/summary.json")
        assert len(items) == len(mapping) == len(blind) == len(first_pass) == len(pairs) == 12
        assert [item["difficulty"] for item in items] == DIFFICULTIES
        assert [item["format"] for item in items] == FORMATS
        assert [item["expectedSeconds"] for item in items] == list(TIMES)
        for slot, item, assignment, row, pair in zip(SLOTS, items, mapping, first_pass, pairs):
            assert assignment["slot"] == row["slot"] == pair["slot"] == slot
            assert item["id"] == assignment["itemId"] == row["itemId"] == pair["itemId"]
            assert row["blindSolve"] and slot in blind
            assert item["status"] == "draft" and item["reviewer"] is None
            assert (item["subject"], item["skill"], item["placement"]) == ("math", "unit-rates", "practice")
            assert item["id"] not in ids and item["variantGroup"] not in families
            ids.add(item["id"])
            families.add(item["variantGroup"])
            assert pair["anchorId"] == benchmarks[slot].get("id")
            assert ("dimensions" in pair) == ("id" in benchmarks[slot])
        assert summary["acceptances"] == sum(row["accepted"] for row in first_pass)
        assert summary["criticalFailures"] == sum(row["critical"] for row in first_pass)
        assert summary["pairVerdicts"] == dict(Counter(pair["verdict"] for pair in pairs))
        checks = (run / "review/scoring.txt").read_text().splitlines()[1:]
        assert len(checks) >= 12
        assert all(line.endswith((" PASS", " FAIL")) for line in checks)
        print(f"{name}: 12 preserved drafts, validations and first-pass records, "
              f"{sum('dimensions' in pair for pair in pairs)} scored anchor pairs, "
              f"{sum(line.endswith(' PASS') for line in checks)}/{len(checks)} app-scoring probes")
    print(f"Verified {len(ids)} unique draft IDs and {len(families)} unique variant groups.")


if __name__ == "__main__":
    verify()
