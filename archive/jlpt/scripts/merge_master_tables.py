import csv
import json
import re
from pathlib import Path

# Canonical grammar tag aliases (map learn2/duplicate tags -> canonical tag)
GRAMMAR_ALIAS = {
    "copula_wa_desu_affirmative": "noun_copula_affirmative",
    "copula_ja_nai_desu_negative": "noun_copula_negative",
    "particle_no_modification": "noun_modifier_no_affiliation",
    "particle_mo_also": "inclusive_particle_mo",
    "demonstrative_pronouns_kore_sore_are": "demonstrative_pronouns_kore_sore_are",
    "demonstrative_determiners_kono_sono_ano": "demonstrative_determiners_kono_sono_ano",
    "demonstrative_places_koko_soko_asoko": "demonstrative_places_koko_soko_asoko",
    "invitation_masenka": "polite_invitation_masenka",
    "volitional_polite_mashou": "positive_proposal_mashou",
    "existence_arimasu_imasu": "existence_verbs_imasu_arimasu",
    "spatial_location_nouns": "spatial_position_nouns_with_no",
    "copula_past_deshita": "past_tense_noun_and_na_adjective",
    "adjectives_present_polite": "adjective_predicates_i_and_na",
    "adjectives_past_polite": "past_tense_i_adjective",
    "adjectives_noun_modification": "attributive_adjective_noun_modification",
    "predicates_suki_kirai": "adjectives_of_preference_ability_ga",
    "verb_te_form_conjugation": "verb_groups_and_te_form_conjugation",
    "polite_request_te_kudasai": "polite_request_te_kudasai",
    "permission_te_mo_ii_desu": "permission_te_mo_ii_desu",
    "prohibition_te_wa_ikemasen": "prohibition_te_wa_ikemasen",
    "conjunction_kara_because": "causal_conjunction_kara",
    "causal_clause_kara_explanation": "causal_conjunction_kara",
    "progressive_te_iru_action": "progressive_and_state_te_imasu",
    "resultant_state_te_iru": "progressive_and_state_te_imasu",
    "purpose_of_movement_stem_ni_iku": "purpose_of_movement_ni",
    "negative_request_naide_kudasai": "negative_request_naide_kudasai",
    "relative_clause_noun_modification": "noun_modification_plain_clause",
    "comparative_two_items_houga_yori": "comparative_yori_than",
    "superlative_three_or_more_ichiban": "superlative_question_ichiban",
    "pronominal_no_one": "nominalizer_no_pronoun_substitute",
    "desire_verb_stem_tai": "desire_for_action_v_tai",
    "representative_actions_tari_suru": "representative_actions_tari_shimasu",
    "past_experience_ta_koto_ga_aru": "past_experience_ta_koto_ga_arimasu",
    "particle_ya_non_exhaustive_list": "non_exhaustive_listing_particle_ya",
    "particle_de_means_instrument": "means_tool_language_particle_de",
    "quoted_thought_to_omoimasu": "opinion_and_quote_to_omoimasu_iimasu",
    "quoted_hearsay_to_itte_imashita": "opinion_and_quote_to_omoimasu_iimasu",
    "change_of_state_adjectives_naru": "change_of_state_narimasu",
    "obligation_nakereba_ikemasen": "obligation_nakereba_narimasen",
    "time_references_particle_ni": "time_particle_ni_with_verbs",
    "verb_past_polite_mashita": "polite_verb_conjugation_masu_tenses",
    "verb_conjugation_present_polite": "polite_verb_conjugation_masu_tenses",
    "verb_present_habitual_future": "polite_verb_conjugation_masu_tenses",
}

# Standard ~103 JLPT N5 Kanji set
N5_KANJI = set(
    "一二三四五六七八九十百千万上下左右中大小長高安新古多早"
    "日月火水木金土年時分半毎何今週午前後"
    "人男女父母子友名国語見聞書読話言立行来帰出入休食飲買"
    "学校先生電車駅道社店銀病院家部屋外門"
    "山川田天気雨雪花木空白赤青黒"
)

def load_all_lessons():
    lessons = []
    for book, max_n in [("learn1", 25), ("learn2", 12)]:
        for i in range(1, max_n + 1):
            p = Path(f"extracts/learning/{book}_{i}.json")
            lessons.append(json.loads(p.read_text(encoding="utf-8")))
    return lessons

def norm_ja(ja):
    s = re.sub(r'[［\[][^］\]]*[］\]]', '', ja)
    s = re.sub(r'[（(][^）)]*[）)]', '', s)
    return s.strip().replace('〜', '').replace('・', '')

