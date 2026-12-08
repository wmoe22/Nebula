#!/usr/bin/env python3
"""Inventory Markdown chunks under learn1 and learn2 without copying their text."""
from __future__ import annotations

import json
import re
import unicodedata
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BOOKS = ("learn1", "learn2")
NUM = r"0*[0-9０-９]{1,3}"
LESSON_PATTERNS = (
    re.compile(rf"第\s*({NUM}|[一二三四五六七八九十百]+)\s*課"),
    re.compile(rf"(?i)\blesson\s*#?\s*({NUM})\b"),
    re.compile(rf"(?i)\b(?:unit|chapter)\s*#?\s*({NUM})\b"),
    re.compile(rf"^\s*({NUM})\s*課"),
)
JP_NUMS = {"一": 1, "二": 2, "三": 3, "四": 4, "五": 5, "六": 6, "七": 7, "八": 8, "九": 9, "十": 10}


def normalize_digits(value: str) -> int | None:
    value = value.translate(str.maketrans("０１２３４５６７８９", "0123456789"))
    if value.isdigit():
        return int(value)
    if value in JP_NUMS:
        return JP_NUMS[value]
    if value.startswith("十"):
        return 10 + (JP_NUMS.get(value[1:], 0) if len(value) > 1 else 0)
    if "十" in value:
        left, right = value.split("十", 1)
        return JP_NUMS.get(left, 1) * 10 + JP_NUMS.get(right, 0)
    return None


def natural_key(value: str) -> list[object]:
    return [int(part) if part.isdigit() else part.casefold() for part in re.split(r"(\d+)", value)]


def language_counts(text: str) -> dict[str, int]:
    counts = Counter()
    for char in text:
        cp = ord(char)
        if 0x1000 <= cp <= 0x109F or 0xA9E0 <= cp <= 0xA9FF or 0xAA60 <= cp <= 0xAA7F:
            counts["Burmese"] += 1
        elif 0x3040 <= cp <= 0x30FF or 0x3400 <= cp <= 0x9FFF or 0xF900 <= cp <= 0xFAFF:
            counts["Japanese"] += 1
        elif char.isalpha() and "LATIN" in unicodedata.name(char, ""):
            counts["English/Latin"] += 1
        elif 0xAC00 <= cp <= 0xD7AF:
            counts["Korean"] += 1
        elif 0x4E00 <= cp <= 0x9FFF:
            counts["CJK"] += 1
    return dict(counts)


def heading_lesson_ids(lines: list[str]) -> tuple[list[int], int]:
    ids: list[int] = []
    heading_count = 0
    for line in lines:
        if not re.match(r"^\s*#{1,6}\s+", line):
            continue
        heading_count += 1
        heading = re.sub(r"^\s*#{1,6}\s+", "", line).strip()
        found = False
        for pattern in LESSON_PATTERNS:
            for match in pattern.finditer(heading):
                lesson_id = normalize_digits(match.group(1))
                if lesson_id is not None:
                    ids.append(lesson_id)
                    found = True
            if found:
                break
    return ids, heading_count


def quality_signals(text: str, lines: list[str]) -> dict[str, object]:
    nonempty = [line.strip() for line in lines if line.strip()]
    repeated = Counter(line for line in nonempty if len(line) > 3)
    repeated_count = sum(count - 1 for count in repeated.values() if count >= 3)
    page_number_lines = sum(bool(re.fullmatch(r"(?:[-—–]\s*)?\d{1,4}(?:\s*/\s*\d{1,4})?", line.strip())) for line in lines)
    table_lines = [line for line in lines if "|" in line and line.strip()]
    table_blocks = 0
    malformed_table_blocks = 0
    current: list[str] = []
    for line in lines + [""]:
        if "|" in line and line.strip():
            current.append(line)
        elif current:
            table_blocks += 1
            columns = [len(row.strip().strip("|").split("|")) for row in current]
            if len(set(columns)) > 1:
                malformed_table_blocks += 1
            current = []
    final_line = nonempty[-1] if nonempty else ""
    seems_cut = bool(final_line) and not bool(re.search(r"[。！？.!?」』）)\]】|]$", final_line))
    ruby_marks = len(re.findall(r"<ruby\b|\[ruby:|\{[^}]+\|[^}]+\}", text, flags=re.I))
    kanji_chars = len(re.findall(r"[\u3400-\u4dbf\u4e00-\u9fff\uf900-\ufaff]", text))
    unclosed_fences = text.count("```") % 2
    return {
        "repeated_line_excess_count": repeated_count,
        "possible_page_number_lines": page_number_lines,
        "pipe_lines": len(table_lines),
        "pipe_table_blocks": table_blocks,
        "inconsistent_pipe_table_blocks": malformed_table_blocks,
        "final_line_may_be_cut": seems_cut,
        "furigana_marker_count": ruby_marks,
        "kanji_character_count": kanji_chars,
        "unclosed_code_fence": bool(unclosed_fences),
    }


