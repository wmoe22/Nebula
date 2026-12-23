import os
import re
import json
from pathlib import Path

def detect_languages(text):
    langs = []
    if re.search(r'[\u3040-\u309F\u30A0-\u30FF\u4E00-\u9FFF]', text):
        langs.append("ja")
    if re.search(r'[\u1000-\u109F\uAA60-\uAA7F]', text):
        langs.append("my")
    if re.search(r'[A-Za-z]{3,}', text):
        langs.append("en")
    return langs

def check_burmese_quality(text):
    my_chars = re.findall(r'[\u1000-\u109F]+', text)
    if not my_chars:
        return {"has_burmese": False}
    
    zawgyi_indicators = {
        "leading_e_vowel": len(re.findall(r'(?:^|[\s\u104A\u104B"(\[])\u1031[\u1000-\u102A]', text)),
        "zawgyi_ra_medial": len(re.findall(r'[\u103B\u107E-\u1084]', text)),
        "zawgyi_kinzi": len(re.findall(r'\u1064', text)),
        "zawgyi_pua_or_ext": len(re.findall(r'[\u1060-\u1097]', text)),
        "u1039_virama": len(re.findall(r'\u1039', text)),
        "u103a_asat": len(re.findall(r'\u103A', text)),
        "broken_combining_start": len(re.findall(r'(?:^|\s)[\u102B-\u103E\u1056-\u1059]', text)),
        "replacement_char": text.count('\ufffd'),
    }
    return {
        "has_burmese": True,
        "my_segments": len(my_chars),
        "indicators": zawgyi_indicators,
        "sample": my_chars[:5]
    }

def extract_headings(text):
    headings = []
    for i, line in enumerate(text.splitlines(), 1):
        if re.match(r'^\s{0,3}#{1,6}\s+', line):
            headings.append((i, line.strip()))
    return headings

def check_text_quality(text):
    lines = text.splitlines()
    broken_tables = 0
    for line in lines:
        if '|' in line and line.strip().startswith('|') and not line.strip().endswith('|'):
            broken_tables += 1
    page_nums = len(re.findall(r'(?m)^\s*(?:Page\s*\d+|-\s*\d+\s*-|\d{1,3})\s*$', text))
    ruby_paren = len(re.findall(r'[\u4E00-\u9FFF]+[\(（][\u3040-\u309F]+[\)）]', text))
    ruby_tag = len(re.findall(r'<ruby>', text))
    return {
        "line_count": len(lines),
        "broken_table_lines": broken_tables,
        "isolated_page_num_lines": page_nums,
        "furigana_paren": ruby_paren,
        "furigana_ruby": ruby_tag,
        "ends_cleanly": text.strip().endswith(('.', '。', '!', '?', '|', '```', '။')) if text.strip() else False,
        "last_line": lines[-1].strip()[:80] if lines else "",
        "first_line": lines[0].strip()[:80] if lines else ""
    }

def natural_sort_key(s):
    return [int(t) if t.isdigit() else t.lower() for t in re.split(r'(\d+)', s)]

report = {}
for book in ["learn1", "learn2"]:
    book_dir = Path(book)
    files = sorted([f.name for f in book_dir.glob("*.md")], key=natural_sort_key)
    report[book] = {}
    for fname in files:
        fpath = book_dir / fname
        text = fpath.read_text(encoding="utf-8", errors="replace")
        report[book][fname] = {
            "size_bytes": fpath.stat().st_size,
            "languages": detect_languages(text),
            "headings": extract_headings(text)[:30],
            "total_headings": len(extract_headings(text)),
            "burmese_quality": check_burmese_quality(text),
            "text_quality": check_text_quality(text),
        }

Path("work/inspect_report.json").write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
print("Wrote work/inspect_report.json")
for book, files in report.items():
    print(f"\n=== {book} ({len(files)} files) ===")
    for fname, info in files.items():
        my_q = info["burmese_quality"]
        my_str = "no_my"
        if my_q.get("has_burmese"):
            ind = my_q["indicators"]
            my_str = f"my(segs={my_q['my_segments']}, lead_e={ind['leading_e_vowel']}, pua_ext={ind['zawgyi_pua_or_ext']}, asat={ind['u103a_asat']}, brk={ind['broken_combining_start']})"
        tq = info["text_quality"]
        print(f"  {fname}: {info['size_bytes']}B, langs={info['languages']}, headings={info['total_headings']}, {my_str}, brk_tbl={tq['broken_table_lines']}, pg_num={tq['isolated_page_num_lines']}")
