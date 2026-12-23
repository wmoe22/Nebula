#!/usr/bin/env python3
"""Plan compliance, cumulative vocab/kanji/grammar whitelist, furigana, and count checks for U5."""

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
CURRICULUM_DIR = ROOT / "curriculum"
CONTENT_DIR = ROOT / "content" / "U5"

FURIGANA_RE = re.compile(r"([\u4e00-\u9fff々]+)\(([\u3041-\u3096]+)\)")


def is_kanji(ch: str) -> bool:
    return "\u4e00" <= ch <= "\u9fff" or ch == "々"


def strip_furigana(text: str) -> str:
    return FURIGANA_RE.sub(r"\1", text)


def extract_kanji(text: str) -> list[str]:
    return [ch for ch in text if is_kanji(ch)]


def check_furigana_format(text: str) -> list[str]:
    cleaned = FURIGANA_RE.sub("", text)
    return [ch for ch in cleaned if is_kanji(ch)]


def load_lessons():
    with open(CURRICULUM_DIR / "lessons.json", encoding="utf-8") as f:
        return json.load(f)


def build_cumulative_allowed(all_lessons, target_lesson_id: str):
    allowed_vocab = set()
    allowed_grammar = set()
    allowed_kanji = set()
    target_lesson = None

    for lesson in all_lessons:
        for v in lesson.get("vocab", []):
            for part in re.split(r"[（）()]+", v["ja"]):
                if part:
                    allowed_vocab.add(strip_furigana(part))
            if v.get("reading"):
                allowed_vocab.add(v["reading"])
        for g in lesson.get("grammar_tags", []):
            allowed_grammar.add(g)
        for k in lesson.get("kanji", []):
            allowed_kanji.add(k["char"])
        if lesson["id"] == target_lesson_id:
            target_lesson = lesson
            break

    return target_lesson, allowed_vocab, allowed_grammar, allowed_kanji


def check_lesson(lesson_id: str):
    all_lessons = load_lessons()
    target_lesson, allowed_vocab, allowed_grammar, allowed_kanji = build_cumulative_allowed(
        all_lessons, lesson_id
    )
    if target_lesson is None:
        return {"lesson_id": lesson_id, "error": "not found in lessons.json"}

    lesson_path = CONTENT_DIR / f"{lesson_id}.json"
    md_path = CONTENT_DIR / f"{lesson_id}.md"
    raw_json = lesson_path.read_text(encoding="utf-8")
    data = json.loads(raw_json)
    md_text = md_path.read_text(encoding="utf-8") if md_path.exists() else ""

    report = {
        "lesson_id": lesson_id,
        "counts": {
            "planned_vocab": len(target_lesson.get("vocab", [])),
            "actual_vocab": len(data.get("vocab", [])),
            "planned_grammar": len(target_lesson.get("grammar_tags", [])),
            "actual_grammar": len(data.get("grammar", [])),
            "planned_kanji": len(target_lesson.get("kanji", [])),
            "vocab_examples": sum(1 for v in data.get("vocab", []) if v.get("example")),
            "grammar_examples": sum(len(g.get("examples", [])) for g in data.get("grammar", [])),
            "dialogue_turns": len(data.get("dialogue", [])),
        },
        "vocab_diff": {
            "missing_from_content": [],
            "extra_in_content": [],
            "my_mismatch": [],
        },
        "grammar_diff": {
            "missing_from_content": [],
            "extra_in_content": [],
        },
        "bare_kanji": [],
        "bare_kanji_common_mistakes": [],
        "bare_kanji_memory_hook": [],
        "disallowed_kanji": [],
        "kanji_in_reading": [],
        "amhun_count_json": raw_json.count("အမှုန်"),
        "amhun_count_md": md_text.count("အမှုန်"),
        "md_missing_strings": [],
    }

    planned_vocab_map = {v["ja"]: v for v in target_lesson.get("vocab", [])}
    actual_vocab_map = {v["ja"]: v for v in data.get("vocab", [])}
    for ja in planned_vocab_map:
        if ja not in actual_vocab_map:
            report["vocab_diff"]["missing_from_content"].append(ja)
        else:
            p_my = planned_vocab_map[ja].get("my", "")
            a_my = actual_vocab_map[ja].get("my", "")
            if p_my != a_my:
                report["vocab_diff"]["my_mismatch"].append({"ja": ja, "planned_my": p_my, "actual_my": a_my})
    for ja in actual_vocab_map:
        if ja not in planned_vocab_map:
            report["vocab_diff"]["extra_in_content"].append(ja)

    planned_tags = set(target_lesson.get("grammar_tags", []))
    actual_tags = {g.get("tag") or g.get("grammar_tag") for g in data.get("grammar", [])}
    report["grammar_diff"]["missing_from_content"] = sorted(planned_tags - actual_tags)
    report["grammar_diff"]["extra_in_content"] = sorted(actual_tags - planned_tags)

    jp_fields = []
    for idx, v in enumerate(data.get("vocab", [])):
        ex = v.get("example", {})
        if ex:
            jp_fields.append((f"vocab[{idx}].example.ja", ex.get("ja", ""), ex.get("reading", "")))
    for idx, g in enumerate(data.get("grammar", [])):
        for e_idx, ex in enumerate(g.get("examples", [])):
            jp_fields.append((f"grammar[{idx}].examples[{e_idx}].ja", ex.get("ja", ""), ex.get("reading", "")))
        for c_idx, cm in enumerate(g.get("common_mistakes", [])):
            for key in ("wrong", "right"):
                val = cm.get(key, "")
                bare = check_furigana_format(val)
                if bare:
                    report["bare_kanji_common_mistakes"].append(
                        {"field": f"grammar[{idx}].common_mistakes[{c_idx}].{key}", "chars": bare, "text": val}
                    )
        mh = g.get("memory_hook", "")
        bare_mh = check_furigana_format(mh)
        if bare_mh:
            report["bare_kanji_memory_hook"].append(
                {"field": f"grammar[{idx}].memory_hook", "chars": bare_mh, "text": mh}
            )
    for idx, d in enumerate(data.get("dialogue", [])):
        jp_fields.append((f"dialogue[{idx}].ja", d.get("ja", ""), d.get("reading", "")))

    for field_name, ja_text, reading_text in jp_fields:
        bare = check_furigana_format(ja_text)
        if bare:
            report["bare_kanji"].append({"field": field_name, "chars": bare, "text": ja_text})
        for k in extract_kanji(ja_text):
            if k not in allowed_kanji:
                report["disallowed_kanji"].append({"field": field_name, "char": k, "text": ja_text})
        if extract_kanji(reading_text):
            report["kanji_in_reading"].append({"field": field_name, "reading": reading_text})

    if md_text:
        for v in data.get("vocab", []):
            if v["ja"] not in md_text:
                report["md_missing_strings"].append(f"vocab:{v['ja']}")
            ex_ja = v.get("example", {}).get("ja", "")
            if ex_ja and strip_furigana(ex_ja) not in strip_furigana(md_text):
                report["md_missing_strings"].append(f"vocab_example:{ex_ja}")
        for d in data.get("dialogue", []):
            if strip_furigana(d["ja"]) not in strip_furigana(md_text):
                report["md_missing_strings"].append(f"dialogue:{d['ja']}")

    return report


if __name__ == "__main__":
    lids = sys.argv[1:] if len(sys.argv) > 1 else [f"U5_L0{i}" for i in range(1, 7)]
    results = [check_lesson(lid) for lid in lids]
    print(json.dumps(results if len(results) > 1 else results[0], ensure_ascii=False, indent=2))
