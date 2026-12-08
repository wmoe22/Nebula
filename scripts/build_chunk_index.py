import re
import json
from pathlib import Path

def natural_sort_key(s):
    return [int(t) if t.isdigit() else t.lower() for t in re.split(r'(\d+)', s)]

chunk_index = {"learn1": {}, "learn2": {}}
anomalies = []

for book in ["learn1", "learn2"]:
    book_dir = Path(book)
    files = sorted(
        [f.name for f in book_dir.glob("batch*.md")],
        key=natural_sort_key
    )
    for fname in files:
        text = (book_dir / fname).read_text(encoding="utf-8")
        lines = text.splitlines()
        # Find lesson headings: ## Lesson N: or ## **Lesson N:
        lesson_starts = []
        for idx, line in enumerate(lines):
            m = re.match(r'^##\s+\*{0,2}Lesson\s+(\d+)\s*:', line.strip())
            if m:
                lesson_starts.append((int(m.group(1)), idx))
        
        for i, (lnum, start_idx) in enumerate(lesson_starts):
            end_idx = lesson_starts[i + 1][1] if i + 1 < len(lesson_starts) else len(lines)
            lkey = str(lnum)
            if lkey not in chunk_index[book]:
                chunk_index[book][lkey] = []
            chunk_index[book][lkey].append({
                "file": fname,
                "start_line": start_idx + 1,
                "end_line": end_idx
            })
        
        # Check for escaped markdown, zero-width chars, or weird Burmese sequences
        if '\u200b' in text or '\ufeff' in text:
            anomalies.append((book, fname, "zero-width/BOM char"))
        if '\\_' in text:
            anomalies.append((book, fname, f"escaped_underscore count={text.count(chr(92)+'_')}"))
        if '\\)' in text:
            anomalies.append((book, fname, f"escaped_paren count={text.count(chr(92)+')')}"))
        # Check for Burmese vowel/medial order anomalies: e.g. medial after vowel, asat before consonant, double asat, etc.
        # In Unicode Myanmar: consonant [\u1000-\u1021], medial [\u103B-\u103E], vowel [\u102B-\u1032], anusvara/tone [\u1036-\u1038], virama \u1039, asat \u103A
        bad_seq = re.findall(r'[\u102B-\u1032][\u103B-\u103E]', text)
        if bad_seq:
            anomalies.append((book, fname, f"vowel_before_medial={len(bad_seq)}"))
        bad_asat = re.findall(r'\u103A[\u103B-\u103E\u102B-\u1032]', text)
        if bad_asat:
            anomalies.append((book, fname, f"asat_before_medial_or_vowel={len(bad_asat)}"))

Path("work/chunk_index.json").write_text(json.dumps(chunk_index, ensure_ascii=False, indent=2), encoding="utf-8")

for book in ["learn1", "learn2"]:
    lessons = sorted([int(k) for k in chunk_index[book].keys()])
    print(f"{book}: {len(lessons)} lessons -> {lessons}")
    expected = list(range(1, max(lessons) + 1))
    missing = set(expected) - set(lessons)
    dups = [k for k, v in chunk_index[book].items() if len(v) > 1]
    print(f"  missing={sorted(missing)}, multi_chunk_lessons={dups}")

print(f"Anomalies ({len(anomalies)}):")
for a in anomalies:
    print(" ", a)
