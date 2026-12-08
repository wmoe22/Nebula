import sys, os, json, importlib.util

with open("questionbank/gen/jlpt_n5_generated_test_14.json", "r", encoding="utf-8") as f:
    template = json.load(f)

spec = importlib.util.spec_from_file_location("mod", sys.argv[1])
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)

def make_choice(key, text, ruby=None, html=None):
    return {
        "key": key,
        "text": text,
        "text_ruby": ruby if ruby is not None else text,
        "text_html": html if html is not None else text,
    }

questions = []
q_num = 1

for idx, (qtxt, qruby, qhtml, opts, ans, diff, exp, subtopic, tags, err) in enumerate(mod.KANJI_READING, 1):
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "language_vocab",
        "section_label": "言語知識（文字・語彙）",
        "subsection": "kanji_reading",
        "subsection_label": "問題1 漢字の読み方",
        "order_in_section": q_num,
        "question_type": "mcq",
        "question_text": qtxt,
        "question_text_ruby": qruby,
        "question_text_html": qhtml,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags, "error_type": err},
    })
    q_num += 1

for idx, (qtxt, qruby, qhtml, opts, ans, diff, exp, subtopic, tags, err) in enumerate(mod.ORTHOGRAPHY, 1):
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "language_vocab",
        "section_label": "言語知識（文字・語彙）",
        "subsection": "orthography",
        "subsection_label": "問題2 表記",
        "order_in_section": q_num,
        "question_type": "mcq",
        "question_text": qtxt,
        "question_text_ruby": qruby,
        "question_text_html": qhtml,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags, "error_type": err},
    })
    q_num += 1

for idx, (qtxt, qruby, qhtml, opts, ans, diff, exp, subtopic, tags, err) in enumerate(mod.CONTEXT_EXPR, 1):
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "language_vocab",
        "section_label": "言語知識（文字・語彙）",
        "subsection": "context_expression",
        "subsection_label": "問題3 文脈規定",
        "order_in_section": q_num,
        "question_type": "mcq",
        "question_text": qtxt,
        "question_text_ruby": qruby,
        "question_text_html": qhtml,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags, "error_type": err},
    })
    q_num += 1

for idx, (qtxt, qruby, qhtml, opts, ans, diff, exp, subtopic, tags, err) in enumerate(mod.PARAPHRASES, 1):
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "language_vocab",
        "section_label": "言語知識（文字・語彙）",
        "subsection": "paraphrases",
        "subsection_label": "問題4 言い換え類義",
        "order_in_section": q_num,
        "question_type": "mcq",
        "question_text": qtxt,
        "question_text_ruby": qruby,
        "question_text_html": qhtml,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags, "error_type": err},
    })
    q_num += 1

for idx, (qtxt, qruby, qhtml, opts, ans, diff, exp, subtopic, tags, err) in enumerate(mod.GRAMMAR_1, 1):
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "grammar_reading",
        "section_label": "言語知識（文法）・読解",
        "subsection": "grammar_sentence",
        "subsection_label": "文法1 文の文法",
        "order_in_section": q_num,
        "question_type": "mcq",
        "question_text": qtxt,
        "question_text_ruby": qruby,
        "question_text_html": qhtml,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags, "error_type": err},
    })
    q_num += 1

for idx, (qtxt, qruby, qhtml, opts, ans, diff, exp, subtopic, tags, star_order) in enumerate(mod.GRAMMAR_2, 1):
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "grammar_reading",
        "section_label": "言語知識（文法）・読解",
        "subsection": "grammar_ordering",
        "subsection_label": "文法2 文の組み立て",
        "order_in_section": q_num,
        "question_type": "star_ordering",
        "question_text": qtxt,
        "question_text_ruby": qruby,
        "question_text_html": qhtml,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags, "star_order": star_order},
    })
    q_num += 1

