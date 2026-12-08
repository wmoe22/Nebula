#!/usr/bin/env python3
"""Check Japanese and Burmese text fields against source books without printing source text."""

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
CONTENT_DIR = ROOT / "content" / "U0"
SOURCE_DIRS = [
    ROOT / "learn1",
    ROOT / "learn2",
    ROOT / "n5books" / "practice_chunks",
]

JP_RE = re.compile(r"[\u3040-\u30ff\u4e00-\u9fff]+")
MY_RE = re.compile(r"[\u1000-\u109f]+")


def extract_text_fields(obj, prefix=""):
    fields = []
    if isinstance(obj, dict):
        for k, v in obj.items():
            if k in ("confidence", "review_note", "overall_confidence", "assumptions", "uncertain_items", "for_japanese_speaker", "for_burmese_reader"):
                continue
            fields.extend(extract_text_fields(v, f"{prefix}.{k}" if prefix else k))
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            fields.extend(extract_text_fields(v, f"{prefix}[{i}]"))
    elif isinstance(obj, str) and (JP_RE.search(obj) or MY_RE.search(obj)):
        fields.append((prefix, obj))
    return fields


def normalize_no_space(s: str) -> str:
    return re.sub(r"[\s、。？！「」・（）().,!?\"'`]+", "", s)


def get_source_files():
    files = []
    for d in SOURCE_DIRS:
        if d.exists():
            for p in sorted(d.rglob("*")):
                if p.is_file() and p.suffix in (".md", ".txt", ".json") and "_reports" not in p.parts:
                    files.append(p)
    return files


def check_overlap(lesson_id: str, word_n: int = 5, char_n: int = 12):
    lesson_path = CONTENT_DIR / f"{lesson_id}.json"
    with open(lesson_path, encoding="utf-8") as f:
        data = json.load(f)

    fields = extract_text_fields(data)
    source_files = get_source_files()

    # Pre-index source lines
    source_index = []
    for sf in source_files:
        rel = str(sf.relative_to(ROOT))
        lines = sf.read_text(encoding="utf-8", errors="ignore").splitlines()
        for line_no, line in enumerate(lines, 1):
            words = line.split()
            norm = normalize_no_space(line)
            source_index.append((rel, line_no, words, norm))

    matches = []
    for field_name, text in fields:
        # 1. 5-word sequence match
        f_words = text.split()
        if len(f_words) >= word_n:
            word_grams = [tuple(f_words[i : i + word_n]) for i in range(len(f_words) - word_n + 1)]
            for rel, line_no, s_words, _ in source_index:
                if len(s_words) < word_n:
                    continue
                s_grams = {tuple(s_words[i : i + word_n]) for i in range(len(s_words) - word_n + 1)}
                for wg in word_grams:
                    if wg in s_grams:
                        matches.append({
                            "field": field_name,
                            "source_file": rel,
                            "source_line": line_no,
                            "match_type": f"{word_n}-word",
                            "match_length_words": word_n,
                        })
                        break

        # 2. Character n-gram match (Japanese or Burmese)
        f_norm = normalize_no_space(text)
        if len(f_norm) >= char_n:
            c_grams = [f_norm[i : i + char_n] for i in range(len(f_norm) - char_n + 1)]
            for rel, line_no, _, s_norm in source_index:
                if len(s_norm) < char_n:
                    continue
                for cg in c_grams:
                    if cg in s_norm:
                        # Compute max contiguous match length
                        max_len = char_n
                        idx = f_norm.find(cg)
                        while idx + max_len < len(f_norm) and f_norm[idx : idx + max_len + 1] in s_norm:
                            max_len += 1
                        matches.append({
                            "field": field_name,
                            "source_file": rel,
                            "source_line": line_no,
                            "match_type": "char_ngram",
                            "match_length_chars": max_len,
                        })
                        break

    summary = {
        "lesson_id": lesson_id,
        "fields_checked": len(fields),
        "source_files_scanned": len(source_files),
        "word_n": word_n,
        "char_n": char_n,
        "total_matches": len(matches),
        "matches": matches,
    }
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    lids = sys.argv[1:] if len(sys.argv) > 1 else [f"U0_L0{i}" for i in range(1, 7)]
    if len(lids) == 1:
        check_overlap(lids[0])
    else:
        for lid in lids:
            check_overlap(lid)
            print("---")
