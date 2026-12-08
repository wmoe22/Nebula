-- Idempotent seed generated from batch12
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('f85f45ef-cc47-56e8-825b-18e64cfc3ff7', 'N5', 23, '第23課：時間表現（〜とき）と条件（〜と）', 'သင်ခန်းစာ ၂၃ - အချိန်ပြ「〜とき」နှင့် သဘာဝအကျိုးဆက်「〜と」', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('91f5a634-2f57-5900-9fbc-3bed3dd28365', 'f85f45ef-cc47-56e8-825b-18e64cfc3ff7', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u23_c01", "card_type": "grammar", "title_ja": "〜とき (〜တဲ့အခါ)", "title_my": "အချိန်ပြဝါကျ「〜とき」ဆက်စပ်ပုံ", "grammar_pattern": "V辞書形・Vない / い-Adj / な-Adj な / Noun の + とき", "grammar_tag": "temporal_clause_toki", "body_my": "「〜တဲ့အခါ」ဟု အချိန်ကာလကို ပြောလိုလျှင် ကြိယာ普通形 နှင့် い-နာမဝိသေသနကို とき ရှေ့တွင် တိုက်ရိုက်ထားရသည် (寒いとき)။ な-နာမဝိသေသနနောက်တွင် な (暇なとき) နှင့် နာမ်နောက်တွင် の (子どものとき) ကို ထည့်ရသည်။ とき ဝါကျအတွင်းရှိ ကတ္တားကို が ဖြင့် ပြရသည် (私が子どものとき)။", "examples": [{"ja": "暇(ひま)なとき、うちへ 遊(あそ)びに 来(き)て ください。", "my": "အားတဲ့အခါ အိမ်ကို လာလည်ပါနော်။"}, {"ja": "わたしが 子(こ)どものとき、よく 川(かわ)で 泳(およ)ぎました。", "my": "ကျွန်တော် ကလေးဘဝတုန်းက မြစ်ထဲမှာ မကြာခဏ ရေကူးခဲ့ပါတယ်။"}]}, {"id": "u23_c02", "card_type": "grammar", "title_ja": "V辞書形 とき vs Vた とき", "title_my": "「V辞書形 とき」နှင့်「Vた とき」ကွာခြားချက်", "grammar_pattern": "V辞書形 とき (မလုပ်မီ/လုပ်နေစဉ်) vs Vた とき (လုပ်ပြီးနောက်)", "grammar_tag": "toki_nonpast_vs_past_aspect", "body_my": "とき ရှေ့ရှိ ကြိယာကာလသည် ဝါကျတစ်ခုလုံး၏ အတိတ်/ပစ္စုပ္ပန်နှင့် မဆိုင်ဘဲ လုပ်ဆောင်ချက်နှစ်ခု၏ ရှေ့နောက်အစီအစဉ်ကို ပြသည်။「国へ帰るとき」ဆိုလျှင် မပြန်မီ (လမ်းခရီး/ဂျပန်မှာရှိစဉ်) ကို ပြပြီး「国へ帰ったとき」ဆိုလျှင် နိုင်ငံပြန်ရောက်ပြီးနောက်ကို ပြသည်။", "examples": [{"ja": "国(くに)へ 帰(かえ)るとき、かばんを 買(か)いました。", "my": "နိုင်ငံမပြန်ခင် (ဂျပန်မှာရှိတုန်း) အိတ်ဝယ်ခဲ့ပါတယ်။"}, {"ja": "国(くに)へ 帰(かえ)ったとき、母(はは)に 会(あ)いました。", "my": "နိုင်ငံပြန်ရောက်တဲ့အခါ အမေနဲ့ တွေ့ခဲ့ပါတယ်။"}]}, {"id": "u23_c03", "card_type": "grammar", "title_ja": "V辞書形 / Vない と、〜", "title_my": "သဘာဝအလျောက် အကျိုးဆက်ပြ「〜と」", "grammar_pattern": "V辞書形 / Vない-form + と、〜", "grammar_tag": "conditional_to_inevitable_result", "body_my": "「〜လိုက်လျှင် (အလိုအလျောက် / သေချာပေါက်) 〜ဖြစ်သည်」ဟု စက်ပစ္စည်းလုပ်ဆောင်မှု၊ လမ်းညွှန်မှု သို့မဟုတ် သဘာဝတရားအကျိုးဆက်ကို ပြောရာတွင် သုံးသည်။ 〜と ၏ နောက်ပိုင်းဝါကျတွင် တောင်းဆိုမှု (〜てください)၊ ဖိတ်ခေါ်မှု (〜ませんか)၊ ဆန္ဒ (〜たいです) တို့ကို မသုံးရပါ။", "examples": [{"ja": "この ボタンを 押(お)すと、お釣(つ)りが 出(で)ます。", "my": "ဒီခလုတ်ကို နှိပ်လိုက်ရင် ပြန်အမ်းငွေ ထွက်လာပါတယ်။"}, {"ja": "右(みぎ)へ 曲(ま)がると、郵便局(ゆうびんきょく)が あります。", "my": "ညာဘက်ကို ကွေ့လိုက်ရင် စာတိုက်ရှိပါတယ်။"}]}, {"id": "u23_c04", "card_type": "grammar", "title_ja": "Subordinate Subject が & Phenomenal が", "title_my": "ဝါကျငယ်အတွင်းရှိ「が」နှင့် သဘာဝဖြစ်စဉ်「が」", "grammar_pattern": "音(おと)が 小(ちい)さくなります / 春(はる)に なると", "grammar_tag": "subordinate_clause_subject_particle_ga", "body_my": "「〜とき」「〜と」ဝါကျငယ်အတွင်းရှိ ကတ္တားကို が ဖြင့် ပြရသည်။ ထို့အပြင် အသံတိုးသွားသည် (音が小さくなります)၊ နာရီရွေ့သည် (時計が動きます) စသည့် သဘာဝနှင့် စက်ပစ္စည်းဖြစ်စဉ်များကိုလည်း が ဖြင့် ပြရသည်။", "examples": [{"ja": "これを 回(まわ)すと、音(おと)が 小(ちい)さく なります。", "my": "ဒါကို လှည့်လိုက်ရင် အသံတိုးသွားပါတယ်။"}]}, {"id": "u23_c05", "card_type": "grammar", "title_ja": "Place を V (ဖြတ်သန်းသွားလာခြင်း)", "title_my": "ဖြတ်သန်းသွားလာရာ လမ်းကြောင်းပြ ဝိဘတ် を", "grammar_pattern": "橋(はし)を 渡(わた)ります / 道(みち)を 歩(ある)きます / 交差点(こうさてん)を 曲(ま)がります", "grammar_tag": "motion_traversal_particle_o", "body_my": "တံတားဖြတ်ကူးသည် (橋を渡ります)၊ လမ်းလျှောက်သည် (道を歩きます)၊ လမ်းဆုံတွင် ကွေ့သည် (交差点を右へ曲がります) ကဲ့သို့ ဖြတ်သန်းသွားလာရာနေရာကို ဝိဘတ် を ဖြင့် ပြရသည်။", "examples": [{"ja": "あの 橋(はし)を 渡(わた)って、まっすぐ 行(い)って ください。", "my": "ဟိုတံတားကို ဖြတ်ကူးပြီး တည့်တည့်သွားပါ။"}]}, {"id": "u23_c06", "card_type": "vocab", "title_ja": "先生に 聞きます・ドアに さわります", "title_my": "「聞きます」နှင့်「さわります」တို့၏ ဝိဘတ် に", "grammar_pattern": "先生(せんせい)に 聞(き)きます / ドアに さわります", "grammar_tag": "particle_ni_ask_touch", "body_my": "「音楽を聞きます」(သီချင်းနားထောင်သည်) တွင် を သုံးသော်လည်း「ဆရာ့ကို မေးမြန်းသည်」ဟု ဆိုလိုလျှင်「先生に 聞きます」ဟု に ကို သုံးရသည်။ ထို့အတူ「တံခါးကို ထိသည်」တွင်လည်း「ドアに さわります」ဟု に ကို သုံးရသည်။", "examples": [{"ja": "道(みち)が わからないとき、警察(けいさつ)に 聞(き)きます。", "my": "လမ်းမသိတဲ့အခါ ရဲကို မေးပါတယ်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c394b61e-0f4a-5a13-8f12-6f06219a8d2c', '91f5a634-2f57-5900-9fbc-3bed3dd28365', 1, 'multiple_choice', 'vocab', 'l23_vocab_mawasu_hiku',
  '「回します」と「引きます」の意味の組み合わせはどれですか。', '「回します（まわします）」 နှင့် 「引きます（ひきます）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["လှည့်သည်・ဆွဲသည်", "ထိသည်・ပြောင်းလဲသည်", "ဖြတ်ကူးသည်・လမ်းလျှောက်သည်", "အိမ်ပြောင်းသည်・မေးမြန်းသည်"]'::jsonb, 'လှည့်သည်・ဆွဲသည်', '「回します」သည်「လှည့်သည်」ဖြစ်ပြီး「引きます」သည်「ဆွဲသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0b36d831-072d-5ad1-b89e-5c7ce9bd2dc2', '91f5a634-2f57-5900-9fbc-3bed3dd28365', 2, 'multiple_choice', 'vocab', 'l23_vocab_aruku_wataru',
  '「歩きます」と「渡ります」の意味の組み合わせはどれですか。', '「歩きます（あるきます）」 နှင့် 「渡ります（わたります）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["လမ်းလျှောက်သည်・ဖြတ်ကူးသည်", "လှည့်သည်・ဆွဲသည်", "မေးမြန်းသည်・ထိသည်", "အိမ်ပြောင်းသည်・အလုပ်လုပ်သည်"]'::jsonb, 'လမ်းလျှောက်သည်・ဖြတ်ကူးသည်', '「歩きます」သည်「လမ်းလျှောက်သည်」ဖြစ်ပြီး「渡ります」သည် တံတား・လမ်း「ဖြတ်ကူးသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a3edb324-a779-5f12-b44c-74f6f2fb6768', '91f5a634-2f57-5900-9fbc-3bed3dd28365', 3, 'multiple_choice', 'vocab', 'l23_vocab_hikkoshi_koshou',
  '「引っ越しします」と「故障」の意味の組み合わせはどれですか。', '「引っ越しします」 နှင့် 「故障（こしょう）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["အိမ်ပြောင်းသည်・စက်ပျက်ခြင်း", "တံတား・လမ်းဆုံ", "အသံ・စက်ပစ္စည်း", "မီးပွိုင့်・ပါကင်"]'::jsonb, 'အိမ်ပြောင်းသည်・စက်ပျက်ခြင်း', '「引っ越しします」(ひっこしします) သည်「အိမ်ပြောင်းသည်」ဖြစ်ပြီး「故障」(こしょう) သည်「စက်ပျက်ခြင်း」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d75c8fe1-c472-5d25-9df9-8b8be5610c8c', '91f5a634-2f57-5900-9fbc-3bed3dd28365', 4, 'multiple_choice', 'vocab', 'l23_vocab_kousaten_shingou',
  '「交差点」と「信号」の読み方はどれですか。', '「交差点」 နှင့် 「信号」 ၏ အသံထွက်အတွဲမှာ အဘယ်နည်း။', '["こうさてん・しんごう", "ちゅうしゃじょう・たてもの", "おしょうがつ・でんきや", "おと・きかい"]'::jsonb, 'こうさてん・しんごう', '「交差点」ကို「こうさてん」(လမ်းဆုံ) နှင့်「信号」ကို「しんごう」(မီးပွိုင့်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a3fa1365-0cfb-54fc-8786-9ab79b1a9f25', '91f5a634-2f57-5900-9fbc-3bed3dd28365', 5, 'multiple_choice', 'vocab', 'l23_vocab_hashi_kado',
  '「角」と「橋」の意味の組み合わせはどれですか。', '「角（かど）」 နှင့် 「橋（はし）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["လမ်းထောင့်・တံတား", "လမ်း・အဆောက်အအုံ", "ပါကင်・လျှပ်စစ်ဆိုင်", "ခလုတ်・အရွယ်အစား"]'::jsonb, 'လမ်းထောင့်・တံတား', '「角」(かど) သည်「လမ်းထောင့်」ဖြစ်ပြီး「橋」(はし) သည်「တံတား」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b410490c-7955-5500-89dc-8c0094fa2915', '91f5a634-2f57-5900-9fbc-3bed3dd28365', 6, 'multiple_choice', 'vocab', 'l23_vocab_tatemono_chuushajou',
  '「建物」と「駐車場」の読み方と意味はどれですか。', '「建物」 နှင့် 「駐車場」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["たてもの (အဆောက်အအုံ)・ちゅうしゃじょう (ကားပါကင်)", "きかい (စက်)・おと (အသံ)", "みち (လမ်း)・はし (တံတား)", "でんきや (လျှပ်စစ်ဆိုင်)・しょうがつ (နှစ်သစ်ကူး)"]'::jsonb, 'たてもの (အဆောက်အအုံ)・ちゅうしゃじょう (ကားပါကင်)', '「建物」ကို「たてもの」(အဆောက်အအုံ) နှင့်「駐車場」ကို「ちゅうしゃじょう」(ကားပါကင်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('09301dca-0c66-589d-a347-a07a4bd85608', '91f5a634-2f57-5900-9fbc-3bed3dd28365', 7, 'multiple_choice', 'vocab', 'l23_kanji_oshougatsu',
  '「お正月」の読み方と意味はどれですか。', '「お正月」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["おしょうがつ (နှစ်သစ်ကူးပွဲတော်)", "がいこくじん (နိုင်ငံခြားသား)", "こしょう (စက်ပျက်ခြင်း)", "ひっこし (အိမ်ပြောင်းခြင်း)"]'::jsonb, 'おしょうがつ (နှစ်သစ်ကူးပွဲတော်)', '「お正月」ကို「おしょうがつ」(ဂျပန်နှစ်သစ်ကူးပွဲတော်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('86459344-77ab-5e40-9ff6-21132658f247', '91f5a634-2f57-5900-9fbc-3bed3dd28365', 8, 'multiple_choice', 'vocab', 'l23_vocab_gochisousama',
  '食事が　終わったあとで　言う　言葉は　どれですか。', 'အစားစားပြီးနောက် ပြောလေ့ရှိသော ကျေးဇူးတင်စကားမှာ အဘယ်နည်း။', '["ごちそうさまでした", "いただきます", "おめでとうございます", "しばらくですね"]'::jsonb, 'ごちそうさまでした', 'အစားစားပြီးနောက်「ごちそうさまでした」(စားကောင်းပါတယ်・ကျေးဇူးတင်ပါတယ်) ဟု ပြောပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e2330fa1-4232-5cf2-aa76-5cacae10f633', '91f5a634-2f57-5900-9fbc-3bed3dd28365', 9, 'kanji_draw', 'vocab', 'l23_kanji_aruku',
  '「ある（きます）」（လမ်းလျှောက်သည်）の漢字「歩」を書いてください。', '「歩」(လမ်းလျှောက်သည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '歩', '「歩」သည် 止 နှင့် 少 ပေါင်းစပ်ထားပြီး ၈ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('02f5fa53-bde6-5fff-8a82-fd9aeaa78ccb', '91f5a634-2f57-5900-9fbc-3bed3dd28365', 10, 'kanji_draw', 'vocab', 'l23_kanji_michi',
  '「みち」（လမ်း）の漢字「道」を書いてください。', '「道」(လမ်း) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '道', '「道」သည် 首 နှင့် 辶 ပေါင်းစပ်ထားပြီး ၁၂ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('5253e931-1127-5913-bd28-b92c9422c102', 'f85f45ef-cc47-56e8-825b-18e64cfc3ff7', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f7702c75-a835-52b1-808b-93e4f6f7935c', '5253e931-1127-5913-bd28-b92c9422c102', 1, 'multiple_choice', 'grammar', 'l23_toki_na_noun',
  '「（　　　）とき、よく　この　公園へ　来ます。」（暇だ）', '「အားတဲ့အခါ ဒီပန်းခြံကို မကြာခဏ လာပါတယ်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["暇な", "暇の", "暇だ", "暇に"]'::jsonb, '暇な', 'な-နာမဝိသေသန (暇だ) ကို「とき」နှင့် တွဲလျှင်「暇な とき」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2a811745-0587-5b31-b146-9b43e070b161', '5253e931-1127-5913-bd28-b92c9422c102', 2, 'multiple_choice', 'grammar', 'l23_toki_noun',
  '「（　　　）とき、日本へ　来ました。」（大学生）', '「တက္ကသိုလ်ကျောင်းသားဘဝတုန်းက ဂျပန်သို့ လာခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["大学生の", "大学生な", "大学生だ", "大学生に"]'::jsonb, '大学生の', 'နာမ် (大学生) ကို「とき」နှင့် တွဲလျှင်「大学生の とき」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e9c9bc5a-318a-5fb4-8454-5a389bdebf52', '5253e931-1127-5913-bd28-b92c9422c102', 3, 'multiple_choice', 'grammar', 'l23_toki_nonpast_vs_past',
  '「国へ　（　　　）とき、東京で　お土産を　買いました。」（帰る・မပြန်မီ）', '「နိုင်ငံမပြန်ခင် (တိုကျိုမှာရှိတုန်း) လက်ဆောင်ဝယ်ခဲ့ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["帰る", "帰った", "帰ります", "帰って"]'::jsonb, '帰る', 'မပြန်မီ (လမ်းခရီး/ဂျပန်မှာရှိစဉ်) ဝယ်ခဲ့ခြင်းဖြစ်သောကြောင့်「帰る とき」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('11af647b-b976-51af-a439-56a435beca0b', '5253e931-1127-5913-bd28-b92c9422c102', 4, 'multiple_choice', 'grammar', 'l23_toki_past',
  '「日本へ　（　　　）とき、空港で　友達に　会いました。」（着く・ရောက်ပြီးနောက်）', '「ဂျပန်သို့ ရောက်ပြီးနောက် လေဆိပ်မှာ သူငယ်ချင်းနှင့် တွေ့ခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["着いた", "着く", "着きます", "着いて"]'::jsonb, '着いた', 'ရောက်ရှိပြီးနောက် ဖြစ်ပျက်သောကြောင့်「着いた とき」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ce1295c6-3355-5543-8def-0a4aa5693485', '5253e931-1127-5913-bd28-b92c9422c102', 5, 'multiple_choice', 'grammar', 'l23_to_inevitable',
  'この　つまみを　右へ　（　　　）、音が　大きく　なります。（回す）', '「ဒီခလုတ်ကို ညာဘက်လှည့်လိုက်ရင် အသံကျယ်လာပါတယ်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["回すと", "回したら", "回しても", "回すから"]'::jsonb, '回すと', 'စက်ပစ္စည်းလုပ်ဆောင်မှု・သဘာဝအလျောက် အကျိုးဆက်ကို「V辞書形 + と」ဖြင့် ဖော်ပြပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('41520501-15ee-598a-8f69-42fd12fb8dca', '5253e931-1127-5913-bd28-b92c9422c102', 6, 'fill_in_blank', 'grammar', 'l23_to_negative',
  'お金を　（　　　）と、切符が　出ません。（入れる・မထည့်လျှင်）', '「ပိုက်ဆံမထည့်ရင် လက်မှတ်ထွက်မလာပါဘူး」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["入れない", "入れなく", "入れなかった", "入れません"]'::jsonb, '入れない', '「Vない-form + と」ပုံစံဖြင့်「入れないと」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('01426c66-d80a-5b46-ba07-15d694d40ed1', '5253e931-1127-5913-bd28-b92c9422c102', 7, 'multiple_choice', 'grammar', 'l23_to_restriction',
  '「〜と」の　文の　後ろに　使うことが　できない　表現は　どれですか。', '「〜と」 ဝါကျ၏ နောက်ပိုင်းတွင် သုံး၍မရသော အသုံးအနှုန်းမှာ အဘယ်နည်း။', '["「〜てください」や「〜たいです」", "「音が　大きく　なります」", "「郵便局が　あります」", "「お釣りが　出ます」"]'::jsonb, '「〜てください」や「〜たいです」', '「〜と」၏ နောက်ပိုင်းဝါကျတွင် တောင်းဆိုမှု (〜てください)・ဖိတ်ခေါ်မှု・ဆန္ဒ (〜たいです) တို့ကို မသုံးရပါ။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6fc3ff4d-5170-5a4c-af2e-5f4ae5c61e47', '5253e931-1127-5913-bd28-b92c9422c102', 8, 'multiple_choice', 'grammar', 'l23_traversal_o',
  'あの　橋（　　　）　渡って、二つ目の　角（　　　）　左へ　曲がって　ください。', '「ဟိုတံတားကို ဖြတ်ကူးပြီး ဒုတိယမြောက်ထောင့်မှာ ဘယ်ဘက်ကွေ့ပါ」ဟု ဆိုလိုလျှင် ဝိဘတ်အတွဲကို ရွေးပါ။', '["を・を", "に・に", "で・を", "へ・で"]'::jsonb, 'を・を', '「渡ります」နှင့်「曲がります」နှစ်ခုလုံးသည် ဖြတ်သန်းရာနေရာကို ဝိဘတ်「を」ဖြင့် ပြပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ad7707cc-4ee9-5b73-9d05-949f21dae90b', '5253e931-1127-5913-bd28-b92c9422c102', 9, 'multiple_choice', 'grammar', 'l23_kiku_ni',
  '道が　わからないとき、交番の　人（　　　）　聞きます。', '「လမ်းမသိတဲ့အခါ ရဲကင်းကလူကို မေးပါတယ်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["に", "を", "で", "が"]'::jsonb, 'に', 'တစ်စုံတစ်ယောက်ကို မေးမြန်းရာတွင်「Person に 聞きます」ဟု「に」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('83e17a01-efc1-5d80-9ca5-bbcb29933934', '5253e931-1127-5913-bd28-b92c9422c102', 10, 'multiple_choice', 'grammar', 'l23_subordinate_ga',
  'わたし（　　　）　病気のとき、母が　料理を　作って　くれました。', '「ကျွန်တော် နေမကောင်းဖြစ်တဲ့အခါ အမေက ဟင်းချက်ပေးခဲ့ပါတယ်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["が", "は", "を", "で"]'::jsonb, 'が', '「〜とき」ဝါကျငယ်အတွင်းရှိ ကတ္တားကို「が」ဖြင့် ပြရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('4e41947d-5846-5b64-a535-e870f2c7431f', 'f85f45ef-cc47-56e8-825b-18e64cfc3ff7', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('08a5e456-c58c-5c7b-a8b0-4729a8e2fb00', '4e41947d-5846-5b64-a535-e870f2c7431f', 1, 'sentence_reorder', 'grammar', 'l23_toki_order',
  '次の言葉を正しく並べて文を作ってください。', '「အိပ်ချင်တဲ့အခါ ကော်ဖီသောက်ပါတယ်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["眠いとき", "コーヒーを", "飲みます"]'::jsonb, '眠いとき コーヒーを 飲みます', '「眠いとき」+「コーヒーを」+「飲みます」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b8640356-b9d1-5308-82b2-8de0e8b4f8db', '4e41947d-5846-5b64-a535-e870f2c7431f', 2, 'sentence_reorder', 'grammar', 'l23_toki_child_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကလေးဘဝတုန်းက မကြာခဏ ဖျားခဲ့ပါတယ်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["子どものとき", "よく", "病気に", "なりました"]'::jsonb, '子どものとき よく 病気に なりました', '「子どものとき」+「よく」+「病気に」+「なりました」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c5530177-eaf6-56d6-af6c-6a8182eefa54', '4e41947d-5846-5b64-a535-e870f2c7431f', 3, 'sentence_reorder', 'grammar', 'l23_to_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဒီခလုတ်ကို နှိပ်လိုက်ရင် ရေထွက်လာပါတယ်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["このボタンを", "押すと", "水が", "出ます"]'::jsonb, 'このボタンを 押すと 水が 出ます', '「このボタンを」+「押すと」+「水が」+「出ます」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('758ac014-308c-50dd-8031-7bf1a072ab3a', '4e41947d-5846-5b64-a535-e870f2c7431f', 4, 'sentence_reorder', 'grammar', 'l23_direction_order',
  '次の言葉を正しく並べて文を作ってください。', '「ပထမမြောက် မီးပွိုင့်ကို ညာဘက်ကွေ့ပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["一つ目の", "信号を", "右へ", "曲がってください"]'::jsonb, '一つ目の 信号を 右へ 曲がってください', '「一つ目の」+「信号を」+「右へ」+「曲がってください」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8bccb581-fe1a-5a8e-b2b2-53a9d802b11a', '4e41947d-5846-5b64-a535-e870f2c7431f', 5, 'sentence_reorder', 'grammar', 'l23_sawaru_order',
  '次の言葉を正しく並べて文を作ってください。', '「စက်ကို မထိပါနဲ့」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["機械に", "さわらないで", "ください"]'::jsonb, '機械に さわらないで ください', '「機械に」+「さわらないで」+「ください」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('356d2728-5b67-51e0-bfda-9b77d17b2316', '4e41947d-5846-5b64-a535-e870f2c7431f', 6, 'multiple_choice', 'reading', 'l23_reading_direction',
  '「駅を　出て、まっすぐ　行くと、大きな　交差点があります。その　交差点を　左へ　曲がって、橋を　渡ると、右に　電気屋が　あります。」電気屋は　どこに　ありますか。', '「ဘူတာမှ ထွက်ပြီး တည့်တည့်သွားရင် လမ်းဆုံကြီးရှိတယ်။ အဲဒီလမ်းဆုံကို ဘယ်ဘက်ကွေ့ပြီး တံတားဖြတ်ကူးလိုက်ရင် ညာဘက်မှာ လျှပ်စစ်ပစ္စည်းဆိုင် ရှိပါတယ်」ဟု ရေးထားသည်။ လျှပ်စစ်ပစ္စည်းဆိုင် ဘယ်မှာ ရှိသနည်း။', '["တံတားဖြတ်ကူးပြီး ညာဘက်တွင်", "လမ်းဆုံမရောက်ခင် ဘယ်ဘက်တွင်", "ဘူတာအတွင်းတွင်", "တံတားပေါ်တွင်"]'::jsonb, 'တံတားဖြတ်ကူးပြီး ညာဘက်တွင်', '「橋を 渡ると、右に 電気屋が あります」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bc19c415-d4be-5565-8c61-a098fdf53acf', '4e41947d-5846-5b64-a535-e870f2c7431f', 7, 'multiple_choice', 'reading', 'l23_reading_machine',
  '「この　コピー機は　カードを　入れて、番号を　押すと、動きます。故障のときは　係の　人に　聞いて　ください。」故障のときは　どうしますか。', '「ဒီမိတ္တူကူးစက်က ကတ်ထည့်ပြီး နံပါတ်နှိပ်လိုက်ရင် အလုပ်လုပ်ပါတယ်။ စက်ပျက်တဲ့အခါ တာဝန်ကျသူကို မေးမြန်းပါ」ဟု ရေးထားသည်။ စက်ပျက်တဲ့အခါ ဘာလုပ်ရမည်နည်း။', '["တာဝန်ကျသူကို မေးမြန်းရမည်", "ခလုတ်ကို လှည့်ရမည်", "တံခါးကို ထိရမည်", "အိမ်ပြန်ရမည်"]'::jsonb, 'တာဝန်ကျသူကို မေးမြန်းရမည်', '「故障のときは 係の 人に 聞いて ください」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('15f4c8ff-4e4c-558d-a5c5-ed0ba9e77f83', '4e41947d-5846-5b64-a535-e870f2c7431f', 8, 'multiple_choice', 'reading', 'l23_reading_toki',
  '「わたしは　外国へ　行くとき、空港で　お金を　換えました。そして、向こうへ　着いたとき、家族に　電話しました。」いつ　家族に　電話しましたか。', '「ကျွန်တော် နိုင်ငံခြားမသွားခင် လေဆိပ်မှာ ငွေလဲခဲ့တယ်။ ပြီးတော့ ဟိုဘက်ရောက်တဲ့အခါ မိသားစုကို ဖုန်းဆက်ခဲ့တယ်」ဟု ရေးထားသည်။ ဘယ်တုန်းက မိသားစုကို ဖုန်းဆက်ခဲ့သနည်း။', '["နိုင်ငံခြားသို့ ရောက်ပြီးနောက်", "မသွားခင် လေဆိပ်တွင်", "လေယာဉ်ပေါ်တွင်", "မဆက်ခဲ့ပါ"]'::jsonb, 'နိုင်ငံခြားသို့ ရောက်ပြီးနောက်', '「向こうへ 着いたとき、家族に 電話しました」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('cb623113-db39-5375-9567-5932e14bb18f', 'f85f45ef-cc47-56e8-825b-18e64cfc3ff7', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d66a07e9-807d-5213-9718-16eeaaa75489', 'cb623113-db39-5375-9567-5932e14bb18f', 1, 'listening', 'listening', 'l23_listening_toki',
  '音声を聞いて、男の人は眠いとき何をしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား အိပ်ချင်တဲ့အခါ ဘာလုပ်သလဲ ရွေးပါ။', '["ကော်ဖီသောက်သည်", "မျက်နှာဆေးသည်", "လမ်းလျှောက်သည်", "အိပ်သည်"]'::jsonb, 'ကော်ဖီသောက်သည်', 'အသံဖိုင်တွင်「眠いとき、いつも コーヒーを 飲みます」ဟု ပြောထားပါသည်။', 'u23_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('565ef3d9-1653-5af6-b24f-dcc41ba6afaf', 'cb623113-db39-5375-9567-5932e14bb18f', 2, 'listening', 'listening', 'l23_listening_to',
  '音声を聞いて、このつまみを回すとどうなりますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဒီခလုတ်ကို လှည့်လိုက်ရင် ဘာဖြစ်သလဲ ရွေးပါ။', '["အသံကျယ်လာသည်", "အသံတိုးသွားသည်", "ပြန်အမ်းငွေ ထွက်လာသည်", "စက်ပျက်သွားသည်"]'::jsonb, 'အသံကျယ်လာသည်', 'အသံဖိုင်တွင်「これを 右へ 回すと、音が 大きく なります」ဟု ပြောထားပါသည်။', 'u23_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('17061bc5-fee4-564e-87b1-2f9aa8a319af', 'cb623113-db39-5375-9567-5932e14bb18f', 3, 'listening', 'listening', 'l23_listening_direction',
  '音声を聞いて、駐車場はどこにありますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ကားပါကင် ဘယ်မှာရှိသလဲ ရွေးပါ။', '["မီးပွိုင့်ကို ညာဘက်ကွေ့လိုက်ရင် ရှိသည်", "တံတားကို ဘယ်ဘက်ကွေ့လိုက်ရင် ရှိသည်", "ဘူတာဘေးတွင် ရှိသည်", "လျှပ်စစ်ဆိုင်ရှေ့တွင် ရှိသည်"]'::jsonb, 'မီးပွိုင့်ကို ညာဘက်ကွေ့လိုက်ရင် ရှိသည်', 'အသံဖိုင်တွင်「あの 信号を 右へ 曲がると、駐車場が あります」ဟု ပြောထားပါသည်။', 'u23_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('339db913-a130-5d94-a0ed-400afddf81ef', 'cb623113-db39-5375-9567-5932e14bb18f', 4, 'listening', 'listening', 'l23_listening_aspect',
  '音声を聞いて、女の人はいつ帽子を買いましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး ဘယ်တုန်းက ဦးထုပ်ဝယ်ခဲ့သလဲ ရွေးပါ။', '["ခရီးမသွားခင် (သွားတဲ့အခါ)", "ခရီးမှ ပြန်ရောက်ပြီးနောက်", "မနေ့က", "မဝယ်ခဲ့ပါ"]'::jsonb, 'ခရီးမသွားခင် (သွားတဲ့အခါ)', 'အသံဖိုင်တွင်「旅行へ 行くとき、新しい 帽子を 買いました」ဟု ပြောထားပါသည်။', 'u23_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3e6da46a-9636-51f5-9c61-0f0fd76f9c45', 'cb623113-db39-5375-9567-5932e14bb18f', 5, 'listening', 'listening', 'l23_listening_ask',
  '音声を聞いて、わからないときどうしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နားမလည်တဲ့အခါ ဘာလုပ်သလဲ ရွေးပါ။', '["ဆရာ့ကို မေးသည်", "အဘိဓာန်ကြည့်သည်", "သူငယ်ချင်းကို မေးသည်", "စာအုပ်ဖတ်သည်"]'::jsonb, 'ဆရာ့ကို မေးသည်', 'အသံဖိုင်တွင်「意味が わからないとき、先生に 聞きます」ဟု ပြောထားပါသည်။', 'u23_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2ce8f053-6a01-59a0-8a3d-60420053bca9', 'cb623113-db39-5375-9567-5932e14bb18f', 6, 'listening', 'listening', 'l23_listening_watch',
  '音声を聞いて、時計はどうなりましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နာရီ ဘယ်လိုဖြစ်သွားသလဲ ရွေးပါ။', '["မလှုပ်ရှားတော့ပါ (ပျက်သွားသည်)", "အသစ်ဖြစ်သွားသည်", "အသံထွက်လာသည်", "မြန်လာသည်"]'::jsonb, 'မလှုပ်ရှားတော့ပါ (ပျက်သွားသည်)', 'အသံဖိုင်တွင်「きのうから 時計が 動かないんです」ဟု ပြောထားပါသည်။', 'u23_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('8ff67a0c-efa3-5719-8571-5abd7818659d', 'N5', 24, '第24課：授受表現（くれます・〜てあげます／もらいます／くれます）', 'သင်ခန်းစာ ၂၄ - မိမိဘက်သို့ပေးခြင်း (くれます) နှင့် ကျေးဇူးပြုခြင်း/ခံရခြင်း', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', '8ff67a0c-efa3-5719-8571-5abd7818659d', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u24_c01", "card_type": "grammar", "title_ja": "Noun が［私に］Noun を くれます", "title_my": "မိမိဘက်သို့ ပေးခြင်းကြိယာ (くれます)", "grammar_pattern": "Giver が / は ［私(わたし)に］ Thing を くれます", "grammar_tag": "giving_to_speaker_kuremasu", "body_my": "အခြားသူတစ်ဦးက မိမိ (私) သို့မဟုတ် မိမိ၏ မိသားစုဝင် (うち) ထံသို့ ပစ္စည်းတစ်ခုခု ပေးသည့်အခါ あげます ကို မသုံးရဘဲ くれます ကိုသာ သုံးရသည်။ ပေးသူကို が (သို့မဟုတ် は) ဖြင့် ပြပြီး လက်ခံသူ「私に」ကို ဖြုတ်ထားလေ့ရှိသည်။", "examples": [{"ja": "佐藤(さとう)さんは わたしに クリスマスカードを くれました。", "my": "ဆာတိုးစံက ကျွန်တော့်ကို ခရစ္စမတ်ကတ် ပေးခဲ့ပါတယ်။"}, {"ja": "友(とも)だちが 妹(いもうと)に 花(はな)を くれました。", "my": "သူငယ်ချင်းက ညီမလေးကို ပန်းပေးခဲ့ပါတယ်။"}]}, {"id": "u24_c02", "card_type": "grammar", "title_ja": "Vて あげます", "title_my": "သူတစ်ပါးအတွက် ကျေးဇူးပြုပေးခြင်း (〜てあげます)", "grammar_pattern": "Giver は Receiver に Vて あげます", "grammar_tag": "favor_giving_te_agemasu", "body_my": "မိမိက အခြားသူတစ်ဦးအတွက် တစ်စုံတစ်ခု ကူညီလုပ်ဆောင်ပေးကြောင်း ပြောလိုလျှင်「〜てあげます」ကို သုံးသည်။ သို့သော် ဆရာ၊ အထက်လူကြီး သို့မဟုတ် သူစိမ်းကို တိုက်ရိုက်ပြောလျှင် မောက်မာသကဲ့သို့ ဖြစ်တတ်သဖြင့်「〜ましょうか」ကိုသာ သုံးသင့်သည်။", "examples": [{"ja": "わたしは 木村(きむら)さんに 本(ほん)を 貸(か)して あげました。", "my": "ကျွန်တော် ခီမူရာစံကို စာအုပ်ငှားပေးခဲ့ပါတယ်။"}]}, {"id": "u24_c03", "card_type": "grammar", "title_ja": "Vて もらいます", "title_my": "သူတစ်ပါးထံမှ ကျေးဇူးပြုခံရခြင်း (〜てもらいます)", "grammar_pattern": "Receiver は Giver に / から Vて もらいます", "grammar_tag": "favor_receiving_te_moraimasu", "body_my": "သူတစ်ပါးက မိမိအတွက် ကူညီလုပ်ဆောင်ပေးခဲ့ကြောင်း လက်ခံသူဘက်မှ ကျေးဇူးတင်စွာ ပြောလိုလျှင်「〜てもらいます」ကို သုံးသည်။ လုပ်ဆောင်ပေးသူနောက်တွင် に သို့မဟုတ် から ထည့်ရသည်။", "examples": [{"ja": "わたしは 山田(やまだ)さんに 漢字(かんじ)を 教(おし)えて もらいました。", "my": "ကျွန်တော် ယာမာဒါစံဆီကနေ ခန်ဂျိ သင်ပေးခံရပါတယ်။ (ယာမာဒါစံက သင်ပေးခဲ့ပါတယ်။)"}]}, {"id": "u24_c04", "card_type": "grammar", "title_ja": "Vて くれます", "title_my": "မိမိဘက်သို့ ကျေးဇူးပြုပေးခြင်း (〜てくれます)", "grammar_pattern": "Giver が / は ［私(わたし)に］ Vて くれます", "grammar_tag": "favor_done_for_speaker_te_kuremasu", "body_my": "သူတစ်ပါးက မိမိ (သို့မဟုတ် မိမိမိသားစု) အတွက် ကူညီလုပ်ဆောင်ပေးကြောင်း ပေးသူ/လုပ်ဆောင်ပေးသူကို ကတ္တားထား၍ ကျေးဇူးတင်စွာ ပြောလိုလျှင်「〜てくれます」ကို သုံးရသည်။", "examples": [{"ja": "母(はは)が わたしに セーターを 送(おく)って くれました。", "my": "အမေက ကျွန်တော့်ဆီ ဆွယ်တာ ပို့ပေးခဲ့ပါတယ်။"}, {"ja": "カリナさんが 引っ越(ひっこ)しを 手伝(てつだ)って くれました。", "my": "ကာရီနာစံက အိမ်ပြောင်းတာကို ကူညီပေးခဲ့ပါတယ်။"}]}, {"id": "u24_c05", "card_type": "grammar", "title_ja": "Person が V (ပြုလုပ်သူကို အလေးပေးခြင်း)", "title_my": "ပြုလုပ်ပေးသူ ကတ္တားကို အလေးပေးသော「が」", "grammar_pattern": "だれが 〜て くれましたか。― 〜さんが 〜て くれました。", "grammar_tag": "agent_focus_particle_ga", "body_my": "「ဘယ်သူက ကူညီပေးခဲ့သလဲ」ဟု မေးမြန်းဖြေကြားရာတွင် は မသုံးရဘဲ ပြုလုပ်ပေးသူကို ညွှန်ပြသည့် ဝိဘတ် が ကို သုံးရသည်။", "examples": [{"ja": "だれが 駅(えき)まで 送(おく)って くれましたか。― 兄(あに)が 送(おく)って くれました。", "my": "ဘူတာအထိ ဘယ်သူက လိုက်ပို့ပေးခဲ့သလဲ။ ― အစ်ကိုက လိုက်ပို့ပေးခဲ့ပါတယ်။"}]}, {"id": "u24_c06", "card_type": "vocab", "title_ja": "連れて行きます・連れて来ます・送ります", "title_my": "လူကို ခေါ်သွား/ခေါ်လာ/လိုက်ပို့ခြင်း ကြိယာများ", "grammar_pattern": "連(つ)れて行(い)きます / 連(つ)れて来(き)ます / 送(おく)ります", "grammar_tag": "accompanying_verbs", "body_my": "ပစ္စည်းကို ယူသွား/ယူလာလျှင် 持って行きます / 持って来ます ကို သုံးပြီး လူ သို့မဟုတ် တိရစ္ဆာန်ကို ခေါ်သွား/ခေါ်လာလျှင် 連れて行きます / 連れて来ます ကို သုံးရသည်။ လူကို နေရာတစ်ခုအထိ လိုက်ပို့လျှင် 送ります ကို သုံးသည်။", "examples": [{"ja": "部長(ぶちょう)が わたしを レストランへ 連(つ)れて行(い)って くれました。", "my": "ဌာနမှူးက ကျွန်တော့်ကို စားသောက်ဆိုင်သို့ ခေါ်သွားပေးခဲ့ပါတယ်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c36d30da-9d67-5535-a107-95f8db1ba616', '6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', 1, 'multiple_choice', 'vocab', 'l24_vocab_tsurete',
  '「連れて行きます」と「連れて来ます」の意味の組み合わせはどれですか。', '「連れて行きます」 နှင့် 「連れて来ます」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ခေါ်သွားသည်・ခေါ်လာသည်", "ယူသွားသည်・ယူလာသည်", "မိတ်ဆက်ပေးသည်・ရှင်းပြသည်", "လမ်းညွှန်ပေးသည်・လိုက်ပို့သည်"]'::jsonb, 'ခေါ်သွားသည်・ခေါ်လာသည်', '「連れて行きます」(つれていきます) သည် လူ/တိရစ္ဆာန်「ခေါ်သွားသည်」ဖြစ်ပြီး「連れて来ます」သည်「ခေါ်လာသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9a5f0932-2363-5902-8366-c82cdcf7ae47', '6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', 2, 'multiple_choice', 'vocab', 'l24_vocab_shoukai_annai',
  '「紹介します」と「案内します」の意味の組み合わせはどれですか。', '「紹介します」 နှင့် 「案内します」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["မိတ်ဆက်ပေးသည်・လမ်းညွှန်လိုက်ပြသည်", "ရှင်းပြသည်・ဖျော်သည်", "လိုက်ပို့သည်・ပြင်ဆင်သည်", "ခေါ်သွားသည်・ပေးသည်"]'::jsonb, 'မိတ်ဆက်ပေးသည်・လမ်းညွှန်လိုက်ပြသည်', '「紹介します」(しょうかいします) သည်「မိတ်ဆက်ပေးသည်」ဖြစ်ပြီး「案内します」(あんないします) သည်「လမ်းညွှန်လိုက်ပြသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a8538b07-d8ef-5b91-989c-178d54397559', '6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', 3, 'multiple_choice', 'vocab', 'l24_vocab_setsumei_junbi',
  '「説明します」と「準備」の読み方はどれですか。', '「説明します」 နှင့် 「準備」 ၏ အသံထွက်အတွဲမှာ အဘယ်နည်း။', '["せつめいします・じゅんび", "しょうかいします・あんない", "いみ・ぜんぶ", "おかし・おべんとう"]'::jsonb, 'せつめいします・じゅんび', '「説明します」ကို「せつめいします」(ရှင်းပြသည်) နှင့်「準備」ကို「じゅんび」(ပြင်ဆင်ခြင်း) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ab0608f5-d8e5-57ff-a587-64f0c5b62f43', '6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', 4, 'multiple_choice', 'vocab', 'l24_vocab_ojiisan_obaasan',
  '「おじいさん」と「おばあさん」の意味の組み合わせはどれですか。', '「おじいさん」 နှင့် 「おばあさん」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["အဘိုး・အဘွား", "ဦးလေး・အဒေါ်", "အစ်ကို・အစ်မ", "အဖေ・အမေ"]'::jsonb, 'အဘိုး・အဘွား', '「おじいさん」သည်「အဘိုး」ဖြစ်ပြီး「おばあさん」သည်「အဘွား」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d21e5afa-3f81-5834-a29d-3f88fd60123d', '6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', 5, 'multiple_choice', 'vocab', 'l24_vocab_jibunde_zenbu',
  '「自分で」と「全部」の意味の組み合わせはどれですか。', '「自分で（じぶんで）」 နှင့် 「全部（ぜんぶ）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ကိုယ်တိုင်・အားလုံး", "အခြား・ပြင်ဆင်ခြင်း", "အဓိပ္ပာယ်・မုန့်", "ထမင်းဘူး・အမေများနေ့"]'::jsonb, 'ကိုယ်တိုင်・အားလုံး', '「自分で」သည်「ကိုယ်တိုင်」ဖြစ်ပြီး「全部」သည်「အားလုံး」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('84cf9cae-a376-5780-a52f-f5b43e21d3ca', '6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', 6, 'multiple_choice', 'vocab', 'l24_vocab_okashi_obentou',
  '「お菓子」と「お弁当」の読み方はどれですか。', '「お菓子」 နှင့် 「お弁当」 ၏ အသံထွက်အတွဲမှာ အဘယ်နည်း။', '["おかし・おべんとう", "じゅんび・いみ", "ぜんぶ・ほかに", "ははのひ・じぶんで"]'::jsonb, 'おかし・おべんとう', '「お菓子」ကို「おかし」(မုန့်) နှင့်「お弁当」ကို「おべんとう」(ထမင်းဘူး) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('91522dee-95b9-5652-947f-3f870a08826d', '6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', 7, 'multiple_choice', 'vocab', 'l24_kanji_imi',
  '「意味」の読み方と意味はどれですか。', '「意味」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["いみ (အဓိပ္ပာယ်)", "じゅんび (ပြင်ဆင်ခြင်း)", "せつめい (ရှင်းပြခြင်း)", "しょうかい (မိတ်ဆက်ခြင်း)"]'::jsonb, 'いみ (အဓိပ္ပာယ်)', '「意味」ကို「いみ」(အဓိပ္ပာယ်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1668481d-1007-5dbb-a1a3-36547862d886', '6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', 8, 'multiple_choice', 'vocab', 'l24_vocab_iremasu',
  '「コーヒーを　いれます」の　意味は　どれですか。', '「コーヒーを いれます」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ကော်ဖီဖျော်သည်", "ကော်ဖီဝယ်သည်", "ကော်ဖီလွှင့်ပစ်သည်", "ကော်ဖီရောင်းသည်"]'::jsonb, 'ကော်ဖီဖျော်သည်', '「コーヒーを いれます」သည်「ကော်ဖီ/လက်ဖက်ရည် ဖျော်သည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8f680733-9620-59e6-8b2a-d543cba467d2', '6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', 9, 'kanji_draw', 'vocab', 'l24_kanji_okuru',
  '「おく（ります）」（လိုက်ပို့သည်・ပို့သည်）の漢字「送」を書いてください。', '「送」(လိုက်ပို့သည်・ပို့သည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '送', '「送」သည် 関 နှင့် 辶 ပေါင်းစပ်ထားပြီး ၉ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c78598e0-33e6-5d53-9e95-2bc87ffc5d84', '6b8556f2-9d3e-5f63-8f2c-f2d25dfc6afc', 10, 'kanji_draw', 'vocab', 'l24_kanji_haha',
  '「はは」（အမေ）の漢字「母」を書いてください。', '「母」(အမေ) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '母', '「母」သည် အမေကို ကိုယ်စားပြုပြီး ၅ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('61e86672-f07f-59ef-bd70-ed82175c8a23', '8ff67a0c-efa3-5719-8571-5abd7818659d', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('26d88b92-08a6-5485-92ff-456f359d9211', '61e86672-f07f-59ef-bd70-ed82175c8a23', 1, 'multiple_choice', 'grammar', 'l24_kuremasu',
  '佐藤さんは　わたしに　クリスマスカードを　（　　　）。', '「ဆာတိုးစံက ကျွန်တော့်ကို ခရစ္စမတ်ကတ် ပေးခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["くれました", "あげました", "もらいました", "やりました"]'::jsonb, 'くれました', 'အခြားသူက မိမိ (私) ကို ပေးသည့်အခါ「くれます」(くれました) ကိုသာ သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('504da27c-9b54-5d77-ab1f-1c8b68fae628', '61e86672-f07f-59ef-bd70-ed82175c8a23', 2, 'multiple_choice', 'grammar', 'l24_te_agemasu',
  'わたしは　友達に　日本の　料理を　作って　（　　　）。', '「ကျွန်တော် သူငယ်ချင်းကို ဂျပန်ဟင်း ချက်ပေးခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["あげました", "くれました", "もらいました", "きました"]'::jsonb, 'あげました', 'မိမိက သူတစ်ပါးအတွက် လုပ်ပေးသည့်အခါ「〜て あげました」ကို သုံးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b7e565cc-e927-5567-af42-d704c999238e', '61e86672-f07f-59ef-bd70-ed82175c8a23', 3, 'multiple_choice', 'grammar', 'l24_te_moraimasu',
  'わたしは　山田さんに　駅まで　送って　（　　　）。', '「ကျွန်တော် ယာမာဒါစံဆီက ဘူတာအထိ လိုက်ပို့ပေးခံရပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["もらいました", "くれました", "あげました", "いきました"]'::jsonb, 'もらいました', '「わたしは + 山田さんに + Vて もらいました」ပုံစံဖြင့် လက်ခံသူက ကတ္တားဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6e1dbd6e-3bc0-5420-9376-3457f0a9a17c', '61e86672-f07f-59ef-bd70-ed82175c8a23', 4, 'multiple_choice', 'grammar', 'l24_te_kuremasu',
  '母が　わたしに　お弁当を　作って　（　　　）。', '「အမေက ကျွန်တော့်အတွက် ထမင်းဘူး လုပ်ပေးခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["くれました", "あげました", "もらいました", "しました"]'::jsonb, 'くれました', 'မိသားစု/အခြားသူက မိမိအတွက် လုပ်ပေးသည့်အခါ「〜て くれました」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('af0e072c-0ee0-5d83-9a79-b2c9a8aae8e0', '61e86672-f07f-59ef-bd70-ed82175c8a23', 5, 'multiple_choice', 'grammar', 'l24_agent_ga',
  '「だれが　引っ越しを　手伝って　くれましたか。」―「カリナさん（　　　）　手伝って　くれました。」', '「အိမ်ပြောင်းတာကို ဘယ်သူက ကူညီပေးခဲ့သလဲ」―「ကာရီနာစံက ကူညီပေးခဲ့ပါတယ်」ဟု ဖြေလိုလျှင် ဝိဘတ်ကို ရွေးပါ။', '["が", "に", "を", "へ"]'::jsonb, 'が', 'ဘယ်သူက လုပ်ပေးခဲ့သလဲဟု ပြုလုပ်သူကို အလေးပေးဖြေရာတွင်「が」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('45dfa4ad-425d-5024-b252-cb3d02d2e589', '61e86672-f07f-59ef-bd70-ed82175c8a23', 6, 'fill_in_blank', 'grammar', 'l24_moraimasu_ni',
  'わたしは　先生（　　　）　漢字を　教えて　もらいました。', '「ကျွန်တော် ဆရာ့ဆီကနေ ခန်ဂျိ သင်ပေးခံရပါသည်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["に", "が", "を", "で"]'::jsonb, 'に', '「〜てもらいます」တွင် ပြုလုပ်ပေးသူနောက်၌「に」သို့မဟုတ်「から」ထည့်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('df63f544-ae4f-53c4-89fd-209dcc5983da', '61e86672-f07f-59ef-bd70-ed82175c8a23', 7, 'multiple_choice', 'grammar', 'l24_etiquette_agemasu',
  '先生に「わたしが　荷物を　持って　あげます」と　言わない　ほうが　いい　理由は　どれですか。', 'ဆရာ့ကို「わたしが 荷物を 持って あげます」ဟု မပြောသင့်သည့် အကြောင်းရင်းမှာ အဘယ်နည်း။', '["အထက်လူကြီးကို ပြောလျှင် မောက်မာသကဲ့သို့ ဖြစ်သောကြောင့် (「持ちましょうか」ဟုသာ ပြောသင့်)", "「持って」သဒ္ဒါမှားနေသောကြောင့်", "「あげます」သည် ပစ္စည်းအတွက်သာ ဖြစ်သောကြောင့်", "「荷物を」နောက်တွင်「が」သုံးရသောကြောင့်"]'::jsonb, 'အထက်လူကြီးကို ပြောလျှင် မောက်မာသကဲ့သို့ ဖြစ်သောကြောင့် (「持ちましょうか」ဟုသာ ပြောသင့်)', 'အထက်လူကြီးနှင့် သူစိမ်းများကို「〜てあげます」ဟု မသုံးဘဲ「〜ましょうか」ကိုသာ သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8dc0ae54-fea6-531e-8871-a39717a47640', '61e86672-f07f-59ef-bd70-ed82175c8a23', 8, 'multiple_choice', 'grammar', 'l24_kuremasu_family',
  '友達が　わたしの　妹に　お菓子を　（　　　）。', '「သူငယ်ချင်းက ကျွန်တော့်ညီမလေးကို မုန့်ပေးခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["くれました", "あげました", "もらいました", "さしあげました"]'::jsonb, 'くれました', 'မိမိ၏ မိသားစုဝင် (妹) ကို ပေးခြင်းသည်လည်း မိမိဘက်သို့ ပေးခြင်းဖြစ်၍「くれました」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d48ad2b1-da98-5159-9032-669ebcca6386', '61e86672-f07f-59ef-bd70-ed82175c8a23', 9, 'multiple_choice', 'grammar', 'l24_perspective_pair',
  '「わたしは　鈴木さんに　パソコンを　修理して　もらいました。」と　同じ　意味の　文は　どれですか。', '「わたしは 鈴木さんに パソコンを 修理して もらいました」နှင့် အဓိပ္ပာယ်တူသော ဝါကျကို ရွေးပါ။', '["鈴木さんが　わたしに　パソコンを　修理して　くれました", "鈴木さんは　わたしに　パソコンを　修理して　あげました", "わたしは　鈴木さんに　パソコンを　修理して　あげました", "鈴木さんが　わたしに　パソコンを　修理して　もらいました"]'::jsonb, '鈴木さんが　わたしに　パソコンを　修理して　くれました', '「私は A に 〜てもらいました」နှင့်「A が 私に 〜てくれました」တို့သည် အမြင်ရှုထောင့်သာ ကွဲပြီး အဓိပ္ပာယ်တူညီပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0ebfc32e-a998-5816-9a96-317994584618', '61e86672-f07f-59ef-bd70-ed82175c8a23', 10, 'multiple_choice', 'grammar', 'l24_jibunde',
  'だれにも　手伝って　もらいませんでした。（　　　）　全部　やりました。', '「ဘယ်သူ့ဆီကမှ အကူအညီမယူခဲ့ပါဘူး။ ကိုယ်တိုင် အားလုံးလုပ်ခဲ့ပါတယ်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["自分で", "ほかに", "もちろん", "きっと"]'::jsonb, '自分で', '「自分で」(ကိုယ်တိုင်) ကို သုံးရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('ee01c7aa-84e4-57f8-8969-0cfd0d65faa7', '8ff67a0c-efa3-5719-8571-5abd7818659d', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3d440364-6112-5337-9c1a-8cbcf107dd65', 'ee01c7aa-84e4-57f8-8969-0cfd0d65faa7', 1, 'sentence_reorder', 'grammar', 'l24_kuremasu_order',
  '次の言葉を正しく並べて文を作ってください。', '「အမေက ကျွန်တော့်ကို ရှပ်အင်္ကျီ ပေးခဲ့ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["母が", "わたしに", "シャツを", "くれました"]'::jsonb, '母が わたしに シャツを くれました', '「母が」+「わたしに」+「シャツを」+「くれました」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('922bd695-46fd-5d0c-821b-c1c1450e5b6b', 'ee01c7aa-84e4-57f8-8969-0cfd0d65faa7', 2, 'sentence_reorder', 'grammar', 'l24_te_agemasu_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော် ညီမလေးကို စာအုပ်ဖတ်ပြပေးခဲ့ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "妹に", "本を", "読んであげました"]'::jsonb, 'わたしは 妹に 本を 読んであげました', '「わたしは」+「妹に」+「本を」+「読んであげました」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('defbe8b7-2eea-5d81-8005-de6871bf03c2', 'ee01c7aa-84e4-57f8-8969-0cfd0d65faa7', 3, 'sentence_reorder', 'grammar', 'l24_te_moraimasu_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော် မီလာစံဆီက အင်္ဂလိပ်စာ သင်ပေးခံရပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "ミラーさんに", "英語を", "教えてもらいました"]'::jsonb, 'わたしは ミラーさんに 英語を 教えてもらいました', '「わたしは」+「ミラーさんに」+「英語を」+「教えてもらいました」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('469245fd-1256-558f-bfda-eb1b58030425', 'ee01c7aa-84e4-57f8-8969-0cfd0d65faa7', 4, 'sentence_reorder', 'grammar', 'l24_te_kuremasu_order',
  '次の言葉を正しく並べて文を作ってください。', '「သူငယ်ချင်းက ကျိုတိုကို လိုက်လံပြသပေးခဲ့ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["友達が", "京都を", "案内して", "くれました"]'::jsonb, '友達が 京都を 案内して くれました', '「友達が」+「京都を」+「案内して」+「くれました」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8a361f04-0a6a-553b-b744-e74a434a45a8', 'ee01c7aa-84e4-57f8-8969-0cfd0d65faa7', 5, 'sentence_reorder', 'grammar', 'l24_agent_ga_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဘယ်သူက ကော်ဖီဖျော်ပေးခဲ့သလဲ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["だれが", "コーヒーを", "いれて", "くれましたか"]'::jsonb, 'だれが コーヒーを いれて くれましたか', '「だれが」+「コーヒーを」+「いれて」+「くれましたか」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1640cdaa-471f-5e24-941b-9c29893191a2', 'ee01c7aa-84e4-57f8-8969-0cfd0d65faa7', 6, 'multiple_choice', 'reading', 'l24_reading_mothers_day',
  '「きのうは　母の日でした。わたしは　母に　花を　あげました。そして、弟と　一緒に　料理を　作って　あげました。」この人は　お母さんに　何を　しましたか。', '「မနေ့က အမေများနေ့ဖြစ်ခဲ့သည်။ ကျွန်တော် အမေ့ကို ပန်းပေးခဲ့သည်။ ပြီးတော့ ညီလေးနဲ့အတူ ဟင်းချက်ပေးခဲ့သည်」ဟု ရေးထားသည်။ ဤသူ အမေ့ကို ဘာလုပ်ပေးခဲ့သနည်း။', '["ပန်းပေးပြီး ဟင်းချက်ပေးခဲ့သည်", "ပန်းပဲ ပေးခဲ့သည်", "ထမင်းဘူး ဝယ်ပေးခဲ့သည်", "အိမ်ပြောင်းကူညီခဲ့သည်"]'::jsonb, 'ပန်းပေးပြီး ဟင်းချက်ပေးခဲ့သည်', '「母に 花を あげました。そして、弟と 一緒に 料理を 作って あげました」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('76e38261-73bc-52be-80d6-3573e0aa1449', 'ee01c7aa-84e4-57f8-8969-0cfd0d65faa7', 7, 'multiple_choice', 'reading', 'l24_reading_trip',
  '「先週、日本人の　友達が　わたしを　奈良へ　連れて行って　くれました。お寺を　案内したり、おいしい　店を　紹介したり　してくれました。」日本人の　友達は　何を　してくれましたか。', '「ပြီးခဲ့သည့်အပတ်က ဂျပန်သူငယ်ချင်းက ကျွန်တော့်ကို နာရာသို့ ခေါ်သွားပေးခဲ့သည်။ ဘုရားကျောင်း လိုက်ပြပေးတာတို့ ဆိုင်ကောင်းကောင်း မိတ်ဆက်ပေးတာတို့ လုပ်ပေးခဲ့သည်」ဟု ရေးထားသည်။ ဂျပန်သူငယ်ချင်းက ဘာလုပ်ပေးခဲ့သနည်း။', '["နာရာသို့ ခေါ်သွားပြီး ဘုရားကျောင်းနှင့် ဆိုင်များ လိုက်ပြမိတ်ဆက်ပေးခဲ့သည်", "ကားရပ်နားစခန်း ရှာပေးခဲ့သည်", "စာအုပ်ငှားပေးခဲ့သည်", "ကော်ဖီဖျော်ပေးခဲ့သည်"]'::jsonb, 'နာရာသို့ ခေါ်သွားပြီး ဘုရားကျောင်းနှင့် ဆိုင်များ လိုက်ပြမိတ်ဆက်ပေးခဲ့သည်', '「奈良へ 連れて行って くれました。お寺を 案内したり、おいしい 店を 紹介したり してくれました」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bd29ecc0-001a-550d-a3db-143d3f2e2615', 'ee01c7aa-84e4-57f8-8969-0cfd0d65faa7', 8, 'multiple_choice', 'reading', 'l24_reading_party',
  '「パーティーの　準備は　とても　大変でしたが、サントスさんが　ワゴン車で　荷物を　運んで　くれました。全部　自分で　しませんでした。」荷物を　運んだのは　だれですか。', '「ပါတီပြင်ဆင်မှုက အလွန်ခက်ခဲသော်လည်း ဆန်တိုစံက ဗင်ကားဖြင့် ပစ္စည်းများ သယ်ပေးခဲ့သည်။ အားလုံး ကိုယ်တိုင် မလုပ်ခဲ့ရပါ」ဟု ရေးထားသည်။ ပစ္စည်းသယ်ပေးခဲ့သူမှာ မည်သူနည်း။', '["ဆန်တိုစံ", "မိမိကိုယ်တိုင်", "အဘိုး", "ဌာနမှူး"]'::jsonb, 'ဆန်တိုစံ', '「サントスさんが ワゴン車で 荷物を 運んで くれました」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('93310ee7-ba35-5544-883c-31a47a09fe75', '8ff67a0c-efa3-5719-8571-5abd7818659d', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3b198a39-9bd6-522b-aea2-107af2989e1f', '93310ee7-ba35-5544-883c-31a47a09fe75', 1, 'listening', 'listening', 'l24_listening_kuremasu',
  '音声を聞いて、おばあさんは何をくれましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အဘွားက ဘာပေးခဲ့သလဲ ရွေးပါ။', '["မုန့်ပဲသရေစာ", "ထမင်းဘူး", "ဆွယ်တာ", "ဦးထုပ်"]'::jsonb, 'မုန့်ပဲသရေစာ', 'အသံဖိုင်တွင်「おばあさんが おいしい お菓子を くれました」ဟု ပြောထားပါသည်။', 'u24_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('914df8d0-ff7a-57a9-9231-3fb881a0a8d6', '93310ee7-ba35-5544-883c-31a47a09fe75', 2, 'listening', 'listening', 'l24_listening_te_agemasu',
  '音声を聞いて、女の人はおじいさんに何をしてあげましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး အဘိုးကို ဘာလုပ်ပေးခဲ့သလဲ ရွေးပါ။', '["စာအဓိပ္ပာယ် ရှင်းပြပေးခဲ့သည်", "ကော်ဖီဖျော်ပေးခဲ့သည်", "ဘူတာအထိ လိုက်ပို့ပေးခဲ့သည်", "စာအုပ်ငှားပေးခဲ့သည်"]'::jsonb, 'စာအဓိပ္ပာယ် ရှင်းပြပေးခဲ့သည်', 'အသံဖိုင်တွင်「わたしは おじいさんに 意味を 説明して あげました」ဟု ပြောထားပါသည်။', 'u24_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3f1b7ad3-b3aa-5b72-9ef2-049d3770fef5', '93310ee7-ba35-5544-883c-31a47a09fe75', 3, 'listening', 'listening', 'l24_listening_te_moraimasu',
  '音声を聞いて、男の人はだれに自転車を直してもらいましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဘယ်သူ့ဆီက စက်ဘီးပြင်ပေးခံရသလဲ ရွေးပါ။', '["သူငယ်ချင်း", "အစ်ကို", "ဆိုင်ရှင်", "အဖေ"]'::jsonb, 'သူငယ်ချင်း', 'အသံဖိုင်တွင်「友達に 自転車を 直して もらいました」ဟု ပြောထားပါသည်။', 'u24_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('34d40d41-bbe2-584a-ba06-71e5a69433fb', '93310ee7-ba35-5544-883c-31a47a09fe75', 4, 'listening', 'listening', 'l24_listening_te_kuremasu',
  '音声を聞いて、山田さんは何をしてくれましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ယာမာဒါစံ ဘာလုပ်ပေးခဲ့သလဲ ရွေးပါ။', '["လေဆိပ်အထိ ကားဖြင့် လိုက်ပို့ပေးခဲ့သည်", "ထမင်းဘူး လုပ်ပေးခဲ့သည်", "မြို့ထဲ လိုက်ပြပေးခဲ့သည်", "မုန့်ပေးခဲ့သည်"]'::jsonb, 'လေဆိပ်အထိ ကားဖြင့် လိုက်ပို့ပေးခဲ့သည်', 'အသံဖိုင်တွင်「山田さんが 車で 空港まで 送って くれました」ဟု ပြောထားပါသည်။', 'u24_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('91272618-11ef-5b4f-a9ee-eb3249639df8', '93310ee7-ba35-5544-883c-31a47a09fe75', 5, 'listening', 'listening', 'l24_listening_agent_ga',
  '音声を聞いて、だれがコーヒーをいれてくれましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဘယ်သူက ကော်ဖီဖျော်ပေးခဲ့သလဲ ရွေးပါ။', '["မာရီယာစံ", "မီလာစံ", "တနာကာစံ", "ဆာတိုးစံ"]'::jsonb, 'မာရီယာစံ', 'အသံဖိုင်တွင်「マリアさんが いれて くれました」ဟု ဖြေထားပါသည်။', 'u24_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1695676d-b595-5741-9b4b-0c5212a7e1e7', '93310ee7-ba35-5544-883c-31a47a09fe75', 6, 'listening', 'listening', 'l24_listening_tsurete',
  '音声を聞いて、課長はどこへ連れて行ってくれましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဌာနခွဲမှူး ဘယ်ကို ခေါ်သွားပေးခဲ့သလဲ ရွေးပါ။', '["ဂျပန်စားသောက်ဆိုင်", "ပန်းခြံ", "ပြတိုက်", "အားကစားကွင်း"]'::jsonb, 'ဂျပန်စားသောက်ဆိုင်', 'အသံဖိုင်တွင်「課長が 日本料理の 店へ 連れて行って くれました」ဟု ပြောထားပါသည်။', 'u24_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;