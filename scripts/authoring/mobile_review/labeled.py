"""Read an owner export and emit confirmed labels joined to the private deck."""

import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def confirmed(deck, export):
    if export.get("version") != 1 or deck["revision"] != export.get("revision"):
        raise ValueError("Use the exact deck that produced this export")
    cards = {r["id"]: r for r in deck["cards"]}
    seen = set()
    for e in export["entries"]:
        card = cards[e["id"]]
        if e["id"] in seen or e["suggested"] != card["task"]:
            raise ValueError("Duplicate or inconsistent review entry")
        seen.add(e["id"])
        if not e["done"] or e["issue"] or e["verdict"] not in ("accepted", "corrected"):
            continue
        label = e["confirmedTask"]
        if label != e["choice"] or deck["tasks"][label]["subject"] != card["subject"]:
            raise ValueError("Invalid confirmed label")
        yield {
            "id": e["id"],
            "subject": card["subject"],
            "question": card["question"],
            "passage": card["passage"],
            "task": label,
            "book": card["book"],
            "estimatedPage": card["page"],
        }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("export", type=Path)
    parser.add_argument(
        "--deck",
        type=Path,
        default=ROOT / "work/ged-review-mobile/assets/owner/deck.json",
    )
    args = parser.parse_args()
    records = list(
        confirmed(
            json.loads(args.deck.read_text()), json.loads(args.export.read_text())
        )
    )
    dest = ROOT / "work" / f"{args.export.stem}-labeled.jsonl"
    with dest.open("x") as f:
        for row in records:
            print(json.dumps(row, ensure_ascii=False), file=f)
    print(len(records), "confirmed labels in", dest)
