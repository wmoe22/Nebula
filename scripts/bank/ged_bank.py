"""Validate original GED authoring batches, report coverage, or stage public assets."""
import argparse
import hashlib
import unicodedata
import json
from pathlib import Path
import re
import shutil
import sys

ROOT = Path(__file__).resolve().parents[2]
DEFAULT = ROOT / "questionbank/ged_original"
SKILLS = json.loads((DEFAULT / "skills.json").read_text())


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def filled(value):
    return isinstance(value, str) and bool(value.strip())


def key(value):
    return filled(value) and re.fullmatch(r"[a-z0-9]+(?:[-.][a-z0-9]+)*", value)


def validate(item, bank):
    require(isinstance(item, dict), "expected an item object")
    subject = item.get("subject")
    require(subject in SKILLS and item.get("skill") in SKILLS[subject], "unknown subject or skill")
    require(key(item.get("id")) and item["id"].startswith(f"ged.{subject.lower()}."), "invalid stable ID")
    require(key(item.get("variantGroup")), "variantGroup required")
    require(item.get("origin") == "in-house", "in-house provenance required")
    require(item.get("status") in ("draft", "approved"), "unknown status")
    require(filled(item.get("author")) and filled(item.get("prompt")), "author and prompt required")
    require(item.get("difficulty") in (None, "", "easy", "medium", "hard"), "unknown difficulty")
    require(type(item.get("expectedSeconds")) is int and item["expectedSeconds"] > 0, "invalid timing")
    require(item.get("placement") in ("practice", "diagnostic", "reserve"), "invalid placement")
    kind = item.get("format")
    require(kind in ("choice", "short", "essay", "dropdown", "select-area", "drag-drop"), "unsupported response format")
    require(item["placement"] != "diagnostic" or kind == "choice", "diagnostic needs a scored choice")
    solution = item.get("solution")
    require(isinstance(solution, dict) and filled(solution.get("answer"))
            and filled(solution.get("explanation")), "worked solution required")
    if kind in ("choice", "dropdown", "select-area"):
        choices = item.get("choices")
        require(isinstance(choices, list) and len(choices) >= 2 and all(map(filled, choices))
                and len({c.strip().casefold() for c in choices}) == len(choices)
                and solution["answer"] in choices, "invalid choices or answer key")
        if "wrongReasons" in solution:
            reasons = solution["wrongReasons"]
            require(isinstance(reasons, dict) and set(reasons) == set(choices) - {solution["answer"]}
                    and all(map(filled, reasons.values())), "explain every incorrect choice")
        if kind == "select-area":
            regions = item.get("regions")
            require(item.get("figure") and isinstance(regions, list) and len(regions) == len(choices),
                    "one figure region required for each choice")
            for rect in regions:
                require(isinstance(rect, list) and len(rect) == 4 and all(type(v) in (float, int) for v in rect),
                        "invalid region")
                x, y, w, h = rect
                require(x >= 0 and y >= 0 and w > 0 and h > 0 and x+w <= 1 and y+h <= 1,
                        "region must fit within the figure")
            for i, (x, y, w, h) in enumerate(regions):
                require(not any(x < a+c and a < x+w and y < b+d and b < y+h
                                for a, b, c, d in regions[:i]), "overlapping regions")
    elif kind == "drag-drop":
        options = item.get("orderOptions")
        require(isinstance(options, list) and len(options) > 1 and all(map(filled, options))
                and all("→" not in s for s in options) and len(set(options)) == len(options)
                and sorted(options) == sorted(solution["answer"].split(" → ")),
                "ordered answer must use each option once")
    elif kind == "short":
        accepted = solution.get("accepted")
        require(isinstance(accepted, list) and accepted and all(map(filled, accepted))
                and solution["answer"] in accepted, "accepted short answers must include answer")
    else:
        require(subject == "languageArts" and item["skill"] == "extended-response"
                and not solution.get("accepted"), "extended response must use rubric self-review")

    passage, group, figure = (item.get(k) for k in ("passage", "passageGroup", "figure"))
    require(passage is None or filled(passage), "empty passage")
    require(group is None or key(group), "invalid passageGroup")
    require(not passage or group, "identify shared passage")
    if figure is not None:
        require(isinstance(figure, dict) and filled(figure.get("description"))
                and isinstance(figure.get("file"), str)
                and re.fullmatch(r"[a-z0-9-]+\.png", figure["file"]), "invalid figure or missing text equivalent")
        path = bank / "media" / figure["file"]
        require(path.is_file() and path.read_bytes().startswith(b"\x89PNG\r\n\x1a\n"), "missing or invalid PNG")
        require(group, "identify figure scenario")
    require(group is None or passage or figure, "passageGroup needs a passage or figure")
    if item["status"] == "approved":
        reviewer = item.get("reviewer")
        require(filled(reviewer) and reviewer.strip().casefold() != item["author"].strip().casefold(),
                "independent reviewer required")
        answer = item.get("independentAnswer")
        require(filled(answer), "record independent solution before approving")
        if kind != "essay":
            require(answer in ([solution["answer"]] if kind != "short" else solution["accepted"]),
                    "reviewer's answer disagrees with the key")