tg_plain, tg_ruby, tg_html = mod.TEXT_GRAMMAR_PASSAGE
for idx, (slot, opts, ans, diff, exp, subtopic, tags) in enumerate(mod.TEXT_GRAMMAR_QS, 1):
    qtxt = f"{slot} に入る もっとも よい ものを えらんで ください。"
    qrub = f"{slot} に入(はい)る もっとも よい ものを えらんで ください。"
    qhtm = f"{slot} に<ruby>入<rt>はい</rt></ruby>る　もっとも　よい　ものを　えらんで　ください。"
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "grammar_reading",
        "section_label": "言語知識（文法）・読解",
        "subsection": "grammar_text",
        "subsection_label": "文法3 文章の文法",
        "order_in_section": q_num,
        "question_type": "mcq",
        "question_text": qtxt,
        "question_text_ruby": qrub,
        "question_text_html": qhtm,
        "passage_text": tg_plain,
        "passage_text_ruby": tg_ruby,
        "passage_text_html": tg_html,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags},
    })
    q_num += 1

for idx, ((p_plain, p_ruby, p_html), (q_plain, q_ruby, q_html), opts, _, ans, diff, exp, subtopic, tags) in enumerate(mod.SHORT_PASSAGES, 1):
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "grammar_reading",
        "section_label": "言語知識（文法）・読解",
        "subsection": "reading_short",
        "subsection_label": "読解1 内容理解（短文）",
        "order_in_section": q_num,
        "question_type": "mcq",
        "question_text": q_plain,
        "question_text_ruby": q_ruby,
        "question_text_html": q_html,
        "passage_text": p_plain,
        "passage_text_ruby": p_ruby,
        "passage_text_html": p_html,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags},
    })
    q_num += 1

mp_plain, mp_ruby, mp_html = mod.MID_PASSAGE
for idx, ((q_plain, q_ruby, q_html), opts, _, ans, diff, exp, subtopic, tags) in enumerate(mod.MID_QS, 1):
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "grammar_reading",
        "section_label": "言語知識（文法）・読解",
        "subsection": "reading_mid",
        "subsection_label": "読解2 内容理解（中文）",
        "order_in_section": q_num,
        "question_type": "mcq",
        "question_text": q_plain,
        "question_text_ruby": q_ruby,
        "question_text_html": q_html,
        "passage_text": mp_plain,
        "passage_text_ruby": mp_ruby,
        "passage_text_html": mp_html,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags},
    })
    q_num += 1

ir_entry = mod.INFO_RETRIEVAL[0] if isinstance(mod.INFO_RETRIEVAL, list) and len(mod.INFO_RETRIEVAL) == 1 and isinstance(mod.INFO_RETRIEVAL[0], tuple) and len(mod.INFO_RETRIEVAL[0]) == 9 else mod.INFO_RETRIEVAL
(ir_plain, ir_ruby, ir_html), (irq_plain, irq_ruby, irq_html), ir_opts, _, ir_ans, ir_diff, ir_exp, ir_sub, ir_tags = ir_entry
questions.append({
    "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
    "test_number": mod.TEST_NUM,
    "section": "grammar_reading",
    "section_label": "言語知識（文法）・読解",
    "subsection": "reading_info",
    "subsection_label": "読解3 情報検索",
    "order_in_section": q_num,
    "question_type": "mcq",
    "question_text": irq_plain,
    "question_text_ruby": irq_ruby,
    "question_text_html": irq_html,
    "passage_text": ir_plain,
    "passage_text_ruby": ir_ruby,
    "passage_text_html": ir_html,
    "choices": [make_choice(str(i+1), o) for i, o in enumerate(ir_opts)],
    "correct_answer": ir_ans,
    "difficulty": ir_diff,
    "explanation": ir_exp,
    "metadata": {"subtopic": ir_sub, "topic_tags": ir_tags},
})
q_num += 1

for idx, (label, opts, ans, diff, script, exp, subtopic, tags) in enumerate(mod.TASK_COMP, 1):
    qtxt = f"聴解 問題1 {label} — もっとも よい ものを えらんで ください。"
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "listening",
        "section_label": "聴解",
        "subsection": "listening_task",
        "subsection_label": "聴解1 課題理解",
        "order_in_section": q_num,
        "question_type": "listening_mcq",
        "question_text": qtxt,
        "question_text_ruby": qtxt,
        "question_text_html": qtxt,
        "audio_script": script,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags},
    })
    q_num += 1

