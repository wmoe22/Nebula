import sys
sys.path.insert(0, ".tmp_gen9")
from builder import build_test
from check_dup import verify_items

items = [
    # 1. Kanji Reading (12: Q1-Q12)
    {
        "category": "Kanji Reading",
        "question": "<u>火曜日</u>に びょういんへ 行(い)きます。",
        "choices": ["かようび", "すいようび", "もくようび", "きんようび"],
        "answer": 1, "difficulty": "easy",
        "explanation": "火曜日 (かようび) = Tuesday.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["かようび", "火曜日"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>来年</u>の 春(はる)に 日本(にほん)へ 行(い)きたいです。",
        "choices": ["らいねん", "ことし", "きょねん", "まいねん"],
        "answer": 1, "difficulty": "easy",
        "explanation": "来年 (らいねん) = next year.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["らいねん", "来年"]
    },
    {
        "category": "Kanji Reading",
        "question": "この みちは とても <u>狭い</u> です。",
        "choices": ["せまい", "ひろい", "ながい", "みじかい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "狭い (せまい) = narrow.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["せまい", "狭い"]
    },
    {
        "category": "Kanji Reading",
        "question": "みかんを <u>六つ</u> もらいました。",
        "choices": ["むっつ", "いつつ", "ななつ", "やっつ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "六つ (むっつ) = six (objects).",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["むっつ", "六つ"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>左手</u>で おはしを もって います。",
        "choices": ["ひだりて", "みぎて", "りょうて", "かたて"],
        "answer": 1, "difficulty": "medium",
        "explanation": "左手 (ひだりて) = left hand.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["ひだりて", "左手"]
    },
    {
        "category": "Kanji Reading",
        "question": "あにの ともだちは <u>大学生</u> です。",
        "choices": ["だいがくせい", "こうこうせい", "ちゅうがくせい", "しょうがくせい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "大学生 (だいがくせい) = university student.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["だいがくせい", "大学生"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>毎朝</u> 7じに コーヒーを 飲(の)みます。",
        "choices": ["まいあさ", "まいばん", "まいにち", "まいしゅう"],
        "answer": 1, "difficulty": "easy",
        "explanation": "毎朝 (まいあさ) = every morning.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["まいあさ", "毎朝"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>青い</u> ノートに なまえを かきました。",
        "choices": ["あおい", "あかい", "くろい", "きいろい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "青い (あおい) = blue.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["あおい", "青い"]
    },
    {
        "category": "Kanji Reading",
        "question": "あしたは <u>天気</u>が いいでしょう。",
        "choices": ["てんき", "でんき", "げんき", "でんわ"],
        "answer": 1, "difficulty": "medium",
        "explanation": "天気 (てんき) = weather.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["てんき", "天気"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>遠く</u>に たかい 山(やま)が 見(み)えます。",
        "choices": ["とおく", "ちかく", "となり", "むこう"],
        "answer": 1, "difficulty": "hard",
        "explanation": "遠く (とおく) = far away / in the distance.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["とおく", "遠く"]
    },
    {
        "category": "Kanji Reading",
        "question": "いぬと いっしょに こうえんを <u>走る</u> のが すきです。",
        "choices": ["はしる", "あるく", "およぐ", "とぶ"],
        "answer": 1, "difficulty": "medium",
        "explanation": "走る (はしる) = run.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["はしる", "走る"]
    },
    {
        "category": "Kanji Reading",
        "question": "まいにち 6じに <u>起きる</u> ように して います。",
        "choices": ["おきる", "ねる", "たつ", "すわる"],
        "answer": 1, "difficulty": "hard",
        "explanation": "起きる (おきる) = wake up / get up.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["おきる", "起きる"]
    },

    # 2. Orthography (8: Q13-Q20)
    {
        "category": "Orthography",
        "question": "しゅうまつに <u>やま</u>へ のぼりに 行(い)きます。",
        "choices": ["山", "川", "海", "空"],
        "answer": 1, "difficulty": "easy",
        "explanation": "やま = 山 (mountain).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["やま", "山"]
    },
    {
        "category": "Orthography",
        "question": "あおい <u>そら</u>に とりが とんで います。",
        "choices": ["空", "海", "山", "川"],
        "answer": 1, "difficulty": "easy",
        "explanation": "そら = 空 (sky).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["そら", "空"]
    },
    {
        "category": "Orthography",
        "question": "つぎの かどを <u>みぎ</u>に まがって ください。",
        "choices": ["右", "左", "前", "後"],
        "answer": 1, "difficulty": "easy",
        "explanation": "みぎ = 右 (right).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["みぎ", "右"]
    },
    {
        "category": "Orthography",
        "question": "<u>まいとし</u> おしょうがつに いなかへ かえります。",
        "choices": ["毎年", "去年", "今年", "来年"],
        "answer": 1, "difficulty": "easy",
        "explanation": "まいとし = 毎年 (every year).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["まいとし", "毎年"]
    },
    {
        "category": "Orthography",
        "question": "この かばんは <u>かるい</u> ので、べんりです。",
        "choices": ["軽い", "重い", "大きい", "小さい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "かるい = 軽い (light in weight).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["かるい", "軽い"]
    },
    {
        "category": "Orthography",
        "question": "<u>としょかん</u>で しずかに ほんを 読(よ)みます。",
        "choices": ["図書館", "美術館", "映画館", "体育館"],
        "answer": 1, "difficulty": "medium",
        "explanation": "としょかん = 図書館 (library).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["としょかん", "図書館"]
    },
    {
        "category": "Orthography",
        "question": "にちようびに ともだちと <u>えいが</u>を 見(み)ました。",
        "choices": ["映画", "音楽", "英語", "絵画"],
        "answer": 1, "difficulty": "hard",
        "explanation": "えいが = 映画 (movie).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["えいが", "映画"]
    },
    {
        "category": "Orthography",
        "question": "えきの まえの <u>ぎんこう</u>で おかねを おろしました。",
        "choices": ["銀行", "旅行", "飛行", "流行"],
        "answer": 1, "difficulty": "hard",
        "explanation": "ぎんこう = 銀行 (bank).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["ぎんこう", "銀行"]
    },

    # 3. Contextually-defined Expressions (10: Q21-Q30)
    {
        "category": "Contextually-defined Expressions",
        "question": "きのう たくさん コーヒーを 飲(の)んだので、よる （　） ませんでした。",
        "choices": ["ねられ", "おきれ", "たべられ", "のめ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Couldn't sleep at night after drinking lots of coffee: ねられませんでした.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["ねる"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "あつい ので、うえぎを （　） も いいですか。",
        "choices": ["ぬいで", "きて", "はいて", "かぶって"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Taking off a jacket when hot: うえぎを ぬいで.",
        "errorType": "vocab_collocation", "conceptId": "vocab_context", "vocabIds": ["ぬぐ"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "ともだちから まんがを 3さつ （　）。",
        "choices": ["かりました", "かしました", "かえしました", "あげました"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Borrowing 3 manga from a friend: ともだちから かりました.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["かりる"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "でんきを けしたので、へやが （　） なりました。",
        "choices": ["くらく", "あかるく", "ひろく", "せまく"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Turning off the light makes the room dark: くらく なりました.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["くらい"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "へやが あついですから、まどを （　） ください。",
        "choices": ["あけて", "しめて", "けして", "とめて"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Opening the window when the room is hot: まどを あけてください.",
        "errorType": "vocab_collocation", "conceptId": "vocab_context", "vocabIds": ["あける"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "この ケーキは さとうが たくさん 入(はい)っていて、とても （　） です。",
        "choices": ["あまい", "からい", "すっぱい", "しおからい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Cake with lots of sugar is very sweet: あまい.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["あまい"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "あめが ふって きましたから、かさを （　） 行きましょう。",
        "choices": ["さして", "かぶって", "はいて", "ぬいで"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Holding/using an umbrella: かさを さして.",
        "errorType": "vocab_collocation", "conceptId": "vocab_context", "vocabIds": ["さす"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "にちようびに へやの （　） を して、きれいに なりました。",
        "choices": ["そうじ", "せんたく", "りょこう", "かいもの"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Cleaning the room: へやの そうじを して.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["そうじ"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "こくばんの じが よく 見(み)えないので、（　） を かけます。",
        "choices": ["めがね", "とけい", "ぼうし", "ネクタイ"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Putting on glasses (めがね) when text on the blackboard is hard to see.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["めがね"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "たいせつな やくそくを （　） ように、てちょうに かきます。",
        "choices": ["わすれない", "おぼえない", "しらべない", "なくさない"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Writing in a notebook so as not to forget (わすれない ように) an important appointment.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["わすれる"]
    },

    # 4. Paraphrases (5: Q31-Q35)
    {
        "category": "Paraphrases",
        "question": "この みちは <u>あまり せまく ありません</u>。",
        "choices": [
            "この みちは ひろいです。",
            "この みちは とても せまいです。",
            "この みちは とても ながいです。",
            "この みちは とても ふるいです。"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "Not very narrow (あまりせまくありません) means wide (ひろいです).",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["ひろい"]
    },
    {
        "category": "Paraphrases",
        "question": "あねは <u>まいにち 1じかんぐらい プールで およぎます</u>。",
        "choices": [
            "あねは まいにち すいえいを します。",
            "あねは まいにち テニスを します。",
            "あねは まいにち サッカーを します。",
            "あねは まいにち やきゅうを します。"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "Swimming in the pool every day corresponds to doing swimming (すいえいを します).",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["すいえい"]
    },
    {
        "category": "Paraphrases",
        "question": "この はこは <u>かるく ありません</u>。",
        "choices": [
            "この はこは おもいです。",
            "この はこは とても かるいです。",
            "この はこは ちいさいです。",
            "この はこは やすいです。"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "Not light (かるくありません) means heavy (おもいです).",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["おもい"]
    },
    {
        "category": "Paraphrases",
        "question": "かいぎは <u>ごご 2じ10ぷんすぎに おわりました</u>。",
        "choices": [
            "かいぎは ごご 2じ15ふんに おわりました。",
            "かいぎは ごご 2じ5ふんに おわりました。",
            "かいぎは ごご 2じちょうどに おわりました。",
            "かいぎは ごご 1じ50ぷんに おわりました。"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "After 2:10 PM (2じ10ぷんすぎ) matches 2:15 PM.",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["すぎ"]
    },
    {
        "category": "Paraphrases",
        "question": "ちちは <u>りょうりを つくる のが とても じょうずです</u>。",
        "choices": [
            "ちちは おいしい りょうりを つくる ことが できます。",
            "ちちは りょうりを ぜんぜん つくりません。",
            "ちちは りょうりを つくる のが へたです。",
            "ちちは りょうりが きらいです。"
        ],
        "answer": 1, "difficulty": "hard",
        "explanation": "Being very good at cooking corresponds to being able to make delicious dishes.",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["りょうり"]
    },

    # 5. Sentential Grammar 1 (16: Q36-Q51)
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "きのうの よる 11じはん（　） ねました。",
        "choices": ["に", "で", "を", "へ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Particle に marks a specific time ('went to bed at 11:30 PM').",
        "errorType": "particle_confusion", "conceptId": "grammar_particle_ni_time", "vocabIds": ["ねる"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "えき（　） となりに おおきい ぎんこうが あります。",
        "choices": ["の", "に", "を", "で"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Particle の connects noun + location word: えきの となりに ('next to the station').",
        "errorType": "particle_confusion", "conceptId": "grammar_particle_no", "vocabIds": ["えき"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "うち（　） かいしゃまで でんしゃで 40ぷん かかります。",
        "choices": ["から", "に", "で", "を"],
        "answer": 1, "difficulty": "easy",
        "explanation": "うちから かいしゃまで ('from home to the company').",
        "errorType": "particle_confusion", "conceptId": "grammar_particle_kara", "vocabIds": ["かいしゃ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "しゅくだいを （　） から、テレビを 見(み)ます。",
        "choices": ["して", "し", "する", "した"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Te-form + から means 'after doing homework'.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_te_kara", "vocabIds": ["しゅくだい"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "きのう かった りんごは あまり （　） です。",
        "choices": ["あまくなかった", "あまい", "あまくない", "あまかった"],
        "answer": 1, "difficulty": "easy",
        "explanation": "あまり + past negative i-adjective: あまくなかったです ('wasn't very sweet').",
        "errorType": "tense_aspect", "conceptId": "grammar_i_adj_past_neg", "vocabIds": ["あまい"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "この へやで しゃしんを （　） ください。",
        "choices": ["とらないで", "とらなくて", "とらない", "とって"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Nai-form + で ください makes a negative request ('Please do not take photos in this room').",
        "errorType": "conjugation_error", "conceptId": "grammar_naide_kudasai", "vocabIds": ["しゃしん"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "わたしは おきなわへ （　） ことが あります。",
        "choices": ["いった", "いく", "いって", "いき"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Ta-form + ことが あります expresses past experience ('have been to Okinawa').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_ta_koto_ga_aru", "vocabIds": ["いく"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "あきに なって、だんだん すずしく （　）。",
        "choices": ["なりました", "しました", "ありました", "いました"],
        "answer": 1, "difficulty": "medium",
        "explanation": "I-adjective adverbial form + なりました ('gradually became cool').",
        "errorType": "verb_choice", "conceptId": "grammar_i_adj_ku_naru", "vocabIds": ["すずしい"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "さとうを （　） コーヒーを 飲(の)みます。",
        "choices": ["いれないで", "いれなくて", "いれない", "いれて"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Nai-form + で means 'without putting in sugar'.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_naide", "vocabIds": ["さとう"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "いもうとは えを （　） のが じょうずです。",
        "choices": ["かく", "かいて", "かいた", "かき"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Dictionary form + のが じょうずです ('good at drawing pictures').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_no_ga_jouzu", "vocabIds": ["かく"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "やまださんは とても （　） ひとです。",
        "choices": ["しんせつな", "しんせつに", "しんせつで", "しんせつ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Na-adjective modifying a noun (ひと) takes な: しんせつなひと.",
        "errorType": "conjugation_error", "conceptId": "grammar_na_adj_noun", "vocabIds": ["しんせつ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "せんせいが わたしに じしょを （　） くれました。",
        "choices": ["かして", "かし", "かす", "かした"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Te-form + くれました ('lent a dictionary to me').",
        "errorType": "giving_receiving", "conceptId": "grammar_te_kureru", "vocabIds": ["かす"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "かぜを ひいたなら、きょうは おふろに はいらない （　） が いいですよ。",
        "choices": ["ほう", "こと", "もの", "とき"],
        "answer": 1, "difficulty": "medium",
        "explanation": "V-nai + ほうが いいですよ ('You'd better not take a bath today').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_hou_ga_ii", "vocabIds": ["おふろ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "でんしゃが なんじに （　） か おしえて ください。",
        "choices": ["くる", "きて", "きた", "き"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Interrogative clause + か + おしえてください ('Please tell me what time the train arrives').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_embedded_question", "vocabIds": ["でんしゃ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "つくえの うえに メモが （　） あります。",
        "choices": ["おいて", "おかれて", "おく", "おいた"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Transitive verb te-form + あります describes a deliberate state ('a memo has been placed on the desk').",
        "errorType": "conjugation_error", "conceptId": "grammar_te_aru", "vocabIds": ["つくえ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "にちようびは そうじを したり、かいものに （　） します。",
        "choices": ["いったり", "いって", "いく", "いった"],
        "answer": 1, "difficulty": "hard",
        "explanation": "～たり ～たり します lists representative actions.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_tari_tari", "vocabIds": ["かいもの"]
    },

    # 6. Sentential Grammar 2 (5: Q52-Q56)
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "あには ＿＿＿ ＿＿＿ ★ ＿＿＿ あります。",
        "choices": ["しんかんせんに", "が", "のった", "こと"],
        "answer": 4, "difficulty": "easy",
        "explanation": "Order: しんかんせんに (1) のった (3) こと (4 - ★) が (2) あります.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["しんかんせん"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "おととい ＿＿＿ ＿＿＿ ★ ＿＿＿ ました。",
        "choices": ["ほんやで", "じしょを", "かい", "あたらしい"],
        "answer": 2, "difficulty": "medium",
        "explanation": "Order: ほんやで (1) あたらしい (4) じしょを (2 - ★) かい (3) ました.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["じしょ"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "らいしゅうの パーティーに ＿＿＿ ＿＿＿ ★ ＿＿＿ ください。",
        "choices": ["飲みものを", "へやへ", "きて", "もって"],
        "answer": 4, "difficulty": "medium",
        "explanation": "Order: へやへ (2) 飲みものを (1) もって (4 - ★) きて (3) ください.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["飲みもの"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "えきの ＿＿＿ ＿＿＿ ★ ＿＿＿ ありません。",
        "choices": ["ちかくには", "あまり", "みせが", "しずかな"],
        "answer": 4, "difficulty": "hard",
        "explanation": "Order: ちかくには (1) あまり (2) しずかな (4 - ★) みせが (3) ありません.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["みせ"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "おとうとは ＿＿＿ ＿＿＿ ★ ＿＿＿ います。",
        "choices": ["ゆうめいな", "なりたいと", "いしゃに", "おもって"],
        "answer": 2, "difficulty": "hard",
        "explanation": "Order: ゆうめいな (1) いしゃに (3) なりたいと (2 - ★) おもって (4) います.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["いしゃ"]
    },

    # 7. Text Grammar (5: Q57-Q61)
    {
        "category": "Text Grammar",
        "passage": "わたしは まいあさ 6じはんに おきて、こうえんを さんぽします。あさの こうえんは しずかで、くうきが とても [22]。きのうの あさは あめが [23] ので、さんぽに 行きませんでした。そのかわり、うちで ゆっくり 本(ほん)を [24]。きょうは いい てんきですから、これから こうえんへ [25] と おもいます。まいにち うんどうすると、からだが とても [26] なります。",
        "question": "[22]",
        "choices": ["きれいです", "きれいでした", "きれいな", "きれいに"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Present descriptive statement ('the air in the morning park is very clean'): きれいです.",
        "errorType": "tense_aspect", "conceptId": "grammar_text_cloze", "vocabIds": ["くうき"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしは まいあさ 6じはんに おきて、こうえんを さんぽします。あさの こうえんは しずかで、くうきが とても [22]。きのうの あさは あめが [23] ので、さんぽに 行きませんでした。そのかわり、うちで ゆっくり 本(ほん)を [24]。きょうは いい てんきですから、これから こうえんへ [25] と おもいます。まいにち うんどうすると、からだが とても [26] なります。",
        "question": "[23]",
        "choices": ["ふっていた", "ふります", "ふって", "ふらない"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Past ongoing weather ('because it was raining yesterday morning'): ふっていた.",
        "errorType": "tense_aspect", "conceptId": "grammar_text_cloze", "vocabIds": ["あめ"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしは まいあさ 6じはんに おきて、こうえんを さんぽします。あさの こうえんは しずかで、くうきが とても [22]。きのうの あさは あめが [23] ので、さんぽに 行きませんでした。そのかわり、うちで ゆっくり 本(ほん)を [24]。きょうは いい てんきですから、これから こうえんへ [25] と おもいます。まいにち うんどうすると、からだが とても [26] なります。",
        "question": "[24]",
        "choices": ["読みました", "読みます", "読んで", "読まない"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Past action ('instead, I read a book leisurely at home'): 読みました.",
        "errorType": "tense_aspect", "conceptId": "grammar_text_cloze", "vocabIds": ["読む"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしは まいあさ 6じはんに おきて、こうえんを さんぽします。あさの こうえんは しずかで、くうきが とても [22]。きのうの あさは あめが [23] ので、さんぽに 行きませんでした。そのかわり、うちで ゆっくり 本(ほん)を [24]。きょうは いい てんきですから、これから こうえんへ [25] と おもいます。まいにち うんどうすると、からだが とても [26] なります。",
        "question": "[25]",
        "choices": ["いこう", "いきます", "いった", "いかない"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Volitional form + と おもいます ('I think I will go to the park now'): いこう.",
        "errorType": "conjugation_error", "conceptId": "grammar_text_cloze", "vocabIds": ["いく"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしは まいあさ 6じはんに おきて、こうえんを さんぽします。あさの こうえんは しずかで、くうきが とても [22]。きのうの あさは あめが [23] ので、さんぽに 行きませんでした。そのかわり、うちで ゆっくり 本(ほん)を [24]。きょうは いい てんきですから、これから こうえんへ [25] と おもいます。まいにち うんどうすると、からだが とても [26] なります。",
        "question": "[26]",
        "choices": ["げんきに", "げんきな", "げんきです", "げんきで"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Na-adjective + に + なります ('the body becomes very healthy/energetic'): げんきに.",
        "errorType": "conjugation_error", "conceptId": "grammar_text_cloze", "vocabIds": ["げんき"]
    },

    # 8. Comprehension (Short passages) (3: Q62-Q64)
    {
        "category": "Comprehension (Short passages)",
        "passage": "(1) きのうは あねの たんじょうびでした。わたしは デパートで かわいい ハンカチを かって、あねに あげました。あねは とても よろこんで くれました。",
        "question": "きのう この 人(ひと)は あねに なにを あげましたか。",
        "choices": [
            "ハンカチ",
            "ケーキ",
            "ぼうし",
            "とけい"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "They bought a cute handkerchief at the department store and gave it to their older sister.",
        "errorType": "reading_detail", "conceptId": "reading_short", "vocabIds": ["ハンカチ"]
    },
    {
        "category": "Comprehension (Short passages)",
        "passage": "(2) みかさんへ\nれいぞうこの なかに りんごが 3こ あります。おなかが すいたら、たべて ください。わたしは 5じごろ かえります。\nはは",
        "question": "れいぞうこの なかに なにが ありますか。",
        "choices": ["りんご", "みかん", "バナナ", "ケーキ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "There are 3 apples inside the refrigerator (れいぞうこの なかに りんごが 3こ あります).",
        "errorType": "reading_detail", "conceptId": "reading_short", "vocabIds": ["れいぞうこ"]
    },
    {
        "category": "Comprehension (Short passages)",
        "passage": "(3) わたしは まいしゅう すいようびの ごご、としょかんへ 行(い)きます。としょかんは とても しずかで、りょうも おおいので、しゅくだいを する のに とても べんりです。",
        "question": "この 人(ひと)は どうして としょかんへ 行(い)きますか。",
        "choices": [
            "しずかで しゅくだいを する のに べんりだから",
            "ともだちと おしゃべりを したいから",
            "コーヒーを のみたいから",
            "えいがを 見たいから"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "The library is quiet and convenient for doing homework.",
        "errorType": "reading_detail", "conceptId": "reading_short", "vocabIds": ["しずか"]
    },

    # 9. Comprehension (Mid-size passages) (2: Q65-Q66)
    {
        "category": "Comprehension (Mid-size passages)",
        "passage": "わたしは きょねんの 9がつに 日本(にほん)へ 来(き)ました。いま とうきょうの にほんごがっこうで まいにち べんきょうして います。さいしょは かんじが むずかしくて たいへんでしたが、まいにち れんしゅうして、すこしずつ 読(よ)める ように なりました。クラスには いろいろな くにの ともだちが いて、やすみじかんに にほんごで はなす のが とても たのしいです。らいねんは 日本(にほん)の 大学(だいがく)に はいりたいと おもって います。",
        "question": "この 人(ひと)は いま どこで べんきょうして いますか。",
        "choices": [
            "とうきょうの にほんごがっこう",
            "おおさかの 大学",
            "きょうとの こうこう",
            "ほっかいどうの がっこう"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "They are currently studying at a Japanese language school in Tokyo.",
        "errorType": "reading_detail", "conceptId": "reading_mid", "vocabIds": ["にほんごがっこう"]
    },
    {
        "category": "Comprehension (Mid-size passages)",
        "passage": "わたしは きょねんの 9がつに 日本(にほん)へ 来(き)ました。いま とうきょうの にほんごがっこうで まいにち べんきょうして います。さいしょは かんじが むずかしくて たいへんでしたが、まいにち れんしゅうして、すこしずつ 読(よ)める ように なりました。クラスには いろいろな くにの ともだちが いて、やすみじかんに にほんごで はなす のが とても たのしいです。らいねんは 日本(にほん)の 大学(だいがく)に はいりたいと おもって います。",
        "question": "この 人(ひと)は らいねん なにを したいと おもって いますか。",
        "choices": [
            "日本の 大学に はいりたい",
            "くにへ かえりたい",
            "かいしゃで はたらきたい",
            "せかいを りょこうしたい"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "Next year they want to enter a Japanese university (らいねんは 日本の 大学に はいりたいと おもって います).",
        "errorType": "reading_comprehension", "conceptId": "reading_mid", "vocabIds": ["大学"]
    },

    # 10. Information Retrieval (1: Q67)
    {
        "category": "Information Retrieval",
        "passage": "【みどり プール ごあんない】\n・あいて いる じかん：10:00 ～ 20:00\n・やすみ：げつようび\n・りょうきん：おとな 500円 ／ 子ども（中学生まで） 250円\n※ ぼうしを かぶって ください。",
        "question": "おとな 1人と 中学生(ちゅうがくせい) 2人が プールに 入(はい)ります。おかねは ぜんぶで いくらですか。",
        "choices": ["1,000円", "750円", "1,250円", "500円"],
        "answer": 1, "difficulty": "medium",
        "explanation": "1 adult (500) + 2 junior high students (250 x 2 = 500) = 1,000 yen.",
        "errorType": "info_lookup", "conceptId": "reading_info", "vocabIds": ["プール"]
    },

    # 11. Task-based Comprehension (7: Q68-Q74)
    {
        "category": "Task-based Comprehension",
        "question": "1番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。おんなの ひと は どの くだものを かいますか。\n男：りんごと バナナと みかんが ありますね。どれを かいますか。\n女：そうですね、きょうは りんごを 4つ かいましょう。\nおんなの ひと は どの くだものを かいますか。",
        "choices": [
            "りんご",
            "バナナ",
            "みかん",
            "ぶどう"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "She says let's buy 4 apples today (りんごを 4つ かいましょう).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["りんご"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "2番",
        "listeningScript": "きょうしつで せんせいが がくせいに はなして います。がくせいは しゅくだいを いつ だしますか。\n先生：きょうの しゅくだいは、らいしゅうの げつようびまでに だして ください。\nがくせいは しゅくだいを いつ だしますか。",
        "choices": [
            "らいしゅうの げつようびまで",
            "あしたの あさまで",
            "きょうの ごごまで",
            "らいげつの ついたちまで"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "The teacher says to submit the homework by next Monday.",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["だす"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "3番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。ふたりは どこで 昼(ひる)ごはんを 食べますか。\n女：きょうは いい てんきですね。こうえんの ベンチで おべんとうを 食べませんか。\n男：いいですね。そう しましょう。\nふたりは どこで 昼ごはんを 食べますか。",
        "choices": [
            "こうえんの ベンチ",
            "きょうしつの なか",
            "えきの レストラン",
            "かいしゃの しょくどう"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "They decide to eat their bento on a bench in the park.",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["ベンチ"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "4番",
        "listeningScript": "みせで おんなの ひとと みせの ひとが はなして います。おんなの ひと は どの カップを かいますか。\n女：すみません、この コーヒーカップを ください。\n男：しろいのと あおいのと ありますが、どちらに なさいますか。\n女：しろいのを 2つ ください。\nおんなの ひと は どの カップを かいますか。",
        "choices": [
            "しろい カップ",
            "あおい カップ",
            "あかい カップ",
            "くろい カップ"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "She asks for two white coffee cups (しろいのを 2つ ください).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["カップ"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "5番",
        "listeningScript": "うちで ははと むすこが はなして います。むすこは まず なにを しますか。\n母：たろう、てを あらってから おかしを 食べなさい。\n息子：はーい。\nむすこは まず なにを しますか。",
        "choices": [
            "てを あらう",
            "おかしを 食べる",
            "しゅくだいを する",
            "テレビを 見る"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "His mother tells him to wash his hands before eating snacks (てを あらってから).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["あらう"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "6番",
        "listeningScript": "おとこの ひとと おんなの ひとが でんわで はなして います。ふたりは なんじに えきの かいさつぐちで あいますか。\n男：えいがは 3じからですね。2じはんに えきの かいさつぐちで あいましょう。\n女：はい、2じはんですね。わかりました。\nふたりは なんじに えきの かいさつぐちで あいますか。",
        "choices": ["2じはん", "3じ", "2じ", "3じはん"],
        "answer": 1, "difficulty": "medium",
        "explanation": "They agree to meet at the station ticket gate at 2:30 (2じはん).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["かいさつぐち"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "7番",
        "listeningScript": "みせで おとこの ひとと おんなの ひとが はなして います。おんなの ひと は なにを かいますか。\n男：きょうの ばんごはんは カレーですね。にんじんと じゃがいもは ありますよ。\n女：じゃあ、たまねぎと おにくを かいましょう。\nおんなの ひと は なにを かいますか。",
        "choices": [
            "たまねぎと おにく",
            "にんじんと じゃがいも",
            "たまねぎと にんじん",
            "おにく だけ"
        ],
        "answer": 1, "difficulty": "hard",
        "explanation": "Carrots and potatoes are already at home, so she buys onions and meat.",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["たまねぎ"]
    },

    # 12. Comprehension of Key Points (6: Q75-Q80)
    {
        "category": "Comprehension of Key Points",
        "question": "1番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。おんなの ひと は にちようびに なにを しましたか。\n男：すずきさん、にちようびは どこへ 行(い)きましたか。\n女：どこへも 行きませんでした。うちで 音楽(おんがく)を きいたり、りょうりを つくったり しました。\nおんなの ひと は にちようびに なにを しましたか。",
        "choices": [
            "うちで 音楽を きいたり りょうりを つくったり した",
            "うみで およいだ",
            "やまに のぼった",
            "びじゅつかんへ 行った"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "She stayed home listening to music and cooking.",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["音楽"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "2番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は どうして この かばんを かいましたか。\n女：やまださん、あたらしい かばんですね。\n男：ええ、かるくて ポケットが たくさん あるので、とても べんりなんです。\nおとこの ひと は どうして この かばんを かいましたか。",
        "choices": [
            "かるくて ポケットが たくさん あるから",
            "いろが あかいから",
            "とても おおきいから",
            "ともだちに もらったから"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "He bought it because it's light and has many pockets.",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["ポケット"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "3番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。おんなの ひと は どの くらい 日本(にほん)に すんで いますか。\n男：リンさんは 日本語(にほんご)が じょうずですね。日本に 来(き)て どの くらいに なりますか。\n女：きょねんの 4がつに 来ましたから、ちょうど 1ねんに なります。\nおんなの ひと は どの くらい 日本に すんで いますか。",
        "choices": [
            "1ねん",
            "半年",
            "2ねん",
            "3ねん"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "She came in April last year, so it has been exactly 1 year (ちょうど 1ねん).",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["すむ"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "4番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は きせつで いつが いちばん すきですか。\n女：たなかさんは はる と あき と どちらが すきですか。\n男：どちらも すきですが、いちばん すきなのは あきです。すずしくて 食べものが おいしいですから。\nおとこの ひと は いつが いちばん すきですか。",
        "choices": ["あき", "はる", "なつ", "ふゆ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "His favorite season is autumn (いちばん すきなのは あきです).",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["きせつ"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "5番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。おんなの ひと は まいばん なんじかん べんきょうしますか。\n男：さとうさんは まいばん にほんごを べんきょうして いますか。\n女：はい、よる 8じから 9じはんまで 1じかんはん べんきょうして います。\nおんなの ひと は まいばん どの くらい べんきょうしますか。",
        "choices": ["1じかんはん", "1じかん", "2じかん", "30ぷん"],
        "answer": 1, "difficulty": "easy",
        "explanation": "She studies from 8:00 to 9:30 PM, which is 1 hour and a half (1じかんはん).",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["べんきょう"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "6番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は どうして きょう じてんしゃで 来(き)ませんでしたか。\n女：すずきさん、きょうは じてんしゃじゃ ないんですね。\n男：ええ、きのう じてんしゃが こわれて しまったので、バスで 来ました。\nおとこの ひと は どうして じてんしゃで 来ませんでしたか。",
        "choices": [
            "じてんしゃが こわれて しまったから",
            "あめが ふっていたから",
            "あしが いたかったから",
            "かぜが つよかったから"
        ],
        "answer": 1, "difficulty": "hard",
        "explanation": "His bicycle broke yesterday, so he came by bus.",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["こわれる"]
    },

    # 13. Verbal Expressions (5: Q81-Q85)
    {
        "category": "Verbal Expressions",
        "question": "1番",
        "listeningScript": "あさ ともだちに あいました。なんと いいますか。\n1. おはようございます。\n2. こんばんは。\n3. おやすみなさい。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Morning greeting: 「おはようございます。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["おはよう"]
    },
    {
        "category": "Verbal Expressions",
        "question": "2番",
        "listeningScript": "ごはんを 食べおわりました。なんと いいますか。\n1. ごちそうさまでした。\n2. いただきます。\n3. いらっしゃいませ。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "After finishing a meal: 「ごちそうさまでした。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["ごちそうさま"]
    },
    {
        "category": "Verbal Expressions",
        "question": "3番",
        "listeningScript": "そとから うちへ かえりました。かぞくに なんと いいますか。\n1. ただいま。\n2. いってきます。\n3. おかえりなさい。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Coming home from outside: 「ただいま。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["ただいま"]
    },
    {
        "category": "Verbal Expressions",
        "question": "4番",
        "listeningScript": "ともだちの うちへ はいります。くつを ぬぐ まえに なんと いいますか。\n1. おじゃまします。\n2. おだいじに。\n3. ごめんなさい。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Entering someone's home: 「おじゃまします。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["おじゃまします"]
    },
    {
        "category": "Verbal Expressions",
        "question": "5番",
        "listeningScript": "ともだちが かぜを ひきました。なんと いいますか。\n1. おだいじに。\n2. おめでとうございます。\n3. よろしく おねがいします。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Wishing a sick friend well: 「おだいじに。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["おだいじに"]
    },

    # 14. Quick Response (6: Q86-Q91)
    {
        "category": "Quick Response",
        "question": "1番",
        "listeningScript": "男：おいくつですか。\n1. 22さいです。\n2. 22えんです。\n3. 22じです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'How old are you?': 「22さいです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["いくつ"]
    },
    {
        "category": "Quick Response",
        "question": "2番",
        "listeningScript": "女：きょうは なんようびですか。\n1. すいようびです。\n2. 10がつ 5かです。\n3. 3じです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'What day of the week is today?': 「すいようびです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["なんようび"]
    },
    {
        "category": "Quick Response",
        "question": "3番",
        "listeningScript": "男：この ペンを かりても いいですか。\n1. ええ、いいですよ。\n2. いいえ、かりません。\n3. はい、ペンです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Granting permission ('May I borrow this pen?'): 「ええ、いいですよ。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["かりる"]
    },
    {
        "category": "Quick Response",
        "question": "4番",
        "listeningScript": "女：きのうの テストは どうでしたか。\n1. あまり むずかしくなかったです。\n2. あした あります。\n3. きょうしつで します。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Answering 'How was yesterday's test?': 「あまり むずかしくなかったです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["テスト"]
    },
    {
        "category": "Quick Response",
        "question": "5番",
        "listeningScript": "男：おしごとは なんですか。\n1. ぎんこういんです。\n2. とうきょうに すんで います。\n3. げつようびから きんようびまでです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'What is your job?': 「ぎんこういんです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["しごと"]
    },
    {
        "category": "Quick Response",
        "question": "6番",
        "listeningScript": "女：すみません、いま なんじですか。\n1. 4じ 15ふんです。\n2. 4じかん かかります。\n3. 4がつです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'Excuse me, what time is it now?': 「4じ 15ふんです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["なんじ"]
    },
]

verify_items(39, items)
build_test(39, "2026-12-07T12:21:00Z", items)
