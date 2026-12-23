import csv
import json
import re
from pathlib import Path

def normalize_en(text):
    return re.findall(r'[a-z0-9]+', text.lower())

def extract_ja_my_runs(text):
    # Contiguous runs of Japanese or Burmese characters (excluding spaces/punctuation)
    ja = re.findall(r'[\u3040-\u309F\u30A0-\u30FF\u4E00-\u9FFF]{12,}', text)
    my = re.findall(r'[\u1000-\u109F]{15,}', text)
    return ja, my

# Build source n-gram sets from learn1 and learn2 (excluding AGENTS.md)
src_word_5grams = set()
src_ja_12grams = set()
src_my_15grams = set()

for book in ["learn1", "learn2"]:
    for f in Path(book).glob("batch*.md"):
        text = f.read_text(encoding="utf-8")
        # Unescape markdown so comparison is fair
        text_clean = text.replace("\\_", "_").replace("\\)", ")").replace("\\(", "(").replace("\\!", "!")
        words = normalize_en(text_clean)
        for i in range(len(words) - 4):
            src_word_5grams.add(tuple(words[i:i+5]))
        ja_runs, my_runs = extract_ja_my_runs(text_clean)
        for r in ja_runs:
            for i in range(len(r) - 11):
                src_ja_12grams.add(r[i:i+12])
        for r in my_runs:
            for i in range(len(r) - 14):
                src_my_15grams.add(r[i:i+15])

def check_text(path, field_name, text, is_vocab_or_pattern=False):
    flags = []
    words = normalize_en(text)
    for i in range(len(words) - 4):
        ng = tuple(words[i:i+5])
        if ng in src_word_5grams:
            flags.append(("5gram_en", path, field_name, " ".join(ng)))
            break
    if not is_vocab_or_pattern:
        ja_runs, my_runs = extract_ja_my_runs(text)
        for r in ja_runs:
            for i in range(len(r) - 11):
                if r[i:i+12] in src_ja_12grams:
                    flags.append(("12char_ja", path, field_name, r[i:i+12]))
                    break
        for r in my_runs:
            for i in range(len(r) - 14):
                if r[i:i+15] in src_my_15grams:
                    flags.append(("15char_my", path, field_name, r[i:i+15]))
                    break
    return flags

all_flags = []

# Scan /extracts/learning/*.json
for f in sorted(Path("extracts/learning").glob("*.json")):
    d = json.loads(f.read_text(encoding="utf-8"))
    p = str(f)
    all_flags.extend(check_text(p, "function", d.get("function", "")))
    all_flags.extend(check_text(p, "teaching_approach", d.get("teaching_approach", "")))
    all_flags.extend(check_text(p, "notes", d.get("notes", "")))
    for i, note in enumerate(d.get("burmese_difficulty_notes", [])):
        all_flags.extend(check_text(p, f"burmese_difficulty_notes[{i}]", note))
    for i, g in enumerate(d.get("grammar", [])):
        all_flags.extend(check_text(p, f"grammar[{i}].use", g.get("use", "")))
        for j, c in enumerate(g.get("common_confusions", [])):
            all_flags.extend(check_text(p, f"grammar[{i}].common_confusions[{j}]", c))

# Scan /curriculum/*.json and *.csv
for f in sorted(Path("curriculum").glob("*.json")):
    data = json.loads(f.read_text(encoding="utf-8"))
    p = str(f)
    if isinstance(data, list):
        for idx, item in enumerate(data):
            for k in ["can_do_goal", "title_my_draft"]:
                if k in item:
                    all_flags.extend(check_text(p, f"[{idx}].{k}", item[k]))

for f in sorted(Path("curriculum").glob("*.csv")):
    p = str(f)
    with open(f, encoding="utf-8") as fh:
        for idx, row in enumerate(csv.DictReader(fh)):
            for k in ["use", "confusions", "burmese_difficulty", "notes"]:
                if k in row and row[k]:
                    all_flags.extend(check_text(p, f"row[{idx}].{k}", row[k]))

print(f"Overlap check complete. Total flags: {len(all_flags)}")
for fl in all_flags[:30]:
    print(" ", fl)
Path("work/overlap_flags.json").write_text(json.dumps(all_flags, ensure_ascii=False, indent=2), encoding="utf-8")
