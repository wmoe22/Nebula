import sys
sys.path.insert(0, ".tmp_gen9")
from builder import build_test
from check_dup import verify_items

items = [
    # 1. Kanji Reading (12: Q1-Q12)
    {
        "category": "Kanji Reading",
        "question": "<u>木曜日</u>の ごごに としょかんへ 行(い)きます。",
        "choices": ["もくようび", "すいようび", "かようび", "どようび"],
        "answer": 1, "difficulty": "easy",
        "explanation": "木曜日 (もくようび) = Thursday.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["もくようび", "木曜日"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>去年</u>の なつに ほっかいどうへ りょこうしました。",
        "choices": ["きょねん", "ことし", "らいねん", "まいねん"],
        "answer": 1, "difficulty": "easy",
        "explanation": "去年 (きょねん) = last year.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["きょねん", "去年"]
    },
    {
        "category": "Kanji Reading",
        "question": "あたらしい こうえんは とても <u>広い</u> です。",
        "choices": ["ひろい", "せまい", "たかい", "ひくい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "広い (ひろい) = wide / spacious.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["ひろい", "広い"]
    },
    {
        "category": "Kanji Reading",
        "question": "テーブルの うえに おさらが <u>七つ</u> あります。",
        "choices": ["ななつ", "むっつ", "やっつ", "ここのつ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "七つ (ななつ) = seven (objects).",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["ななつ", "七つ"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>右手</u>に ペンを もって じを かきます。",
        "choices": ["みぎて", "ひだりて", "りょうて", "かたて"],
        "answer": 1, "difficulty": "medium",
        "explanation": "右手 (みぎて) = right hand.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["みぎて", "右手"]
    },
    {
        "category": "Kanji Reading",
        "question": "この まちの <u>小学校</u>は とても おおきいです。",
        "choices": ["しょうがっこう", "ちゅうがっこう", "こうこう", "だいがく"],
        "answer": 1, "difficulty": "easy",
        "explanation": "小学校 (しょうがっこう) = elementary school.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["しょうがっこう", "小学校"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>毎晩</u> ねる まえに はを みがきます。",
        "choices": ["まいばん", "まいあさ", "まいにち", "まいしゅう"],
        "answer": 1, "difficulty": "easy",
        "explanation": "毎晩 (まいばん) = every night.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["まいばん", "毎晩"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>赤い</u> ぼうしを かぶって いる こどもが います。",
        "choices": ["あかい", "あおい", "しろい", "くろい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "赤い (あかい) = red.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["あかい", "赤い"]
    },
    {
        "category": "Kanji Reading",
        "question": "へやが くらいですから、<u>電気</u>を つけて ください。",
        "choices": ["でんき", "てんき", "げんき", "でんしゃ"],
        "answer": 1, "difficulty": "medium",
        "explanation": "電気 (でんき) = light / electricity.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["でんき", "電気"]
    },
    {
        "category": "Kanji Reading",
        "question": "えきの <u>近く</u>に ゆうめいな ラーメンやが あります。",
        "choices": ["ちかく", "とおく", "となり", "むこう"],
        "answer": 1, "difficulty": "hard",
        "explanation": "近く (ちかく) = nearby / close to.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["ちかく", "近く"]
    },
    {
        "category": "Kanji Reading",
        "question": "まいにち えきまで 15ふん <u>歩く</u> ように して います。",
        "choices": ["あるく", "はしる", "およぐ", "のぼる"],
        "answer": 1, "difficulty": "medium",
        "explanation": "歩く (あるく) = walk.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["あるく", "歩く"]
    },
    {
        "category": "Kanji Reading",
        "question": "よる 11じごろ <u>寝る</u> ことが おおいです。",
        "choices": ["ねる", "おきる", "たつ", "すわる"],
        "answer": 1, "difficulty": "hard",
        "explanation": "寝る (ねる) = sleep / go to bed.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["ねる", "寝る"]
    },

    # 2. Orthography (8: Q13-Q20)
    {
        "category": "Orthography",
        "question": "なつやすみに かぞくと <u>うみ</u>へ 行(い)きました。",
        "choices": ["海", "山", "川", "空"],
        "answer": 1, "difficulty": "easy",
        "explanation": "うみ = 海 (sea / ocean).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["うみ", "海"]
    },
    {
        "category": "Orthography",
        "question": "この <u>かわ</u>の みずは とても つめたいです。",
        "choices": ["川", "海", "山", "空"],
        "answer": 1, "difficulty": "easy",
        "explanation": "かわ = 川 (river).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["かわ", "川"]
    },
    {
        "category": "Orthography",
        "question": "びょういんは ゆうびんきょくの <u>ひだり</u>に あります。",
        "choices": ["左", "右", "前", "後"],
        "answer": 1, "difficulty": "easy",
        "explanation": "ひだり = 左 (left).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["ひだり", "左"]
    },
    {
        "category": "Orthography",
        "question": "<u>ことし</u>の ふゆは あまり さむく ありません。",
        "choices": ["今年", "去年", "来年", "毎年"],
        "answer": 1, "difficulty": "easy",
        "explanation": "ことし = 今年 (this year).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["ことし", "今年"]
    },
    {
        "category": "Orthography",
        "question": "この にもつは とても <u>おもい</u> ので、ひとりでは もてません。",
        "choices": ["重い", "軽い", "大きい", "小さい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "おもい = 重い (heavy).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["おもい", "重い"]
    },
    {
        "category": "Orthography",
        "question": "しゅうまつに <u>びじゅつかん</u>で きれいな えを 見(み)ました。",
        "choices": ["美術館", "図書館", "映画館", "体育館"],
        "answer": 1, "difficulty": "medium",
        "explanation": "びじゅつかん = 美術館 (art museum).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["びじゅつかん", "美術館"]
    },
    {
        "category": "Orthography",
        "question": "まいにち クラシックの <u>おんがく</u>を ききます。",
        "choices": ["音楽", "映画", "英語", "絵画"],
        "answer": 1, "difficulty": "hard",
        "explanation": "おんがく = 音楽 (music).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["おんがく", "音楽"]
    },
    {
        "category": "Orthography",
        "question": "なつやすみに ともだちと ほっかいどうへ <u>りょこう</u>に 行(い)きます。",
        "choices": ["旅行", "銀行", "飛行", "流行"],
        "answer": 1, "difficulty": "hard",
        "explanation": "りょこう = 旅行 (travel / trip).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["りょこう", "旅行"]
    },

    # 3. Contextually-defined Expressions (10: Q21-Q30)
    {
        "category": "Contextually-defined Expressions",
        "question": "あさ 6じに 目覚(めざ)ましどけいが なったので、すぐ （　） ました。",
        "choices": ["おき", "ね", "たち", "すわり"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Waking up right away when the alarm rings at 6 AM: おきました.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["おきる"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "さむい ですから、あたたかい セーターを （　） ください。",
        "choices": ["きて", "ぬいで", "はいて", "かぶって"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Putting on a warm sweater when cold: セーターを きてください.",
        "errorType": "vocab_collocation", "conceptId": "vocab_context", "vocabIds": ["きる"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "ともだちに ノートを （　） あげました。",
        "choices": ["かして", "かりて", "かえして", "もらって"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Lending a notebook to a friend: ともだちに ノートを かしてあげました.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["かす"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "あさが きて、へやの なかが （　） なりました。",
        "choices": ["あかるく", "くらく", "ひろく", "せまく"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Morning arrives and the inside of the room becomes bright: あかるく なりました.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["あかるい"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "そとが うるさいですから、まどを （　） ください。",
        "choices": ["しめて", "あけて", "けして", "とめて"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Closing the window when it's noisy outside: まどを しめてください.",
        "errorType": "vocab_collocation", "conceptId": "vocab_context", "vocabIds": ["しめる"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "この りょうりは とうがらしが たくさん 入(はい)っていて、とても （　） です。",
        "choices": ["からい", "あまい", "すっぱい", "にがい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Food with lots of chili peppers is very spicy: からい.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["からい"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "うちへ 入(はい)る ときは、げんかんで くつを （　） ください。",
        "choices": ["ぬいで", "はいて", "きて", "かぶって"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Taking off shoes at the entrance when entering a house: くつを ぬいでください.",
        "errorType": "vocab_collocation", "conceptId": "vocab_context", "vocabIds": ["ぬぐ"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "よごれた シャツを あらう ために、（　） を します。",
        "choices": ["せんたく", "そうじ", "りょうり", "べんきょう"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Doing laundry to wash dirty shirts: せんたくを します.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["せんたく"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "じかんを みる ために、うでに （　） を します。",
        "choices": ["とけい", "めがね", "ぼうし", "ゆびわ"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Wearing a wristwatch (とけい) on the wrist to check the time.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["とけい"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "あたらしい かんじを （　） ために、なんども ノートに かきます。",
        "choices": ["おぼえる", "わすれる", "なくす", "おとす"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Writing repeatedly in a notebook in order to memorize (おぼえる) new kanji.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["おぼえる"]
    },

    # 4. Paraphrases (5: Q31-Q35)
    {
        "category": "Paraphrases",
        "question": "この いえの にわは <u>あまり ひろく ありません</u>。",
        "choices": [
            "この いえの にわは せまいです。",
            "この いえの にわは とても ひろいです。",
            "この いえの にわは とても あかるいです。",
            "この いえの にわは とても あたらしいです。"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "Not very spacious (あまりひろくありません) means narrow/cramped (せまいです).",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["せまい"]
    },
    {
        "category": "Paraphrases",
        "question": "おとうとは <u>まいしゅう どようびに ともだちと やきゅうを します</u>。",
        "choices": [
            "おとうとは まいしゅう どようびに スポーツを します。",
            "おとうとは まいしゅう どようびに おんがくを ききます。",
            "おとうとは まいしゅう どようびに ほんを よみます。",
            "おとうとは まいしゅう どようびに りょうりを つくります。"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "Playing baseball every Saturday corresponds to playing sports (スポーツを します).",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["スポーツ"]
    },
    {
        "category": "Paraphrases",
        "question": "この かばんは <u>おもく ありません</u>。",
        "choices": [
            "この かばんは かるいです。",
            "この かばんは とても おもいです。",
            "この かばんは たかいです。",
            "この かばんは ふるいです。"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "Not heavy (おもくありません) means light (かるいです).",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["かるい"]
    },
    {
        "category": "Paraphrases",
        "question": "でんしゃは <u>ごぜん 8じ45ふんに えきを でます</u>。",
        "choices": [
            "でんしゃは ごぜん 9じ15ふんまえに えきを でます。",
            "でんしゃは ごぜん 9じ15ふんすぎに えきを でます。",
            "でんしゃは ごぜん 8じ15ふんに えきを でます。",
            "でんしゃは ごぜん 8じちょうどに えきを でます。"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "8:45 AM is 15 minutes before 9:00 AM (9じ15ふんまえ).",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["まえ"]
    },
    {
        "category": "Paraphrases",
        "question": "やまださんは <u>えいごを はなす のが とても じょうずです</u>。",
        "choices": [
            "やまださんは えいごを よく はなす ことが できます。",
            "やまださんは えいごが ぜんぜん わかりません。",
            "やまださんは えいごを はなす のが へたです。",
            "やまださんは えいごが きらいです。"
        ],
        "answer": 1, "difficulty": "hard",
        "explanation": "Being very good at speaking English corresponds to being able to speak English well.",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["えいご"]
    },

    # 5. Sentential Grammar 1 (16: Q36-Q51)
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "まいあさ 7じ（　） あさごはんを 食べます。",
        "choices": ["に", "で", "を", "へ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Particle に marks a specific time ('eat breakfast at 7:00').",
        "errorType": "particle_confusion", "conceptId": "grammar_particle_ni_time", "vocabIds": ["あさごはん"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "ゆうびんきょく（　） まえに あかい ポストが あります。",
        "choices": ["の", "に", "を", "で"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Particle の connects noun + location word: ゆうびんきょくの まえに ('in front of the post office').",
        "errorType": "particle_confusion", "conceptId": "grammar_particle_no", "vocabIds": ["ゆうびんきょく"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "とうきょう（　） きょうとまで しんかんせんで 2じかんはん かかります。",
        "choices": ["から", "に", "で", "を"],
        "answer": 1, "difficulty": "easy",
        "explanation": "とうきょうから きょうとまで ('from Tokyo to Kyoto').",
        "errorType": "particle_confusion", "conceptId": "grammar_particle_kara", "vocabIds": ["しんかんせん"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "くすりを （　） から、すこし ねます。",
        "choices": ["のんで", "のみ", "のむ", "のんだ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Te-form + から means 'after taking medicine'.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_te_kara", "vocabIds": ["くすり"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "きのう 見(み)た えいがは あまり （　） です。",
        "choices": ["おもしろくなかった", "おもしろい", "おもしろくない", "おもしろかった"],
        "answer": 1, "difficulty": "easy",
        "explanation": "あまり + past negative i-adjective: おもしろくなかったです ('wasn't very interesting').",
        "errorType": "tense_aspect", "conceptId": "grammar_i_adj_past_neg", "vocabIds": ["おもしろい"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "びょういんの なかで けいたいでんわを （　） ください。",
        "choices": ["つかわないで", "つかわなくて", "つかわない", "つかって"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Nai-form + で ください makes a negative request ('Please do not use mobile phones inside the hospital').",
        "errorType": "conjugation_error", "conceptId": "grammar_naide_kudasai", "vocabIds": ["けいたいでんわ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "おとうとは なっとうを （　） ことが あります。",
        "choices": ["たべた", "たべる", "たべて", "たべ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Ta-form + ことが あります expresses past experience ('has eaten natto').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_ta_koto_ga_aru", "vocabIds": ["なっとう"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "11がつに なって、まいにち さむく （　）。",
        "choices": ["なりました", "しました", "ありました", "いました"],
        "answer": 1, "difficulty": "medium",
        "explanation": "I-adjective adverbial form + なりました ('became cold every day').",
        "errorType": "verb_choice", "conceptId": "grammar_i_adj_ku_naru", "vocabIds": ["さむい"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "かさを （　） うちを 出(で)て しまいました。",
        "choices": ["もたないで", "もたなくて", "もたない", "もって"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Nai-form + で means 'without taking an umbrella'.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_naide", "vocabIds": ["かさ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "あには ピアノを （　） のが じょうずです。",
        "choices": ["ひく", "ひいて", "ひいた", "ひき"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Dictionary form + のが じょうずです ('good at playing the piano').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_no_ga_jouzu", "vocabIds": ["ピアノ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "きょうとは とても （　） まちです。",
        "choices": ["きれいな", "きれいに", "きれいで", "きれい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Na-adjective modifying a noun (まち) takes な: きれいなまち.",
        "errorType": "conjugation_error", "conceptId": "grammar_na_adj_noun", "vocabIds": ["きれい"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "ともだちが わたしに 日本語(にほんご)を （　） くれました。",
        "choices": ["おしえて", "おしえ", "おしえる", "おしえた"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Te-form + くれました ('taught Japanese to me').",
        "errorType": "giving_receiving", "conceptId": "grammar_te_kureru", "vocabIds": ["おしえる"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "あたまが いたいなら、むりを しない （　） が いいですよ。",
        "choices": ["ほう", "こと", "もの", "とき"],
        "answer": 1, "difficulty": "medium",
        "explanation": "V-nai + ほうが いいですよ ('You'd better not overdo it').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_hou_ga_ii", "vocabIds": ["むり"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "じゅぎょうが なんじに （　） か おしえて ください。",
        "choices": ["おわる", "おわって", "おわった", "おわり"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Interrogative clause + か + おしえてください ('Please tell me what time class ends').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_embedded_question", "vocabIds": ["おわる"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "こくばんに じが （　） あります。",
        "choices": ["かいて", "かかれて", "かく", "かいた"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Transitive verb te-form + あります describes a deliberate state ('letters are written on the blackboard').",
        "errorType": "conjugation_error", "conceptId": "grammar_te_aru", "vocabIds": ["こくばん"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "しゅうまつは ほんを よんだり、テレビを （　） します。",
        "choices": ["みたり", "みて", "みる", "みた"],
        "answer": 1, "difficulty": "hard",
        "explanation": "～たり ～たり します lists representative actions.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_tari_tari", "vocabIds": ["テレビ"]
    },

    # 6. Sentential Grammar 2 (5: Q52-Q56)
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "いもうとは ＿＿＿ ＿＿＿ ★ ＿＿＿ あります。",
        "choices": ["ひこうきに", "が", "のった", "こと"],
        "answer": 4, "difficulty": "easy",
        "explanation": "Order: ひこうきに (1) のった (3) こと (4 - ★) が (2) あります.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["ひこうき"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "きのうの ごご ＿＿＿ ＿＿＿ ★ ＿＿＿ ました。",
        "choices": ["スーパーで", "りんごを", "かい", "あかい"],
        "answer": 2, "difficulty": "medium",
        "explanation": "Order: スーパーで (1) あかい (4) りんごを (2 - ★) かい (3) ました.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["りんご"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "つぎの じゅぎょうに ＿＿＿ ＿＿＿ ★ ＿＿＿ ください。",
        "choices": ["きょうかしょを", "きょうしつへ", "きて", "もって"],
        "answer": 4, "difficulty": "medium",
        "explanation": "Order: きょうしつへ (2) きょうかしょを (1) もって (4 - ★) きて (3) ください.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["きょうかしょ"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "あたらしい ＿＿＿ ＿＿＿ ★ ＿＿＿ ありません。",
        "choices": ["ホテルには", "あまり", "へやが", "ひろい"],
        "answer": 4, "difficulty": "hard",
        "explanation": "Order: ホテルには (1) あまり (2) ひろい (4 - ★) へやが (3) ありません.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["ホテル"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "あねは ＿＿＿ ＿＿＿ ★ ＿＿＿ います。",
        "choices": ["ゆうめいな", "なりたいと", "かしゅに", "おもって"],
        "answer": 2, "difficulty": "hard",
        "explanation": "Order: ゆうめいな (1) かしゅに (3) なりたいと (2 - ★) おもって (4) います.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["かしゅ"]
    },

    # 7. Text Grammar (5: Q57-Q61)
    {
        "category": "Text Grammar",
        "passage": "わたしは まいしゅう どようびに スーパーへ かいものに 行(い)きます。この スーパーは やさいが やすくて、とても [22]。きのうは ともだちが うちに [23] ので、いっしょに カレーを つくりました。ふたりで たべた カレーは とても [24]。らいしゅうは みんなで こうえんへ [25] と おもいます。てんきが いいと [26] ですね。",
        "question": "[22]",
        "choices": ["べんりです", "べんりでした", "べんりな", "べんりに"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Present descriptive statement ('this supermarket has cheap vegetables and is very convenient'): べんりです.",
        "errorType": "tense_aspect", "conceptId": "grammar_text_cloze", "vocabIds": ["べんり"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしは まいしゅう どようびに スーパーへ かいものに 行(い)きます。この スーパーは やさいが やすくて、とても [22]。きのうは ともだちが うちに [23] ので、いっしょに カレーを つくりました。ふたりで たべた カレーは とても [24]。らいしゅうは みんなで こうえんへ [25] と おもいます。てんきが いいと [26] ですね。",
        "question": "[23]",
        "choices": ["きた", "くる", "きて", "こない"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Past event ('because my friend came to my house yesterday'): きた.",
        "errorType": "tense_aspect", "conceptId": "grammar_text_cloze", "vocabIds": ["くる"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしは まいしゅう どようびに スーパーへ かいものに 行(い)きます。この スーパーは やさいが やすくて、とても [22]。きのうは ともだちが うちに [23] ので、いっしょに カレーを つくりました。ふたりで たべた カレーは とても [24]。らいしゅうは みんなで こうえんへ [25] と おもいます。てんきが いいと [26] ですね。",
        "question": "[24]",
        "choices": ["おいしかったです", "おいしいです", "おいしくないです", "おいしくなかったです"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Past positive i-adjective ('the curry we ate together was very delicious'): おいしかったです.",
        "errorType": "tense_aspect", "conceptId": "grammar_text_cloze", "vocabIds": ["おいしい"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしは まいしゅう どようびに スーパーへ かいものに 行(い)きます。この スーパーは やさいが やすくて、とても [22]。きのうは ともだちが うちに [23] ので、いっしょに カレーを つくりました。ふたりで たべた カレーは とても [24]。らいしゅうは みんなで こうえんへ [25] と おもいます。てんきが いいと [26] ですね。",
        "question": "[25]",
        "choices": ["いこう", "いきます", "いった", "いかない"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Volitional form + と おもいます ('I think we will go to the park next week'): いこう.",
        "errorType": "conjugation_error", "conceptId": "grammar_text_cloze", "vocabIds": ["いく"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしは まいしゅう どようびに スーパーへ かいものに 行(い)きます。この スーパーは やさいが やすくて、とても [22]。きのうは ともだちが うちに [23] ので、いっしょに カレーを つくりました。ふたりで たべた カレーは とても [24]。らいしゅうは みんなで こうえんへ [25] と おもいます。てんきが いいと [26] ですね。",
        "question": "[26]",
        "choices": ["いい", "よかった", "よくない", "よくなかった"],
        "answer": 1, "difficulty": "hard",
        "explanation": "～と いいですね ('It would be nice if the weather is good'): いい.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_text_cloze", "vocabIds": ["いい"]
    },

    # 8. Comprehension (Short passages) (3: Q62-Q64)
    {
        "category": "Comprehension (Short passages)",
        "passage": "(1) きのうは ちちの ひでした。わたしは おかしやで おいしい チョコレートを かって、ちちに あげました。ちちは とても よろこびました。",
        "question": "きのう この 人(ひと)は ちちに なにを あげましたか。",
        "choices": [
            "チョコレート",
            "ネクタイ",
            "ハンカチ",
            "ほん"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "They bought delicious chocolate at a sweet shop and gave it to their father.",
        "errorType": "reading_detail", "conceptId": "reading_short", "vocabIds": ["チョコレート"]
    },
    {
        "category": "Comprehension (Short passages)",
        "passage": "(2) けんたさんへ\nつくえの うえに おにぎりが 2つ あります。じゅくへ 行(い)く まえに たべて ください。わたしは 6じに かえります。\nはは",
        "question": "つくえの うえに なにが ありますか。",
        "choices": ["おにぎり", "サンドイッチ", "りんご", "ジュース"],
        "answer": 1, "difficulty": "easy",
        "explanation": "There are 2 rice balls on the desk (つくえの うえに おにぎりが 2つ あります).",
        "errorType": "reading_detail", "conceptId": "reading_short", "vocabIds": ["おにぎり"]
    },
    {
        "category": "Comprehension (Short passages)",
        "passage": "(3) わたしは まいしゅう きんようびの よる、えきの ちかくの きっさてんへ 行(い)きます。そこの コーヒーは とても おいしくて、いっしゅうかんの つかれが とれます。",
        "question": "この 人(ひと)は どうして きっさてんへ 行(い)きますか。",
        "choices": [
            "コーヒーが とても おいしくて つかれが とれるから",
            "しゅくだいを したいから",
            "ばんごはんを つくりたくないから",
            "ともだちと べんきょうしたいから"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "The coffee there is delicious and relieves the week's fatigue.",
        "errorType": "reading_detail", "conceptId": "reading_short", "vocabIds": ["きっさてん"]
    },

    # 9. Comprehension (Mid-size passages) (2: Q65-Q66)
    {
        "category": "Comprehension (Mid-size passages)",
        "passage": "わたしは ことしの 4がつから おおさかの かいしゃで はたらいて います。かいしゃは うめだに あって、うちから でんしゃで 30ぷんぐらい かかります。しごとは まいにち いそがしいですが、かいしゃの ひとたちは みんな しんせつで、わからない ことが あると やさしく おしえて くれます。しゅうまつは ともだちと おいしい たべものを 食べに 行(い)く のが たのしみです。",
        "question": "この 人(ひと)は うちから かいしゃまで どの くらい かかりますか。",
        "choices": [
            "でんしゃで 30ぷんぐらい",
            "バスで 1じかんぐらい",
            "あるいて 15ふんぐらい",
            "じてんしゃで 20ぷんぐらい"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "It takes about 30 minutes by train from home to the company (うちから でんしゃで 30ぷんぐらい かかります).",
        "errorType": "reading_detail", "conceptId": "reading_mid", "vocabIds": ["かいしゃ"]
    },
    {
        "category": "Comprehension (Mid-size passages)",
        "passage": "わたしは ことしの 4がつから おおさかの かいしゃで はたらいて います。かいしゃは うめだに あって、うちから でんしゃで 30ぷんぐらい かかります。しごとは まいにち いそがしいですが、かいしゃの ひとたちは みんな しんせつで、わからない ことが あると やさしく おしえて くれます。しゅうまつは ともだちと おいしい たべものを 食べに 行(い)く のが たのしみです。",
        "question": "この 人(ひと)の しゅうまつの たのしみは なんですか。",
        "choices": [
            "ともだちと おいしい たべものを 食べに 行く こと",
            "うちで ゆっくり ねる こと",
            "ひとりで えいがを 見る こと",
            "こうえんで さんぽする こと"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "Their weekend enjoyment is going out to eat delicious food with friends.",
        "errorType": "reading_comprehension", "conceptId": "reading_mid", "vocabIds": ["しゅうまつ"]
    },

    # 10. Information Retrieval (1: Q67)
    {
        "category": "Information Retrieval",
        "passage": "【さくら びじゅつかん ごあんない】\n・あいて いる じかん：9:30 ～ 17:00\n・やすみ：かようび\n・りょうきん：おとな 800円 ／ 大学生・高校生 400円 ／ 中学生以下 むりょう（0円）",
        "question": "おとな 2人と 高校生(こうこうせい) 1人が びじゅつかんに 入(はい)ります。おかねは ぜんぶで いくらですか。",
        "choices": ["2,000円", "1,600円", "1,200円", "2,400円"],
        "answer": 1, "difficulty": "medium",
        "explanation": "2 adults (800 x 2 = 1,600) + 1 high school student (400) = 2,000 yen.",
        "errorType": "info_lookup", "conceptId": "reading_info", "vocabIds": ["びじゅつかん"]
    },

    # 11. Task-based Comprehension (7: Q68-Q74)
    {
        "category": "Task-based Comprehension",
        "question": "1番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は どの 飲みもの(のみもの)を かいますか。\n女：おちゃと コーヒーと ジュースが ありますよ。どれが いいですか。\n男：そうですね、きょうは つめたい おちゃを ください。\nおとこの ひと は どの 飲みものを かいますか。",
        "choices": [
            "つめたい おちゃ",
            "あたたかい コーヒー",
            "オレンジジュース",
            "みず"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "He asks for cold tea today (つめたい おちゃを ください).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["おちゃ"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "2番",
        "listeningScript": "かいしゃで ぶちょうが しゃいんに はなして います。しゃいんは いつまでに レポートを だしますか。\n部長：この レポートは、こんしゅうの きんようびの 5じまでに だして ください。\nしゃいんは いつまでに レポートを だしますか。",
        "choices": [
            "こんしゅうの きんようびの 5じまで",
            "らいしゅうの げつようびまで",
            "あしたの 12じまで",
            "きょうの 3じまで"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "The manager asks them to submit the report by 5:00 PM this Friday.",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["レポート"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "3番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。ふたりは あした どこへ 行(い)きますか。\n男：あしたは にちようびですね。どこかへ 行きませんか。\n女：そうですね、あたらしく できた びじゅつかんへ 行きましょう。\n男：いいですね。そう しましょう。\nふたりは あした どこへ 行きますか。",
        "choices": [
            "あたらしい びじゅつかん",
            "えきの まえの えいがかん",
            "おおきい どうぶつえん",
            "うみの ちかくの こうえん"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "They decide to go to the newly opened art museum.",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["びじゅつかん"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "4番",
        "listeningScript": "みせで おとこの ひとと みせの ひとが はなして います。おとこの ひと は どの ノートを かいますか。\n男：すみません、この ノートを ください。\n女：おおきいのと ちいさいのと ありますが、どちらに なさいますか。\n男：ちいさいのを 3さつ ください。\nおとこの ひと は どの ノートを かいますか。",
        "choices": [
            "ちいさい ノート",
            "おおきい ノート",
            "あかい ノート",
            "あつい ノート"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "He asks for three small notebooks (ちいさいのを 3さつ ください).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["ノート"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "5番",
        "listeningScript": "きょうしつで せんせいが がくせいに はなして います。がくせいは まず なにを しますか。\n先生：みなさん、きょうかしょの 20ページを あけてから、こたえを ノートに かいて ください。\nがくせいは まず なにを しますか。",
        "choices": [
            "きょうかしょの 20ページを あける",
            "ノートに こたえを かく",
            "じしょを ひく",
            "しつもんを する"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "The teacher says to open page 20 of the textbook first (20ページを あけてから).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["ページ"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "6番",
        "listeningScript": "おんなの ひとと おとこの ひとが でんわで はなして います。ふたりは なんじに レストランの まえで あいますか。\n女：ばんごはんは 7じからですね。6じ45ふんに レストランの まえで あいましょう。\n男：はい、6じ45ふんですね。わかりました。\nふたりは なんじに レストランの まえで あいますか。",
        "choices": ["6じ45ふん", "7じ", "6じ15ふん", "7じ15ふん"],
        "answer": 1, "difficulty": "medium",
        "explanation": "They agree to meet in front of the restaurant at 6:45 (6じ45ふん).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["レストラン"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "7番",
        "listeningScript": "うちで おんなの ひとと おとこの ひとが はなして います。おとこの ひと は なにを かって きますか。\n女：あしたの あさごはんの パンが ありませんよ。ぎゅうにゅうと たまごは ありますが。\n男：じゃあ、これから パンを かって きますね。\nおとこの ひと は なにを かって きますか。",
        "choices": [
            "パン",
            "ぎゅうにゅうと たまご",
            "パンと ぎゅうにゅう",
            "たまご だけ"
        ],
        "answer": 1, "difficulty": "hard",
        "explanation": "Milk and eggs are already there, so he goes out to buy bread (パン).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["パン"]
    },

    # 12. Comprehension of Key Points (6: Q75-Q80)
    {
        "category": "Comprehension of Key Points",
        "question": "1番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は どようびに なにを しましたか。\n女：たなかさん、どようびは なにを しましたか。\n男：ともだちと テニスを したり、えいがを 見(み)たり しました。\nおとこの ひと は どようびに なにを しましたか。",
        "choices": [
            "ともだちと テニスを したり えいがを 見たり した",
            "うちで ずっと ねていた",
            "としょかんで べんきょうした",
            "かぞくと りょこうに 行った"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "He played tennis and watched a movie with his friend.",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["テニス"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "2番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。おんなの ひと は どうして この くつを かいましたか。\n男：いい くつですね。あたらしいですか。\n女：ええ、とても かるくて あるきやすいので、きのう かいました。\nおんなの ひと は どうして この くつを かいましたか。",
        "choices": [
            "かるくて あるきやすいから",
            "とても やすかったから",
            "いろが しろいから",
            "あねに すすめられたから"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "She bought them because they are very light and easy to walk in.",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["くつ"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "3番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は どの くらい ギターを ならって いますか。\n女：すずきさんは ギターが じょうずですね。どの くらい ならって いますか。\n男：きょねんの 10がつに はじめましたから、6かげつに なります。\nおとこの ひと は どの くらい ギターを ならって いますか。",
        "choices": [
            "6かげつ",
            "1ねん",
            "3かげつ",
            "2ねん"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "He started in October last year, so it has been 6 months (6かげつ).",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["ギター"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "4番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。おんなの ひと は くだもので なにが いちばん すきですか。\n男：きむらさんは りんごと みかんと どちらが すきですか。\n女：どちらも すきですが、いちばん すきなのは いちごです。あまくて かわいいですから。\nおんなの ひと は くだもので なにが いちばん すきですか。",
        "choices": ["いちご", "りんご", "みかん", "バナナ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Her favorite fruit is strawberries (いちばん すきなのは いちごです).",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["いちご"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "5番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は まいあさ なんぷん さんぽしますか。\n女：やまださんは まいあさ さんぽを して いますか。\n男：はい、あさ 6じから 6じ40ぷんまで 40ぷん さんぽして います。\nおとこの ひと は まいあさ どの くらい さんぽしますか。",
        "choices": ["40ぷん", "20ぷん", "30ぷん", "1じかん"],
        "answer": 1, "difficulty": "easy",
        "explanation": "He walks from 6:00 to 6:40 AM, which is 40 minutes (40ぷん).",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["さんぽ"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "6番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。おんなの ひと は どうして きのう かいしゃを やすみましたか。\n男：きのうは どうしたんですか。かいしゃを やすみましたね。\n女：すみません、あたまが いたくて ねつが あったので、びょういんへ 行(い)きました。\nおんなの ひと は どうして きのう かいしゃを やすみましたか。",
        "choices": [
            "あたまが いたくて ねつが あったから",
            "でんしゃが とまって いたから",
            "かぞくが りょこうに 来たから",
            "ぎんこうへ 行く ようじが あったから"
        ],
        "answer": 1, "difficulty": "hard",
        "explanation": "She had a headache and a fever and went to the hospital.",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["ねつ"]
    },

    # 13. Verbal Expressions (5: Q81-Q85)
    {
        "category": "Verbal Expressions",
        "question": "1番",
        "listeningScript": "よる ねる まえに かぞくに なんと いいますか。\n1. おやすみなさい。\n2. おはようございます。\n3. こんにちは。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Before going to sleep at night: 「おやすみなさい。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["おやすみなさい"]
    },
    {
        "category": "Verbal Expressions",
        "question": "2番",
        "listeningScript": "これから ごはんを 食べます。なんと いいますか。\n1. いただきます。\n2. ごちそうさまでした。\n3. おねがいします。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Before starting a meal: 「いただきます。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["いただきます"]
    },
    {
        "category": "Verbal Expressions",
        "question": "3番",
        "listeningScript": "あさ うちを 出(で)ます。かぞくに なんと いいますか。\n1. いってきます。\n2. ただいま。\n3. おかえりなさい。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Leaving home in the morning: 「いってきます。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["いってきます"]
    },
    {
        "category": "Verbal Expressions",
        "question": "4番",
        "listeningScript": "ともだちの あしを ふんで しまいました。なんと いいますか。\n1. ごめんなさい。\n2. ありがとう。\n3. どういたしまして。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Apologizing after stepping on a friend's foot: 「ごめんなさい。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["ごめんなさい"]
    },
    {
        "category": "Verbal Expressions",
        "question": "5番",
        "listeningScript": "ともだちが テストで 100てんを とりました。なんと いいますか。\n1. おめでとうございます。\n2. おだいじに。\n3. ざんねんですね。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Congratulating a friend on scoring 100: 「おめでとうございます。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["おめでとう"]
    },

    # 14. Quick Response (6: Q86-Q91)
    {
        "category": "Quick Response",
        "question": "1番",
        "listeningScript": "女：おなまえは なんですか。\n1. たなか けんじです。\n2. 25さいです。\n3. にほんじんです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'What is your name?': 「たなか けんじです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["なまえ"]
    },
    {
        "category": "Quick Response",
        "question": "2番",
        "listeningScript": "男：きょうは なんがつ なんにちですか。\n1. 12がつ 7かです。\n2. げつようびです。\n3. 10じです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'What is today's month and date?': 「12がつ 7かです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["なんにち"]
    },
    {
        "category": "Quick Response",
        "question": "3番",
        "listeningScript": "女：ここに すわっても いいですか。\n1. はい、どうぞ。\n2. いいえ、すわりません。\n3. はい、いすです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Granting permission ('May I sit here?'): 「はい、どうぞ。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["すわる"]
    },
    {
        "category": "Quick Response",
        "question": "4番",
        "listeningScript": "男：りょこうは どうでしたか。\n1. とても たのしかったです。\n2. ほっかいどうへ 行きます。\n3. ひこうきで 1じかん半です。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Answering 'How was the trip?': 「とても たのしかったです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["りょこう"]
    },
    {
        "category": "Quick Response",
        "question": "5番",
        "listeningScript": "女：おくには どちらですか。\n1. ミャンマーです。\n2. とうきょうに あります。\n3. らいねん かえります。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'Where is your home country?': 「ミャンマーです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["くに"]
    },
    {
        "category": "Quick Response",
        "question": "6番",
        "listeningScript": "男：この ほんは いくらですか。\n1. 1,200えんです。\n2. 3さつ あります。\n3. としょかんの ほんです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'How much is this book?': 「1,200えんです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["いくら"]
    },
]

verify_items(40, items)
build_test(40, "2026-12-07T12:29:00Z", items)
