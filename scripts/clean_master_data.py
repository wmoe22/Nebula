import csv
import os
import stat
from tempfile import NamedTemporaryFile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def load_csv(path):
    with open(path, encoding="utf-8") as f:
        reader = csv.DictReader(f)
        return list(reader), reader.fieldnames


def save_csv(path, rows, fieldnames):
    temporary = None
    try:
        with NamedTemporaryFile(
            mode="w", dir=path.parent, newline="", encoding="utf-8", delete=False
        ) as f:
            temporary = Path(f.name)
            writer = csv.DictWriter(f, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(rows)
        os.chmod(temporary, stat.S_IMODE(path.stat().st_mode))
        temporary.replace(path)
    finally:
        if temporary is not None:
            temporary.unlink(missing_ok=True)


def dedup_slash_senses(text):
    parts = [p.strip() for p in text.split(" / ") if p.strip()]
    seen = []
    for p in parts:
        if p not in seen:
            seen.append(p)
    return " / ".join(seen)


VOCAB_OVERRIDES = {
    ("多分", "たぶん"): "ဖြစ်နိုင်ခြေရှိသည် / 〜လောက် (ပြည့်စုံစွာ မသေချာသေး)",
    ("いい（よい）", "いい（よい）"): "ကောင်းသော",
    ("おとうと", "おとうと"): "ညီ / မောင်",
    ("早い", "はやい"): "စောသော / မြန်သော",
    ("〜さん", "〜さん"): "ဦး〜၊ ဒေါ်〜၊ ကို〜၊ မ〜 (ယဉ်ကျေးမှုခေါ်ဝေါ်ပုံ)",
    ("いくら", "いくら"): "ဘယ်လောက်လဲ (ဈေးနှုန်း)",
    ("お茶", "おちゃ"): "လက်ဖက်ရည်ကြမ်း၊ ရေနွေးကြမ်း",
    ("こちら", "こちら"): "ဒီဘက် / ဒီပုဂ္ဂိုလ် (ယဉ်ကျေးသောအသုံး)",
    ("どちら", "どちら"): "ဘယ်ဘက်လဲ / ဘယ်တစ်ခုလဲ",
    ("〜から", "〜から"): "〜က / 〜မှ / 〜သောကြောင့်",
    ("あります", "あります"): "ရှိသည် (သက်မဲ့အရာဝတ္ထု)",
    ("入ります", "はいります"): "ဝင်သည်",
    ("出ます", "でます"): "ထွက်သည်",
}

SENTENCE_ITEMS = {
    "日本の生活に慣れましたか",
    "信号を右へ曲がってください",
    "国へ帰るの？",
    "どうするの？",
    "どうしようかな",
    "見ないと……",
    "［〜、］もう一杯いかがですか",
    "一緒にいかがですか",
    "［〜は］ちょっと……",
    "おなかがすきました",
    "おなかがいっぱいです",
    "のどが渇きました",
    "ご注文は？",
    "［少々］お待ちください",
    "［いいえ、］まだまだです",
    "お引き出しですか",
    "どうしましたか",
    "〜でも飲みませんか",
}

CORE_N5_L21_L25 = {
    "思います",
    "言います",
    "アニメ",
    "マンガ",
    "ニュース",
    "最近",
    "本当に",
    "帽子",
    "眼鏡",
    "セーター",
    "コート",
    "道",
    "橋",
    "建物",
    "誕生日",
    "生まれます",
    "全部",
    "着きます",
}

NEW_VOCAB_ITEMS = [
    {"ja": "どの〜", "reading": "どの〜", "my": "ဘယ်〜လဲ (နာမ်တွဲ)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "一", "reading": "いち", "my": "တစ် (၁)", "pos": "number", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "二", "reading": "に", "my": "နှစ် (၂)", "pos": "number", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "三", "reading": "さん", "my": "သုံး (၃)", "pos": "number", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "四", "reading": "よん／し", "my": "လေး (၄)", "pos": "number", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "五", "reading": "ご", "my": "ငါး (၅)", "pos": "number", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "六", "reading": "ろく", "my": "ခြောက် (၆)", "pos": "number", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "七", "reading": "なな／しち", "my": "ခုနစ် (၇)", "pos": "number", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "八", "reading": "はち", "my": "ရှစ် (၈)", "pos": "number", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "九", "reading": "きゅう／く", "my": "ကိုး (၉)", "pos": "number", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "十", "reading": "じゅう", "my": "တစ်ဆယ် (၁၀)", "pos": "number", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "一月", "reading": "いちがつ", "my": "ဇန်နဝါရီလ (၁ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "二月", "reading": "にがつ", "my": "ဖေဖော်ဝါရီလ (၂ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "三月", "reading": "さんがつ", "my": "မတ်လ (၃ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "四月", "reading": "しがつ", "my": "ဧပြီလ (၄ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "五月", "reading": "ごがつ", "my": "မေလ (၅ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "六月", "reading": "ろくがつ", "my": "ဇွန်လ (၆ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "七月", "reading": "しちがつ", "my": "ဇူလိုင်လ (၇ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "八月", "reading": "はちがつ", "my": "ဩဂုတ်လ (၈ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "九月", "reading": "くがつ", "my": "စက်တင်ဘာလ (၉ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "十月", "reading": "じゅうがつ", "my": "အောက်တိုဘာလ (၁၀ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "十一月", "reading": "じゅういちがつ", "my": "နိုဝင်ဘာလ (၁၁ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "十二月", "reading": "じゅうにがつ", "my": "ဒီဇင်ဘာလ (၁၂ လပိုင်း)", "pos": "noun", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "〜本", "reading": "〜ほん", "my": "〜ချောင်း (ရှည်လျားသောအရာရေတွက်ပုံ)", "pos": "counter", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "〜冊", "reading": "〜さつ", "my": "〜အုပ် (စာအုပ်ရေတွက်ပုံ)", "pos": "counter", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "〜匹", "reading": "〜ひき", "my": "〜ကောင် (တိရစ္ဆာန်ငယ်ရေတွက်ပုံ)", "pos": "counter", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
    {"ja": "〜杯", "reading": "〜はい", "my": "〜ခွက် (ခွက်/ပန်းကန်လုံးရေတွက်ပုံ)", "pos": "counter", "first_seen_in": "n5_core_addition", "jlpt_level_guess": "N5", "notes": "n5_gap_fill"},
]


def clean_vocab():
    path = ROOT / "curriculum" / "master_vocab.csv"
    rows, fieldnames = load_csv(path)
    existing_keys = set()

    for r in rows:
        key = (r["ja"], r["reading"])
        existing_keys.add(key)

        if key in VOCAB_OVERRIDES:
            r["my"] = VOCAB_OVERRIDES[key]
            if r["notes"] == "gloss_diff_flagged":
                r["notes"] = "resolved_gloss_diff"
        elif r["notes"] == "gloss_diff_flagged":
            raw = r["my"]
            l1, l2 = "", ""
            if " | " in raw:
                parts = raw.split(" | ", 1)
                l1 = parts[0].replace("learn1: ", "").strip()
                l2 = parts[1].replace("learn2: ", "").strip()
            else:
                l1 = raw.replace("learn1: ", "").replace("learn2: ", "").strip()
            # Prefer shorter/cleaner gloss when learn1 has heavy parentheticals
            chosen = l2 if (l2 and len(l2) < len(l1)) else (l1 or l2)
            r["my"] = dedup_slash_senses(chosen)
            r["notes"] = "resolved_gloss_diff"
        else:
            r["my"] = dedup_slash_senses(r["my"])

        if r["ja"] in SENTENCE_ITEMS:
            r["notes"] = "sentence_item"

        if r["ja"] in CORE_N5_L21_L25 and r["jlpt_level_guess"] == "borderline":
            r["jlpt_level_guess"] = "N5"

    added = 0
    for item in NEW_VOCAB_ITEMS:
        if (item["ja"], item["reading"]) not in existing_keys:
            rows.append(item)
            existing_keys.add((item["ja"], item["reading"]))
            added += 1

    save_csv(path, rows, fieldnames)
    print(f"Cleaned master_vocab.csv: {len(rows)} rows (added {added} N5 items)")


CORE_N5_KANJI_PROMOTE = set("私本円手足目耳口東西南北少間会")


def clean_kanji():
    path = ROOT / "curriculum" / "master_kanji.csv"
    rows, fieldnames = load_csv(path)
    promoted = 0
    for r in rows:
        if r["char"] in CORE_N5_KANJI_PROMOTE and r["jlpt_level_guess"] != "N5":
            r["jlpt_level_guess"] = "N5"
            r["notes"] = "Core N5 kanji"
            promoted += 1
    save_csv(path, rows, fieldnames)
    print(f"Cleaned master_kanji.csv: {len(rows)} rows (promoted {promoted} to N5)")


NEW_GRAMMAR_ROWS = [
    {
        "tag": "numbers_basic",
        "pattern": "いち、に、さん… ひゃく、せん、まん",
        "use": "Count and read numbers from 1 to 10,000 including sound shifts (sanbyaku, roppyaku, happyaku, sanzen, hassen).",
        "source_book_lessons": "n5_core_addition",
        "prerequisites": "",
        "confusions": "Mixing yon/shi (4), nana/shichi (7), and kyuu/ku (9) in counting vs time/months.",
        "burmese_difficulty": "Zero-hundreds/ten-thousands grouping differs from Burmese (သောင်း = 10,000 matches 万, but sound shifts on 300/600/800/3000/8000 must be memorized).",
        "in_n5": "N5",
        "notes": "Added for foundational number literacy before prices and time",
    },
    {
        "tag": "price_question_ikura_desu_ka",
        "pattern": "Noun は いくらですか / 〜円です",
        "use": "Ask how much an item costs and state prices using 〜円 (えん).",
        "source_book_lessons": "n5_core_addition",
        "prerequisites": "numbers_basic; question_particle_ka",
        "confusions": "Using なん instead of いくら for prices, or omitting です in polite requests.",
        "burmese_difficulty": "Distinguishing いくら (how much money) from いくつ (how many objects).",
        "in_n5": "N5",
        "notes": "Added to match U2_L04 shopping Can-do goal",
    },
    {
        "tag": "months_and_dates_gatsu_nichi",
        "pattern": "〜月 (がつ) / 〜日 (にち・か)",
        "use": "Name the 12 months and irregular Japanese calendar dates (ついたち through とおか, はつか).",
        "source_book_lessons": "n5_core_addition",
        "prerequisites": "numbers_basic",
        "confusions": "Using よんがつ/なながつ/きゅうがつ instead of しがつ/しちがつ/くがつ.",
        "burmese_difficulty": "Japanese switches between native kun-yomi counters (1-10, 14, 20, 24) and Sino-Japanese 〜にち for dates.",
        "in_n5": "N5",
        "notes": "Added for N5 calendar coverage",
    },
    {
        "tag": "counters_hon_satsu_hiki_hai",
        "pattern": "Number + 〜本 / 〜冊 / 〜匹 / 〜杯",
        "use": "Count long cylindrical items, books, small animals, and cups/glasses with sound-change rules.",
        "source_book_lessons": "n5_core_addition",
        "prerequisites": "numbers_basic; quantifier_placement_before_verb",
        "confusions": "Applying the same sound shifts across h-counters (ほん/ひき/はい) vs s-counter (さつ).",
        "burmese_difficulty": "Similar to Burmese classifiers (ချောင်း, အုပ်, ကောင်, ခွက်), but Japanese triggers rendaku/sokuon sound shifts on 1, 3, 6, 8, 10.",
        "in_n5": "N5",
        "notes": "Added for N5 counter coverage",
    },
]

PREREQ_REMAP = {
    "adjectives_present": "adjective_predicates_i_and_na",
    "adjective_predicate_nonpast": "adjective_predicates_i_and_na",
    "i_adjective_nonpast": "adjective_predicates_i_and_na",
    "adjective_past_negative": "past_tense_i_adjective",
    "adjective_te_form": "adjective_noun_te_form_joining",
    "motion_verbs_particles": "destination_particle_e_motion_verbs",
    "movement_verbs_e": "destination_particle_e_motion_verbs",
    "motion_particles_e_ni": "destination_particle_e_motion_verbs",
    "verb_masu_form": "polite_verb_conjugation_masu_tenses",
    "polite_verb_masu_form": "polite_verb_conjugation_masu_tenses",
    "verb_conjugation_present_polite": "polite_verb_conjugation_masu_tenses",
    "verb_present_habitual_future": "polite_verb_conjugation_masu_tenses",
    "te_form_kudasai": "polite_request_te_kudasai",
    "verb_dictionary_form": "verb_dictionary_form_conjugation",
    "verb_nai_form": "verb_nai_form_conjugation",
    "verb_ta_form": "verb_ta_form_conjugation",
    "te_form": "verb_groups_and_te_form_conjugation",
    "verb_te_form": "verb_groups_and_te_form_conjugation",
    "verb_te_form_conjugation": "verb_groups_and_te_form_conjugation",
    "existence_ni_arimasu": "existence_verbs_imasu_arimasu",
    "invitation_masenka": "polite_invitation_masenka",
    "volitional_polite_mashou": "positive_proposal_mashou",
    "verb_te_imasu_state": "present_progressive_te_imasu",
    "progressive_te_iru_action": "present_progressive_te_imasu",
    "giving_receiving_agemasu_moraimasu": "giving_verbs_recipient_particle_ni",
    "particle_no_modification": "noun_modifier_no_affiliation",
    "copula_wa_desu_affirmative": "noun_copula_affirmative",
    "particle_mo_also": "inclusive_particle_mo",
    "time_references_particle_ni": "time_particle_ni_with_verbs",
    "quoted_thought_to_omoimasu": "opinion_and_quote_to_omoimasu_iimasu",
    "quoted_hearsay_to_itte_imashita": "direct_and_indirect_quotation_to_iimashita",
    "causal_clause_kara_explanation": "causal_conjunction_kara",
}

# Tags that legitimately keep each repeated burmese_difficulty note
PRIMARY_BD_OWNER = {
    "Reading は as wa in topic": "noun_copula_affirmative",
    "Separating standalone これ/それ/あれ": "demonstrative_pronouns_kore_sore_are",
    "Using どこ or polite どちら": "interrogative_place_doko_dochira",
    "Mastering irregular sound shifts on 〜分": "telling_time_ima_ji_fun_desu",
    "Reading the directional particle へ as e": "destination_particle_e_motion_verbs",
    "Pronouncing the particle を as o": "direct_object_particle_o",
    "Avoiding あげます for inward gifts": "giving_verbs_recipient_particle_ni",
    "Treating きれい as an い-adjective": "adjective_predicates_i_and_na",
    "Using を instead of が with 好き": "adjectives_of_preference_ability_ga",
    "Separating います for humans": "existence_verbs_imasu_arimasu",
    "Placing counters adverbially": "quantifier_placement_before_verb",
    "Avoiding double past marking": "past_tense_i_adjective",
    "Restricting ほしい and 〜たい": "desire_for_object_noun_ga_hoshii",
    "Memorizing the five Group I": "verb_groups_and_te_form_conjugation",
    "Reading は as wa inside 〜てはいけません": "prohibition_te_wa_ikemasen",
    "Pairing に with boarding": "landing_point_particle_ni",
    "Shifting standalone い stems": "verb_nai_form_conjugation",
    "Inserting nominalizer こと": "expressing_ability_koto_ga_dekimasu",
    "Separating general life experience": "past_experience_ta_koto_ga_arimasu",
    "Knowing when だ is required": "polite_vs_plain_form_paradigm",
    "Retaining だ before と": "expressing_opinion_to_omoimasu",
    "Replacing は with が for the subject inside": "noun_modification_by_plain_clauses",
    "Choosing dictionary form versus た-form": "temporal_clause_toki",
    "Choosing between 〜てくれます": "favor_done_for_speaker_te_kuremasu",
    "Forming 〜たら from plain past": "conditional_tara_hypothetical_and_temporal",
    "Using このひと or こちら": "question_word_dare_no",
    "Recognizing that 帰る conjugates": "particles_o_de_ni_e",
    "Splitting existence between": "particle_mo_combining",
    "Remembering the irregular te-form 行って": "te_form_sequential_actions",
    "Recognizing that state-change verbs": "progressive_and_state_te_imasu",
    "Forming irregular plain negatives": "short_forms_present_plain",
    "Answering もう〜ましたか": "aspect_mou_mashita_mada_teimasen",
    "Selecting どちら for two-way": "intention_tsumori_da",
    "Inserting な on present affirmative": "explanatory_predicate_n_desu",
}


def clean_grammar():
    path = ROOT / "curriculum" / "master_grammar.csv"
    rows, fieldnames = load_csv(path)
    existing_tags = {r["tag"] for r in rows}

    for nr in NEW_GRAMMAR_ROWS:
        if nr["tag"] not in existing_tags:
            rows.append(nr)
            existing_tags.add(nr["tag"])

    seen_bd = {}
    for r in rows:
        # Remap prerequisites
        raw_prereqs = [p.strip() for p in r["prerequisites"].split(";") if p.strip()]
        new_prereqs = []
        for p in raw_prereqs:
            mapped = PREREQ_REMAP.get(p, p)
            if mapped == r["tag"]:
                continue
            if mapped not in new_prereqs:
                new_prereqs.append(mapped)

        # Fix causal_conjunction_kara depending on U9 plain forms
        if r["tag"] == "causal_conjunction_kara":
            new_prereqs = [p for p in new_prereqs if p != "short_forms_present_plain"]
        # Existence (U5) precedes stative possession/ability (U6)
        if r["tag"] == "existence_verbs_imasu_arimasu":
            new_prereqs = [p for p in new_prereqs if p != "stative_verbs_arimasu_wakarimasu_ga"]
        # ない-form patterns (U8) depend on verb_nai_form_conjugation, not full plain paradigm (U9)
        if r["tag"] in ("negative_request_naide_kudasai", "obligation_nakereba_narimasen"):
            new_prereqs = [p for p in new_prereqs if p != "short_forms_present_plain"]
            if "verb_nai_form_conjugation" not in new_prereqs:
                new_prereqs.append("verb_nai_form_conjugation")
        # た-form patterns (U9_L02) depend on verb_ta_form_conjugation, not full plain past (U9_L04)
        if r["tag"] in ("past_experience_ta_koto_ga_arimasu", "representative_actions_tari_shimasu"):
            new_prereqs = [p for p in new_prereqs if p != "short_forms_past_plain"]
            if "verb_ta_form_conjugation" not in new_prereqs:
                new_prereqs.append("verb_ta_form_conjugation")

        r["prerequisites"] = "; ".join(new_prereqs)

        # Deduplicate copy-pasted burmese_difficulty blocks
        bd = r["burmese_difficulty"].strip()
        if bd:
            owner = None
            for prefix, owner_tag in PRIMARY_BD_OWNER.items():
                if bd.startswith(prefix):
                    owner = owner_tag
                    break
            if owner and r["tag"] != owner:
                r["burmese_difficulty"] = ""
            elif bd in seen_bd:
                r["burmese_difficulty"] = ""
            else:
                seen_bd[bd] = r["tag"]

    save_csv(path, rows, fieldnames)
    print(f"Cleaned master_grammar.csv: {len(rows)} rows")


if __name__ == "__main__":
    clean_vocab()
    clean_kanji()
    clean_grammar()
