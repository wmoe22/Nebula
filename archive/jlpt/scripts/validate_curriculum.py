import csv
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

CHARACTER_DENYLIST = ["ミラー", "サントス", "カリナ", "ワット", "シュミット", "テレサ", "山下"]


def load_csv(path):
    with open(path, encoding="utf-8") as f:
        return list(csv.DictReader(f))


def main():
    errors = []
    warnings = []

    grammar_rows = load_csv(ROOT / "curriculum" / "master_grammar.csv")
    vocab_rows = load_csv(ROOT / "curriculum" / "master_vocab.csv")
    kanji_rows = load_csv(ROOT / "curriculum" / "master_kanji.csv")
    units = json.loads((ROOT / "curriculum" / "units.json").read_text(encoding="utf-8"))
    lessons = json.loads((ROOT / "curriculum" / "lessons.json").read_text(encoding="utf-8"))

    grammar_by_tag = {r["tag"]: r for r in grammar_rows}

    # 1. Dangling prerequisites & DAG check in master_grammar.csv
    prereq_map = {}
    for r in grammar_rows:
        ps = [p.strip() for p in r["prerequisites"].split(";") if p.strip()]
        prereq_map[r["tag"]] = ps
        for p in ps:
            if p not in grammar_by_tag:
                errors.append(f"Dangling prerequisite in master_grammar.csv: {r['tag']} -> {p}")

    visiting, visited = set(), set()

    def has_cycle(node):
        if node in visiting:
            return True
        if node in visited:
            return False
        visiting.add(node)
        for p in prereq_map.get(node, []):
            if has_cycle(p):
                return True
        visiting.remove(node)
        visited.add(node)
        return False

    for t in grammar_by_tag:
        if has_cycle(t):
            errors.append(f"Cycle detected in grammar prerequisites involving: {t}")

    # 2. Lesson sequence, load caps, U0 rules, and topological order
    tag_lesson_idx = {}
    for idx, l in enumerate(lessons):
        for t in l["grammar_tags"]:
            if t not in grammar_by_tag:
                errors.append(f"{l['id']}: unknown grammar tag '{t}'")
            if t in tag_lesson_idx:
                errors.append(f"{l['id']}: duplicate grammar tag '{t}' (already in {lessons[tag_lesson_idx[t]]['id']})")
            tag_lesson_idx[t] = idx

    for idx, l in enumerate(lessons):
        if len(l["grammar_tags"]) > 2:
            errors.append(f"{l['id']}: {len(l['grammar_tags'])} grammar tags exceeds cap of 2")
        if not (8 <= len(l["vocab"]) <= 12):
            errors.append(f"{l['id']}: vocab count {len(l['vocab'])} outside 8..12")
        if not l.get("question_blueprint_ids"):
            errors.append(f"{l['id']}: empty question_blueprint_ids")

        if l["unit"] == "U0":
            if l["kanji"]:
                errors.append(f"{l['id']}: U0 lesson must have empty kanji list")
            if not l.get("script_targets"):
                errors.append(f"{l['id']}: U0 lesson missing script_targets")
            for v in l["vocab"]:
                if re.search(r"[\u4e00-\u9fff]", v["ja"]):
                    errors.append(f"{l['id']}: U0 vocab '{v['ja']}' contains kanji")

        for t in l["grammar_tags"]:
            for p in prereq_map.get(t, []):
                if p in tag_lesson_idx and tag_lesson_idx[p] > idx:
                    errors.append(
                        f"{l['id']}: tag '{t}' requires '{p}' which is taught later in {lessons[tag_lesson_idx[p]]['id']}"
                    )

    # 3. Text hygiene & character denylist
    sentence_ja = {r["ja"] for r in vocab_rows if r.get("notes") == "sentence_item"}
    for r in vocab_rows:
        if r.get("notes") == "gloss_diff_flagged":
            errors.append(f"master_vocab.csv: unresolved gloss_diff_flagged on '{r['ja']}'")
        if re.search(r"[\u10a0-\u10ff]", r["my"]):
            errors.append(f"master_vocab.csv: Georgian script leak on '{r['ja']}'")

    for l in lessons:
        for v in l["vocab"]:
            if v["ja"] in sentence_ja:
                errors.append(f"{l['id']}: sentence_item '{v['ja']}' leaked into lesson vocab")
            if "learn1:" in v["my"] or "learn2:" in v["my"]:
                errors.append(f"{l['id']}: unresolved learn1/learn2 prefix in '{v['ja']}'")
            if re.search(r"[\u10a0-\u10ff]", v["my"]):
                errors.append(f"{l['id']}: Georgian script leak in '{v['ja']}'")

    lessons_text = json.dumps(lessons, ensure_ascii=False)
    for name in CHARACTER_DENYLIST:
        if name in lessons_text:
            warnings.append(f"Character denylist match '{name}' found in lessons.json")

    print(f"Validated {len(units)} units, {len(lessons)} lessons, {len(grammar_rows)} grammar rows, {len(vocab_rows)} vocab rows, {len(kanji_rows)} kanji rows.")
    print(f"Errors: {len(errors)}, Warnings: {len(warnings)}")
    for e in errors:
        print("ERROR:", e)
    for w in warnings:
        print("WARN:", w)
    raise SystemExit(1 if errors else 0)


if __name__ == "__main__":
    main()
