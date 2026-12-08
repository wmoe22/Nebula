import csv
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def load_csv(path):
    with open(path, encoding="utf-8") as f:
        return list(csv.DictReader(f))


grammar_rows = load_csv(ROOT / "curriculum" / "master_grammar.csv")
vocab_rows = load_csv(ROOT / "curriculum" / "master_vocab.csv")
kanji_rows = load_csv(ROOT / "curriculum" / "master_kanji.csv")

grammar_by_tag = {r["tag"]: r for r in grammar_rows}
n5_kanji_map = {r["char"]: r for r in kanji_rows if r["jlpt_level_guess"] == "N5"}

SCRIPT_TEMPLATE = [
    "burmese_sound_contrast",
    "character_recognition",
    "audio_discrimination",
    "word_reading_match",
    "mixed_review",
    "mini_quiz",
]

STANDARD_TEMPLATE = [
    "short_burmese_contrast",
    "recognition",
    "fill_in",
    "production_reorder",
    "mixed_review",
    "mini_quiz",
]

# 11 Units (U0 Script-First + U1-U9 Core N5 + U10 N5-to-N4 Bridge & Exam Prep)
UNITS = [
    {
        "id": "U0",
        "order": 0,
        "title_ja": "ひらがな・カタカナ",
        "title_en": "Script-First Foundation: Hiragana & Katakana",
        "title_my_draft": "အခြေခံ ဟိရာဂါနနှင့် ခါတာခါန စာလုံးများ",
        "can_do_goal": "Read and distinguish all basic Hiragana, Katakana, voiced sounds, contracted syllables, geminates, and long vowels.",
        "prerequisites": [],
        "lessons": [
            {
                "id": "U0_L01",
                "title_ja": "ひらがな１（あ行〜な行）",
                "title_my_draft": "ဟိရာဂါန အခြေခံ (あ မှ な အတန်း)",
                "grammar_tags": [],
                "script_targets": ["あいうえお", "かきくけこ", "さしすせそ", "たちつてと", "なにぬねの"],
                "keywords": ["あい", "いえ", "うえ", "あさ", "いぬ", "ねこ", "にく", "すし", "あおい", "いす", "かさ"],
                "can_do_goal": "Recognize and read the first 25 Hiragana characters (a-row through na-row) in kana-only words.",
                "estimated_minutes": 5,
            },
            {
                "id": "U0_L02",
                "title_ja": "ひらがな２（は行〜ん）",
                "title_my_draft": "ဟိရာဂါန အခြေခံ (は မှ ん အတန်း)",
                "grammar_tags": [],
                "script_targets": ["はひふへほ", "まみむめも", "やゆよ", "らりるれろ", "わをん"],
                "keywords": ["はな", "ほん", "やま", "ゆき", "わたし", "はは", "もり", "くるま", "さくら", "ひる"],
                "can_do_goal": "Read the remaining 21 basic Hiragana characters (ha-row through n) in kana-only words.",
                "estimated_minutes": 5,
            },
            {
                "id": "U0_L03",
                "title_ja": "濁音・半濁音",
                "title_my_draft": "အသံပြင်း (゛) နှင့် တစ်ဝက်အသံပြင်း (゜)",
                "grammar_tags": [],
                "script_targets": ["がぎぐげご", "ざじずぜぞ", "だぢづでど", "ばびぶべぼ", "ぱぴぷぺぽ"],
                "keywords": ["みず", "ごはん", "かばん", "でんわ", "ともだち", "りんご", "えいが", "てがみ", "げんき", "ばんごう"],
                "can_do_goal": "Distinguish voiced dakuten and handakuten syllables from unvoiced Hiragana.",
                "estimated_minutes": 5,
            },
            {
                "id": "U0_L04",
                "title_ja": "拗音・促音・長音・助詞",
                "title_my_draft": "ပေါင်းစပ်သံ၊ အသံရပ်၊ သရရှည်နှင့် အမှုန်အသံထွက်",
                "grammar_tags": [],
                "script_targets": ["きゃきゅきょ", "しゃしゅしょ", "ちゃちゅちょ", "っ", "長音", "は(wa)・を(o)・へ(e)"],
                "keywords": ["きょう", "きょねん", "しゃしん", "びょういん", "きって", "ざっし", "がっこう", "おとうさん", "おかあさん", "せんせい"],
                "can_do_goal": "Decode contracted yoon, double consonant small tsu, long vowels, and particle readings (wa, o, e).",
                "estimated_minutes": 5,
            },
            {
                "id": "U0_L05",
                "title_ja": "カタカナ１（基本46文字）",
                "title_my_draft": "ခါတာခါန အခြေခံ (၄၆ လုံး)",
                "grammar_tags": [],
                "script_targets": ["アイウエオ", "カキクケコ", "サシスセソ", "タチツテト", "ナニヌネノ", "ハヒフヘホ", "マミムメモ", "ヤユヨ", "ラリルレロ", "ワヲン"],
                "keywords": ["カメラ", "コーヒー", "ホテル", "レストラン", "クラス", "シャツ", "ネクタイ", "トイレ", "メモ", "ノート"],
                "can_do_goal": "Read basic Katakana characters and prolonged sound mark in common loanwords.",
                "estimated_minutes": 5,
            },
            {
                "id": "U0_L06",
                "title_ja": "カタカナ２（濁音・拗音・識別チェック）",
                "title_my_draft": "ခါတာခါန အသံပြင်းနှင့် ဆင်တူစာလုံး ခွဲခြားခြင်း",
                "grammar_tags": [],
                "script_targets": ["ガ〜ポ", "キャ〜ピョ", "シ/ツ", "ソ/ン", "し/ち/つ"],
                "keywords": ["テレビ", "パソコン", "バス", "タクシー", "パン", "ジュース", "サッカー", "スポーツ", "ベッド", "パーティー"],
                "can_do_goal": "Read voiced/contracted Katakana and pass the confusable kana checkpoint.",
                "estimated_minutes": 5,
                "checkpoint": "CP1_KANA",
            },
        ],
    },
    {
        "id": "U1",
        "order": 1,
        "title_ja": "はじめまして・自己紹介",
        "title_en": "Introducing Yourself & Basic Identity",
        "title_my_draft": "မိတ်ဆက်ခြင်းနှင့် မိမိအကြောင်း ပြောဆိုခြင်း",
        "can_do_goal": "Introduce yourself, state names, nationalities, and roles, and ask simple yes/no identity questions.",
        "prerequisites": ["U0"],
        "lessons": [
            {
                "id": "U1_L01",
                "title_ja": "わたしは〜です",
                "title_my_draft": "ကျွန်တော်/ကျွန်မသည် 〜 ဖြစ်ပါသည်",
                "grammar_tags": ["noun_copula_affirmative", "honorific_suffixes_san_chan"],
                "keywords": ["私", "先生", "学生", "会社員", "銀行員", "医者", "日本", "にほんじん", "〜さん", "初めまして"],
                "can_do_goal": "State your name, nationality, and occupation politely using Noun1 は Noun2 です.",
                "estimated_minutes": 4,
            },
            {
                "id": "U1_L02",
                "title_ja": "〜じゃありません・〜ですか",
                "title_my_draft": "အငြင်းဝါကျနှင့် အမေးဝါကျများ",
                "grammar_tags": ["noun_copula_negative", "question_particle_ka"],
                "keywords": ["あなた", "あの人", "教師", "研究者", "はい", "いいえ", "だれ", "お名前は", "失礼ですが", "どうぞよろしくお願いします"],
                "can_do_goal": "Negate noun statements and ask polite yes/no or who-questions without changing word order.",
                "estimated_minutes": 4,
            },
            {
                "id": "U1_L03",
                "title_ja": "〜も・〜の〜",
                "title_my_draft": "「လည်း」နှင့် ပိုင်ဆိုင်/သက်ဆိုင်မှုပြ「の」",
                "grammar_tags": ["inclusive_particle_mo", "noun_modifier_no_affiliation"],
                "keywords": ["大学", "病院", "社員", "ともだち", "アメリカ", "イギリス", "韓国", "中国", "タイ", "〜歳"],
                "can_do_goal": "Include yourself or others with も and state institutional affiliation with の.",
                "estimated_minutes": 4,
            },
            {
                "id": "U1_L04",
                "title_ja": "語順と〜ね・〜よ",
                "title_my_draft": "ဂျပန်ဝါကျတည်ဆောက်ပုံနှင့် 〜ね / 〜よ",
                "grammar_tags": ["japanese_word_order_sov", "sentence_final_particles_ne_yo"],
                "keywords": ["名前", "国", "仕事", "会社", "日本語", "英語", "同じ", "そう", "わかりました", "ありがとう"],
                "can_do_goal": "Reinforce SOV word order and use sentence-final particles ね and よ naturally.",
                "estimated_minutes": 4,
            },
        ],
    },
    {
        "id": "U2",
        "order": 2,
        "title_ja": "これ・ここ・数と買い物",
        "title_en": "Pointing Out Things, Places, Numbers & Shopping",
        "title_my_draft": "အရာဝတ္ထုများ၊ နေရာများ ညွှန်ပြခြင်း၊ ဂဏန်းများနှင့် ဈေးဝယ်ခြင်း",
        "can_do_goal": "Point to objects and places, count 1 to 10,000, ask prices, and complete simple purchases.",
        "prerequisites": ["U1"],
        "lessons": [
            {
                "id": "U2_L01",
                "title_ja": "これ・それ・あれ",
                "title_my_draft": "ဒါ၊ အဲဒါ၊ ဟိုဟာ ညွှန်ပြနာမ်စားများ",
                "grammar_tags": ["demonstrative_pronouns_kore_sore_are", "affirming_denying_noun_predicates"],
                "keywords": ["これ", "それ", "あれ", "どれ", "本", "辞書", "かばん", "鍵", "時計", "傘"],
                "can_do_goal": "Identify everyday objects near the speaker, listener, or away from both.",
                "estimated_minutes": 4,
            },
            {
                "id": "U2_L02",
                "title_ja": "この〜・だれの〜",
                "title_my_draft": "ဒီ/အဲဒီ/ဟို 〜 နှင့် ဘယ်သူ့ပစ္စည်းလဲ မေးခြင်း",
                "grammar_tags": ["demonstrative_determiners_kono_sono_ano", "noun_modifier_no_content_possession"],
                "keywords": ["この", "その", "あの", "どの〜", "だれ", "ノート", "鉛筆", "ボールペン", "新聞", "雑誌"],
                "can_do_goal": "Modify nouns with この/その/あの/どの and ask or state who owns an item.",
                "estimated_minutes": 4,
            },
            {
                "id": "U2_L03",
                "title_ja": "ここ・そこ・あそこ",
                "title_my_draft": "ဒီနေရာ၊ အဲဒီနေရာ၊ ဟိုနေရာ",
                "grammar_tags": ["demonstrative_places_koko_soko_asoko", "location_copula_noun_wa_place_desu"],
                "keywords": ["ここ", "そこ", "あそこ", "教室", "食堂", "事務所", "会議室", "受付", "ロビー", "部屋"],
                "can_do_goal": "State where people, rooms, and facilities are located.",
                "estimated_minutes": 4,
            },
            {
                "id": "U2_L04",
                "title_ja": "どこ・どちら・だれの",
                "title_my_draft": "ဘယ်နေရာ/ဘယ်ဘက်နှင့် ပိုင်ဆိုင်မှုမေးခွန်း",
                "grammar_tags": ["interrogative_place_doko_dochira", "question_word_dare_no"],
                "keywords": ["どこ", "こちら", "そちら", "あちら", "どちら", "トイレ", "階段", "エレベーター", "自動販売機", "電話"],
                "can_do_goal": "Ask polite location questions with どこ/どちら and ownership questions with だれの.",
                "estimated_minutes": 4,
            },
            {
                "id": "U2_L05",
                "title_ja": "数（１〜１０,０００）",
                "title_my_draft": "အခြေခံဂဏန်းများ (၁ မှ ၁၀,၀၀၀)",
                "grammar_tags": ["numbers_basic"],
                "keywords": ["一", "二", "三", "四", "五", "六", "七", "八", "九", "十", "百", "千", "万"],
                "can_do_goal": "Read and count numbers from 1 to 10,000 including irregular hundred/thousand sound shifts.",
                "estimated_minutes": 5,
            },
            {
                "id": "U2_L06",
                "title_ja": "いくらですか・〜をください",
                "title_my_draft": "ဈေးနှုန်းမေးခြင်းနှင့် ပစ္စည်းဝယ်ခြင်း",
                "grammar_tags": ["price_question_ikura_desu_ka", "noun_modifier_no_origin_brand"],
                "keywords": ["いくら", "〜円", "デパート", "靴", "ネクタイ", "ワイン", "ちず", "パソコン", "カメラ", "ください"],
                "can_do_goal": "Ask prices with いくらですか, state product origins, and buy an item with 〜をください.",
                "estimated_minutes": 5,
            },
            {
                "id": "U2_L07",
                "title_ja": "〜ですか、〜ですか・お〜",
                "title_my_draft": "ရွေးချယ်မေးခွန်းနှင့် ယဉ်ကျေးသော お〜",
                "grammar_tags": ["alternative_questions_ka_ka", "honorific_prefix_o"],
                "keywords": ["お国", "お名前", "お酒", "お茶", "お水", "すみません", "いらっしゃいませ", "どうも", "ありがとうございます", "じゃあ"],
                "can_do_goal": "Ask either-or questions and use polite お-prefixes in shopping conversations.",
                "estimated_minutes": 4,
            },
        ],
    },
    {
        "id": "U3",
        "order": 3,
        "title_ja": "時間・カレンダー・毎日の動詞",
        "title_en": "Time, Calendar & Daily Polite Verbs",
        "title_my_draft": "အချိန်၊ ပြက္ခဒိန်နှင့် နေ့စဉ်ကြိယာများ",
        "can_do_goal": "Tell time, name months and days, and describe daily routines using polite verb tenses and motion particles.",
        "prerequisites": ["U2"],
        "lessons": [
            {
                "id": "U3_L01",
                "title_ja": "いま何時ですか・から〜まで",
                "title_my_draft": "အခု ဘယ်နှနာရီရှိပြီလဲ (〜から〜まで)",
                "grammar_tags": ["telling_time_ima_ji_fun_desu", "range_particles_kara_made"],
                "keywords": ["今", "何時", "分", "半", "午前", "午後", "朝", "昼", "晩", "夜"],
                "can_do_goal": "Tell hours and minutes and state opening or working hours with から〜まで.",
                "estimated_minutes": 5,
            },
            {
                "id": "U3_L02",
                "title_ja": "月と曜日・〜と〜",
                "title_my_draft": "လအမည်များ၊ နေ့ရက်များနှင့်「〜と〜」",
                "grammar_tags": ["months_and_dates_gatsu_nichi", "noun_conjunction_particle_to"],
                "keywords": ["一月", "二月", "三月", "四月", "五月", "六月", "七月", "八月", "九月", "十月", "十一月", "十二月"],
                "can_do_goal": "Name all 12 months and join nouns with と.",
                "estimated_minutes": 5,
            },
            {
                "id": "U3_L03",
                "title_ja": "動詞のます形（現在・過去・否定）",
                "title_my_draft": "ကြိယာ ます ပုံစံ ၄ မျိုး",
                "grammar_tags": ["polite_verb_conjugation_masu_tenses"],
                "keywords": ["起きます", "寝ます", "働きます", "休みます", "勉強します", "終わります", "毎日", "けさ", "きのう", "あした"],
                "can_do_goal": "Conjugate polite verbs across non-past, negative, past, and past-negative.",
                "estimated_minutes": 6,
            },
            {
                "id": "U3_L04",
                "title_ja": "時間のに・いつ",
                "title_my_draft": "အချိန်ပြ「に」နှင့်「いつ」",
                "grammar_tags": ["time_particle_ni_with_verbs", "interrogative_time_itsu"],
                "keywords": ["いつ", "月曜日", "火曜日", "水曜日", "木曜日", "金曜日", "土曜日", "日曜日", "誕生日", "試験"],
                "can_do_goal": "Mark specific times with に and ask when events occur using いつ.",
                "estimated_minutes": 4,
            },
            {
                "id": "U3_L05",
                "title_ja": "行きます・来ます・帰ります",
                "title_my_draft": "သွားလာခြင်း「へ」နှင့် ယာဉ်「で」",
                "grammar_tags": ["destination_particle_e_motion_verbs", "means_of_transport_particle_de"],
                "keywords": ["行きます", "来ます", "帰ります", "学校", "スーパー", "駅", "電車", "バス", "地下鉄", "歩いて"],
                "can_do_goal": "State destinations with へ and means of transport with で.",
                "estimated_minutes": 5,
            },
            {
                "id": "U3_L06",
                "title_ja": "だれと・何も／どこへも",
                "title_my_draft": "အဖော်「と」နှင့် လုံးဝငြင်းဆိုမှု「〜も」",
                "grammar_tags": ["companion_particle_to", "interrogative_plus_mo_total_negation"],
                "keywords": ["家族", "一人", "彼女", "彼", "先週", "今週", "来週", "先月", "今月", "来月"],
                "can_do_goal": "State who you do things with (と) and express nowhere/nothing/no one (〜も + negative).",
                "estimated_minutes": 4,
                "checkpoint": "CP2_FOUNDATIONS",
            },
        ],
    },
    {
        "id": "U4",
        "order": 4,
        "title_ja": "日々の行動・誘い・やりもらい",
        "title_en": "Everyday Actions, Invitations & Giving/Receiving",
        "title_my_draft": "နေ့စဉ်လှုပ်ရှားမှု၊ ဖိတ်ခေါ်ခြင်းနှင့် ပေးကမ်းလက်ခံခြင်း",
        "can_do_goal": "Talk about daily activities, invite others politely, and describe giving and receiving.",
        "prerequisites": ["U3"],
        "lessons": [
            {
                "id": "U4_L01",
                "title_ja": "〜を食べます・〜をします",
                "title_my_draft": "တိုက်ရိုက်ခံပုဒ်「を」နှင့်「〜をします」",
                "grammar_tags": ["direct_object_particle_o", "noun_plus_shimasu_activities"],
                "keywords": ["食べます", "飲みます", "吸います", "見ます", "聞きます", "読みます", "書きます", "買います", "撮ります", "します"],
                "can_do_goal": "Use を with transitive verbs and combine nouns with します for activities.",
                "estimated_minutes": 5,
            },
            {
                "id": "U4_L02",
                "title_ja": "何をして・どこで",
                "title_my_draft": "「何をしますか」နှင့် ပြုလုပ်ရာနေရာ「で」",
                "grammar_tags": ["interrogative_nani_o_shimasuka", "action_location_particle_de"],
                "keywords": ["何", "ごはん", "パン", "肉", "魚", "野菜", "果物", "牛乳", "卵", "映画"],
                "can_do_goal": "Ask what someone does with 何をしますか and mark action locations with で.",
                "estimated_minutes": 4,
            },
            {
                "id": "U4_L03",
                "title_ja": "〜ませんか・〜ましょう",
                "title_my_draft": "ဖိတ်ခေါ်ခြင်း「〜ませんか」နှင့် အတူလုပ်ရန်「〜ましょう」",
                "grammar_tags": ["polite_invitation_masenka", "positive_proposal_mashou"],
                "keywords": ["一緒", "ちょっと", "いつも", "ときどき", "それから", "ええ", "いいですね", "手紙", "写真", "店"],
                "can_do_goal": "Invite someone politely with 〜ませんか and agree or propose with 〜ましょう.",
                "estimated_minutes": 4,
            },
            {
                "id": "U4_L04",
                "title_ja": "はしで食べます・日本語で",
                "title_my_draft": "ကိရိယာ/ဘာသာစကားပြ「で」",
                "grammar_tags": ["means_tool_language_particle_de", "asking_word_in_another_language"],
                "keywords": ["はし", "スプーン", "ナイフ", "フォーク", "はさみ", "英語", "中国語", "パソコン", "メール", "プレゼント"],
                "can_do_goal": "State tools and languages used for an action with で.",
                "estimated_minutes": 4,
            },
            {
                "id": "U4_L05",
                "title_ja": "あげます・もらいます",
                "title_my_draft": "ပေးခြင်း「あげます」နှင့် လက်ခံခြင်း「もらいます」",
                "grammar_tags": ["giving_verbs_recipient_particle_ni", "receiving_verbs_source_particle_ni_kara"],
                "keywords": ["あげます", "もらいます", "貸します", "借ります", "教えます", "習います", "かけます", "花", "お金", "切符"],
                "can_do_goal": "Express giving to others with に and receiving from others with に or から.",
                "estimated_minutes": 5,
            },
            {
                "id": "U4_L06",
                "title_ja": "もう〜ました・頻度副詞",
                "title_my_draft": "「もう〜ました」နှင့် ကြိမ်နှုန်းကြိယာဝိသေသနများ",
                "grammar_tags": ["completive_adverb_mou_mashita", "frequency_adverbs_polarity"],
                "keywords": ["もう", "まだ", "これから", "よく", "だいたい", "少し", "あまり", "全然", "昼ごはん", "宿題"],
                "can_do_goal": "Confirm completed actions with もう and use frequency adverbs accurately.",
                "estimated_minutes": 4,
            },
        ],
    },
    {
        "id": "U5",
        "order": 5,
        "title_ja": "存在・位置・数え方",
        "title_en": "Existence, Spatial Positions & Counters",
        "title_my_draft": "တည်ရှိမှု၊ နေရာအနေအထားနှင့် အရေအတွက် ရေတွက်ပုံများ",
        "can_do_goal": "Describe where people and objects exist, use spatial nouns, and count items with N5 counters.",
        "prerequisites": ["U4"],
        "lessons": [
            {
                "id": "U5_L01",
                "title_ja": "います・あります",
                "title_my_draft": "သက်ရှိ「います」နှင့် သက်မဲ့「あります」",
                "grammar_tags": ["existence_verbs_imasu_arimasu", "existence_location_particle_ni"],
                "keywords": ["います", "あります", "男", "女", "子ども", "犬", "猫", "木", "公園", "喫茶店"],
                "can_do_goal": "Distinguish います (animate) from あります (inanimate) and state locations with に.",
                "estimated_minutes": 5,
            },
            {
                "id": "U5_L02",
                "title_ja": "〜は〜に・上・下・中・隣",
                "title_my_draft": "အပေါ်၊ အောက်၊ အတွင်း၊ ဘေး နေရာပြနာမ်များ",
                "grammar_tags": ["topicalized_subject_location_wa_ni", "spatial_position_nouns_with_no"],
                "keywords": ["上", "下", "前", "後ろ", "右", "左", "中", "外", "隣", "近く"],
                "can_do_goal": "Describe relative spatial positions using Noun1 の Noun2.",
                "estimated_minutes": 5,
            },
            {
                "id": "U5_L03",
                "title_ja": "〜や〜など・数量詞の位置",
                "title_my_draft": "ဥပမာပြ「や〜など」နှင့် အရေအတွက်ထားသိုပုံ",
                "grammar_tags": ["non_exhaustive_listing_particle_ya", "quantifier_placement_before_verb"],
                "keywords": ["ひとつ", "ふたつ", "みっつ", "よっつ", "いつつ", "むっつ", "ななつ", "やっつ", "ここのつ", "とお"],
                "can_do_goal": "List sample items with や〜など and place native counters before verbs.",
                "estimated_minutes": 5,
            },
            {
                "id": "U5_L04",
                "title_ja": "〜本・〜冊・〜匹・〜杯・〜人",
                "title_my_draft": "N5 အဓိက အရေအတွက်ရေတွက်ပုံများ",
                "grammar_tags": ["counters_hon_satsu_hiki_hai", "counter_nin_people"],
                "keywords": ["〜本", "〜冊", "〜匹", "〜杯", "一人", "二人", "〜人", "〜台", "〜階", "りんご"],
                "can_do_goal": "Use core N5 counters (本, 冊, 匹, 杯, 人) with their sound-change rules.",
                "estimated_minutes": 5,
            },
            {
                "id": "U5_L05",
                "title_ja": "〜枚・いくつ・どのくらい",
                "title_my_draft": "အပြား「〜枚」နှင့် အရေအတွက်မေးခွန်းများ",
                "grammar_tags": ["counter_mai_flat_objects", "interrogatives_of_quantity"],
                "keywords": ["〜枚", "〜回", "いくつ", "何人", "何台", "切手", "はがき", "封筒", "荷物", "飛行機"],
                "can_do_goal": "Count flat items with 枚 and ask quantity questions.",
                "estimated_minutes": 4,
            },
            {
                "id": "U5_L06",
                "title_ja": "期間・頻度・だけ・たくさん",
                "title_my_draft": "ကြာချိန်「かかります」၊「だけ」နှင့်「たくさん」",
                "grammar_tags": ["duration_expressions_and_kakarimasu", "frequency_per_time_period_particle_ni"],
                "keywords": ["〜時間", "〜週間", "〜か月", "〜年", "かかります", "休みます", "だけ", "たくさん", "全部", "みんな"],
                "can_do_goal": "State duration with かかります and frequency per period with に.",
                "estimated_minutes": 5,
            },
        ],
    },
    {
        "id": "U6",
        "order": 6,
        "title_ja": "形容詞・好き嫌い・比較・理由",
        "title_en": "Adjectives, Preferences, Comparisons & Reasons",
        "title_my_draft": "နာမဝိသေသနများ၊ နှစ်သက်မှု၊ နှိုင်းယှဉ်မှုနှင့် အကြောင်းပြချက်",
        "can_do_goal": "Describe people and places with い/な adjectives, express preferences and reasons, and compare things.",
        "prerequisites": ["U5"],
        "lessons": [
            {
                "id": "U6_L01",
                "title_ja": "い形容詞・な形容詞",
                "title_my_draft": "い နှင့် な နာမဝိသေသနများ",
                "grammar_tags": ["adjective_predicates_i_and_na", "attributive_adjective_noun_modification"],
                "keywords": ["大きい", "小さい", "新しい", "古い", "いい", "悪い", "きれい", "静か", "にぎやか", "有名"],
                "can_do_goal": "Use い and な adjectives in predicates and before nouns.",
                "estimated_minutes": 5,
            },
            {
                "id": "U6_L02",
                "title_ja": "とても・あまり・どうですか",
                "title_my_draft": "အတိုင်းအတာပြကြိယာဝိသေသနနှင့်「どうですか」",
                "grammar_tags": ["degree_adverbs_totemo_amari", "asking_impressions_doudesuka"],
                "keywords": ["とても", "あまり", "暑い", "寒い", "高い", "安い", "おいしい", "忙しい", "楽しい", "おもしろい"],
                "can_do_goal": "Qualify adjectives with とても/あまり and ask for impressions with どうですか.",
                "estimated_minutes": 4,
            },
            {
                "id": "U6_L03",
                "title_ja": "どんな〜・〜が、〜",
                "title_my_draft": "「どんな」နှင့် ဆန့်ကျင်ဘက်「が」",
                "grammar_tags": ["asking_characteristics_donna_noun", "contrastive_conjunction_ga"],
                "keywords": ["どんな", "親切", "元気", "暇", "便利", "不便", "すてき", "町", "食べ物", "富士山"],
                "can_do_goal": "Ask what kind of noun with どんな and link contrasting clauses with が.",
                "estimated_minutes": 4,
            },
            {
                "id": "U6_L04",
                "title_ja": "形容詞・名詞の過去形",
                "title_my_draft": "နာမဝိသေသနနှင့် နာမ် အတိတ်ပုံစံ",
                "grammar_tags": ["past_tense_noun_and_na_adjective", "past_tense_i_adjective"],
                "keywords": ["天気", "雨", "雪", "曇り", "晴れ", "暖かい", "涼しい", "甘い", "辛い", "重い"],
                "can_do_goal": "Form past affirmative and past negative for nouns, な-adjectives, and い-adjectives.",
                "estimated_minutes": 5,
            },
            {
                "id": "U6_L05",
                "title_ja": "好き・上手・わかります",
                "title_my_draft": "နှစ်သက်မှု၊ ကျွမ်းကျင်မှုနှင့် နားလည်မှု「が」",
                "grammar_tags": ["stative_verbs_arimasu_wakarimasu_ga", "adjectives_of_preference_ability_ga"],
                "keywords": ["好き", "嫌い", "上手", "下手", "わかります", "料理", "スポーツ", "音楽", "歌", "漢字"],
                "can_do_goal": "Mark objects of preference, ability, and possession with が.",
                "estimated_minutes": 5,
            },
            {
                "id": "U6_L06",
                "title_ja": "〜から・どうして",
                "title_my_draft": "အကြောင်းပြချက်「〜から」နှင့်「どうして」",
                "grammar_tags": ["causal_conjunction_kara", "interrogative_reason_doushite"],
                "keywords": ["どうして", "時間", "用事", "約束", "社長", "夫", "妻", "早い", "遅い", "近い"],
                "can_do_goal": "Ask why with どうして and give polite reasons with 〜から.",
                "estimated_minutes": 4,
            },
            {
                "id": "U6_L07",
                "title_ja": "〜より・どちらが",
                "title_my_draft": "နှိုင်းယှဉ်ခြင်း「より」နှင့်「どちらが」",
                "grammar_tags": ["comparative_yori_than", "binary_choice_question_dochira_ga"],
                "keywords": ["ずっと", "夏", "冬", "春", "秋", "遠い", "広い", "狭い", "強い", "弱い"],
                "can_do_goal": "Compare two items using より and ask two-way preference questions with どちらが.",
                "estimated_minutes": 4,
            },
            {
                "id": "U6_L08",
                "title_ja": "いちばん・どれ・〜は〜が",
                "title_my_draft": "အမြင့်ဆုံး「いちばん」နှင့် ကိုယ်ပိုင်လက္ခဏာ「は〜が」",
                "grammar_tags": ["superlative_question_ichiban", "topic_wa_attribute_ga_adjective"],
                "keywords": ["いちばん", "どれ", "背", "髪", "目", "口", "耳", "手", "足", "頭"],
                "can_do_goal": "Express superlatives with いちばん and describe physical attributes with Noun1 は Noun2 が Adj.",
                "estimated_minutes": 5,
                "checkpoint": "CP3_ADJ_COMPARE",
            },
        ],
    },
    {
        "id": "U7",
        "order": 7,
        "title_ja": "願望・て形・お願いと許可",
        "title_en": "Desires, Verb て-Form, Requests & Permissions",
        "title_my_draft": "ဆန္ဒပြောဆိုခြင်း၊ ကြိယာ て ပုံစံ၊ တောင်းဆိုမှုနှင့် ခွင့်ပြုချက်",
        "can_do_goal": "Express wants, master Verb て-form groups, make polite requests, and ask or refuse permission.",
        "prerequisites": ["U6"],
        "lessons": [
            {
                "id": "U7_L01",
                "title_ja": "〜がほしい・〜たいです",
                "title_my_draft": "လိုချင်မှု「がほしい」နှင့် လုပ်ချင်မှု「〜たい」",
                "grammar_tags": ["desire_for_object_noun_ga_hoshii", "desire_for_action_v_tai"],
                "keywords": ["ほしい", "車", "家", "休み", "旅行", "海", "山", "買い物", "食事", "結婚"],
                "can_do_goal": "Express wanting objects with がほしい and wanting to do actions with V-たい.",
                "estimated_minutes": 5,
            },
            {
                "id": "U7_L02",
                "title_ja": "〜へ行きます（目的のに）・どこか",
                "title_my_draft": "ရည်ရွယ်ချက်「に」နှင့်「どこか・なにか」",
                "grammar_tags": ["purpose_of_movement_ni", "indefinite_pronouns_dokoka_nanika"],
                "keywords": ["遊びます", "泳ぎます", "迎えます", "疲れます", "出します", "入ります", "出ます", "どこか", "なにか", "美術"],
                "can_do_goal": "State the purpose of going/coming with V-stem + に and use どこか/なにか.",
                "estimated_minutes": 5,
            },
            {
                "id": "U7_L03",
                "title_ja": "動詞のグループとて形",
                "title_my_draft": "ကြိယာအုပ်စု ၃ ခုနှင့် て ပုံစံပြောင်းနည်း",
                "grammar_tags": ["verb_groups_and_te_form_conjugation"],
                "keywords": ["つけます", "消します", "開けます", "閉めます", "急ぎます", "待ちます", "止めます", "曲がります", "持ちます", "取ります"],
                "can_do_goal": "Sort verbs into Groups I, II, and III and form the て-form accurately.",
                "estimated_minutes": 6,
            },
            {
                "id": "U7_L04",
                "title_ja": "〜てください・〜ましょうか",
                "title_my_draft": "တောင်းဆိုခြင်း「〜てください」နှင့် ကူညီရန်「〜ましょうか」",
                "grammar_tags": ["polite_request_te_kudasai", "offering_assistance_mashouka"],
                "keywords": ["手伝います", "呼びます", "話します", "見せます", "教えます", "始めます", "降ります", "コピーします", "名前", "住所"],
                "can_do_goal": "Make polite requests with 〜てください and offer help with 〜ましょうか.",
                "estimated_minutes": 5,
            },
            {
                "id": "U7_L05",
                "title_ja": "〜ています（進行・状態）",
                "title_my_draft": "လုပ်ဆောင်နေဆဲနှင့် အခြေအနေပြ「〜ています」",
                "grammar_tags": ["present_progressive_te_imasu", "resultant_state_and_habitual_te_imasu"],
                "keywords": ["住みます", "知ります", "作ります", "売ります", "研究します", "結婚します", "独身", "仕事", "製品", "資料"],
                "can_do_goal": "Describe ongoing actions, habitual work, and resultant states with 〜ています.",
                "estimated_minutes": 5,
            },
            {
                "id": "U7_L06",
                "title_ja": "〜てもいいですか・〜てはいけません",
                "title_my_draft": "ခွင့်တောင်းခြင်း「〜てもいい」နှင့် တားမြစ်ခြင်း「〜てはいけません」",
                "grammar_tags": ["asking_permission_te_mo_ii_desuka", "prohibition_te_wa_ikemasen"],
                "keywords": ["座ります", "立ちます", "使います", "置きます", "吸います", "カタログ", "時刻表", "規則", "禁煙", "駐車"],
                "can_do_goal": "Ask permission with 〜てもいいですか and state rules/prohibitions with 〜てはいけません.",
                "estimated_minutes": 5,
            },
            {
                "id": "U7_L07",
                "title_ja": "〜て、〜・〜てから",
                "title_my_draft": "လုပ်ဆောင်ချက်အစဉ်လိုက်「〜て」နှင့်「〜てから」",
                "grammar_tags": ["te_form_verb_chaining", "sequential_precondition_te_kara"],
                "keywords": ["乗ります", "降ります", "乗り換えます", "浴びます", "入れます", "出します", "大学", "銀行", "引き出し", "シャワー"],
                "can_do_goal": "Chain sequential actions with て-form and express after-doing with 〜てから.",
                "estimated_minutes": 5,
            },
            {
                "id": "U7_L08",
                "title_ja": "形容詞・名詞のて形・どうやって",
                "title_my_draft": "နာမဝိသေသန/နာမ် ဆက်စပ်ပုံနှင့်「どうやって」",
                "grammar_tags": ["adjective_and_noun_clause_linking", "interrogative_method_douyatte"],
                "keywords": ["どうやって", "どの", "若い", "長い", "短い", "明るい", "暗い", "体", "道", "橋"],
                "can_do_goal": "Join adjective/noun clauses with 〜くて/〜で and ask how to do something with どうやって.",
                "estimated_minutes": 5,
            },
        ],
    },
    {
        "id": "U8",
        "order": 8,
        "title_ja": "ない形・義務・辞書形",
        "title_en": "Verb ない-Form, Obligations & Dictionary Form",
        "title_my_draft": "ကြိယာ ない ပုံစံ၊ တာဝန်ဝတ္တရားနှင့် အဘိဓာန်ပုံစံ",
        "can_do_goal": "Form Verb ない-form and dictionary form, express negative requests, obligations, abilities, and hobbies.",
        "prerequisites": ["U7"],
        "lessons": [
            {
                "id": "U8_L01",
                "title_ja": "動詞のない形",
                "title_my_draft": "ကြိယာ ない ပုံစံပြောင်းနည်း",
                "grammar_tags": ["verb_nai_form_conjugation"],
                "keywords": ["覚えます", "忘れます", "なくします", "出します", "払います", "返します", "出かけます", "脱ぎます", "持って行きます", "心配します"],
                "can_do_goal": "Conjugate Group I, II, and III verbs into plain negative ない-form.",
                "estimated_minutes": 6,
            },
            {
                "id": "U8_L02",
                "title_ja": "〜ないでください・〜は（対比）",
                "title_my_draft": "မလုပ်ပါနဲ့「〜ないでください」",
                "grammar_tags": ["negative_request_naide_kudasai", "object_topicalization_wa"],
                "keywords": ["残業します", "出張します", "飲みます", "触ります", "写真", "パスポート", "大切", "大丈夫", "危ない", "問題"],
                "can_do_goal": "Ask someone not to do something with 〜ないでください and topicalize objects with は.",
                "estimated_minutes": 5,
            },
            {
                "id": "U8_L03",
                "title_ja": "〜なければなりません・〜なくてもいいです",
                "title_my_draft": "လုပ်ရမည်「〜なければなりません」နှင့် မလုပ်လည်းရ「〜なくてもいい」",
                "grammar_tags": ["obligation_nakereba_narimasen", "lack_of_necessity_nakutemo_ii_desu"],
                "keywords": ["薬", "おふろ", "会社", "レポート", "保険証", "熱", "病気", "かぜ", "まで", "までに"],
                "can_do_goal": "Express obligation with 〜なければなりません and lack of necessity with 〜なくてもいいです.",
                "estimated_minutes": 5,
            },
            {
                "id": "U8_L04",
                "title_ja": "〜までに・知りません",
                "title_my_draft": "နောက်ဆုံးအချိန်「までに」နှင့်「知りません」",
                "grammar_tags": ["deadline_particle_madeni", "negation_of_shitte_imasu_shirimasen"],
                "keywords": ["までに", "会議", "締め切り", "電話番号", "住所", "名前", "地図", "鍵", "財布", "忘れ物"],
                "can_do_goal": "Specify deadlines with までに and negate knowing with 知りません.",
                "estimated_minutes": 4,
            },
            {
                "id": "U8_L05",
                "title_ja": "動詞の辞書形・〜まえに",
                "title_my_draft": "အဘိဓာန်ပုံစံနှင့်「〜まえに」",
                "grammar_tags": ["verb_dictionary_form_conjugation", "temporal_sequence_mae_ni"],
                "keywords": ["洗います", "弾きます", "歌います", "集めます", "捨てます", "換えます", "運転します", "予約します", "日記", "食事"],
                "can_do_goal": "Convert verbs to dictionary form and state actions done before another event with 〜まえに.",
                "estimated_minutes": 5,
            },
            {
                "id": "U8_L06",
                "title_ja": "〜ことができます・趣味は〜ことです",
                "title_my_draft": "စွမ်းဆောင်နိုင်မှု「ことができます」နှင့် ဝါသနာ",
                "grammar_tags": ["expressing_ability_koto_ga_dekimasu", "expressing_hobbies_shumi_wa_koto_desu"],
                "keywords": ["できます", "ピアノ", "水泳", "スキー", "料理", "ドライブ", "趣味", "旅行", "読書", "写真"],
                "can_do_goal": "State abilities with ことができます and describe hobbies with dictionary-form + こと.",
                "estimated_minutes": 5,
            },
            {
                "id": "U8_L07",
                "title_ja": "なかなか〜ない・ぜひ",
                "title_my_draft": "「なかなか〜ない」နှင့်「ぜひ」",
                "grammar_tags": ["adverb_nakanaka_with_negative", "adverb_zehi_strong_desire"],
                "keywords": ["なかなか", "ぜひ", "馬", "動物", "国際", "現金", "インターネット", "美術館", "お祈り", "社長"],
                "can_do_goal": "Use なかなか with negatives for difficulty and ぜひ for strong wishes.",
                "estimated_minutes": 4,
            },
        ],
    },
    {
        "id": "U9",
        "order": 9,
        "title_ja": "た形・経験・普通形・変化",
        "title_en": "Verb た-Form, Experiences, Plain Forms & Change",
        "title_my_draft": "ကြိယာ た ပုံစံ၊ အတွေ့အကြုံ၊ ရိုးရိုးပုံစံနှင့် ပြောင်းလဲမှု",
        "can_do_goal": "Use た-form for experiences and sample actions, convert between polite and plain forms, and state opinions and changes.",
        "prerequisites": ["U8"],
        "lessons": [
            {
                "id": "U9_L01",
                "title_ja": "動詞のた形",
                "title_my_draft": "ကြိယာ た ပုံစံပြောင်းနည်း",
                "grammar_tags": ["verb_ta_form_conjugation"],
                "keywords": ["登ります", "泊まります", "掃除します", "洗濯します", "練習します", "なります", "直します", "調べます", "修理します", "連絡します"],
                "can_do_goal": "Form plain past た-form across all three verb groups from the て-form pattern.",
                "estimated_minutes": 6,
            },
            {
                "id": "U9_L02",
                "title_ja": "〜たことがあります・〜たり〜たりします",
                "title_my_draft": "အတွေ့အကြုံ「〜たことがある」နှင့် ဥပမာပြ「〜たり〜たり」",
                "grammar_tags": ["past_experience_ta_koto_ga_arimasu", "representative_actions_tari_shimasu"],
                "keywords": ["山", "温泉", "一度", "いろいろ", "相撲", "歌舞伎", "着物", "お茶", "柔道", "お祭り"],
                "can_do_goal": "Talk about past experiences with 〜たことがある and representative activities with 〜たり〜たりします.",
                "estimated_minutes": 5,
            },
            {
                "id": "U9_L03",
                "title_ja": "普通形（現在・否定）",
                "title_my_draft": "ရိုးရိုးပုံစံ (ပစ္စုပ္ပန်နှင့် အငြင်း)",
                "grammar_tags": ["short_forms_present_plain"],
                "keywords": ["思います", "言います", "勝ちます", "負けます", "役に立ちます", "動きます", "やめます", "気をつけます", "留学します", "むだ"],
                "can_do_goal": "Convert polite present affirmative and negative predicates into plain forms.",
                "estimated_minutes": 6,
            },
            {
                "id": "U9_L04",
                "title_ja": "普通形（過去）と丁寧・普通の使い分け",
                "title_my_draft": "ရိုးရိုးပုံစံ (အတိတ်) နှင့် ယဉ်ကျေး/ရိုးရိုးပုံစံ",
                "grammar_tags": ["short_forms_past_plain", "polite_vs_plain_form_paradigm"],
                "keywords": ["本当", "うそ", "すごい", "うん", "ううん", "アニメ", "マンガ", "ニュース", "最近", "デザイン"],
                "can_do_goal": "Form plain past predicates and switch accurately between polite and plain styles.",
                "estimated_minutes": 5,
            },
            {
                "id": "U9_L05",
                "title_ja": "〜と思います・〜と言いました・〜でしょう",
                "title_my_draft": "ထင်မြင်ချက်「〜と思います」နှင့်「〜でしょう」",
                "grammar_tags": ["opinion_and_quote_to_omoimasu_iimasu", "seeking_confirmation_deshou"],
                "keywords": ["たぶん", "きっと", "首相", "交通", "物価", "世界", "空港", "会議", "意見", "話"],
                "can_do_goal": "Express thoughts with 〜と思います, quote speech with 〜と言いました, and seek agreement with 〜でしょう.",
                "estimated_minutes": 5,
            },
            {
                "id": "U9_L06",
                "title_ja": "〜なります・〜つもりです",
                "title_my_draft": "ပြောင်းလဲမှု「なる」နှင့် ရည်ရွယ်ချက်「つもり」",
                "grammar_tags": ["change_of_state_narimasu", "intention_tsumori_da"],
                "keywords": ["なる", "つもり", "眠い", "強い", "弱い", "多い", "少ない", "大人", "子供", "調子"],
                "can_do_goal": "Describe changes of state with なる and express future plans with つもり.",
                "estimated_minutes": 5,
            },
            {
                "id": "U9_L07",
                "title_ja": "〜すぎる・〜たほうがいいです",
                "title_my_draft": "လွန်ကဲမှု「すぎる」နှင့် အကြံပေးခြင်း「〜たほうがいい」",
                "grammar_tags": ["excessive_stem_sugiru", "advice_ta_hou_ga_ii_desu"],
                "keywords": ["食べすぎます", "飲みすぎます", "病院", "お医者さん", "休みます", "寝ます", "大切", "注意", "無理", "健康"],
                "can_do_goal": "Express excessiveness with V-stem/adj + すぎる and give advice with 〜たほうがいいです.",
                "estimated_minutes": 5,
            },
        ],
    },
    {
        "id": "U10",
        "order": 10,
        "title_ja": "発展表現とJLPT N5対策",
        "title_en": "N5-to-N4 Bridge & JLPT N5 Exam Readiness",
        "title_my_draft": "တိုးချဲ့သဒ္ဒါနှင့် JLPT N5 စာမေးပွဲပြင်ဆင်ခြင်း",
        "can_do_goal": "Connect clauses with 〜んです, 〜ので, 〜とき, 〜たら, 〜ても, favor verbs, and complete JLPT N5 reading/listening checks.",
        "prerequisites": ["U9"],
        "lessons": [
            {
                "id": "U10_L01",
                "title_ja": "〜んです・〜ので",
                "title_my_draft": "ရှင်းပြချက်「〜んです」နှင့် အကြောင်းပြ「〜ので」",
                "grammar_tags": ["explanatory_predicate_n_desu", "causal_clause_node_since"],
                "keywords": ["遅刻します", "事故", "故障", "用事", "気分", "体調", "元気がない", "できるだけ", "理由", "説明"],
                "can_do_goal": "Give polite explanations with 〜んです and soft reasons with 〜ので.",
                "estimated_minutes": 5,
            },
            {
                "id": "U10_L02",
                "title_ja": "名詞修飾・着る動詞",
                "title_my_draft": "နာမ်ကို အထူးပြုဝါကျများနှင့် အဝတ်အစားဝတ်ဆင်ကြိယာများ",
                "grammar_tags": ["noun_modification_by_plain_clauses", "clothing_verbs_by_body_part"],
                "keywords": ["着ます", "はきます", "かぶります", "かけます", "帽子", "眼鏡", "セーター", "コート", "生まれます", "建物"],
                "can_do_goal": "Modify nouns with plain clauses and pair clothing verbs accurately by body part.",
                "estimated_minutes": 5,
            },
            {
                "id": "U10_L03",
                "title_ja": "〜とき・〜と",
                "title_my_draft": "အချိန်ပြ「〜とき」နှင့် သဘာဝအကျိုးဆက်「〜と」",
                "grammar_tags": ["temporal_clause_toki", "conditional_to_inevitable_result"],
                "keywords": ["押します", "回します", "引きます", "変わります", "動きます", "止まります", "渡ります", "音", "お釣り", "交差点"],
                "can_do_goal": "Specify timing with 〜とき and inevitable consequences with 〜と.",
                "estimated_minutes": 5,
            },
            {
                "id": "U10_L04",
                "title_ja": "くれます・〜てあげます",
                "title_my_draft": "「くれます」နှင့် ကူညီပေးခြင်း「〜てあげます」",
                "grammar_tags": ["giving_to_speaker_kuremasu", "favor_giving_te_agemasu"],
                "keywords": ["くれます", "連れて行きます", "連れて来ます", "送ります", "紹介します", "案内します", "説明します", "おじいさん", "おばあさん", "お年玉"],
                "can_do_goal": "Express gifts to the speaker with くれます and favors done for others with 〜てあげます.",
                "estimated_minutes": 5,
            },
            {
                "id": "U10_L05",
                "title_ja": "〜てもらいます・〜てくれます",
                "title_my_draft": "အကူအညီရယူခြင်း「〜てもらいます」နှင့်「〜てくれます」",
                "grammar_tags": ["favor_receiving_te_moraimasu", "favor_done_for_speaker_te_kuremasu"],
                "keywords": ["手伝います", "直します", "作ります", "教えます", "見せます", "先輩", "後輩", "ホストファミリー", "誕生祝い", "引っ越し"],
                "can_do_goal": "Express receiving favors with 〜てもらいます and favors done for you with 〜てくれます.",
                "estimated_minutes": 5,
            },
            {
                "id": "U10_L06",
                "title_ja": "〜たら・〜ても",
                "title_my_draft": "အခြေအနေ「〜たら」နှင့်「〜ても」",
                "grammar_tags": ["conditional_tara_hypothetical_and_temporal", "concessive_temo_even_if"],
                "keywords": ["着きます", "降ります", "年を取ります", "足ります", "考えます", "頑張ります", "もし", "いくら", "転勤", "田舎"],
                "can_do_goal": "Use 〜たら for conditions/after-completion and 〜ても for even-if clauses.",
                "estimated_minutes": 5,
            },
            {
                "id": "U10_L07",
                "title_ja": "〜でしょうか・〜でも・N5模擬テスト",
                "title_my_draft": "JLPT N5 စာဖတ်ခြင်း၊ နားထောင်ခြင်းနှင့် စာမေးပွဲပြင်ဆင်မှု",
                "grammar_tags": ["conjecture_polite_deshouka", "representative_suggestion_demo"],
                "keywords": ["天気予報", "お知らせ", "受付", "出口", "入口", "無料", "有料", "予約", "時間表", "準備"],
                "can_do_goal": "Complete JLPT N5 notice reading, listening particle cues, and mixed exam review.",
                "estimated_minutes": 6,
                "checkpoint": "CP4_JLPT_N5_MOCK",
            },
        ],
    },
]


