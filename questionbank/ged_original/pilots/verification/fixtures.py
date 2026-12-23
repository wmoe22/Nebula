"""Stage isolated draft pilot rows into fixtures for the GED widget probe."""
import argparse
from decimal import Decimal, InvalidOperation
import json
from pathlib import Path
import re
import runpy
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[4]
STAGER = runpy.run_path(str(ROOT / "scripts/ged_bank.py"))


def scorer_probes(row, supplemental):
    if row["format"] != "short":
        return {}
    answer = row["solution"]["answer"]
    accepted = row["solution"]["accepted"]
    probes = dict.fromkeys(accepted, "correct")
    try:
        numeric = Decimal(answer)
    except InvalidOperation:
        pass
    else:
        plain = format(numeric, "f")
        probes[f"{plain}0" if "." in plain else f"{plain}.0"] = "correct"
        probes[str(numeric + 1)] = "incorrect"
    probes.update(supplemental)
    return probes


def make_case(slot, draft, bank, output, supplemental):
    original = {**draft, "status": "approved"}
    rows = [original]
    for subject, skills in STAGER["SKILLS"].items():
        for placement in ("practice", "diagnostic"):
            if (subject, placement) == (draft["subject"], "practice"):
                continue
            rows.append({
                **original,
                "id": f"ged.{subject.lower()}.fixture-{placement}",
                "variantGroup": f"{subject.lower()}-fixture-{placement}",
                "subject": subject,
                "skill": next(iter(skills)),
                "placement": placement,
                "passageGroup": None,
                "passage": None,
                "figure": None,
                "format": "choice",
                "prompt": "Fixture for catalog prerequisites",
                "choices": ["One", "Two"],
                "solution": {"answer": "One", "explanation": "Fixture only"},
            })
    STAGER["stage"](rows, bank, output)
    catalog = json.loads((output / "practice_sets.json").read_text())
    figure = draft.get("figure")
    probes = scorer_probes(draft, supplemental)
    entry = draft["solution"]["answer"]
    if draft["format"] == "short":
        entry = next((key for key, outcome in probes.items()
                      if key != entry and outcome == "correct"), entry)
    if draft["format"] == "essay":
        entry = "I would compare the evidence in both sources before taking a position."
    return {
        "slot": slot, "catalog": catalog, "id": original["id"],
        "subject": draft["subject"], "format": draft["format"], "prompt": draft["prompt"],
        "passage": draft.get("passage"), "choices": draft.get("choices", []), "entry": entry,
        "asset": f"assets/ged/media/{figure['file']}" if figure else None,
        "figurePath": str(bank / "media" / figure["file"]) if figure else None,
        "description": figure["description"] if figure else None,
        "explanation": draft["solution"]["explanation"], "probes": probes,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("run", type=Path)
    parser.add_argument("--batch", type=Path)
    parser.add_argument("--slot", action="append")
    args = parser.parse_args()
    run = args.run.resolve()
    submission = (args.batch or run / "bank/batches/submission.json").resolve()
    bank = submission.parents[1]
    drafts = json.loads(submission.read_text())
    slots = re.findall(r"^\|\s+([A-Z]+[1-9][0-9]*)\s+\|", (run / "brief.md").read_text(), re.M)
    if args.slot:
        if any(slot not in slots for slot in args.slot):
            parser.error("every supplied slot must be in the frozen brief")
        slots = args.slot
    extra = run / "verification/scoring-probes.json"
    supplemental = json.loads(extra.read_text()) if extra.is_file() else {}
    with TemporaryDirectory(prefix="ged-pilot-fixture-") as scratch:
        cases = [
            make_case(slot, row, bank, Path(scratch) / slot, supplemental.get(slot, {}))
            for slot, row in zip(slots, drafts, strict=True)
        ]
    path = run / "verification" / f"{submission.stem}-fixtures.json"
    path.write_text(json.dumps(cases, ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    main()
