"""Stage draft items for a local practice widget test."""
import json
from pathlib import Path
import runpy
import sys
from tempfile import TemporaryDirectory

RUN = Path(__file__).resolve().parents[1]
ROOT = RUN.parents[5]
BANK = RUN / "bank"
STAGER = runpy.run_path(str(ROOT / "scripts/ged_bank.py"))


def make_case(slot, draft, final, output):
    original = {**draft, "status": "approved"}
    rows = [original]
    for subject, skills in STAGER["SKILLS"].items():
        for placement in ("practice", "diagnostic"):
            if (subject, placement) == ("math", "practice"):
                continue
            rows.append({
                **original,
                "id": f"ged.{subject}.fixture-{placement}",
                "subject": subject,
                "skill": next(iter(skills)),
                "placement": placement,
                "passageGroup": None,
                "passage": None,
                "format": "choice",
                "prompt": "Fixture for catalog prerequisites",
                "choices": ["One", "Two"],
                "solution": {"answer": "One", "explanation": "Fixture only"},
            })
    STAGER["stage"](rows, BANK, output)
    catalog = json.loads((output / "practice_sets.json").read_text())
    catalog[0]["questions"] = [row for row in catalog[0]["questions"]
                               if row["id"] == original["id"]]
    probes = {
        "PC1": {"-15": "correct", "−15.0%": "correct", "15": "incorrect",
                "-17.6%": "incorrect"},
        "PC4": {"800": "correct", "800.00": "correct", "800 gallons": "correct",
                "774.74": "incorrect", "920": "incorrect"},
    }
    entry = draft["solution"]["answer"]
    if draft["format"] == "short":
        entry = {"PC1": "−15.0%", "PC4": "800.00"}[slot]
    return {
        "slot": slot, "catalog": catalog, "prompt": draft["prompt"],
        "passage": draft["passage"], "choices": draft["choices"], "entry": entry,
        "probes": probes.get(slot, {}), "stage": final,
    }


if __name__ == "__main__":
    submission = Path(sys.argv[1]) if len(sys.argv) > 1 else BANK / "batches/submission.json"
    replacements = {row["id"]: row for row in json.loads(submission.read_text())}
    originals = json.loads((BANK / "batches/submission.json").read_text())
    assert replacements.keys() <= {row["id"] for row in originals}
    with TemporaryDirectory(prefix="ged-percent-fixture-") as scratch:
        cases = [
            make_case(f"PC{i}", replacements[row["id"]], submission.stem, Path(scratch))
            for i, row in enumerate(originals, 1) if row["id"] in replacements
        ]
    (RUN / "verification" / f"{submission.stem}-fixtures.json").write_text(
        json.dumps(cases, ensure_ascii=False, indent=2) + "\n"
    )