def clean_my_text(raw):
    text = raw.split(" | ")[0].replace("learn1: ", "").replace("learn2: ", "").strip()
    parts = [p.strip() for p in text.split(" / ") if p.strip()]
    return parts[0] if len(parts) > 2 else text


def find_vocab_for_lesson(keywords, used_vocab, is_u0=False):
    selected = []
    for kw in keywords:
        if len(selected) >= 12:
            break
        match = None
        for v in vocab_rows:
            if v.get("notes") == "sentence_item":
                continue
            ja = v["ja"]
            rd = v["reading"]
            if ja == kw or rd == kw or kw in ja.split("（")[0].split("［")[0]:
                if (ja, rd) not in used_vocab:
                    match = v
                    break
        if match:
            ja_out = match["reading"] if is_u0 else match["ja"]
            selected.append({
                "ja": ja_out,
                "reading": match["reading"],
                "my": clean_my_text(match["my"]),
                "pos": match["pos"],
            })
            used_vocab.add((match["ja"], match["reading"]))
        elif is_u0:
            selected.append({
                "ja": kw,
                "reading": kw,
                "my": "",
                "pos": "noun",
            })

    target_min = 8 if is_u0 else 10
    if len(selected) < target_min:
        for v in vocab_rows:
            if len(selected) >= 11:
                break
            if v.get("notes") == "sentence_item":
                continue
            key = (v["ja"], v["reading"])
            if key not in used_vocab and v["jlpt_level_guess"] == "N5":
                if is_u0:
                    continue
                selected.append({
                    "ja": v["ja"],
                    "reading": v["reading"],
                    "my": clean_my_text(v["my"]),
                    "pos": v["pos"],
                })
                used_vocab.add(key)
    return selected


