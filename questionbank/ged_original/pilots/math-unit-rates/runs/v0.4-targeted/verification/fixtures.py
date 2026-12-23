"""Make isolated Math practice fixtures using the production bank stager."""
import argparse
import json
from pathlib import Path
import runpy
from tempfile import TemporaryDirectory

RUN = Path(__file__).resolve().parents[1]
ROOT = RUN.parents[5]
PILOT = RUN.parents[1]
STAGER = runpy.run_path(str(ROOT / "scripts/ged_bank.py"))
read = lambda path: json.loads(path.read_text())


def make_fixture(label, original, bank, probes):
    # Test-only copies let the production stager exercise the actual field mapping.
    row = {**original, "status": "approved"}
    fixture_rows = [row]
    for subject, skills in STAGER["SKILLS"].items():
        for placement in ("practice", "diagnostic"):
            if subject == "math" and placement == "practice":
                continue
            fixture_rows.append({
                **row, "id": f"ged.{subject}.test-{placement}",
                "skill": next(iter(skills)), "subject": subject, "placement": placement,
                "figure": None, "passageGroup": None, "passage": None,
                "format": "choice", "prompt": "Unused test fixture",
                "choices": ["One", "Two"],
                "solution": {"answer": "One", "explanation": "Unused test fixture"},
            })
    with TemporaryDirectory(prefix="ged-targeted-catalog-") as scratch:
        destination = Path(scratch)
        STAGER["stage"](fixture_rows, bank, destination)
        catalog = read(destination / "practice_sets.json")
    catalog[0]["questions"] = [question for question in catalog[0]["questions"]
                               if question["id"] == row["id"]]
    figure = row.get("figure")
    return {
        "label": label, "catalog": catalog, "prompt": row["prompt"],
        "passage": row["passage"], "description": figure["description"] if figure else None,
        "figureAsset": f"assets/ged/media/{figure['file']}" if figure else None,
        "figurePath": str(bank / "media" / figure["file"]) if figure else None,
        "probes": probes, "response": row["format"], "responseInput": row["solution"]["answer"],
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--rechecks-only", action="store_true")
    args = parser.parse_args()
    regression = PILOT / "runs/v0.3-b"
    repairs = regression / "repairs/bank"
    repaired = read(repairs / "batches/corrections.json")
    prior = {item["id"]: item for item in read(regression / "bank/batches/submission.json")}
    pressure = [
        {"case": "canonical", "input": "40", "expected": "correct"},
        {"case": "equivalent", "input": "40 psi/min", "expected": "correct"},
        {"case": "wrong signed response", "input": "-40", "expected": "incorrect"},
    ]
    cases = []
    for row, name, probes in zip(repaired, ("stamp-pads", "tank-pressure"), ([], pressure), strict=True):
        cases.append(make_fixture(f"original-{name}", prior[row["id"]], regression / "bank", []))
        cases.append(make_fixture(f"repaired-{name}", row, repairs, probes))
    if not args.rechecks_only:
        for row, notes in zip(read(RUN / "bank/batches/submission.json"),
                              read(RUN / "author-notes.json"), strict=True):
            assert row["id"] == notes["itemId"]
            slot = notes["slot"]
            checks = read(RUN / "review/first-pass/scoring-probes.json")
            cases.append(make_fixture(slot, row, RUN / "bank", checks.get(slot, [])))
    (RUN / "verification/render-fixtures.json").write_text(json.dumps(cases, ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    main()