def merge_grammar(lessons):
    merged = {}
    for les in lessons:
        src = f"{les['book']}:L{les['lesson']:02d}"
        beyond = set(les.get("beyond_n5", []))
        b_notes = les.get("burmese_difficulty_notes", [])
        for g in les["grammar"]:
            raw_tag = g["tag"]
            tag = GRAMMAR_ALIAS.get(raw_tag, raw_tag)
            is_beyond = (raw_tag in beyond) or (tag in beyond)
            if tag not in merged:
                merged[tag] = {
                    "tag": tag,
                    "pattern": g["pattern"],
                    "use": g["use"],
                    "sources": [src],
                    "prerequisites": list(g.get("prerequisites", [])),
                    "confusions": list(g.get("common_confusions", [])),
                    "burmese_difficulty": list(b_notes[:2]),
                    "in_n5": "no" if is_beyond else "yes",
                    "notes": [] if not is_beyond else ["Flagged in beyond_n5"]
                }
            else:
                m = merged[tag]
                if src not in m["sources"]:
                    m["sources"].append(src)
                for pre in g.get("prerequisites", []):
                    pre_c = GRAMMAR_ALIAS.get(pre, pre)
                    if pre_c not in m["prerequisites"] and pre_c != tag:
                        m["prerequisites"].append(pre_c)
                for c in g.get("common_confusions", []):
                    if c not in m["confusions"]:
                        m["confusions"].append(c)
                if is_beyond and m["in_n5"] == "yes":
                    m["in_n5"] = "borderline"
                    m["notes"].append("Marked beyond_n5 in one source")
    return list(merged.values())

def merge_vocab(lessons):
    merged = {}
    for les in lessons:
        book = les["book"]
        src = f"{book}:L{les['lesson']:02d}"
        for v in les["vocabulary"]:
            ja = v["ja"].strip()
            reading = v["reading"].strip()
            my = v["my"].strip()
            pos = v["pos"].strip()
            key = (norm_ja(reading), norm_ja(ja))
            if not key[0] and not key[1]:
                continue
            if key not in merged:
                merged[key] = {
                    "ja": ja,
                    "reading": reading,
                    "my_by_book": {book: my},
                    "pos": pos,
                    "first_seen_in": src,
                    "all_sources": [src],
                    "jlpt_level_guess": "N5" if les["lesson"] <= 20 else "borderline",
                    "notes": []
                }
            else:
                m = merged[key]
                if src not in m["all_sources"]:
                    m["all_sources"].append(src)
                if book not in m["my_by_book"]:
                    m["my_by_book"][book] = my
                elif my not in m["my_by_book"][book]:
                    m["my_by_book"][book] += f" / {my}"
    rows = []
    gloss_diffs = 0
    for m in merged.values():
        books = m["my_by_book"]
        if "learn1" in books and "learn2" in books:
            my1, my2 = books["learn1"], books["learn2"]
            if my1 != my2:
                my_out = f"learn1: {my1} | learn2: {my2}"
                m["notes"].append("gloss_diff_flagged")
                gloss_diffs += 1
            else:
                my_out = my1
        else:
            my_out = next(iter(books.values()))
        rows.append({
            "ja": m["ja"],
            "reading": m["reading"],
            "my": my_out,
            "pos": m["pos"],
            "first_seen_in": m["first_seen_in"],
            "jlpt_level_guess": m["jlpt_level_guess"],
            "notes": "; ".join(m["notes"])
        })
    return rows, gloss_diffs

def merge_kanji(lessons):
    merged = {}
    for les in lessons:
        src = f"{les['book']}:L{les['lesson']:02d}"
        for k in les["kanji"]:
            ch = k["char"].strip()
            if not ch or ch == "None":
                continue
            # Handle multi-char entries if any, split or keep single char
            for c in list(ch):
                if c not in merged:
                    lvl = "N5" if c in N5_KANJI else "borderline"
                    merged[c] = {
                        "char": c,
                        "readings": list(k.get("readings", [])),
                        "first_seen_in": src,
                        "jlpt_level_guess": lvl,
                        "notes": "Core N5 kanji" if lvl == "N5" else "Introduced in textbook vocabulary; verify N5 necessity"
                    }
                else:
                    for r in k.get("readings", []):
                        if r not in merged[c]["readings"]:
                            merged[c]["readings"].append(r)
    return list(merged.values())

lessons = load_all_lessons()
g_rows = merge_grammar(lessons)
v_rows, gloss_diffs = merge_vocab(lessons)
k_rows = merge_kanji(lessons)

with open("curriculum/master_grammar.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=["tag","pattern","use","source_book_lessons","prerequisites","confusions","burmese_difficulty","in_n5","notes"])
    w.writeheader()
    for g in g_rows:
        w.writerow({
            "tag": g["tag"],
            "pattern": g["pattern"],
            "use": g["use"],
            "source_book_lessons": "; ".join(g["sources"]),
            "prerequisites": "; ".join(g["prerequisites"]),
            "confusions": "; ".join(g["confusions"]),
            "burmese_difficulty": "; ".join(g["burmese_difficulty"]),
            "in_n5": g["in_n5"],
            "notes": "; ".join(g["notes"])
        })

with open("curriculum/master_vocab.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=["ja","reading","my","pos","first_seen_in","jlpt_level_guess","notes"])
    w.writeheader()
    w.writerows(v_rows)

with open("curriculum/master_kanji.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=["char","readings","first_seen_in","jlpt_level_guess","notes"])
    w.writeheader()
    for k in k_rows:
        w.writerow({
            "char": k["char"],
            "readings": "; ".join(k["readings"]),
            "first_seen_in": k["first_seen_in"],
            "jlpt_level_guess": k["jlpt_level_guess"],
            "notes": k["notes"]
        })

print(f"Merged: grammar={len(g_rows)}, vocab={len(v_rows)} (gloss_diffs={gloss_diffs}), kanji={len(k_rows)}")
