"""Check exact slot metadata, independent scenario IDs, and plain-text stimulus markup."""
from pathlib import Path
import json
import re
from shutil import copyfile

RUN = Path(__file__).resolve().parents[1]
PILOT = RUN.parents[1]
ROWS = (
    ("C1", "choice", "easy", 60),
    ("C2", "short", "medium", 90),
    ("P1", "choice", "easy", 60),
    ("P2", "choice", "medium", 90),
    ("I1", "short", "medium", 90),
    ("I2", "choice", "hard", 120),
)


def read(path):
    return json.loads(path.read_text())


def main():
    bank = RUN / "bank"
    items = read(bank / "batches/submission.json")
    notes = read(RUN / "author-notes.json")
    older = [
        item
        for name in ("v0.1-baseline", "v0.2-development", "v0.3-a", "v0.3-b")
        for item in read(PILOT / "runs" / name / "bank/batches/submission.json")
    ]
    known_ids = {item["id"] for item in older}
    known_family_ids = {item["variantGroup"] for item in older}
    packet = {}
    blind = RUN / "review/first-pass"
    for item, note, (slot, response, difficulty, seconds) in zip(items, notes, ROWS, strict=True):
        assert (note["slot"], note["itemId"]) == (slot, item["id"])
        assert (item["format"], item["difficulty"], item["expectedSeconds"]) == (response, difficulty, seconds)
        assert (item["status"], item["placement"], item["skill"]) == ("draft", "practice", "unit-rates")
        assert item["id"].startswith("ged.math.ur04.") and item["id"] not in known_ids
        assert item["variantGroup"] not in known_family_ids
        known_ids.add(item["id"])
        known_family_ids.add(item["variantGroup"])
        assert note["provenance"]
        stimulus = item["passage"] or ""
        assert "\t" not in stimulus and not re.search(r"(?m)^\s*\|?\s*:?-{2,}", stimulus)
        packet[slot] = {field: item[field] for field in ("prompt", "passage", "choices", "format")}
        if slot in ("C2", "I1"):
            assert item["passageGroup"] and len(stimulus.splitlines()) >= 3
        if slot == "I2":
            figure = item["figure"]
            assert item["passageGroup"] and figure["description"]
            image = f"{slot}.png"
            copyfile(bank / "media" / figure["file"], blind / image)
            packet[slot].update(figure=image, description=figure["description"])
        print(f"{slot} {item['id']}: slot metadata, fresh IDs and applicable stimulus markup checked")
    (blind / "packet.json").write_text(json.dumps(packet, ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    main()
