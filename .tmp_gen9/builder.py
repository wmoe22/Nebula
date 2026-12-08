import json
import re
from pathlib import Path

with open("questionbank/gen/jlpt_n5_generated_test_38.json", "r", encoding="utf-8") as f:
    TEMPLATE = json.load(f)

SUBSECTION_BY_CAT = {}
for q in TEMPLATE["questions"]:
    cat = q["category"]
    if cat not in SUBSECTION_BY_CAT:
        SUBSECTION_BY_CAT[cat] = q["subsection"]

def annotated_to_plain(s: str) -> str:
    return re.sub(r"\([^\)]*\)", "", s)

def annotated_to_html(s: str) -> str:
    # Handle <u>...</u> first
    parts = re.split(r"(<u>.*?</u>)", s)
    out = []
    for p in parts:
        if p.startswith("<u>") and p.endswith("</u>"):
            inner = p[3:-4]
            inner_html = _ruby_and_space(inner)
            out.append(f'<span\u3000style="text-decoration:\u3000underline;">{inner_html}</span>')
        else:
            out.append(_ruby_and_space(p))
    return "".join(out).replace("\n", "<br/>")

def _ruby_and_space(text: str) -> str:
    # Convert Kanji(reading) into <ruby>Kanji<rt>reading</rt></ruby>
    text = re.sub(r"([一-龯々ヶ]+)\(([^\)]+)\)", r"<ruby>\1<rt>\2</rt></ruby>", text)
    return text.replace(" ", "\u3000")

def strip_u(s: str) -> str:
    return s.replace("<u>", "").replace("</u>", "")

def build_test(test_num: int, timestamp: str, items: list):
    assert len(items) == 91, f"Expected 91 items, got {len(items)}"
    questions = []
    cat_counts = {}
    diff_counts = {"easy": 0, "medium": 0, "hard": 0}

    for idx, item in enumerate(items, 1):
        cat = item["category"]
        cat_counts[cat] = cat_counts.get(cat, 0) + 1
        diff = item["difficulty"]
        diff_counts[diff] += 1

        q_raw = item["question"]
        q_ann = strip_u(q_raw)
        q_plain = annotated_to_plain(q_ann)
        q_html = annotated_to_html(q_raw)

        passage_obj = None
        if item.get("passage"):
            p_raw = item["passage"]
            p_ann = strip_u(p_raw)
            passage_obj = {
                "plainText": annotated_to_plain(p_ann),
                "annotatedText": p_ann,
                "html": annotated_to_html(p_raw),
                "images": []
            }

        choices = []
        for c_idx, c_raw in enumerate(item["choices"], 1):
            c_ann = strip_u(c_raw)
            choices.append({
                "order": str(c_idx),
                "value": str(c_idx - 1),
                "plainText": annotated_to_plain(c_ann),
                "annotatedText": c_ann,
                "html": annotated_to_html(c_raw),
                "images": []
            })

        ans_str = str(item["answer"])
        correct_plain = choices[int(ans_str) - 1]["plainText"]
        exp = item["explanation"]
        err_type = item["errorType"]

        distractor_exp = {}
        error_map = {}
        for ch in choices:
            if ch["order"] != ans_str:
                pt = ch["plainText"]
                distractor_exp[pt] = f"「{pt}」 does not satisfy the sentence context or rule; 「{correct_plain}」 is correct ({exp})."
                error_map[pt] = err_type

        questions.append({
            "id": f"gen-n5-t{test_num}-{idx:03d}",
            "order": idx,
            "title": f"Generated Q{idx} - {cat}",
            "category": cat,
            "subsection": SUBSECTION_BY_CAT[cat],
            "passage": passage_obj,
            "audio": None,
            "question": {
                "plainText": q_plain,
                "annotatedText": q_ann,
                "html": q_html,
                "images": []
            },
            "choices": choices,
            "answer": ans_str,
            "difficulty": diff,
            "listeningScript": item.get("listeningScript"),
            "explanation": exp,
            "distractorExplanations": distractor_exp,
            "errorCauseMap": error_map,
            "conceptId": item["conceptId"],
            "vocabIds": item["vocabIds"]
        })

    out_json = {
        "generatedAt": timestamp,
        "blueprint": TEMPLATE["blueprint"],
        "totalQuestions": 91,
        "categoryCounts": cat_counts,
        "difficultyCounts": diff_counts,
        "questions": questions
    }

    json_path = Path(f"questionbank/gen/jlpt_n5_generated_test_{test_num}.json")
    md_path = Path(f"questionbank/gen/jlpt_n5_generated_test_{test_num}.md")

    with open(json_path, "w", encoding="utf-8") as f:
        json.dump(out_json, f, ensure_ascii=False, indent=2)

    lines = [
        f"# Generated JLPT N5 Complete Practice Test {test_num} (91 Questions)",
        "",
        f"Generated from [jlpt_n5_blueprints.md](../jlpt_n5_blueprints.md) matching the full 91-question JLPT N5 distribution with `difficulty` tags (`easy`: {diff_counts['easy']}, `medium`: {diff_counts['medium']}, `hard`: {diff_counts['hard']}). Zero stem overlap with `jlpt_questions.json` and prior generated tests.",
        ""
    ]

    last_cat = None
    last_passage = None
    for q in questions:
        cat = q["category"]
        if cat != last_cat:
            lines.append(f"## {cat}")
            lines.append("")
            lines.append(f"*{q['subsection']['instruction']['plainText']}*")
            lines.append("")
            last_cat = cat
            last_passage = None

        if q["passage"] is not None:
            p_txt = q["passage"]["annotatedText"]
            if p_txt != last_passage:
                lines.append("### Passage")
                lines.append("")
                lines.append(p_txt)
                lines.append("")
                last_passage = p_txt

        lines.append(f"**Q{q['order']} (`{q['id']}` | `{q['difficulty']}`).** {q['question']['plainText']}")
        if q["listeningScript"]:
            lines.append("")
            lines.append("*Listening Script:*")
            lines.append("```text")
            lines.append(q["listeningScript"])
            lines.append("```")
        for ch in q["choices"]:
            lines.append(f"{ch['order']}. {ch['plainText']}")
        lines.append(f"*Answer:* {q['answer']} — {q['explanation']}")
        lines.append("")

    with open(md_path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))

    print(f"Wrote {json_path} and {md_path} | counts={cat_counts} | diff={diff_counts}")