def main() -> None:
    records: list[dict[str, object]] = []
    book_files: dict[str, list[dict[str, object]]] = {}
    for book in BOOKS:
        base = ROOT / book
        if not base.is_dir():
            raise SystemExit(f"Missing source directory: {book}")
        files = sorted(base.rglob("*.md"), key=lambda path: natural_key(path.relative_to(base).as_posix()))
        book_records = []
        for path in files:
            data = path.read_bytes()
            text = data.decode("utf-8", errors="replace")
            lines = text.splitlines()
            ids_in_order, heading_count = heading_lesson_ids(lines)
            record = {
                "file": path.relative_to(ROOT).as_posix(),
                "bytes": len(data),
                "headings_detected": heading_count,
                "lesson_ids_in_heading_order": ids_in_order,
                "lesson_range": [min(ids_in_order), max(ids_in_order)] if ids_in_order else None,
                "languages": language_counts(text),
                "quality": quality_signals(text, lines),
                "is_instruction_file_name": path.name.casefold() == "agents.md",
            }
            records.append(record)
            book_records.append(record)
        book_files[book] = book_records

    chunk_index: dict[str, dict[str, list[str]]] = {}
    ordering: dict[str, dict[str, object]] = {}
    for book, files in book_files.items():
        occurrences: dict[int, list[str]] = defaultdict(list)
        for record in files:
            for lesson_id in dict.fromkeys(record["lesson_ids_in_heading_order"]):
                occurrences[lesson_id].append(record["file"])
        lesson_map = {str(lesson_id): occurrences[lesson_id] for lesson_id in sorted(occurrences)}
        chunk_index[book] = lesson_map
        present = sorted(occurrences)
        gaps = [value for value in range(present[0], present[-1] + 1) if value not in occurrences] if present else []
        flattened = []
        for record in files:
            flattened.extend(record["lesson_ids_in_heading_order"])
        inversions = sum(1 for left, right in zip(flattened, flattened[1:]) if right < left)
        ordering[book] = {
            "chunk_filename_order": [record["file"] for record in files],
            "unique_lessons": present,
            "gaps_between_detected_lessons": gaps,
            "lessons_in_multiple_chunks": {str(key): value for key, value in lesson_map.items() if len(value) > 1},
            "lesson_ids_out_of_order_transitions": inversions,
        }

    out_dir = ROOT / "work"
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "chunk_manifest.json").write_text(json.dumps(records, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    (out_dir / "chunk_inventory.json").write_text(json.dumps(chunk_index, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    report = {"files": records, "ordering": ordering, "chunk_index": chunk_index}
    (out_dir / "chunk_scan.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    for book, info in ordering.items():
        print(f"{book}: {len(book_files[book])} Markdown files; {len(info['unique_lessons'])} detected lessons; gaps={info['gaps_between_detected_lessons']}; out_of_order_transitions={info['lesson_ids_out_of_order_transitions']}")
        for record in book_files[book]:
            langs = ",".join(sorted(record["languages"])) or "none"
            lesson_range = record["lesson_range"] or "no lesson heading detected"
            print(f"  {record['file']}\t{record['bytes']} bytes\t{lesson_range}\t{langs}")
    print("Details saved to work/chunk_manifest.json, work/chunk_inventory.json, and work/chunk_scan.json")


if __name__ == "__main__":
    main()
