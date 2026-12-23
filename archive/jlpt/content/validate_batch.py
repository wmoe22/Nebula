#!/usr/bin/env python3
"""Validate Batch JSON/CSV curriculum files against Phase 1 & Phase 2 lock rules."""

import csv
import json
import re
import sys
from pathlib import Path

REQUIRED_CSV_HEADERS = [
    "type",
    "skill",
    "grammar_tag",
    "prompt_ja",
    "prompt_my",
    "options",
    "correct_answer",
    "explanation_my",
    "audio_path",
    "status",
]

VALID_TYPES = {"multiple_choice", "fill_in_blank", "sentence_reorder", "listening", "kanji_draw"}
VALID_SKILLS = {"vocab", "grammar", "reading", "listening"}
VALID_STATUSES = {"draft", "reviewed", "published"}
AUDIO_RE = re.compile(r"^u\d{2}_l\d{2}_q\d{2}\.mp3$")


def validate_learn_cards(path: Path) -> list[str]:
    errors: list[str] = []
    data = json.loads(path.read_text(encoding="utf-8"))
    for key in ("unit_sort_order", "unit_title_ja", "unit_title_my", "cards"):
        if key not in data:
            errors.append(f"{path.name}: missing top-level key '{key}'")
    cards = data.get("cards", [])
    if not isinstance(cards, list) or len(cards) < 4:
        errors.append(f"{path.name}: expected at least 4 study cards")
        return errors
    for idx, card in enumerate(cards, start=1):
        for req in ("id", "card_type", "title_ja", "title_my", "body_my"):
            if not card.get(req):
                errors.append(f"{path.name} card #{idx}: missing '{req}'")
    return errors


def validate_question_csv(path: Path, expected_audio: set[str]) -> list[str]:
    errors: list[str] = []
    with path.open("r", encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f)
        if reader.fieldnames != REQUIRED_CSV_HEADERS:
            errors.append(
                f"{path.name}: headers {reader.fieldnames} != {REQUIRED_CSV_HEADERS}"
            )
            return errors
        rows = list(reader)
    if not rows:
        errors.append(f"{path.name}: 0 rows")
        return errors

    for idx, row in enumerate(rows, start=2):
        qtype = row["type"]
        skill = row["skill"]
        status = row["status"]
        if qtype not in VALID_TYPES:
            errors.append(f"{path.name}:{idx}: invalid type '{qtype}'")
        if skill not in VALID_SKILLS:
            errors.append(f"{path.name}:{idx}: invalid skill '{skill}'")
        if status not in VALID_STATUSES:
            errors.append(f"{path.name}:{idx}: invalid status '{status}'")
        for req in ("grammar_tag", "prompt_ja", "prompt_my", "correct_answer", "explanation_my"):
            if not row[req].strip():
                errors.append(f"{path.name}:{idx}: empty '{req}'")

        raw_opts = row["options"].strip()
        if raw_opts.startswith("["):
            options = json.loads(raw_opts)
        else:
            options = [s.strip() for s in raw_opts.split("|") if s.strip()]

        if qtype == "kanji_draw":
            if len(row["correct_answer"].strip()) < 1:
                errors.append(f"{path.name}:{idx}: kanji_draw missing target kanji in correct_answer")
        elif len(options) < 2:
            errors.append(f"{path.name}:{idx}: fewer than 2 options")
            continue

        if qtype == "kanji_draw":
            pass
        elif qtype == "sentence_reorder":
            if len(set(options)) != len(options):
                errors.append(f"{path.name}:{idx}: duplicate token in sentence_reorder options {options}")
            expected_tokens = row["correct_answer"].strip().split(" ")
            if sorted(expected_tokens) != sorted(options):
                errors.append(
                    f"{path.name}:{idx}: sentence_reorder correct_answer tokens {expected_tokens} != options {options}"
                )
        else:
            if row["correct_answer"].strip() not in options:
                errors.append(
                    f"{path.name}:{idx}: correct_answer '{row['correct_answer']}' not in options {options}"
                )

        audio_path = row["audio_path"].strip()
        if qtype == "listening":
            if not AUDIO_RE.match(audio_path):
                errors.append(f"{path.name}:{idx}: invalid listening audio_path '{audio_path}'")
            else:
                expected_audio.add(audio_path)
        elif audio_path:
            errors.append(f"{path.name}:{idx}: non-listening row has audio_path '{audio_path}'")

    return errors


def validate_audio_manifest(path: Path, expected_audio: set[str]) -> list[str]:
    errors: list[str] = []
    with path.open("r", encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f)
        rows = list(reader)
    manifest_files = set()
    for idx, row in enumerate(rows, start=2):
        fname = row["audio_filename"].strip()
        manifest_files.add(fname)
        script = row["japanese_script"].strip()
        if not script:
            errors.append(f"{path.name}:{idx}: empty japanese_script")
        if "(" in script or "（" in script:
            errors.append(f"{path.name}:{idx}: furigana parentheses found in TTS script '{script}'")
    missing = expected_audio - manifest_files
    extra = manifest_files - expected_audio
    if missing:
        errors.append(f"{path.name}: missing audio entries for {sorted(missing)}")
    if extra:
        errors.append(f"{path.name}: unused audio entries {sorted(extra)}")
    return errors


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: validate_batch.py <batch_dir>", file=sys.stderr)
        return 2
    batch_dir = Path(sys.argv[1])
    if not batch_dir.is_dir():
        print(f"Not a directory: {batch_dir}", file=sys.stderr)
        return 2

    errors: list[str] = []
    expected_audio: set[str] = set()

    for json_path in sorted(batch_dir.glob("*_learn_cards.json")):
        errors.extend(validate_learn_cards(json_path))

    for csv_path in sorted(batch_dir.glob("u*_l*_*.csv")):
        errors.extend(validate_question_csv(csv_path, expected_audio))

    manifest = next(batch_dir.glob("*_audio_manifest.csv"), None)
    if manifest is None:
        errors.append("Missing *_audio_manifest.csv")
    else:
        errors.extend(validate_audio_manifest(manifest, expected_audio))

    if errors:
        print("VALIDATION FAILED:")
        for err in errors:
            print(f"  - {err}")
        return 1

    print(f"VALIDATION PASSED ({batch_dir}): all learn cards, question CSVs, and {len(expected_audio)} audio manifest entries are valid.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
