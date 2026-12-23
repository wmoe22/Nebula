"""Backfill distractorExplanations, errorCauseMap, conceptId, vocabIds into questionbank/gen/*.json
and seed public.mini_lessons + questionbank.vocab_entries into Supabase.
"""

from __future__ import annotations

import argparse
import csv
import glob
import json
import os
from pathlib import Path
import re
import sys

import httpx

GRAMMAR_CONCEPT_MAP: dict[str, str] = {
    "gen-n5-036": "means_of_transport_particle_de",
    "gen-n5-037": "noun_modification_by_plain_clauses",
    "gen-n5-038": "aspect_mou_mashita_mada_teimasen",
    "gen-n5-039": "desire_for_action_v_tai",
    "gen-n5-040": "landing_point_particle_ni",
    "gen-n5-041": "interrogative_plus_mo_total_negation",
    "gen-n5-042": "time_particle_ni_with_verbs",
    "gen-n5-043": "adjective_predicates_i_and_na",
    "gen-n5-044": "asking_permission_te_mo_ii_desuka",
    "gen-n5-045": "seeking_confirmation_deshou",
    "gen-n5-046": "interrogatives_of_quantity",
    "gen-n5-047": "negative_request_naide_kudasai",
    "gen-n5-048": "comparative_yori_than",
    "gen-n5-049": "range_particles_kara_made",
    "gen-n5-050": "representative_actions_tari_tari_shimasu",
    "gen-n5-051": "conditional_tara_hypothetical_and_temporal",
    "gen-n5-052": "spatial_position_nouns_with_no",
    "gen-n5-053": "existence_location_particle_ni",
    "gen-n5-054": "noun_modification_by_plain_clauses",
    "gen-n5-055": "quantifier_placement_before_verb",
    "gen-n5-056": "direct_object_particle_o",
    "gen-n5-057": "te_form_verb_chaining",
    "gen-n5-058": "polite_verb_conjugation_masu_tenses",
    "gen-n5-059": "sequential_precondition_te_kara",
    "gen-n5-060": "te_form_sequential_actions",
    "gen-n5-061": "expressing_opinion_to_omoimasu",
    "gen-n5-t2-036": "direct_object_particle_o",
    "gen-n5-t2-037": "time_particle_ni_with_verbs",
    "gen-n5-t2-038": "action_location_particle_de",
    "gen-n5-t2-039": "noun_copula_affirmative",
    "gen-n5-t2-040": "action_location_particle_de",
    "gen-n5-t2-041": "landing_point_particle_ni",
    "gen-n5-t2-042": "topic_particle_wa_nonsubject",
    "gen-n5-t2-043": "interrogative_plus_mo_total_negation",
    "gen-n5-t2-044": "noun_plus_shimasu_activities",
    "gen-n5-t2-045": "expressing_choice_de_ii_ni_shimasu",
    "gen-n5-t2-046": "conditional_tara_hypothetical_and_temporal",
    "gen-n5-t2-047": "temporal_sequence_mae_ni",
    "gen-n5-t2-048": "offering_assistance_mashouka",
    "gen-n5-t2-049": "favor_done_for_speaker_te_kuremasu",
    "gen-n5-t2-050": "past_tense_i_adjective",
    "gen-n5-t2-051": "degree_adverbs_totemo_amari",
    "gen-n5-t2-052": "means_tool_language_particle_de",
    "gen-n5-t2-053": "noun_modification_by_plain_clauses",
    "gen-n5-t2-054": "positive_proposal_mashou",
    "gen-n5-t2-055": "causal_clause_node_since",
    "gen-n5-t2-056": "plain_style_questions_intonation",
    "gen-n5-t2-057": "causal_conjunction_kara",
    "gen-n5-t2-058": "polite_verb_conjugation_masu_tenses",
    "gen-n5-t2-059": "sequential_precondition_te_kara",
    "gen-n5-t2-060": "polite_verb_conjugation_masu_tenses",
    "gen-n5-t2-061": "expressing_opinion_to_omoimasu",
}

CATEGORY_CONCEPT_MAP: dict[str, str] = {
    "Kanji Reading": "vocab_kanji_reading",
    "Orthography": "vocab_orthography",
    "Contextually-defined Expressions": "vocab_context",
    "Paraphrases": "vocab_paraphrase",
    "Comprehension (Short passages)": "reading_short_passage",
    "Comprehension (Mid-size passages)": "reading_mid_passage",
    "Information Retrieval": "reading_info_retrieval",
    "Task-based Comprehension": "listening_task",
    "Comprehension of Key Points": "listening_keypoints",
    "Verbal Expressions": "listening_expressions",
    "Quick Response": "listening_quick_response",
}

