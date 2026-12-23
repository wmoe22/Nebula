"""Refresh the web admin's skill map and private incomplete-item checklist."""

import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
TARGET = ROOT / "web/app/admin/editorial-metadata.json"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Check that the metadata matches its sources.")
    args = parser.parse_args()
    preview = json.loads((ROOT / "mobile/assets/ged/practice_sets.json").read_text(encoding="utf-8"))
    skills = json.loads((ROOT / "questionbank/ged_original/skills.json").read_text(encoding="utf-8"))
    references = {
        entry["subject"]: [
            {key: reference[key] for key in ("number", "questionPage", "component")}
            for reference in entry.get("missingReferences", [])
        ]
        for entry in preview
    }
    metadata = json.dumps({"skills": skills, "references": references}, ensure_ascii=False, indent=2) + "\n"
    if args.check:
        if not TARGET.exists() or TARGET.read_text(encoding="utf-8") != metadata:
            parser.exit(1, "Run python3 scripts/export_ged_admin_metadata.py to refresh the web admin metadata.\n")
        return
    TARGET.write_text(metadata, encoding="utf-8")


if __name__ == "__main__":
    main()
