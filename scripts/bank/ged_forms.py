"""Plan reserved GED forms from explicit editorial slots; check inventory without publishing it."""

import argparse
from collections import Counter, defaultdict
import json
import sys
from pathlib import Path

# Support direct execution through the original CLI path.
if not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from scripts.bank.ged_bank import DEFAULT, SKILLS, key, read_bank, require

# Each entry is (total minutes, instruction/review minutes, break minutes,
# section after which the break occurs, calculator access by section).
# https://www.ged.com/about-test/test-subjects.html
POLICY = {
    "math": (115, 2, 3, 1, (False, True)),
    "languageArts": (150, 3, 10, 2, (False, False, False)),
    "science": (90, 2, 0, None, (True,)),
    "socialStudies": (70, 2, 0, None, (True,)),
}
FORMATS = {"choice", "short", "essay", "drag-drop", "select-area", "dropdown"}
FIELDS = ("skill", "format")


def inspect_forms(spec, items):
    require(isinstance(spec, dict) and isinstance(spec.get("forms"), list), "forms array required")
    require(spec["forms"], "add a form to plan")
    catalog = {item["id"]: item for item in items}
    approved = [i for i in items if i["placement"] == "reserve" and i["status"] == "approved"]
    passages = defaultdict(set)
    for item in approved:
        if item.get("passageGroup"):
            passages[(item["subject"], item["passageGroup"])].add(item["id"])

    report, gaps = [], []
    names, used_items, used_variants = set(), set(), set()
    group_positions, needs = defaultdict(list), Counter()
    for form in spec["forms"]:
        require(isinstance(form, dict), "form must be an object")
        name, subject = form.get("id"), form.get("subject")
        require(key(name) and name not in names, "each form needs a unique ID")
        names.add(name)
        require(subject in POLICY, f"{name}: unknown subject")
        total, admin, rest, after, calculators = POLICY[subject]
        parts = form.get("sections")
        require(isinstance(parts, list) and len(parts) == len(calculators),
                f"{name}: expected {len(calculators)} sections in test order")
        rules = f"{total} min total including {admin} min instructions/review"
        rules += f", {rest} min break after part {after}" if rest else ", no break"
        if subject == "languageArts":
            rules += ", 45 min included for the extended response in part 2"
        report.append(f"{name}: {rules}")
        assigned_seconds = 0
        for section, (slots, calculator) in enumerate(zip(parts, calculators), start=1):
            location = f"{name} part {section}"
            require(isinstance(slots, list), f"{location}: expected an ordered slot array")
            report.append(f"  part {section}: calculator {'available' if calculator else 'unavailable'}, "
                          f"{len(slots)} commissioned slots")
            if not slots:
                gaps.append(f"{location}: editorial slot mix needed")
                continue
            essay_part = subject == "languageArts" and section == 2
            if essay_part:
                require(len(slots) == 1, f"{location}: commission one extended response")
            for index, slot in enumerate(slots):
                require(isinstance(slot, dict), f"{location}: invalid slot {index + 1}")
                skill, fmt = signature = tuple(slot.get(k) for k in FIELDS)
                require(skill in SKILLS[subject] and fmt in FORMATS, f"{location} slot {index + 1}: invalid skill or format")
                require((fmt == "essay") == essay_part and (skill == "extended-response") == essay_part,
                        f"{location}: extended response belongs in RLA part 2 only")
                item_id = slot.get("itemId")
                if item_id is None:
                    needs[(subject, *signature)] += 1
                    continue
                require(isinstance(item_id, str) and item_id in catalog, f"{location}: unknown item {item_id}")
                item = catalog[item_id]
                require(item["subject"] == subject and item["placement"] == "reserve"
                        and item["status"] == "approved", f"{location}: {item_id} needs approved subject reserve")
                require(tuple(item[k] for k in FIELDS) == signature, f"{location}: {item_id} misses slot mix")
                require(item_id not in used_items, f"{item_id} repeats across reserved slots")
                variant = (subject, item["variantGroup"])
                require(variant not in used_variants, f"{location}: repeat variant family {variant[1]}")
                used_items.add(item_id)
                used_variants.add(variant)
                if group := item.get("passageGroup"):
                    group_positions[(subject, group)].append((location, index, item_id))
                if essay_part:
                    require(item["expectedSeconds"] == 45 * 60, f"{location}: essay must allow 45 minutes")
                assigned_seconds += item["expectedSeconds"]
        require(assigned_seconds <= (total - admin - rest) * 60,
                f"{name}: assigned work exceeds available response time")

    for group, positions in group_positions.items():
        location, start, _ = positions[0]
        require(all(loc == location and index == start + offset
                    for offset, (loc, index, _) in enumerate(positions)),
                f"{group}: shared reference must stay together in one section of one form")
        missing = passages[group] - {item_id for _, _, item_id in positions}
        if missing:
            gaps.append(f"{location}: reserve the rest of {group[1]} together: {', '.join(sorted(missing))}")

    for (subject, *signature), count in sorted(needs.items()):
        candidates = {i["variantGroup"] for i in approved if i["subject"] == subject
                      and [i[k] for k in FIELDS] == signature
                      and (subject, i["variantGroup"]) not in used_variants
                      and (subject, i.get("passageGroup")) not in group_positions}
        gaps.append(f"{subject} / {' / '.join(signature)}: {count} open slots, "
                    f"{len(candidates)} available variant families before passage grouping")
    return report, gaps


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("spec", type=Path, nargs="?", default=DEFAULT / "forms.template.json")
    parser.add_argument("--bank", type=Path, default=DEFAULT)
    parser.add_argument("--require-filled", action="store_true", help="fail on empty sections or unfilled slots")
    args = parser.parse_args()
    try:
        lines, gaps = inspect_forms(json.loads(args.spec.read_text()), read_bank(args.bank))
        for line in lines + gaps:
            print(line)
        if args.require_filled and gaps:
            sys.exit(1)
    except (ValueError, OSError) as error:
        sys.exit(str(error))