for idx, (label, opts, ans, diff, script, exp, subtopic, tags) in enumerate(mod.KEY_POINTS, 1):
    qtxt = f"聴解 問題2 {label} — もっとも よい ものを えらんで ください。"
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "listening",
        "section_label": "聴解",
        "subsection": "listening_keypoints",
        "subsection_label": "聴解2 ポイント理解",
        "order_in_section": q_num,
        "question_type": "listening_mcq",
        "question_text": qtxt,
        "question_text_ruby": qtxt,
        "question_text_html": qtxt,
        "audio_script": script,
        "choices": [make_choice(str(i+1), o) for i, o in enumerate(opts)],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": tags},
    })
    q_num += 1

for idx, (label, opts, ans, diff, script, exp, subtopic) in enumerate(mod.VERBAL_EXPR, 1):
    qtxt = f"聴解 問題3 {label} — なんと いいますか。1、2、3 から えらんで ください。"
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "listening",
        "section_label": "聴解",
        "subsection": "listening_verbal",
        "subsection_label": "聴解3 発話表現",
        "order_in_section": q_num,
        "question_type": "listening_mcq",
        "question_text": qtxt,
        "question_text_ruby": qtxt,
        "question_text_html": qtxt,
        "audio_script": script,
        "choices": [make_choice(o, o) for o in opts],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": []},
    })
    q_num += 1

for idx, (label, opts, ans, diff, script, exp, subtopic) in enumerate(mod.QUICK_RESP, 1):
    qtxt = f"聴解 問題4 {label} — 1、2、3 から もっとも よい ものを えらんで ください。"
    questions.append({
        "id": f"n5_t{mod.TEST_NUM}_q{q_num:03d}",
        "test_number": mod.TEST_NUM,
        "section": "listening",
        "section_label": "聴解",
        "subsection": "listening_quick",
        "subsection_label": "聴解4 即時応答",
        "order_in_section": q_num,
        "question_type": "listening_mcq",
        "question_text": qtxt,
        "question_text_ruby": qtxt,
        "question_text_html": qtxt,
        "audio_script": script,
        "choices": [make_choice(o, o) for o in opts],
        "correct_answer": ans,
        "difficulty": diff,
        "explanation": exp,
        "metadata": {"subtopic": subtopic, "topic_tags": []},
    })
    q_num += 1

assert len(questions) == 91, f"Expected 91 questions, got {len(questions)}"

diffs = {"easy": 0, "medium": 0, "hard": 0}
for q in questions:
    diffs[q["difficulty"]] += 1

out_data = dict(template)
out_data["test_number"] = mod.TEST_NUM
out_data["generated_at"] = mod.TIMESTAMP
out_data["title"] = f"JLPT N5 Practice Test {mod.TEST_NUM} (Generated)"
out_data["total_questions"] = len(questions)
out_data["questions"] = questions

json_path = f"questionbank/gen/jlpt_n5_generated_test_{mod.TEST_NUM}.json"
md_path = f"questionbank/gen/jlpt_n5_generated_test_{mod.TEST_NUM}.md"

with open(json_path, "w", encoding="utf-8") as f:
    json.dump(out_data, f, ensure_ascii=False, indent=2)

lines = [f"# JLPT N5 Practice Test {mod.TEST_NUM}\n"]
for q in questions:
    lines.append(f"## Q{q['order_in_section']} ({q['subsection_label']} | {q['difficulty']})\n")
    if q.get("passage_text"):
        lines.append(f"> {q['passage_text']}\n")
    lines.append(f"{q['question_text']}\n")
    for c in q["choices"]:
        lines.append(f"- {c['key']}. {c['text']}")
    lines.append(f"\n**Answer:** {q['correct_answer']} — {q['explanation']}\n")
    if q.get("audio_script"):
        lines.append(f"*Transcript:* {q['audio_script']}\n")

with open(md_path, "w", encoding="utf-8") as f:
    f.write("\n".join(lines))

print(f"Test {mod.TEST_NUM}: {len(questions)} questions | diffs={diffs}")
