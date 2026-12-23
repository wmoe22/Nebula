import sys
sys.path.insert(0, ".tmp_gen9")
from builder import build_test
from check_dup import verify_items

items = [
    # 1. Kanji Reading (12: Q1-Q12)
    {
        "category": "Kanji Reading",
        "question": "<u>土曜日</u>は ともだちと えいがを 見(み)ます。",
        "choices": ["どようび", "にちようび", "きんようび", "もくようび"],
        "answer": 1, "difficulty": "easy",
        "explanation": "土曜日 (どようび) = Saturday.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["どようび", "土曜日"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>来年</u>の はるに だいがくを そつぎょうします。",
        "choices": ["らいねん", "きょねん", "ことし", "まいねん"],
        "answer": 1, "difficulty": "easy",
        "explanation": "来年 (らいねん) = next year.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["らいねん", "来年"]
    },
    {
        "category": "Kanji Reading",
        "question": "この みちは くるまが おおくて <u>危ない</u> です。",
        "choices": ["あぶない", "あんぜん", "ひろい", "せまい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "危ない (あぶない) = dangerous.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["あぶない", "危ない"]
    },
    {
        "category": "Kanji Reading",
        "question": "はこに りんごが <u>八つ</u> 入(はい)って います。",
        "choices": ["やっつ", "ななつ", "むっつ", "ここのつ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "八つ (やっつ) = eight (objects).",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["やっつ", "八つ"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>左手</u>に かばんを もって あるきます。",
        "choices": ["ひだりて", "みぎて", "りょうて", "かたて"],
        "answer": 1, "difficulty": "medium",
        "explanation": "左手 (ひだりて) = left hand.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["ひだりて", "左手"]
    },
    {
        "category": "Kanji Reading",
        "question": "あにの <u>中学校</u>は いえから ちかいです。",
        "choices": ["ちゅうがっこう", "しょうがっこう", "こうこう", "だいがく"],
        "answer": 1, "difficulty": "easy",
        "explanation": "中学校 (ちゅうがっこう) = junior high school.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["ちゅうがっこう", "中学校"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>毎週</u> にちようびに へやの そうじを します。",
        "choices": ["まいしゅう", "まいにち", "まいあさ", "まいつき"],
        "answer": 1, "difficulty": "easy",
        "explanation": "毎週 (まいしゅう) = every week.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["まいしゅう", "毎週"]
    },
    {
        "category": "Kanji Reading",
        "question": "<u>白い</u> わんぴーすを きた おんなの ひとが います。",
        "choices": ["しろい", "くろい", "あかい", "あおい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "白い (しろい) = white.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["しろい", "白い"]
    },
    {
        "category": "Kanji Reading",
        "question": "きょうは <u>天気</u>が いいので、せんたくを しました。",
        "choices": ["てんき", "でんき", "げんき", "くうき"],
        "answer": 1, "difficulty": "medium",
        "explanation": "天気 (てんき) = weather.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["てんき", "天気"]
    },
    {
        "category": "Kanji Reading",
        "question": "えきから <u>遠い</u> ところに すんで います。",
        "choices": ["とおい", "ちかい", "ひろい", "せまい"],
        "answer": 1, "difficulty": "hard",
        "explanation": "遠い (とおい) = far.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["とおい", "遠い"]
    },
    {
        "category": "Kanji Reading",
        "question": "まいあさ こうえんの なかを 20ぷん <u>走る</u> のが しゅうかんです。",
        "choices": ["はしる", "あるく", "およぐ", "とぶ"],
        "answer": 1, "difficulty": "medium",
        "explanation": "走る (はしる) = run.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["はしる", "走る"]
    },
    {
        "category": "Kanji Reading",
        "question": "けさは 5じはんに <u>起きる</u> ことが できました。",
        "choices": ["おきる", "ねる", "たつ", "すわる"],
        "answer": 1, "difficulty": "hard",
        "explanation": "起きる (おきる) = wake up / get up.",
        "errorType": "kanji_confusion", "conceptId": "vocab_kanji_reading", "vocabIds": ["おきる", "起きる"]
    },

    # 2. Orthography (8: Q13-Q20)
    {
        "category": "Orthography",
        "question": "あきの <u>やま</u>は もみじが とても きれいです。",
        "choices": ["山", "川", "海", "空"],
        "answer": 1, "difficulty": "easy",
        "explanation": "やま = 山 (mountain).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["やま", "山"]
    },
    {
        "category": "Orthography",
        "question": "あめが やんで、あおい <u>そら</u>が 見(み)えて きました。",
        "choices": ["空", "海", "山", "川"],
        "answer": 1, "difficulty": "easy",
        "explanation": "そら = 空 (sky).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["そら", "空"]
    },
    {
        "category": "Orthography",
        "question": "ぎんこうは スーパーの <u>みぎ</u>どなりに あります。",
        "choices": ["右", "左", "前", "後"],
        "answer": 1, "difficulty": "easy",
        "explanation": "みぎ = 右 (right).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["みぎ", "右"]
    },
    {
        "category": "Orthography",
        "question": "<u>きょねん</u>の ふゆに スキーを はじめました。",
        "choices": ["去年", "今年", "来年", "毎年"],
        "answer": 1, "difficulty": "easy",
        "explanation": "きょねん = 去年 (last year).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["きょねん", "去年"]
    },
    {
        "category": "Orthography",
        "question": "この パソコンは とても <u>かるい</u> ので、もちはこびが らくです。",
        "choices": ["軽い", "重い", "大きい", "小さい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "かるい = 軽い (light in weight).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["かるい", "軽い"]
    },
    {
        "category": "Orthography",
        "question": "しゅうまつに <u>としょかん</u>で レポートの しりょうを さがしました。",
        "choices": ["図書館", "美術館", "映画館", "体育館"],
        "answer": 1, "difficulty": "medium",
        "explanation": "としょかん = 図書館 (library).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["としょかん", "図書館"]
    },
    {
        "category": "Orthography",
        "question": "ともだちと <u>えいが</u>を 見(み)に まちへ 出(で)かけました。",
        "choices": ["映画", "音楽", "英語", "絵画"],
        "answer": 1, "difficulty": "hard",
        "explanation": "えいが = 映画 (movie).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["えいが", "映画"]
    },
    {
        "category": "Orthography",
        "question": "ゆうびんきょくの となりの <u>ぎんこう</u>で おかねを はらいました。",
        "choices": ["銀行", "旅行", "飛行", "流行"],
        "answer": 1, "difficulty": "hard",
        "explanation": "ぎんこう = 銀行 (bank).",
        "errorType": "kanji_confusion", "conceptId": "vocab_orthography", "vocabIds": ["ぎんこう", "銀行"]
    },

    # 3. Contextually-defined Expressions (10: Q21-Q30)
    {
        "category": "Contextually-defined Expressions",
        "question": "つかれた ので、きょうは はやく （　） たいです。",
        "choices": ["ね", "おき", "たち", "あるき"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Wanting to go to sleep early when tired: はやく ねたいです.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["ねる"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "あめが ふって いますから、ながぐつを （　） 行きましょう。",
        "choices": ["はいて", "きて", "かぶって", "ぬいで"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Wearing rain boots (footwear): ながぐつを はいて.",
        "errorType": "vocab_collocation", "conceptId": "vocab_context", "vocabIds": ["はく"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "としょかんで ほんを 5さつ （　） きました。",
        "choices": ["かりて", "かして", "かえして", "あげて"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Borrowing 5 books from the library: かりてきました.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["かりる"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "ひが しずんで、そとが （　） なりました。",
        "choices": ["くらく", "あかるく", "ひろく", "せまく"],
        "answer": 1, "difficulty": "medium",
        "explanation": "After sunset, it becomes dark outside: くらく なりました.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["くらい"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "へやが あつい ですから、エアコンを （　） ください。",
        "choices": ["つけて", "けして", "しめて", "とめて"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Turning on the air conditioner when the room is hot: エアコンを つけてください.",
        "errorType": "vocab_collocation", "conceptId": "vocab_context", "vocabIds": ["つける"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "この ケーキは さとうが たくさん 入(はい)っていて、とても （　） です。",
        "choices": ["あまい", "からい", "すっぱい", "にがい"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Cake with lots of sugar is very sweet: あまい.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["あまい"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "ひざしが つよい ときは、ぼうしを （　） ほうがいいです。",
        "choices": ["かぶった", "きた", "はいた", "ぬいだ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Wearing a hat (on the head): ぼうしを かぶったほうがいいです.",
        "errorType": "vocab_collocation", "conceptId": "vocab_context", "vocabIds": ["かぶる"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "おきゃくさんが くる まえに、へやの （　） を します。",
        "choices": ["そうじ", "せんたく", "りょうり", "かいもの"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Cleaning the room before guests arrive: へやの そうじを します.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["そうじ"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "じが ちいさくて 見(み)えない ので、（　） を かけます。",
        "choices": ["めがね", "とけい", "ぼうし", "マフラー"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Putting on glasses (めがね) when small letters are hard to see.",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["めがね"]
    },
    {
        "category": "Contextually-defined Expressions",
        "question": "きょうの しゅくだいを ノートに メモした ので、（　） しんぱいは ありません。",
        "choices": ["わすれる", "おぼえる", "なくす", "おとす"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Because I wrote today's homework down in my notebook, there's no worry of forgetting (わすれる).",
        "errorType": "vocab_meaning", "conceptId": "vocab_context", "vocabIds": ["わすれる"]
    },

    # 4. Paraphrases (5: Q31-Q35)
    {
        "category": "Paraphrases",
        "question": "この まちの どうろは <u>あまり せまく ありません</u>。",
        "choices": [
            "この まちの どうろは ひろいです。",
            "この まちの どうろは とても せまいです。",
            "この まちの どうろは とても くらいです。",
            "この まちの どうろは とても ふるいです。"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "Not very narrow (あまりせまくありません) means wide/spacious (ひろいです).",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["ひろい"]
    },
    {
        "category": "Paraphrases",
        "question": "あねは <u>まいばん 台所(だいどころ)で カレーや スープを つくります</u>。",
        "choices": [
            "あねは まいばん りょうりを します。",
            "あねは まいばん そうじを します。",
            "あねは まいばん せんたくを します。",
            "あねは まいばん かいものを します。"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "Making curry and soup in the kitchen every night corresponds to cooking (りょうりを します).",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["りょうり"]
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
        "question": "じゅぎょうは <u>ごご 3じ15ふんに おわります</u>。",
        "choices": [
            "じゅぎょうは ごご 3じ15ふんすぎに おわります。",
            "じゅぎょうは ごご 3じ15ふんまえに おわります。",
            "じゅぎょうは ごご 2じ45ふんに おわります。",
            "じゅぎょうは ごご 3じちょうどに おわります。"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "3:15 PM matches just past 3:15 PM (3じ15ふんすぎ).",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["すぎ"]
    },
    {
        "category": "Paraphrases",
        "question": "たなかさんは <u>りょうりを つくる のが とても じょうずです</u>。",
        "choices": [
            "たなかさんは おいしい りょうりを つくる ことが できます。",
            "たなかさんは りょうりが ぜんぜん つくれません。",
            "たなかさんは りょうりを つくる のが へたです。",
            "たなかさんは りょうりが きらいです。"
        ],
        "answer": 1, "difficulty": "hard",
        "explanation": "Being very good at cooking corresponds to being able to make delicious dishes.",
        "errorType": "paraphrase_synonym", "conceptId": "vocab_paraphrase", "vocabIds": ["りょうり"]
    },

    # 5. Sentential Grammar 1 (16: Q36-Q51)
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "まいばん 11じはん（　） ねます。",
        "choices": ["に", "で", "を", "へ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Particle に marks a specific time ('go to bed at 11:30').",
        "errorType": "particle_confusion", "conceptId": "grammar_particle_ni_time", "vocabIds": ["ねる"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "えき（　） となりに おおきい ホテルが あります。",
        "choices": ["の", "に", "を", "で"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Particle の connects noun + location word: えきの となりに ('next to the station').",
        "errorType": "particle_confusion", "conceptId": "grammar_particle_no", "vocabIds": ["となり"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "うち（　） がっこうまで じてんしゃで 15ふん かかります。",
        "choices": ["から", "に", "で", "を"],
        "answer": 1, "difficulty": "easy",
        "explanation": "うちから がっこうまで ('from home to school').",
        "errorType": "particle_confusion", "conceptId": "grammar_particle_kara", "vocabIds": ["じてんしゃ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "しゅくだいを （　） から、ゲームを します。",
        "choices": ["して", "し", "する", "した"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Te-form + から means 'after doing homework'.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_te_kara", "vocabIds": ["しゅくだい"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "きのう かった ケーキは あまり （　） です。",
        "choices": ["おいしくなかった", "おいしい", "おいしくない", "おいしかった"],
        "answer": 1, "difficulty": "easy",
        "explanation": "あまり + past negative i-adjective: おいしくなかったです ('wasn't very delicious').",
        "errorType": "tense_aspect", "conceptId": "grammar_i_adj_past_neg", "vocabIds": ["おいしい"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "としょかんの なかで おおきい こえで （　） ください。",
        "choices": ["はなさないで", "はなさなくて", "はなさない", "はなして"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Nai-form + で ください makes a negative request ('Please do not speak loudly in the library').",
        "errorType": "conjugation_error", "conceptId": "grammar_naide_kudasai", "vocabIds": ["はなす"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "あねは フランスへ （　） ことが あります。",
        "choices": ["いった", "いく", "いって", "いき"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Ta-form + ことが あります expresses past experience ('has been to France').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_ta_koto_ga_aru", "vocabIds": ["いく"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "7がつに なって、まいにち あつく （　）。",
        "choices": ["なりました", "しました", "ありました", "いました"],
        "answer": 1, "difficulty": "medium",
        "explanation": "I-adjective adverbial form + なりました ('became hot every day').",
        "errorType": "verb_choice", "conceptId": "grammar_i_adj_ku_naru", "vocabIds": ["あつい"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "あさごはんを （　） がっこうへ 行(い)きました。",
        "choices": ["たべないで", "たべなくて", "たべない", "たべて"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Nai-form + で means 'without eating breakfast'.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_naide", "vocabIds": ["あさごはん"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "いもうとは えを （　） のが じょうずです。",
        "choices": ["かく", "かいて", "かいた", "かき"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Dictionary form + のが じょうずです ('good at drawing pictures').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_no_ga_jouzu", "vocabIds": ["え"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "この こうえんは とても （　） ところです。",
        "choices": ["しずかな", "しずかに", "しずかで", "しずか"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Na-adjective modifying a noun (ところ) takes な: しずかなところ.",
        "errorType": "conjugation_error", "conceptId": "grammar_na_adj_noun", "vocabIds": ["しずか"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "ちちが わたしに あたらしい じてんしゃを （　） くれました。",
        "choices": ["かって", "かい", "かう", "かった"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Te-form + くれました ('bought a new bicycle for me').",
        "errorType": "giving_receiving", "conceptId": "grammar_te_kureru", "vocabIds": ["じてんしゃ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "ねつが あるなら、おふろに 入(はい)らない （　） が いいですよ。",
        "choices": ["ほう", "こと", "もの", "とき"],
        "answer": 1, "difficulty": "medium",
        "explanation": "V-nai + ほうが いいですよ ('You'd better not take a bath').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_hou_ga_ii", "vocabIds": ["ねつ"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "でんしゃが なんじに （　） か しらべて ください。",
        "choices": ["でる", "でて", "でた", "でり"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Interrogative clause + か + しらべてください ('Please check what time the train leaves').",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_embedded_question", "vocabIds": ["でる"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "つくえの うえに はなが （　） あります。",
        "choices": ["かざって", "かざられて", "かざる", "かざった"],
        "answer": 1, "difficulty": "hard",
        "explanation": "Transitive verb te-form + あります describes a deliberate state ('flowers are arranged on the desk').",
        "errorType": "conjugation_error", "conceptId": "grammar_te_aru", "vocabIds": ["はな"]
    },
    {
        "category": "Sentential Grammar 1 (Selecting grammar form)",
        "question": "にちようびは へやを そうじしたり、せんたくを （　） します。",
        "choices": ["したり", "して", "する", "した"],
        "answer": 1, "difficulty": "hard",
        "explanation": "～たり ～たり します lists representative actions.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_tari_tari", "vocabIds": ["せんたく"]
    },

    # 6. Sentential Grammar 2 (5: Q52-Q56)
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "ちちは ＿＿＿ ＿＿＿ ★ ＿＿＿ あります。",
        "choices": ["ほっかいどうに", "が", "いった", "こと"],
        "answer": 4, "difficulty": "easy",
        "explanation": "Order: ほっかいどうに (1) いった (3) こと (4 - ★) が (2) あります.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["ほっかいどう"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "せんげつ ＿＿＿ ＿＿＿ ★ ＿＿＿ ました。",
        "choices": ["まちで", "とけいを", "かい", "あたらしい"],
        "answer": 2, "difficulty": "medium",
        "explanation": "Order: まちで (1) あたらしい (4) とけいを (2 - ★) かい (3) ました.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["とけい"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "あしたの えんそくに ＿＿＿ ＿＿＿ ★ ＿＿＿ ください。",
        "choices": ["おべんとうを", "こうえんへ", "きて", "もって"],
        "answer": 4, "difficulty": "medium",
        "explanation": "Order: こうえんへ (2) おべんとうを (1) もって (4 - ★) きて (3) ください.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["おべんとう"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "この ＿＿＿ ＿＿＿ ★ ＿＿＿ ありません。",
        "choices": ["としょかんには", "あまり", "ほんが", "ふるい"],
        "answer": 4, "difficulty": "hard",
        "explanation": "Order: としょかんには (1) あまり (2) ふるい (4 - ★) ほんが (3) ありません.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["としょかん"]
    },
    {
        "category": "Sentential Grammar 2 (Sentence composition)",
        "question": "わたしは ＿＿＿ ＿＿＿ ★ ＿＿＿ います。",
        "choices": ["りっぱな", "なりたいと", "かいしゃいんに", "おもって"],
        "answer": 2, "difficulty": "hard",
        "explanation": "Order: りっぱな (1) かいしゃいんに (3) なりたいと (2 - ★) おもって (4) います.",
        "errorType": "word_order", "conceptId": "grammar_sentence_order", "vocabIds": ["かいしゃいん"]
    },

    # 7. Text Grammar (5: Q57-Q61)
    {
        "category": "Text Grammar",
        "passage": "わたしの まちの えきの まえに おおきい としょかんが あります。しずかで ほんが たくさん あって、とても [22]。きのうは あめが [23] ので、いちにちじゅう としょかんで べんきょうしました。としょかんの となりの カフェの コーヒーも とても [24]。らいしゅうは ともだちと いっしょに [25] と おもいます。まいにち べんきょうが たのしいと [26] ですね。",
        "question": "[22]",
        "choices": ["べんりです", "べんりでした", "べんりな", "べんりに"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Present descriptive statement ('it is quiet, has many books, and is very convenient'): べんりです.",
        "errorType": "tense_aspect", "conceptId": "grammar_text_cloze", "vocabIds": ["べんり"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしの まちの えきの まえに おおきい としょかんが あります。しずかで ほんが たくさん あって、とても [22]。きのうは あめが [23] ので、いちにちじゅう としょかんで べんきょうしました。としょかんの となりの カフェの コーヒーも とても [24]。らいしゅうは ともだちと いっしょに [25] と おもいます。まいにち べんきょうが たのしいと [26] ですね。",
        "question": "[23]",
        "choices": ["ふった", "ふる", "ふって", "ふらない"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Past event ('because it rained yesterday'): ふった.",
        "errorType": "tense_aspect", "conceptId": "grammar_text_cloze", "vocabIds": ["ふる"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしの まちの えきの まえに おおきい としょかんが あります。しずかで ほんが たくさん あって、とても [22]。きのうは あめが [23] ので、いちにちじゅう としょかんで べんきょうしました。としょかんの となりの カフェの コーヒーも とても [24]。らいしゅうは ともだちと いっしょに [25] と おもいます。まいにち べんきょうが たのしいと [26] ですね。",
        "question": "[24]",
        "choices": ["おいしかったです", "おいしいです", "おいしくないです", "おいしくなかったです"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Past positive i-adjective ('the coffee at the cafe next door was also very delicious'): おいしかったです.",
        "errorType": "tense_aspect", "conceptId": "grammar_text_cloze", "vocabIds": ["おいしい"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしの まちの えきの まえに おおきい としょかんが あります。しずかで ほんが たくさん あって、とても [22]。きのうは あめが [23] ので、いちにちじゅう としょかんで べんきょうしました。としょかんの となりの カフェの コーヒーも とても [24]。らいしゅうは ともだちと いっしょに [25] と おもいます。まいにち べんきょうが たのしいと [26] ですね。",
        "question": "[25]",
        "choices": ["いこう", "いきます", "いった", "いかない"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Volitional form + と おもいます ('I think we will go together next week'): いこう.",
        "errorType": "conjugation_error", "conceptId": "grammar_text_cloze", "vocabIds": ["いく"]
    },
    {
        "category": "Text Grammar",
        "passage": "わたしの まちの えきの まえに おおきい としょかんが あります。しずかで ほんが たくさん あって、とても [22]。きのうは あめが [23] ので、いちにちじゅう としょかんで べんきょうしました。としょかんの となりの カフェの コーヒーも とても [24]。らいしゅうは ともだちと いっしょに [25] と おもいます。まいにち べんきょうが たのしいと [26] ですね。",
        "question": "[26]",
        "choices": ["いい", "よかった", "よくない", "よくなかった"],
        "answer": 1, "difficulty": "hard",
        "explanation": "～と いいですね ('It would be nice if studying every day is enjoyable'): いい.",
        "errorType": "grammar_pattern_error", "conceptId": "grammar_text_cloze", "vocabIds": ["いい"]
    },

    # 8. Comprehension (Short passages) (3: Q62-Q64)
    {
        "category": "Comprehension (Short passages)",
        "passage": "(1) きのうは ははの たんじょうびでした。わたしは はなやで しろい はなを かって、ははに プレゼントしました。ははは とても うれしそうでした。",
        "question": "きのう この 人(ひと)は ははに なにを プレゼントしましたか。",
        "choices": [
            "しろい はな",
            "あかい かばん",
            "おいしい ケーキ",
            "あたらしい とけい"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "They bought white flowers at a flower shop and gave them to their mother.",
        "errorType": "reading_detail", "conceptId": "reading_short", "vocabIds": ["はな"]
    },
    {
        "category": "Comprehension (Short passages)",
        "passage": "(2) ゆみさんへ\nれいぞうこの なかに りんごジュースが あります。のどが かわいたら のんで ください。わたしは 5じごろ うちへ かえります。\nあね",
        "question": "りんごジュースは どこに ありますか。",
        "choices": ["れいぞうこの なか", "つくえの うえ", "テーブルの した", "げんかんの まえ"],
        "answer": 1, "difficulty": "easy",
        "explanation": "There is apple juice inside the refrigerator (れいぞうこの なかに りんごジュースが あります).",
        "errorType": "reading_detail", "conceptId": "reading_short", "vocabIds": ["れいぞうこ"]
    },
    {
        "category": "Comprehension (Short passages)",
        "passage": "(3) わたしは まいしゅう すいようびの ごご、プールで 1じかん およぎます。およぐと からだが かるく なって、よく ねむれる ように なります。",
        "question": "この 人(ひと)は どうして プールで およぎますか。",
        "choices": [
            "からだが かるく なって よく ねむれるから",
            "すいえいの せんしゅに なりたいから",
            "ともだちに おしえて もらうから",
            "うみへ りょこうに 行くから"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "Swimming makes their body feel lighter and helps them sleep well.",
        "errorType": "reading_detail", "conceptId": "reading_short", "vocabIds": ["プール"]
    },

    # 9. Comprehension (Mid-size passages) (2: Q65-Q66)
    {
        "category": "Comprehension (Mid-size passages)",
        "passage": "わたしは きょねんの 9がつから きょうとの だいがくで べんきょうして います。アパートは だいがくの ちかくに あって、あるいて 10ぷんぐらい かかります。まいにち じゅぎょうが たくさん ありますが、せんせいたちは とても ねっしんで、わかりやすいです。しゅうまつは じてんしゃで おてらや じんじゃを 見(み)に 行(い)く のが すきです。",
        "question": "この 人(ひと)は アパートから だいがくまで どうやって 行(い)きますか。",
        "choices": [
            "あるいて 10ぷんぐらい",
            "でんしゃで 30ぷんぐらい",
            "バスで 15ふんぐらい",
            "じてんしゃで 20ぷんぐらい"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "It takes about 10 minutes on foot from the apartment to the university (あるいて 10ぷんぐらい かかります).",
        "errorType": "reading_detail", "conceptId": "reading_mid", "vocabIds": ["アパート"]
    },
    {
        "category": "Comprehension (Mid-size passages)",
        "passage": "わたしは きょねんの 9がつから きょうとの だいがくで べんきょうして います。アパートは だいがくの ちかくに あって、あるいて 10ぷんぐらい かかります。まいにち じゅぎょうが たくさん ありますが、せんせいたちは とても ねっしんで、わかりやすいです。しゅうまつは じてんしゃで おてらや じんじゃを 見(み)に 行(い)く のが すきです。",
        "question": "この 人(ひと)は しゅうまつに なにを する のが すきですか。",
        "choices": [
            "じてんしゃで おてらや じんじゃを 見に 行く こと",
            "アパートで テレビを 見る こと",
            "としょかんで ほんを かりる こと",
            "えきの ちかくで かいものを する こと"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "They like going by bicycle to see temples and shrines on weekends.",
        "errorType": "reading_comprehension", "conceptId": "reading_mid", "vocabIds": ["おてら"]
    },

    # 10. Information Retrieval (1: Q67)
    {
        "category": "Information Retrieval",
        "passage": "【みどり どうぶつえん ごあんない】\n・あいて いる じかん：9:00 ～ 16:30\n・やすみ：げつようび\n・りょうきん：おとな 600円 ／ 中学生・高校生 300円 ／ 小学生以下 むりょう（0円）",
        "question": "おとな 2人と 中学生(ちゅうがくせい) 1人と 小学生(しょうがくせい) 1人が どうぶつえんに 入(はい)ります。おかねは ぜんぶで いくらですか。",
        "choices": ["1,500円", "1,800円", "1,200円", "900円"],
        "answer": 1, "difficulty": "medium",
        "explanation": "2 adults (600 x 2 = 1,200) + 1 junior high student (300) + 1 elementary student (0) = 1,500 yen.",
        "errorType": "info_lookup", "conceptId": "reading_info", "vocabIds": ["どうぶつえん"]
    },

    # 11. Task-based Comprehension (7: Q68-Q74)
    {
        "category": "Task-based Comprehension",
        "question": "1番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は どの くだものを かいますか。\n女：りんごと バナナと みかんが ありますよ。どれが いいですか。\n男：そうですね、きょうは バナナを ください。\nおとこの ひと は どの くだものを かいますか。",
        "choices": [
            "バナナ",
            "りんご",
            "みかん",
            "いちご"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "He asks for bananas today (きょうは バナナを ください).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["バナナ"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "2番",
        "listeningScript": "がっこうで せんせいが がくせいに はなして います。がくせいは いつまでに さくぶんを だしますか。\n先生：この さくぶんは、らいしゅうの すいようびの ひるやすみまでに だして ください。\nがくせいは いつまでに さくぶんを だしますか。",
        "choices": [
            "らいしゅうの すいようびの ひるやすみまで",
            "こんしゅうの きんようびまで",
            "あしたの あさまで",
            "らいげつの ついたちまで"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "The teacher asks them to submit the composition by lunch break next Wednesday.",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["さくぶん"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "3番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。ふたりは どようびに どこへ 行(い)きますか。\n男：こんしゅうの どようびは てんきが いいそうですよ。どこかへ 行きませんか。\n女：そうですね、うみの ちかくの こうえんへ 行きましょう。\n男：いいですね。そう しましょう。\nふたりは どようびに どこへ 行きますか。",
        "choices": [
            "うみの ちかくの こうえん",
            "えきの まえの デパート",
            "おおきい としょかん",
            "あたらしい えいがかん"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "They decide to go to the park near the sea.",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["こうえん"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "4番",
        "listeningScript": "みせで おんなの ひとと みせの ひとが はなして います。おんなの ひと は どの ペンを かいますか。\n女：すみません、この ボールペンを ください。\n男：くろいのと あおいのと ありますが、どちらに なさいますか。\n女：あおいのを 2ほん ください。\nおんなの ひと は どの ペンを かいますか。",
        "choices": [
            "あおい ボールペン",
            "くろい ボールペン",
            "あかい ボールペン",
            "みどりの ボールペン"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "She asks for two blue ballpoint pens (あおいのを 2ほん ください).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["ボールペン"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "5番",
        "listeningScript": "きょうしつで せんせいが がくせいに はなして います。がくせいは まず なにを しますか。\n先生：みなさん、こくばんの ぶんを よんでから、しつもんに こたえて ください。\nがくせいは まず なにを しますか。",
        "choices": [
            "こくばんの ぶんを よむ",
            "しつもんに こたえる",
            "ノートを しまう",
            "じしょを とじる"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "The teacher says to read the sentences on the blackboard first (こくばんの ぶんを よんでから).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["こくばん"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "6番",
        "listeningScript": "おんなの ひとと おとこの ひとが でんわで はなして います。ふたりは なんじに えきの きたぐちで あいますか。\n女：えいがは 2じからですね。1じ30ぷんに えきの きたぐちで あいましょう。\n男：はい、1じ30ぷんですね。わかりました。\nふたりは なんじに えきの きたぐちで あいますか。",
        "choices": ["1じ30ぷん", "2じ", "1じ15ふん", "2じ30ぷん"],
        "answer": 1, "difficulty": "medium",
        "explanation": "They agree to meet at the north exit of the station at 1:30 (1じ30ぷん).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["きたぐち"]
    },
    {
        "category": "Task-based Comprehension",
        "question": "7番",
        "listeningScript": "うちで おんなの ひとと おとこの ひとが はなして います。おとこの ひと は なにを かって きますか。\n女：ばんごはんの カレーを つくりたいんですが、たまねぎが ありませんよ。にんじんと じゃがいもは ありますが。\n男：じゃあ、これから たまねぎを かって きますね。\nおとこの ひと は なにを かって きますか。",
        "choices": [
            "たまねぎ",
            "にんじんと じゃがいも",
            "たまねぎと にんじん",
            "じゃがいも だけ"
        ],
        "answer": 1, "difficulty": "hard",
        "explanation": "Carrots and potatoes are already there, so he goes out to buy onions (たまねぎ).",
        "errorType": "listening_task", "conceptId": "listening_task", "vocabIds": ["たまねぎ"]
    },

    # 12. Comprehension of Key Points (6: Q75-Q80)
    {
        "category": "Comprehension of Key Points",
        "question": "1番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は にちようびに なにを しましたか。\n女：さとうさん、にちようびは なにを しましたか。\n男：かぞくと こうえんへ 行ったり、レストランで ばんごはんを 食べたり しました。\nおとこの ひと は にちようびに なにを しましたか。",
        "choices": [
            "かぞくと こうえんへ 行ったり ばんごはんを 食べたり した",
            "うちで ずっと ねていた",
            "だいがくで べんきょうした",
            "ともだちと やきゅうを した"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "He went to the park and ate dinner at a restaurant with his family.",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["レストラン"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "2番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。おんなの ひと は どうして この かばんを かいましたか。\n男：すてきな かばんですね。あたらしいですか。\n女：ええ、おおきくて ほんが たくさん 入(はい)るので、せんしゅう かいました。\nおんなの ひと は どうして この かばんを かいましたか。",
        "choices": [
            "おおきくて ほんが たくさん 入るから",
            "とても やすかったから",
            "いろが あおいから",
            "ははに もらったから"
        ],
        "answer": 1, "difficulty": "easy",
        "explanation": "She bought it because it is big and holds many books.",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["かばん"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "3番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は どの くらい 日本語(にほんご)を べんきょうして いますか。\n女：アリさんは 日本語が じょうずですね。どの くらい べんきょうして いますか。\n男：きょねんの 4がつに はじめましたから、1ねんに なります。\nおとこの ひと は どの くらい 日本語を べんきょうして いますか。",
        "choices": [
            "1ねん",
            "6かげつ",
            "2ねん",
            "3かげつ"
        ],
        "answer": 1, "difficulty": "medium",
        "explanation": "He started in April last year, so it has been 1 year (1ねん).",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["日本語"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "4番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。おんなの ひと は きせつで いつが いちばん すきですか。\n男：もりさんは はると あきと どちらが すきですか。\n女：どちらも すきですが、いちばん すきなのは ふゆです。ゆきが きれいですから。\nおんなの ひと は きせつで いつが いちばん すきですか。",
        "choices": ["ふゆ", "はる", "なつ", "あき"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Her favorite season is winter (いちばん すきなのは ふゆです).",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["ふゆ"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "5番",
        "listeningScript": "おんなの ひとと おとこの ひとが はなして います。おとこの ひと は まいにち なんぷん ほんを よみますか。\n女：たかはしさんは まいにち ほんを よみますか。\n男：はい、よる 9じから 9じ50ぷんまで 50ぷん ほんを よんで います。\nおとこの ひと は まいにち どの くらい ほんを よみますか。",
        "choices": ["50ぷん", "30ぷん", "40ぷん", "1じかん"],
        "answer": 1, "difficulty": "easy",
        "explanation": "He reads from 9:00 to 9:50 PM, which is 50 minutes (50ぷん).",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["ほん"]
    },
    {
        "category": "Comprehension of Key Points",
        "question": "6番",
        "listeningScript": "おとこの ひとと おんなの ひとが はなして います。おんなの ひと は どうして きのう じゅぎょうに おくれましたか。\n男：きのうは どうしたんですか。じゅぎょうに おくれましたね。\n女：すみません、おおあめで バスが なかなか 来(こ)なかったので、おくれて しまいました。\nおんなの ひと は どうして きのう じゅぎょうに おくれましたか。",
        "choices": [
            "おおあめで バスが なかなか 来なかったから",
            "あさ ねぼうしたから",
            "かばんを わすれて うちへ もどったから",
            "びょういんへ 行っていたから"
        ],
        "answer": 1, "difficulty": "hard",
        "explanation": "She was late because heavy rain delayed the bus.",
        "errorType": "listening_detail", "conceptId": "listening_key_points", "vocabIds": ["バス"]
    },

    # 13. Verbal Expressions (5: Q81-Q85)
    {
        "category": "Verbal Expressions",
        "question": "1番",
        "listeningScript": "ごはんを 食べおわりました。なんと いいますか。\n1. ごちそうさまでした。\n2. いただきます。\n3. おじゃまします。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "After finishing a meal: 「ごちそうさまでした。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["ごちそうさま"]
    },
    {
        "category": "Verbal Expressions",
        "question": "2番",
        "listeningScript": "うちへ かえりました。かぞくに なんと いいますか。\n1. ただいま。\n2. いってきます。\n3. いってらっしゃい。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Returning home: 「ただいま。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["ただいま"]
    },
    {
        "category": "Verbal Expressions",
        "question": "3番",
        "listeningScript": "ともだちの うちへ 入(はい)ります。なんと いいますか。\n1. おじゃまします。\n2. しつれいしました。\n3. おせわになりました。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Entering someone's home: 「おじゃまします。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["おじゃまします"]
    },
    {
        "category": "Verbal Expressions",
        "question": "4番",
        "listeningScript": "ともだちが かぜを ひいて しまいました。なんと いいますか。\n1. おだいじに。\n2. おめでとう。\n3. ごちそうさま。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Wishing someone well when they catch a cold: 「おだいじに。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["おだいじに"]
    },
    {
        "category": "Verbal Expressions",
        "question": "5番",
        "listeningScript": "みせで にもつを もって もらいました。なんと いいますか。\n1. ありがとうございます。\n2. ごめんなさい。\n3. いただきます。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Thanking someone for carrying luggage: 「ありがとうございます。」",
        "errorType": "pragmatic_expression", "conceptId": "listening_verbal_expr", "vocabIds": ["ありがとう"]
    },

    # 14. Quick Response (6: Q86-Q91)
    {
        "category": "Quick Response",
        "question": "1番",
        "listeningScript": "男：おしごとは なんですか。\n1. ぎんこういんです。\n2. 28さいです。\n3. おおさかに すんで います。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'What is your job?': 「ぎんこういんです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["しごと"]
    },
    {
        "category": "Quick Response",
        "question": "2番",
        "listeningScript": "女：きょうは なんようびですか。\n1. すいようびです。\n2. 10がつ 5かです。\n3. 9じ半です。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'What day of the week is today?': 「すいようびです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["なんようび"]
    },
    {
        "category": "Quick Response",
        "question": "3番",
        "listeningScript": "男：この じしょを かりても いいですか。\n1. ええ、いいですよ。\n2. いいえ、かりません。\n3. はい、じしょです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Granting permission ('May I borrow this dictionary?'): 「ええ、いいですよ。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["かりる"]
    },
    {
        "category": "Quick Response",
        "question": "4番",
        "listeningScript": "女：きのうの えいがは どうでしたか。\n1. とても おもしろかったです。\n2. えいがかんへ 行きます。\n3. 2じかんぐらいです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "medium",
        "explanation": "Answering 'How was yesterday's movie?': 「とても おもしろかったです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["えいが"]
    },
    {
        "category": "Quick Response",
        "question": "5番",
        "listeningScript": "男：ごかぞくは なんにんですか。\n1. 4にんです。\n2. げんきです。\n3. ちちと ははです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'How many people are in your family?': 「4にんです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["かぞく"]
    },
    {
        "category": "Quick Response",
        "question": "6番",
        "listeningScript": "女：えきまで どの くらい かかりますか。\n1. あるいて 10ぷんぐらいです。\n2. 500えんです。\n3. みなみぐちです。",
        "choices": ["1", "2", "3"],
        "answer": 1, "difficulty": "easy",
        "explanation": "Answering 'How long does it take to the station?': 「あるいて 10ぷんぐらいです。」",
        "errorType": "quick_response", "conceptId": "listening_quick_response", "vocabIds": ["えき"]
    },
]

verify_items(41, items)
build_test(41, "2026-12-07T12:46:00Z", items)
