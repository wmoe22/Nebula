#!/usr/bin/env python3
"""Plan compliance, character/vocab/kanji whitelist, and count checks for U0 lessons."""

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
CURRICULUM_DIR = ROOT / "curriculum"
CONTENT_DIR = ROOT / "content" / "U0"

JP_PUNCT = set("、。？！「」・（）() 　")

TARGET_CHAR_EXPANSIONS = {
    "長音": "ー",
    "ガ〜ポ": "ガギグゲゴザジズゼゾダヂヅデドバビブベボパピプペポ",
    "キャ〜ピョ": "ャュョ",
}


def is_kanji(ch: str) -> bool:
    return "\u4e00" <= ch <= "\u9fff" or ch == "々"


def is_hiragana(ch: str) -> bool:
    return "\u3041" <= ch <= "\u3096" or ch in "ー"


def is_katakana(ch: str) -> bool:
    return "\u30a1" <= ch <= "\u30f6" or ch == "ー"


def is_jp_char(ch: str) -> bool:
    return is_kanji(ch) or is_hiragana(ch) or is_katakana(ch)


def load_lessons():
    with open(CURRICULUM_DIR / "lessons.json", encoding="utf-8") as f:
        return json.load(f)


def expand_script_target(st: str) -> set[str]:
    if st in TARGET_CHAR_EXPANSIONS:
        return set(TARGET_CHAR_EXPANSIONS[st])
    # Strip romanized annotations like は(wa)・を(o)・へ(e)
    cleaned = re.sub(r"\([a-zA-Z]+\)", "", st)
    return {ch for ch in cleaned if is_jp_char(ch)}


def build_cumulative_allowed(all_lessons, target_lesson_id: str):
    allowed_vocab = set()
    allowed_grammar = set()
    allowed_kanji = set()
    allowed_script_chars = set()
    target_lesson = None

    for lesson in all_lessons:
        for v in lesson.get("vocab", []):
            # Handle entries like トイレ（おてあらい）
            for part in re.split(r"[（）()]+", v["ja"]):
                if part:
                    allowed_vocab.add(part)
        for g in lesson.get("grammar_tags", []):
            allowed_grammar.add(g)
        for k in lesson.get("kanji", []):
            allowed_kanji.add(k)
        for st in lesson.get("script_targets", []):
            allowed_script_chars.update(expand_script_target(st))
        # U0_L05 can_do_goal explicitly includes prolonged sound mark ー
        if lesson["id"] == "U0_L05":
            allowed_script_chars.add("ー")
        # U0_L06 vocab includes サッカー/ベッド (ッ)
        if lesson["id"] == "U0_L06":
            allowed_script_chars.add("ッ")
        if lesson["id"] == target_lesson_id:
            target_lesson = lesson
            break

    return target_lesson, allowed_vocab, allowed_grammar, allowed_kanji, allowed_script_chars


def tokenize_jp_sentence(text: str):
    return [t for t in re.split(r"[、。？！「」・（）()\s　]+", text) if t]