def read_bank(bank):
    require(bank.is_dir() and (bank / "batches").is_dir(), "missing authoring bank or batches directory")
    items, ids, groups, placements = [], set(), {}, {}
    for path in sorted((bank / "batches").glob("*.json")):
        batch = json.loads(path.read_text())
        require(isinstance(batch, list), f"{path}: expected a list of items")
        for i, item in enumerate(batch, 1):
            try:
                validate(item, bank)
                require(item["id"] not in ids, "duplicate ID")
                ids.add(item["id"])
                if group := item.get("passageGroup"):
                    group_id = (item["subject"], group)
                    ref = (item.get("passage"), item.get("figure"))
                    require(groups.setdefault(group_id, ref) == ref, "inconsistent shared reference")
                for family in (("variant", item["variantGroup"]), ("passage", item.get("passageGroup"))):
                    if family[1]:
                        k = (item["subject"], *family)
                        require(placements.setdefault(k, item["placement"]) == item["placement"],
                                "family split across practice, diagnostic or reserve")
            except ValueError as exc:
                raise ValueError(f"{path.name} item {i}: {exc}") from exc
            items.append(item)
    return items


def visible(text):
    # Preserve case, exponents and line breaks that may carry meaning.
    text = unicodedata.normalize("NFC", text).replace("\u200b", "").replace("\ufeff", "")
    return "\n".join(" ".join(line.split()) for line in text.strip().splitlines())


def check_content(items, bank):
    """Screen a production batch before exposing it to a blind reviewer."""
    require(items, "No questions to review")
    seen, issues = {}, []
    for item in items:
        ident = item["id"]
        solution = item["solution"]
        figure = item.get("figure") or {}
        choice_based = item["format"] in ("choice", "dropdown", "select-area")
        options = item["choices"] if choice_based else []
        if item["format"] == "drag-drop":
            options = item["orderOptions"]
        fields = {"prompt": item["prompt"], "passage": item.get("passage"),
                  "description": figure.get("description")}
        fields.update({f"option {i}": text for i, text in enumerate(options, 1)})
        for name, text in fields.items():
            if text and re.search(r"(?im)^\s*(?:answer key|correct answer)\s*[:=]", text):
                issues.append(f"{ident} {name}: exposed answer annotation")
        fields.update(answer=solution["answer"], explanation=solution["explanation"])
        if choice_based:
            fields.update({f"feedback {i}": text for i, text in
                           enumerate(solution.get("wrongReasons", {}).values(), 1)})
        if item["format"] == "short":
            fields.update({f"accepted {i}": text for i, text in enumerate(solution["accepted"], 1)})
        for name, text in fields.items():
            if text is not None and (not visible(text) or re.search(
                    r"(?i)\[(?:todo|tbd|insert (?:image|figure|passage))\]|\{\{\w+\}\}|"
                    r"^\s*(?:todo|tbd|placeholder)\s*$|\ufffd", text)):
                issues.append(f"{ident} {name}: unfinished or corrupted text")
        if item["format"] == "choice" and len(options) != 4:
            issues.append(f"{ident}: expected four multiple-choice options")
        if choice_based and not solution.get("wrongReasons"):
            issues.append(f"{ident}: missing distractor feedback")
        if visible(solution["explanation"]) == visible(solution["answer"]):
            issues.append(f"{ident}: explanation only repeats answer")
        normalized = tuple(sorted(map(visible, options)))
        if len(set(normalized)) != len(options):
            issues.append(f"{ident}: visually repeated options")
        image = hashlib.sha256((bank / "media" / figure["file"]).read_bytes()).digest() if figure else None
        signature = (item["format"], visible(item["prompt"]), visible(item.get("passage") or ""),
                     normalized, image, json.dumps(item.get("regions")))
        if signature in seen:
            issues.append(f"{ident}: repeated question from {seen[signature]}")
        else:
            seen[signature] = ident
    require(not issues, "\n".join(issues))