def extract_kanji_for_vocab(vocab_list, seen_global_kanji):
    out = []
    for v in vocab_list:
        for ch in v["ja"]:
            if ch in n5_kanji_map and ch not in seen_global_kanji:
                seen_global_kanji.add(ch)
                out.append({
                    "char": ch,
                    "readings": [r.strip() for r in n5_kanji_map[ch]["readings"].split(";") if r.strip()],
                })
    return out


def build_blueprints(lesson_id, is_u0, checkpoint=None):
    if is_u0:
        ids = [f"bp_{lesson_id}_char_rec", f"bp_{lesson_id}_audio", f"bp_{lesson_id}_read", f"bp_{lesson_id}_quiz"]
    else:
        ids = [f"bp_{lesson_id}_rec", f"bp_{lesson_id}_fill", f"bp_{lesson_id}_prod", f"bp_{lesson_id}_quiz"]
    if checkpoint:
        ids.append(f"bp_{lesson_id}_reading_notice")
        ids.append(f"bp_{lesson_id}_listening_cue")
    return ids


def main():
    units_out = []
    lessons_out = []
    used_vocab = set()
    seen_global_kanji = set()

    for u in UNITS:
        lesson_ids = [l["id"] for l in u["lessons"]]
        units_out.append({
            "id": u["id"],
            "order": u["order"],
            "title_ja": u["title_ja"],
            "title_en": u["title_en"],
            "title_my_draft": u["title_my_draft"],
            "can_do_goal": u["can_do_goal"],
            "prerequisites": u["prerequisites"],
            "lesson_ids": lesson_ids,
        })
        is_u0 = u["id"] == "U0"
        for l in u["lessons"]:
            v_list = find_vocab_for_lesson(l["keywords"], used_vocab, is_u0=is_u0)
            k_list = [] if is_u0 else extract_kanji_for_vocab(v_list, seen_global_kanji)
            lesson_obj = {
                "id": l["id"],
                "unit": u["id"],
                "title_ja": l["title_ja"],
                "title_my_draft": l["title_my_draft"],
                "grammar_tags": l["grammar_tags"],
                "vocab": v_list,
                "kanji": k_list,
                "can_do_goal": l["can_do_goal"],
                "estimated_minutes": l["estimated_minutes"],
                "lesson_template": SCRIPT_TEMPLATE if is_u0 else STANDARD_TEMPLATE,
                "question_blueprint_ids": build_blueprints(l["id"], is_u0, l.get("checkpoint")),
            }
            if "script_targets" in l:
                lesson_obj["script_targets"] = l["script_targets"]
            if "checkpoint" in l:
                lesson_obj["checkpoint"] = l["checkpoint"]
            lessons_out.append(lesson_obj)

    (ROOT / "curriculum" / "units.json").write_text(
        json.dumps(units_out, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    (ROOT / "curriculum" / "lessons.json").write_text(
        json.dumps(lessons_out, ensure_ascii=False, indent=2), encoding="utf-8"
    )

    total_mins = sum(l["estimated_minutes"] for l in lessons_out)
    total_vocab = sum(len(l["vocab"]) for l in lessons_out)
    total_kanji = sum(len(l["kanji"]) for l in lessons_out)
    total_grammar = sum(len(l["grammar_tags"]) for l in lessons_out)

    lines = [
        "# JLPT N5 Curriculum Overview (Burmese-First, 3 to 4 Month Track)",
        "",
        f"- **Units**: {len(units_out)} (`U0` Script-First, `U1`-`U9` Core N5, `U10` N5-to-N4 Bridge & Exam Prep)",
        f"- **Lessons**: {len(lessons_out)} micro-lessons (4-6 mins each, {total_mins} mins total)",
        f"- **Scheduled Grammar Tags**: {total_grammar} tag slots",
        f"- **Scheduled Vocabulary**: {total_vocab} words",
        f"- **Scheduled Unique N5 Kanji**: {total_kanji} characters",
        "",
    ]
    for u in units_out:
        lines.append(f"## {u['id']}: {u['title_ja']} ({u['title_en']})")
        lines.append(f"*{u['title_my_draft']}* — {u['can_do_goal']}")
        lines.append("")
        u_lessons = [l for l in lessons_out if l["unit"] == u["id"]]
        for l in u_lessons:
            tags_str = ", ".join(l["grammar_tags"]) if l["grammar_tags"] else "script_only"
            cp_str = f" [Checkpoint: {l['checkpoint']}]" if l.get("checkpoint") else ""
            lines.append(
                f"- `{l['id']}` ({l['estimated_minutes']}m): {l['title_ja']} | {l['title_my_draft']} "
                f"| tags: `{tags_str}` | vocab: {len(l['vocab'])} | kanji: {len(l['kanji'])}{cp_str}"
            )
        lines.append("")

    (ROOT / "curriculum" / "curriculum_overview.md").write_text(
        "\n".join(lines), encoding="utf-8"
    )

    print(
        f"Built {len(units_out)} units, {len(lessons_out)} lessons, "
        f"{total_grammar} grammar slots, {total_vocab} vocab, {total_kanji} unique N5 kanji, {total_mins} mins."
    )


if __name__ == "__main__":
    main()