PARTICLES = {"は", "が", "を", "に", "で", "へ", "と", "も", "の", "から", "まで", "より", "や"}


def _load_env_defaults(repo_root: Path) -> None:
    for rel in (".env.local", "backend/.env", ".env"):
        fp = repo_root / rel
        if not fp.exists():
            continue
        for line in fp.read_text(encoding="utf-8").splitlines():
            stripped = line.strip()
            if not stripped or stripped.startswith("#") or "=" not in stripped:
                continue
            k, v = stripped.split("=", 1)
            k = k.strip()
            v = v.strip().strip("\"'")
            if k and k not in os.environ:
                os.environ[k] = v


def _resolve_supabase_creds() -> tuple[str, str]:
    url = os.environ.get("SUPABASE_URL") or os.environ.get("NEXT_PUBLIC_SUPABASE_URL")
    key = os.environ.get("SUPABASE_SERVICE_ROLE_KEY")
    if not url or not key:
        raise RuntimeError("Missing SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY.")
    return url.rstrip("/"), key


def _strip_long_vowels(s: str) -> str:
    return (
        s.replace("あ", "")
        .replace("い", "")
        .replace("う", "")
        .replace("え", "")
        .replace("お", "")
        .replace("ー", "")
    )


def classify_error_cause(category: str, wrong_text: str, correct_text: str) -> str:
    w = wrong_text.strip()
    c = correct_text.strip()
    if category == "Kanji Reading":
        if len(w) != len(c) and _strip_long_vowels(w) == _strip_long_vowels(c):
            return "vowel_length"
        return "kanji_confusion"
    if category == "Orthography":
        return "kanji_confusion"
    if category in ("Contextually-defined Expressions", "Paraphrases"):
        if "ません" in w or "ない" in w or "なかった" in w:
            return "negation_trap"
        return "vocab_meaning"
    if "Sentential Grammar 2" in category:
        return "word_order"
    if "Grammar" in category:
        if w in PARTICLES or c in PARTICLES:
            return "particle_confusion"
        if ("ました" in w or "かった" in w or "た" in w) != ("ました" in c or "かった" in c or "た" in c):
            return "tense_mismatch"
        if ("ません" in w or "ない" in w or "なかった" in w) != (
            "ません" in c or "ない" in c or "なかった" in c
        ):
            return "negation_trap"
        return "verb_conjugation"
    if category in (
        "Comprehension (Short passages)",
        "Comprehension (Mid-size passages)",
        "Information Retrieval",
    ):
        return "reading_detail"
    return "listening_mishear"


def build_distractor_rationale(
    category: str,
    wrong_text: str,
    correct_text: str,
    cause: str,
    explanation: str,
) -> str:
    base_exp = explanation.strip().rstrip(".")
    if cause == "vowel_length":
        return (
            f"「{wrong_text}」 has an incorrect long/short vowel length; "
            f"the correct reading is 「{correct_text}」 ({base_exp})."
        )
    if cause == "kanji_confusion":
        return (
            f"「{wrong_text}」 confuses a similar-looking or different kanji reading; "
            f"here 「{correct_text}」 is required ({base_exp})."
        )
    if cause == "particle_confusion":
        return (
            f"Particle 「{wrong_text}」 marks a different grammatical role in this clause; "
            f"「{correct_text}」 is needed ({base_exp})."
        )
    if cause == "tense_mismatch":
        return (
            f"「{wrong_text}」 does not match the sentence's time reference; "
            f"use 「{correct_text}」 ({base_exp})."
        )
    if cause == "negation_trap":
        return (
            f"「{wrong_text}」 reverses or mismatches the required affirmative/negative polarity; "
            f"「{correct_text}」 fits ({base_exp})."
        )
    if cause == "verb_conjugation":
        return (
            f"「{wrong_text}」 uses the wrong verb/adjective inflection for this pattern; "
            f"「{correct_text}」 is grammatical ({base_exp})."
        )
    if cause == "word_order":
        return (
            f"Placing 「{wrong_text}」 in the ★ slot breaks Japanese modifier/clause order; "
            f"「{correct_text}」 belongs at ★ ({base_exp})."
        )
    if cause == "reading_detail":
        return (
            f"「{wrong_text}」 contradicts or misses a specific condition stated in the text; "
            f"「{correct_text}」 matches all details ({base_exp})."
        )
    if cause == "listening_mishear":
        return (
            f"「{wrong_text}」 is a spoken distractor mentioned or implied in the dialogue; "
            f"「{correct_text}」 is the final confirmed outcome ({base_exp})."
        )
    return (
        f"「{wrong_text}」 does not fit the sentence meaning or collocation; "
        f"「{correct_text}」 is accurate ({base_exp})."
    )