def report(items):
    print("subject / skill: approved items | distinct scenarios | reserved items | drafts")
    for subject, skills in SKILLS.items():
        for skill in skills:
            rows = [i for i in items if i["subject"] == subject and i["skill"] == skill]
            approved = [i for i in rows if i["status"] == "approved"]
            print(f"{subject} / {skill}: {len(approved)} | "
                  f"{len({i.get('passageGroup') or i['variantGroup'] for i in approved})} | "
                  f"{sum(i['placement'] == 'reserve' for i in approved)} | {len(rows)-len(approved)}")


def stage(items, bank, output):
    catalog, media = [], set()
    for subject, skills in SKILLS.items():
        rows = sorted((i for i in items if i["subject"] == subject and i["status"] == "approved"),
                      key=lambda i: i["id"])
        require(any(i["placement"] == "practice" for i in rows), f"{subject}: no approved practice items")
        require(any(i["placement"] == "diagnostic" for i in rows), f"{subject}: no approved diagnostic items")
        questions, stimuli = [], {}
        for number, row in enumerate(rows, 1):
            item = {k: row[k] for k in ("id", "skill", "format", "prompt", "expectedSeconds", "variantGroup")}
            if row.get("difficulty"):
                item["difficulty"] = row["difficulty"]
            item.update(topic=skills[row["skill"]], diagnostic=row["placement"] == "diagnostic",
                        reserveForTest=row["placement"] == "reserve",
                        solution={k: row["solution"][k] for k in ("answer", "explanation")})
            if row["format"] != "essay":
                item["number"] = number
            if row["format"] in ("choice", "dropdown", "select-area"):
                item["choices"] = row["choices"]
                if "wrongReasons" in row["solution"]:
                    item["solution"]["wrongReasons"] = row["solution"]["wrongReasons"]
            if row["format"] == "select-area":
                item["regions"] = row["regions"]
            if row["format"] == "drag-drop":
                item["orderOptions"] = row["orderOptions"]
                item["solution"]["accepted"] = [row["solution"]["answer"]]
            if row["format"] == "short":
                item["solution"]["accepted"] = row["solution"]["accepted"]
            if group := row.get("passageGroup"):
                item["passageGroup"] = f"{subject}.{group}"
                if row.get("passage"):
                    item["stimulus"] = group
                    stimuli[group] = row["passage"]
            if figure := row.get("figure"):
                name = figure["file"]
                media.add(name)
                item["figure"] = dict(asset=f"assets/ged/media/{name}", description=figure["description"])
            questions.append(item)
        catalog.append(dict(subject=subject, stimuli=stimuli, questions=questions))

    dest = output / "media"
    dest.mkdir(parents=True, exist_ok=True)
    unexpected = {f.name for f in dest.iterdir()} - media - {".gitkeep"}
    require(not unexpected, f"unreviewed media in output: {sorted(unexpected)}")
    for name in media:
        shutil.copyfile(bank / "media" / name, dest / name)
    target = output / "practice_sets.json"
    target.with_suffix(".tmp").write_text(json.dumps(catalog, ensure_ascii=False, indent=2) + "\n")
    target.with_suffix(".tmp").replace(target)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bank", type=Path, default=DEFAULT)
    parser.add_argument("--check-content", action="store_true", help="Screen new production content")
    parser.add_argument("--positions", action="store_true", help="Print private answer position audit as JSON")
    parser.add_argument("--stage-public", type=Path, metavar="OUTPUT_ASSET_DIR")
    args = parser.parse_args()
    try:
        rows = read_bank(args.bank)
        if args.check_content:
            check_content(rows, args.bank)
        if args.positions:
            if args.stage_public:
                parser.error("Position audit is read-only")
            sys.path.insert(0, str(ROOT))
            from scripts.bank.ged_positions import audit
            print(json.dumps(audit(rows), indent=2))
        else:
            report(rows)
        if args.stage_public:
            stage(rows, args.bank, args.stage_public)
    except (ValueError, OSError) as err:
        sys.exit(str(err))
