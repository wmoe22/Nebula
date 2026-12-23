"""Build a learner-only review directory and a separate coordinator key."""
import sys
import argparse
import json
import random
import shutil
from pathlib import Path

# Support direct execution through the original CLI path.
if not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from scripts.bank.ged_bank import check_content, read_bank


def build(bank, output, *, production=False):
    items = read_bank(bank)
    if not items:
        raise ValueError("No questions to review")
    if production:
        check_content(items, bank)
    # read_bank follows sorted batch files and the author's array order.
    groups = {}
    for item in items:
        group = item.get("passageGroup")
        key = (item["subject"], group, None if group else item["id"])
        groups.setdefault(key, []).append(item)
    blocks = list(groups.values())
    random.SystemRandom().shuffle(blocks)
    items = [item for block in blocks for item in block]
    positions = {
        item["id"]: (f"G{n:03d}", index)
        for n, block in enumerate(blocks, 1)
        for index, item in enumerate(block, 1) if len(block) > 1
    }
    packet = output / "learner"
    output.mkdir(exist_ok=False)
    packet.mkdir()
    questions, mapping = [], {}
    for i, item in enumerate(items, 1):
        label = f"Q{i:03d}"
        mapping[label] = item["id"]
        question = {"label": label}
        if item["id"] in positions:
            question["passageGroup"], question["sequence"] = positions[item["id"]]
        for field in ("prompt", "format", "passage", "choices", "regions", "orderOptions"):
            if item.get(field) is not None:
                question[field] = item[field]
        if figure := item.get("figure"):
            name = label + ".png"
            shutil.copyfile(bank / "media" / figure["file"], packet / name)
            question["figure"] = {"file": name, "description": figure["description"]}
        questions.append(question)
    for path, data in [(packet / "questions.json", questions), (output / "private-map.json", mapping)]:
        path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bank", type=Path)
    parser.add_argument("output", type=Path, help="New directory under the run's review folder")
    parser.add_argument("--production", action="store_true", help="Check content before packet creation")
    args = parser.parse_args()
    build(args.bank, args.output, production=args.production)