def load_vocab_catalog(repo_root: Path) -> list[dict]:
    vocab_path = repo_root / "curriculum" / "master_vocab.csv"
    rows: list[dict] = []
    seen: set[str] = set()
    with vocab_path.open(encoding="utf-8") as f:
        for r in csv.DictReader(f):
            raw_ja = (r.get("ja") or "").strip()
            clean_ja = re.sub(r"（.*?）|\(.*?\)", "", raw_ja).strip()
            if not clean_ja or clean_ja in seen:
                continue
            seen.add(clean_ja)
            reading = re.sub(r"（.*?）|\(.*?\)", "", (r.get("reading") or "").strip()).strip()
            rows.append(
                {
                    "word_ja": clean_ja,
                    "reading_kana": reading or clean_ja,
                    "meaning_my": (r.get("my") or "").strip(),
                    "pos": (r.get("pos") or "").strip(),
                    "first_seen_in": (r.get("first_seen_in") or "").strip(),
                }
            )
    return rows


def backfill_json_files(repo_root: Path, vocab_catalog: list[dict], *, apply: bool) -> dict[str, int]:
    # Build lookup of content vocab words (len >= 2) to match inside prompts/passages
    searchable_vocab = [
        v["word_ja"]
        for v in vocab_catalog
        if len(v["word_ja"]) >= 2 and not v["word_ja"].startswith("〜")
    ]
    searchable_vocab.sort(key=len, reverse=True)
    word_freq: dict[str, int] = {}

    json_paths = sorted(glob.glob(str(repo_root / "questionbank" / "gen" / "*.json")))
    for path_str in json_paths:
        path = Path(path_str)
        raw = json.loads(path.read_text(encoding="utf-8"))
        questions = raw.get("questions", [])
        for q in questions:
            qid = q["id"]
            category = q["category"]
            ans_order = str(q["answer"])
            correct_text = next(
                c["plainText"] for c in q["choices"] if str(c["order"]) == ans_order
            )
            explanation = q.get("explanation") or ""

            distractor_explanations: dict[str, str] = {}
            error_cause_map: dict[str, str] = {}
            for c in q["choices"]:
                if str(c["order"]) == ans_order:
                    continue
                w_text = c["plainText"]
                cause = classify_error_cause(category, w_text, correct_text)
                error_cause_map[w_text] = cause
                distractor_explanations[w_text] = build_distractor_rationale(
                    category, w_text, correct_text, cause, explanation
                )

            concept_id = GRAMMAR_CONCEPT_MAP.get(qid) or CATEGORY_CONCEPT_MAP.get(
                category, "vocab_context"
            )

            corpus_parts = [
                (q.get("question") or {}).get("plainText") or "",
                (q.get("passage") or {}).get("plainText") or "",
                " ".join(c["plainText"] for c in q["choices"]),
            ]
            corpus = "\n".join(corpus_parts)
            matched_vocab: list[str] = []
            for word in searchable_vocab:
                if word in corpus:
                    matched_vocab.append(word)
                    word_freq[word] = word_freq.get(word, 0) + 1
                    if len(matched_vocab) >= 8:
                        break

            q["distractorExplanations"] = distractor_explanations
            q["errorCauseMap"] = error_cause_map
            q["conceptId"] = concept_id
            q["vocabIds"] = matched_vocab

        if apply:
            staged = path.with_suffix(".json.tmp")
            staged.write_text(json.dumps(raw, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
            staged.replace(path)
        print(f"{len(questions)} questions in {path.name}")
    return word_freq


def seed_mini_lessons(repo_root: Path, client: httpx.Client, base_url: str, api_key: str) -> None:
    headers = {
        "apikey": api_key,
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json",
        "Prefer": "resolution=merge-duplicates,return=minimal",
    }
    lessons: list[dict] = []
    grammar_csv = repo_root / "curriculum" / "master_grammar.csv"
    with grammar_csv.open(encoding="utf-8") as f:
        for r in csv.DictReader(f):
            tag = r["tag"].strip()
            pattern = r["pattern"].strip()
            prereqs = [p.strip() for p in (r.get("prerequisites") or "").split(";") if p.strip()]
            confusions = [c.strip() for c in (r.get("confusions") or "").split(";") if c.strip()]
            ex_ja = (r.get("example_ja") or "").strip()
            ex_my = (r.get("example_my") or "").strip()
            title_en = f"{pattern}"
            title_my = f"သဒ္ဒါပုံစံ: {pattern}"
            confusion_note = (
                f"\n\n**Watch out for confusions with:** `{', '.join(confusions)}`"
                if confusions
                else ""
            )
            body_md_en = (
                f"**Pattern:** `{pattern}`\n\n"
                f"Use this JLPT N5 structure accurately by checking the preceding word class "
                f"(noun, い-adjective, な-adjective, or verb form) and particle role.{confusion_note}"
            )
            body_md_my = (
                f"**ပုံစံ:** `{pattern}`\n\n"
                f"ရှေ့မှ စကားလုံးအမျိုးအစား (နာမ်၊ နာမဝိသေသန၊ ကြိယာပုံစံ) နှင့် ဝိဘတ်အသုံးအနှုန်းကို စစ်ဆေးပြီး မှန်ကန်စွာ အသုံးပြုပါ။"
            )
            examples = (
                [{"ja": ex_ja, "en": pattern, "my": ex_my}]
                if ex_ja
                else []
            )
            lessons.append(
                {
                    "concept_id": tag,
                    "prerequisite_concepts": prereqs,
                    "title_en": title_en,
                    "title_my": title_my,
                    "body_md_en": body_md_en,
                    "body_md_my": body_md_my,
                    "examples_json": examples,
                    "is_published": True,
                }
            )

    # Add skill-level mini-lessons for vocab, reading, and listening concepts
    skill_lessons = [
        (
            "vocab_kanji_reading",
            [],
            "Kanji Reading & Vowel Length Precision",
            "ခန်းဂျိအသံထွက်နှင့် အသံရှည်/တို ခွဲခြားနည်း",
            "Check whether the kanji uses **on'yomi** (compound reading) or **kun'yomi** (standalone reading), and verify long vowels (`おう`/`うう`) vs. short vowels (`お`/`う`) and voiced consonants (`だくてん`).",
            "ခန်းဂျိ၏ အသံရှည်/တို နှင့် အသံပြင်း/ပျော့ ကို သေချာစစ်ဆေးပါ။",
            [{"ja": "この 川は とても きれいです。", "en": "川 = かわ (river)", "my": "川 (かわ) = မြစ်"}],
        ),
        (
            "vocab_orthography",
            ["vocab_kanji_reading"],
            "Hiragana-to-Kanji Orthography",
            "ဟိရဂန မှ ခန်းဂျိ မှန်ကန်စွာ ရွေးချယ်နည်း",
            "Eliminate visually similar kanji by checking stroke radicals (e.g., water `氵`, time/sun `日`, person `亻`) and matching the exact meaning in context.",
            "ဆင်တူခန်းဂျိများ၏ အစိတ်အပိုင်း (Radical) နှင့် အဓိပ္ပာယ်ကို နှိုင်းယှဉ်ရွေးချယ်ပါ။",
            [{"ja": "つくえの したに ねこが います。", "en": "した = 下 (under)", "my": "した = 下 (အောက်)"}],
        ),
        (
            "vocab_context",
            [],
            "Context-Defined Vocabulary & Collocations",
            "ဝါကျအဓိပ္ပာယ်နှင့် လိုက်ဖက်သော ဝေါဟာရရွေးချယ်နည်း",
            "Look at the verb or adjective collocating with the blank (e.g., `でんきを つける`, `くすりを のむ`, `ぼうしを かぶる`) to eliminate mismatched nouns or verbs.",
            "ကွက်လပ်ရှေ့နောက်ရှိ ကြိယာ/နာမ် တွဲဖက်အသုံးအနှုန်းကို ကြည့်၍ ရွေးချယ်ပါ။",
            [{"ja": "へやが くらいですから、でんきを つけます。", "en": "turn on the light", "my": "မီးဖွင့်သည်"}],
        ),
        (
            "vocab_paraphrase",
            ["vocab_context"],
            "Sentence Paraphrasing & Synonym Matching",
            "အဓိပ္ပာယ်တူ ဝါကျပြောင်းလဲဖော်ပြနည်း",
            "Identify the core predicate in the prompt sentence and match its exact meaning, tense, and polarity without adding extra assumptions.",
            "မူရင်းဝါကျ၏ အဓိကအဓိပ္ပာယ်နှင့် အချိန်ကာလ တူညီသော ဝါကျကို ရွေးချယ်ပါ။",
            [{"ja": "あしたは やすみです。＝ しごとが ありません。", "en": "Tomorrow is a day off.", "my": "မနက်ဖြန် အလုပ်နားရက် ဖြစ်သည်။"}],
        ),
        (
            "reading_short_passage",
            [],
            "Short Passage Main Idea & Detail Scan",
            "စာပိုဒ်တို အဓိကအချက်နှင့် အသေးစိတ်ရှာဖွေနည်း",
            "Read the question prompt first so you know what to scan for (who, what, why, when), then verify negations (`〜ませんでした`) in the final two sentences.",
            "မေးခွန်းကို ဦးစွာဖတ်ပြီး စာပိုဒ်ထဲမှ အချက်အလက်နှင့် အငြင်းပုံစံများကို စစ်ဆေးပါ။",
            [],
        ),
        (
            "reading_mid_passage",
            ["reading_short_passage"],
            "Mid-Size Passage Sequence & Cause-Effect",
            "စာပိုဒ်လတ် အကြောင်းအကျိုးနှင့် အစီအစဉ် ဖတ်ရှုနည်း",
            "Track connectors like `ですから` (therefore), `しかし` (however), and `それから` (after that) across paragraphs to avoid half-true distractors.",
            "`ですから` ၊ `しかし` စသည့် စကားဆက်များကို ခြေရာခံပြီး အကြောင်းအကျိုးကို ခွဲခြားပါ။",
            [],
        ),
        (
            "reading_info_retrieval",
            ["reading_short_passage"],
            "Notice & Timetable Information Retrieval",
            "ကြော်ငြာနှင့် အချိန်ဇယား အချက်အလက်ရှာဖွေနည်း",
            "List every constraint from the question (day of week, maximum price, start time, prerequisites) and eliminate rows in the notice one by one.",
            "မေးခွန်းပါ ကန့်သတ်ချက် (နေ့ရက်၊ ဈေးနှုန်း၊ အချိန်) တစ်ခုချင်းစီဖြင့် ဇယားကို တိုက်ဆိုင်စစ်ဆေးပါ။",
            [],
        ),
        (
            "listening_task",
            [],
            "Listening: Task-Based Action Tracking",
            "နားထောင်ခြင်း - လုပ်ဆောင်ရမည့်အချက် ခြေရာခံနည်း",
            "Pay special attention to the speaker's final decision after words like `あ、やっぱり` or `でも`—the first option mentioned is often a distractor.",
            "`やっぱり` ၊ `でも` နောက်ပိုင်းတွင် ပြောသော နောက်ဆုံးဆုံးဖြတ်ချက်ကို အာရုံစိုက်နားထောင်ပါ။",
            [],
        ),
        (
            "listening_keypoints",
            ["listening_task"],
            "Listening: Key Points & Reason Extraction",
            "နားထောင်ခြင်း - အဓိကအချက်နှင့် အကြောင်းရင်း ဖမ်းယူနည်း",
            "Read the 4 printed choices during the pause before the audio starts so you can listen specifically for the reason (`〜から` / `〜ので`).",
            "အသံဖိုင်မစမီ ရွေးချယ်စရာ ၄ ခုကို ကြိုဖတ်ထားပြီး အကြောင်းရင်းကို နားထောင်ပါ။",
            [],
        ),
        (
            "listening_expressions",
            [],
            "Listening: Situational Verbal Expressions",
            "နားထောင်ခြင်း - အခြေအနေအလိုက် ပြောဆိုပုံများ",
            "Check who is speaking (the person marked with the arrow) and whether the situation calls for offering help (`〜ましょうか`), asking permission (`〜てもいいですか`), or greeting.",
            "မြှားပြထားသူ၏ အခြေအနေနှင့် ယဉ်ကျေးမှုအဆင့်အတန်းကို ကြည့်၍ သင့်တော်သော စကားကို ရွေးပါ။",
            [],
        ),
        (
            "listening_quick_response",
            ["listening_expressions"],
            "Listening: Quick Response Matching",
            "နားထောင်ခြင်း - အမေးအဖြေ တုံ့ပြန်မှုရွေးချယ်နည်း",
            "Match the question word (`いつ`, `どこ`, `だれ`, `どうでしたか`) and tense of the first speaker—many distractors echo a word from the prompt with the wrong logic.",
            "ပထမပြောသူ၏ မေးခွန်းစကားလုံးနှင့် အချိန်ကာလကိုက်ညီသော အဖြေကို ရွေးချယ်ပါ။",
            [],
        ),
    ]
    for cid, prereqs, t_en, t_my, b_en, b_my, exs in skill_lessons:
        lessons.append(
            {
                "concept_id": cid,
                "prerequisite_concepts": prereqs,
                "title_en": t_en,
                "title_my": t_my,
                "body_md_en": b_en,
                "body_md_my": b_my,
                "examples_json": exs,
                "is_published": True,
            }
        )

    for i in range(0, len(lessons), 50):
        chunk = lessons[i : i + 50]
        res = client.post(
            f"{base_url}/rest/v1/mini_lessons",
            headers=headers,
            params={"on_conflict": "concept_id"},
            json=chunk,
        )
        res.raise_for_status()
    print(f"Seeded {len(lessons)} mini_lessons into public.mini_lessons")


def seed_vocab_entries(
    vocab_catalog: list[dict],
    word_freq: dict[str, int],
    client: httpx.Client,
    base_url: str,
    api_key: str,
) -> None:
    headers = {
        "apikey": api_key,
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json",
        "Accept-Profile": "questionbank",
        "Content-Profile": "questionbank",
        "Prefer": "resolution=merge-duplicates,return=minimal",
    }
    # Group words sharing the same reading_kana to highlight confusable pairs
    reading_counts: dict[str, int] = {}
    for v in vocab_catalog:
        rk = v["reading_kana"]
        reading_counts[rk] = reading_counts.get(rk, 0) + 1

    entries: list[dict] = []
    for idx, v in enumerate(vocab_catalog):
        word_ja = v["word_ja"]
        rk = v["reading_kana"]
        freq = word_freq.get(word_ja, 0)
        # Exam weight 1-5: higher if seen in mock tests or early lessons
        weight = min(5, 1 + freq + (1 if idx < 350 else 0))
        confusable_group = f"homophone_{rk}" if reading_counts.get(rk, 0) > 1 else None
        pos = v["pos"] or "vocab"
        meaning_my = v["meaning_my"]
        tip_en = (
            f"Reading: {rk} ({pos}). "
            + (
                "Shares reading with another N5 word—watch kanji context."
                if confusable_group
                else "Core JLPT N5 vocabulary item."
            )
        )
        tip_my = f"အသံထွက်: {rk} ({pos}) — JLPT N5 အခြေခံဝေါဟာရ"
        entries.append(
            {
                "word_ja": word_ja,
                "reading_kana": rk,
                "meaning_en": f"{rk} ({pos})",
                "meaning_my": meaning_my,
                "exam_weight": weight,
                "confusable_group_id": confusable_group,
                "memory_tip_en": tip_en,
                "memory_tip_my": tip_my,
                "is_published": True,
            }
        )

    for i in range(0, len(entries), 200):
        chunk = entries[i : i + 200]
        res = client.post(
            f"{base_url}/rest/v1/vocab_entries",
            headers=headers,
            params={"on_conflict": "word_ja"},
            json=chunk,
        )
        res.raise_for_status()
    print(f"Seeded {len(entries)} vocab_entries into questionbank.vocab_entries")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apply", action="store_true", help="Write the backfill and seed the configured project.")
    args = parser.parse_args()
    repo_root = Path(__file__).resolve().parent.parent
    vocab_catalog = load_vocab_catalog(repo_root)
    if not args.apply:
        backfill_json_files(repo_root, vocab_catalog, apply=False)
        return 0

    _load_env_defaults(repo_root)
    base_url, api_key = _resolve_supabase_creds()
    word_freq = backfill_json_files(repo_root, vocab_catalog, apply=True)

    with httpx.Client(timeout=30.0) as client:
        seed_mini_lessons(repo_root, client, base_url, api_key)
        seed_vocab_entries(vocab_catalog, word_freq, client, base_url, api_key)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
