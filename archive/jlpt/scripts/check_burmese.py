import csv
import json
import re
from pathlib import Path

def check_burmese_string(text):
    issues = []
    if "\ufffd" in text:
        issues.append("replacement_char")
    if re.search(r"[\u1060-\u1097]", text):
        issues.append("zawgyi_pua_ext")
    if re.search(r"(?:^|[\s\u104A\u104B\"(\[])\u1031[\u1000-\u102A]", text):
        issues.append("leading_e_vowel_visual_order")
    if re.search(r"(?:^|\s)[\u102B-\u103E\u1056-\u1059]", text):
        issues.append("broken_combining_start")
    if re.search(r"[\u102B-\u1032][\u103B-\u103E]", text):
        issues.append("vowel_before_medial")
    if "\\[" in text or "\\]" in text or "\\_" in text:
        issues.append("escaped_markdown_artifact")
    return issues

def walk_json(obj, path, prefix=""):
    flags = []
    if isinstance(obj, dict):
        for k, v in obj.items():
            flags.extend(walk_json(v, path, f"{prefix}.{k}" if prefix else k))
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            flags.extend(walk_json(v, path, f"{prefix}[{i}]"))
    elif isinstance(obj, str):
        iss = check_burmese_string(obj)
        if iss:
            flags.append((path, prefix, iss, obj[:80]))
    return flags

all_flags = []

for folder in ["extracts/learning", "curriculum"]:
    for f in sorted(Path(folder).glob("*.json")):
        data = json.loads(f.read_text(encoding="utf-8"))
        all_flags.extend(walk_json(data, str(f)))
    for f in sorted(Path(folder).glob("*.csv")):
        with open(f, encoding="utf-8") as fh:
            for idx, row in enumerate(csv.DictReader(fh)):
                for k, v in row.items():
                    if v:
                        iss = check_burmese_string(v)
                        if iss:
                            all_flags.append((str(f), f"row[{idx}].{k}", iss, v[:80]))
    for f in sorted(Path(folder).glob("*.md")):
        for idx, line in enumerate(f.read_text(encoding="utf-8").splitlines(), 1):
            iss = check_burmese_string(line)
            if iss:
                all_flags.append((str(f), f"line[{idx}]", iss, line[:80]))

print(f"Burmese quality check complete. Total flags: {len(all_flags)}")
for fl in all_flags[:30]:
    print(" ", fl)
Path("work/burmese_flags.json").write_text(json.dumps(all_flags, ensure_ascii=False, indent=2), encoding="utf-8")