def check_lesson(lesson_id: str):
    all_lessons = load_lessons()
    target_lesson, allowed_vocab, allowed_grammar, allowed_kanji, allowed_chars = build_cumulative_allowed(
        all_lessons, lesson_id
    )
    if target_lesson is None:
        return {"lesson_id": lesson_id, "error": "not found in lessons.json"}

    lesson_path = CONTENT_DIR / f"{lesson_id}.json"
    md_path = CONTENT_DIR / f"{lesson_id}.md"
    with open(lesson_path, encoding="utf-8") as f:
        data = json.load(f)
    md_text = md_path.read_text(encoding="utf-8") if md_path.exists() else ""

    report = {
        "lesson_id": lesson_id,
        "counts": {
            "planned_vocab": len(target_lesson.get("vocab", [])),
            "actual_vocab": len(data.get("vocab", [])),
            "planned_grammar": len(target_lesson.get("grammar_tags", [])),
            "actual_grammar": len(data.get("grammar", [])),
            "planned_script_targets": len(target_lesson.get("script_targets", [])),
            "actual_script_points": len(data.get("script_points", [])),
            "allowed_script_chars_count": len(allowed_chars),
            "vocab_examples": sum(1 for v in data.get("vocab", []) if v.get("example")),
            "script_examples": sum(len(sp.get("examples", [])) for sp in data.get("script_points", [])),
            "dialogue_turns": len(data.get("dialogue", [])),
        },
        "vocab_diff": {
            "missing_from_content": [],
            "extra_in_content": [],
            "my_mismatch": [],
        },
        "script_target_diff": {
            "missing_from_content": [],
            "extra_in_content": [],
        },
        "disallowed_chars": [],
        "disallowed_tokens": [],
        "kanji_found": [],
        "reading_mismatches": [],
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
                report["vocab_diff"]["my_mismatch"].append(
                    {"ja": ja, "planned_my": p_my, "actual_my": a_my}
                )
    for ja in actual_vocab_map:
        if ja not in planned_vocab_map:
            report["vocab_diff"]["extra_in_content"].append(ja)

    planned_targets = target_lesson.get("script_targets", [])
    actual_targets = [sp.get("target") for sp in data.get("script_points", [])]
    for st in planned_targets:
        if st not in actual_targets:
            report["script_target_diff"]["missing_from_content"].append(st)
    for st in actual_targets:
        if st not in planned_targets:
            report["script_target_diff"]["extra_in_content"].append(st)

    jp_fields = []
    for idx, v in enumerate(data.get("vocab", [])):
        jp_fields.append((f"vocab[{idx}].ja", v.get("ja", ""), True))
        jp_fields.append((f"vocab[{idx}].reading", v.get("reading", ""), False))
        ex = v.get("example", {})
        if ex:
            jp_fields.append((f"vocab[{idx}].example.ja", ex.get("ja", ""), True))
            jp_fields.append((f"vocab[{idx}].example.reading", ex.get("reading", ""), False))
            if ex.get("ja") != ex.get("reading") and not any(is_kanji(c) for c in ex.get("ja", "")):
                report["reading_mismatches"].append(f"vocab[{idx}].example")

    for idx, sp in enumerate(data.get("script_points", [])):
        for e_idx, ex in enumerate(sp.get("examples", [])):
            # Check tokens only if not marked script_drill_only
            check_tok = not ex.get("script_drill_only", False)
            jp_fields.append((f"script_points[{idx}].examples[{e_idx}].ja", ex.get("ja", ""), check_tok))
            jp_fields.append((f"script_points[{idx}].examples[{e_idx}].reading", ex.get("reading", ""), False))

    for idx, d in enumerate(data.get("dialogue", [])):
        jp_fields.append((f"dialogue[{idx}].ja", d.get("ja", ""), True))
        jp_fields.append((f"dialogue[{idx}].reading", d.get("reading", ""), False))
        if d.get("ja") != d.get("reading") and not any(is_kanji(c) for c in d.get("ja", "")):
            report["reading_mismatches"].append(f"dialogue[{idx}]")

    for field_name, text, check_tokens in jp_fields:
        for ch in text:
            if is_kanji(ch) and ch not in allowed_kanji:
                report["kanji_found"].append({"field": field_name, "char": ch, "text": text})
            elif is_jp_char(ch) and ch not in allowed_chars:
                report["disallowed_chars"].append({"field": field_name, "char": ch, "text": text})
            elif not is_jp_char(ch) and ch not in JP_PUNCT:
                report["disallowed_chars"].append({"field": field_name, "char": ch, "text": text})

        if check_tokens:
            for tok in tokenize_jp_sentence(text):
                if tok not in allowed_vocab:
                    report["disallowed_tokens"].append({"field": field_name, "token": tok, "text": text})

    if md_text:
        for v in data.get("vocab", []):
            if v["ja"] not in md_text:
                report["md_missing_strings"].append(f"vocab:{v['ja']}")
            if v.get("example", {}).get("ja") and v["example"]["ja"] not in md_text:
                report["md_missing_strings"].append(f"vocab_example:{v['example']['ja']}")
        for d in data.get("dialogue", []):
            if d["ja"] not in md_text:
                report["md_missing_strings"].append(f"dialogue:{d['ja']}")

    return report


if __name__ == "__main__":
    lids = sys.argv[1:] if len(sys.argv) > 1 else [f"U0_L0{i}" for i in range(1, 7)]
    results = [check_lesson(lid) for lid in lids]
    print(json.dumps(results if len(results) > 1 else results[0], ensure_ascii=False, indent=2))
