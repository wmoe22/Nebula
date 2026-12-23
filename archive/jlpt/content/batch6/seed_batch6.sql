-- Idempotent seed generated from batch6
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('74370572-2a6b-54ef-9b56-de38d8444f98', 'N5', 11, '第11課：助数詞と期間・頻度', 'သင်ခန်းစာ ၁၁ - မျိုးပြစကားလုံးများ၊ ကြာချိန်နှင့် အကြိမ်အရေအတွက်', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('ee2eec3f-e07a-5d30-8339-7c25031c53ac', '74370572-2a6b-54ef-9b56-de38d8444f98', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u11_c01", "card_type": "grammar", "title_ja": "Quantifier + Verb (位置)", "title_my": "အရေအတွက်ပြစကားလုံး ထားသိုပုံ", "grammar_pattern": "Noun を Quantifier Verb", "grammar_tag": "quantifier_placement_before_verb", "body_my": "အရေအတွက်ပြစကားလုံး (一つ, 二人, 三枚, 四台 စသည်) ကို ကြိယာ၏ ရှေ့တိုက်ရိုက်တွင် ထားရပြီး ၎င်းနောက်တွင် ဝိဘတ် (を, が) မထည့်ရပါ။ 〜つ ကို ၁ ခုမှ ၁၀ ခုအထိသာ သုံးပြီး ၁၁ မှစ၍ じゅういち ဟု ရေတွက်ရသည်။", "examples": [{"ja": "りんごを 四(よっ)つ 買(か)いました。", "my": "ပန်းသီး ၄ လုံး ဝယ်ခဲ့ပါသည်။"}, {"ja": "80円(えん)の 切手(きって)を ５枚(まい) ください。", "my": "၈၀ ယန်းတန် တံဆိပ်ခေါင်း ၅ ရွက် ပေးပါ။"}]}, {"id": "u11_c02", "card_type": "grammar", "title_ja": "いくつ / 何人 / 何枚 / 何台", "title_my": "အရေအတွက် မေးခွန်းများနှင့် ခြွင်းချက်အသံထွက်များ", "grammar_pattern": "いくつ / 何(なん)〜", "grammar_tag": "interrogatives_of_quantity", "body_my": "အရေအတွက် မေးမြန်းရာတွင် いくつ (ဘယ်နှခု・အသက်ဘယ်လောက်) သို့မဟုတ် 何 + မျိုးပြစကားလုံး (何人, 何枚, 何台) ကို သုံးရသည်။ လူဦးရေတွင် ひとり (၁ ယောက်)၊ ふたり (၂ ယောက်)၊ よにん (၄ ယောက်) တို့ကို အထူးသတိပြုပါ။", "examples": [{"ja": "家族(かぞく)は 何人(なんにん) ですか。— ４人(よにん)です。", "my": "မိသားစု ဘယ်နှယောက် ရှိသလဲ။ — ၄ ယောက်ပါ။"}, {"ja": "おいくつ ですか。— ９(ここの)つです。", "my": "အသက် ဘယ်လောက်ရှိပြီလဲ။ — ၉ နှစ်ပါ။"}]}, {"id": "u11_c03", "card_type": "grammar", "title_ja": "Duration + Verb / かかります", "title_my": "ကြာချိန်ပြ စကားလုံးများနှင့် かかります", "grammar_pattern": "Duration + Verb / かかります", "grammar_tag": "duration_expressions_and_kakarimasu", "body_my": "ကြာချိန် (〜時間, 〜週間, 〜か月, 〜年) နောက်တွင် に မထည့်ရပါ (７時に起きます နှင့် မမှားပါစေနှင့်)။ အချိန် သို့မဟုတ် ငွေ ဘယ်လောက်ကြာ/ကုန်ကျသလဲ ပြောလိုလျှင် かかります ကို သုံးပါသည်။", "examples": [{"ja": "毎日(まいにち) ２時間(じかん) 日本語(にほんご)を 勉強(べんきょう)します。", "my": "နေ့တိုင်း ၂ နာရီကြာ ဂျပန်စာ လေ့လာပါသည်။"}, {"ja": "大阪(おおさか)まで 新幹線(しんかんせん)で ２時間半(じかんはん) かかります。", "my": "အိုဆာကာအထိ ရှင်ကန်ဆန်ဖြင့် ၂ နာရီခွဲ ကြာပါသည်။"}]}, {"id": "u11_c04", "card_type": "grammar", "title_ja": "Period に Frequency + Verb", "title_my": "အချိန်ကာလအတွင်း အကြိမ်အရေအတွက်ပြ 「〜に〜回」", "grammar_pattern": "Period に Number 回(かい) Verb", "grammar_tag": "frequency_per_time_period_particle_ni", "body_my": "သတ်မှတ်ထားသော အချိန်ကာလတစ်ခုအတွင်း ဘယ်နှကြိမ် ပြုလုပ်ကြောင်း ပြောလိုလျှင် ကာလနောက်တွင် に ထည့်ပြီး 〜回 ဖြင့် ဖော်ပြရသည်။", "examples": [{"ja": "一週間(いっしゅうかん)に ２回(かい) テニスを します。", "my": "တစ်ပတ်လျှင် ၂ ကြိမ် တင်းနစ်ကစားပါသည်။"}]}, {"id": "u11_c05", "card_type": "grammar", "title_ja": "〜だけ / 会社を 休みます", "title_my": "ကန့်သတ်မှုပြ だけ နှင့် ခွင့်ယူခြင်းပြ を", "grammar_pattern": "Quantifier / Noun だけ", "grammar_tag": "limiting_particle_dake", "body_my": "だけ သည်「〜ပဲ・〜သာလျှင်」ဟု အဓိပ္ပာယ်ရပြီး အရေအတွက် သို့မဟုတ် နာမ်နောက်တွင် ကပ်သုံးသည်။ ထို့အပြင် ကုမ္ပဏီ သို့မဟုတ် ကျောင်းမှ ခွင့်ယူနားကြောင်း ပြောလိုလျှင် 会社を 休みます ဟု を ကို သုံးရသည်။", "examples": [{"ja": "休み(やすみ)は 日曜日(にちようび)だけです。", "my": "နားရက်သည် တနင်္ဂနွေနေ့ တစ်ရက်တည်းသာ ဖြစ်ပါသည်။"}, {"ja": "きのう 会社(かいしゃ)を 休(やす)みました。", "my": "မနေ့က ကုမ္ပဏီ ခွင့်ယူခဲ့ပါသည်။"}]}, {"id": "u11_c06", "card_type": "culture", "title_ja": "行ってまいります・行っていらっしゃい", "title_my": "အပြင်ထွက်ချိန် နှုတ်ဆက်စကားနှင့် မိသားစုအခေါ်အဝေါ်", "grammar_pattern": "行(い)ってまいります / 行(い)っていらっしゃい", "grammar_tag": "daily_greetings_itte_mairimasu", "body_my": "အိမ်မှ အပြင်ထွက်သူက 行ってまいります (သွားလိုက်ပါဦးမယ်) ဟု ပြောပြီး အိမ်ကျန်ရစ်သူက 行っていらっしゃい (ကောင်းကောင်းသွားပါ) ဟု ပြန်နှုတ်ဆက်ရသည်။", "examples": [{"ja": "お出(で)かけですか。— ええ、ちょっと 郵便局(ゆうびんきょく)まで。行(い)ってまいります。", "my": "အပြင်သွားမလို့လား။ — ဟုတ်ကဲ့၊ စာတိုက်အထိ ခဏပါ။ သွားလိုက်ပါဦးမယ်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f817cbcd-6d33-5326-bd7d-468b5c0064cd', 'ee2eec3f-e07a-5d30-8339-7c25031c53ac', 1, 'multiple_choice', 'vocab', 'l11_vocab_kakarimasu',
  '「かかります」の意味はどれですか。', '「かかります」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["(အချိန်・ငွေ) ကုန်ကျသည်・ကြာသည်", "ခွင့်ယူသည်", "ဝယ်သည်", "ပို့သည်"]'::jsonb, '(အချိန်・ငွေ) ကုန်ကျသည်・ကြာသည်', '「かかります」သည် အချိန် သို့မဟုတ် ငွေ「ကြာသည်・ကုန်ကျသည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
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
values ('88e3a8fe-ba2d-57ef-ba0f-2c6f34f7ebfd', 'ee2eec3f-e07a-5d30-8339-7c25031c53ac', 2, 'multiple_choice', 'vocab', 'l11_vocab_post',
  '「切手」と「はがき」の意味の組み合わせはどれですか。', '「切手」 နှင့် 「はがき」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["တံဆိပ်ခေါင်း・ပို့စကတ်", "စာအိတ်・လက်မှတ်", "အမြန်ချောပို့・မှတ်ပုံတင်စာ", "လေကြောင်းစာပို့・ရေကြောင်းစာပို့"]'::jsonb, 'တံဆိပ်ခေါင်း・ပို့စကတ်', '「切手」(きって) သည်「တံဆိပ်ခေါင်း」ဖြစ်ပြီး「はがき」သည်「ပို့စကတ်」ဖြစ်ပါသည်။', null, 'draft')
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
values ('39ca4ec1-22e9-5088-b560-d39d6fcd0935', 'ee2eec3f-e07a-5d30-8339-7c25031c53ac', 3, 'multiple_choice', 'vocab', 'l11_vocab_mail',
  '「速達」と「書留」の意味の組み合わせはどれですか。', '「速達」 နှင့် 「書留」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["အမြန်ချောပို့・မှတ်ပုံတင်စာ", "လေကြောင်း・ရေကြောင်း", "စာအိတ်・တံဆိပ်ခေါင်း", "ပို့စကတ်・ပါဆယ်"]'::jsonb, 'အမြန်ချောပို့・မှတ်ပုံတင်စာ', '「速達」(そくたつ) သည်「အမြန်ချောပို့」ဖြစ်ပြီး「書留」(かきとめ) သည်「မှတ်ပုံတင်စာ」ဖြစ်ပါသည်။', null, 'draft')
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
values ('92b8eaf5-e004-5bf7-90c9-b0be7959f071', 'ee2eec3f-e07a-5d30-8339-7c25031c53ac', 4, 'multiple_choice', 'vocab', 'l11_vocab_family',
  '「兄」と「姉」は誰の家族ですか。', '「兄（あに）」 နှင့် 「姉（あね）」 သည် မည်သူ၏ မိသားစုကို ခေါ်ဆိုသနည်း။', '["မိမိ၏ အစ်ကိုနှင့် အစ်မ", "သူတစ်ပါး၏ အစ်ကိုနှင့် အစ်မ", "မိမိ၏ ညီနှင့် ညီမ", "သူတစ်ပါး၏ မိဘ"]'::jsonb, 'မိမိ၏ အစ်ကိုနှင့် အစ်မ', 'မိမိ၏ အစ်ကိုကို「兄」(あに)၊ အစ်မကို「姉」(あね) ဟု ခေါ်ပြီး သူတစ်ပါးအတွက်「お兄さん・お姉さん」ကို သုံးပါသည်။', null, 'draft')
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
values ('2ef62b48-18ba-532c-94af-526085f37cdc', 'ee2eec3f-e07a-5d30-8339-7c25031c53ac', 5, 'multiple_choice', 'vocab', 'l11_vocab_counters',
  '「〜台」と「〜枚」の正しい使い分けはどれですか。', '「〜台」 နှင့် 「〜枚」 ကို မည်သို့ ခွဲခြားသုံးစွဲသနည်း။', '["〜台 (စက်・ယာဉ်) ・ 〜枚 (ပါးလွှာသောအရာ)", "〜台 (လူ) ・ 〜枚 (စက်)", "〜台 (အသီး) ・ 〜枚 (အကြိမ်)", "〜台 (အကြိမ်) ・ 〜枚 (လူ)"]'::jsonb, '〜台 (စက်・ယာဉ်) ・ 〜枚 (ပါးလွှာသောအရာ)', 'ကား・ကွန်ပျူတာ စသည်တို့ကို「〜台」ဖြင့် ရေတွက်ပြီး စာရွက်・တံဆိပ်ခေါင်း・အင်္ကျီ စသည်တို့ကို「〜枚」ဖြင့် ရေတွက်ပါသည်။', null, 'draft')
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
values ('e24b8f00-d5f3-5e8f-ab4b-69b811b9727a', 'ee2eec3f-e07a-5d30-8339-7c25031c53ac', 6, 'multiple_choice', 'vocab', 'l11_kanji_people',
  '「一人」と「二人」と「四人」の正しい読み方はどれですか。', '「一人」・「二人」・「四人」 ၏ မှန်ကန်သော အသံထွက်မှာ အဘယ်နည်း။', '["ひとり・ふたり・よにん", "いちにん・ににん・よんにん", "ひとつ・ふたつ・よっつ", "ひとり・ふたり・しにん"]'::jsonb, 'ひとり・ふたり・よにん', 'လူဦးရေတွင် ၁ ယောက်「ひとり」၊ ၂ ယောက်「ふたり」၊ ၄ ယောက်「よにん」ဟု ဖတ်ရပါသည်။', null, 'draft')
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
values ('c78af57e-6bf0-58ad-949f-78d7b13fa0aa', 'ee2eec3f-e07a-5d30-8339-7c25031c53ac', 7, 'multiple_choice', 'vocab', 'l11_kanji_gaikoku',
  '「外国」の読み方と意味はどれですか。', '「外国」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["がいこく (နိုင်ငံခြား)", "りょうしん (မိဘနှစ်ပါး)", "きょうだい (ညီအစ်ကိုမောင်နှမ)", "ぜんぶ (အားလုံး)"]'::jsonb, 'がいこく (နိုင်ငံခြား)', '「外国」ကို「がいこく」(နိုင်ငံခြား) ဟု ဖတ်ပါသည်။', null, 'draft')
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
values ('8ecc9111-1f8c-53e4-98ae-00664760ad39', 'ee2eec3f-e07a-5d30-8339-7c25031c53ac', 8, 'multiple_choice', 'vocab', 'l11_kanji_tenki',
  '「天気」の読み方はどれですか。', '「天気」 ၏ အသံထွက်မှာ အဘယ်နည်း။', '["てんき", "でんき", "げんき", "ぜんぶ"]'::jsonb, 'てんき', '「天気」ကို「てんき」(ရာသီဥတု) ဟု ဖတ်ပါသည်။', null, 'draft')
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
values ('4d210797-b93a-516e-85e3-bc6c123b866c', 'ee2eec3f-e07a-5d30-8339-7c25031c53ac', 9, 'kanji_draw', 'vocab', 'l11_kanji_te',
  '「（きっ）て」（လက်・တံဆိပ်ခေါင်း）の漢字「手」を書いてください。', '「手」(လက်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '手', '「手」သည် လက်ချောင်းငါးချောင်းပုံစံကို အခြေခံထားပြီး ၄ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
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
values ('2f8f1091-7832-50a1-a1cf-70fd32f31e5a', 'ee2eec3f-e07a-5d30-8339-7c25031c53ac', 10, 'kanji_draw', 'vocab', 'l11_kanji_kuni',
  '「（がい）こく」（နိုင်ငံ）の漢字「国」を書いてください。', '「国」(နိုင်ငံ) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '国', '「国」သည် နယ်နိမိတ်အတွင်းရှိ ကျောက်မျက်ရတနာ (玉) ပုံစံဖြစ်ပြီး ၈ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('9d49ef88-b703-5654-a2b9-8327d33600ee', '74370572-2a6b-54ef-9b56-de38d8444f98', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d8ab3195-247f-5b5a-acba-7092dc955211', '9d49ef88-b703-5654-a2b9-8327d33600ee', 1, 'multiple_choice', 'grammar', 'l11_quantifier_placement',
  'みかんを　（　　　）。', '「လိမ္မော်သီး ၃ လုံး ဝယ်ခဲ့ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝါကျကို ရွေးပါ။', '["三つ　買いました", "三つを　買いました", "三つが　買いました", "三つに　買いました"]'::jsonb, '三つ　買いました', 'အရေအတွက်ပြစကားလုံး (三つ) နောက်တွင် ဝိဘတ် မထည့်ဘဲ ကြိယာရှေ့တွင် တိုက်ရိုက်ထားရပါသည်။', null, 'draft')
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
values ('c62a2693-9480-5d6c-b27d-3131e05f2537', '9d49ef88-b703-5654-a2b9-8327d33600ee', 2, 'multiple_choice', 'grammar', 'l11_tsu_limit',
  '「〜つ」で数えることができるのはいくつまでですか。', '「〜つ」 (ひとつ〜とお) ဖြင့် ဘယ်နှခုအထိသာ ရေတွက်နိုင်သနည်း။', '["၁၀ ခုအထိ (とお)", "၅ ခုအထိ", "၁၂ ခုအထိ", "၁၀၀ ခုအထိ"]'::jsonb, '၁၀ ခုအထိ (とお)', '「ひとつ」မှ「とお」အထိ ၁ မှ ၁၀ ခုအတွက်သာ သုံးပြီး ၁၁ မှစ၍ じゅういち စသည်ဖြင့် သုံးရပါသည်။', null, 'draft')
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
values ('95d6c43a-697a-5ce5-a390-d9a71427609b', '9d49ef88-b703-5654-a2b9-8327d33600ee', 3, 'multiple_choice', 'grammar', 'l11_counter_question',
  '会社に　パソコンが　（　　　）　ありますか。', '「ကုမ္ပဏီမှာ ကွန်ပျူတာ ဘယ်နှလုံး ရှိသလဲ」ဟု မေးလိုလျှင် မှန်ကန်သော မေးခွန်းစကားလုံးကို ရွေးပါ။', '["何台", "何枚", "何人", "いくつ"]'::jsonb, '何台', 'စက်ပစ္စည်းနှင့် ယာဉ်များကို မေးရာတွင်「何台」(なんだい) ကို သုံးရပါသည်။', null, 'draft')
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
values ('a44d93ef-425e-500b-a4cc-d6d2a0e717ba', '9d49ef88-b703-5654-a2b9-8327d33600ee', 4, 'multiple_choice', 'grammar', 'l11_duration_no_ni',
  'きのう　（　　　）　テレビを　見ました。', '「မနေ့က ၃ နာရီကြာ တီဗီကြည့်ခဲ့ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["３時間", "３時間に", "３時間で", "３時間を"]'::jsonb, '３時間', 'ကြာချိန် (３時間) နောက်တွင်「に」မထည့်ရပါ။', null, 'draft')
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
values ('c79a79bb-6fc1-522f-98f2-e9f2dc12b83f', '9d49ef88-b703-5654-a2b9-8327d33600ee', 5, 'multiple_choice', 'grammar', 'l11_kakarimasu',
  '家から　会社まで　電車で　１時間　（　　　）。', '「အိမ်မှ ကုမ္ပဏီအထိ ရထားဖြင့် ၁ နာရီ ကြာပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["かかります", "あります", "います", "します"]'::jsonb, 'かかります', 'အချိန် သို့မဟုတ် ငွေ ကြာမြင့်・ကုန်ကျကြောင်း ပြောလိုလျှင်「かかります」ကို သုံးရပါသည်။', null, 'draft')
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
values ('c78d87f3-8209-5a33-a170-a10673c27ca5', '9d49ef88-b703-5654-a2b9-8327d33600ee', 6, 'fill_in_blank', 'grammar', 'l11_frequency_ni',
  '１か月（　　　）　２回　映画を　見ます。', '「တစ်လလျှင် ၂ ကြိမ် ရုပ်ရှင်ကြည့်ပါသည်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["に", "で", "を", "が"]'::jsonb, 'に', '「Period に Frequency」ပုံစံဖြင့် အချိန်ကာလနောက်တွင်「に」ထည့်ရပါသည်။', null, 'draft')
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
values ('9b76b779-51bb-5c1f-a68b-16cb6f2e5c79', '9d49ef88-b703-5654-a2b9-8327d33600ee', 7, 'multiple_choice', 'grammar', 'l11_dake',
  'わたしの　会社に　外国人は　一人（　　　）　います。', '「ကျွန်တော့်ကုမ္ပဏီမှာ နိုင်ငံခြားသား တစ်ယောက်တည်းသာ ရှိပါသည်」ဟု ဖြစ်စေရန် ရွေးပါ။', '["だけ", "ぐらい", "から", "まで"]'::jsonb, 'だけ', '「〜တည်းသာ」ဟု ကန့်သတ်လိုလျှင်「だけ」ကို သုံးရပါသည်။', null, 'draft')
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
values ('7993474f-3017-564e-b252-f538d67cc17e', '9d49ef88-b703-5654-a2b9-8327d33600ee', 8, 'multiple_choice', 'grammar', 'l11_yasumu_wo',
  '先週　３日　会社（　　　）　休みました。', '「ပြီးခဲ့တဲ့အပတ်က ၃ ရက် ကုမ္ပဏီ ခွင့်ယူခဲ့ပါသည်」ဟု ဖြစ်စေရန် ရွေးပါ။', '["を", "に", "で", "から"]'::jsonb, 'を', '「会社を 休みます」ဟု ခွင့်ယူသည့်နေရာနောက်တွင်「を」ကို သုံးရပါသည်။', null, 'draft')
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
values ('25d843b0-3ec9-53a7-a75f-839cbe58c0d8', '9d49ef88-b703-5654-a2b9-8327d33600ee', 9, 'multiple_choice', 'grammar', 'l11_donokurai',
  '国から　日本まで　飛行機で　（　　　）　かかりますか。', '「မိမိနိုင်ငံမှ ဂျပန်အထိ လေယာဉ်ဖြင့် ဘယ်လောက်ကြာသလဲ」ဟု မေးလိုလျှင် ရွေးပါ။', '["どのくらい", "いくつ", "何人", "いつ"]'::jsonb, 'どのくらい', 'ကြာချိန် သို့မဟုတ် ပမာဏကို「ဘယ်လောက်လဲ」ဟု မေးလိုလျှင်「どのくらい」ကို သုံးပါသည်။', null, 'draft')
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
values ('a2c6810a-f524-5e04-817f-5df128901161', '9d49ef88-b703-5654-a2b9-8327d33600ee', 10, 'multiple_choice', 'grammar', 'l11_greeting_leave',
  '出かける人：「行ってまいります。」→ 家にいる人の返事はどれですか。', 'အပြင်ထွက်သူက「行ってまいります」ဟု ပြောလျှင် အိမ်ကျန်ရစ်သူက မည်သို့ ပြန်နှုတ်ဆက်ရမည်နည်း။', '["行っていらっしゃい", "お帰りなさい", "ただいま", "いらっしゃいませ"]'::jsonb, '行っていらっしゃい', '「行ってまいります」ကို「行っていらっしゃい」ဖြင့် ပြန်နှုတ်ဆက်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('ec804230-89f4-594b-b2ab-b4e6c3232813', '74370572-2a6b-54ef-9b56-de38d8444f98', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b6f1884c-2eb6-588a-b17c-c9ea22ba7552', 'ec804230-89f4-594b-b2ab-b4e6c3232813', 1, 'sentence_reorder', 'grammar', 'l11_quantifier_apple',
  '次の言葉を正しく並べて文を作ってください。', '「ပန်းသီး ၄ လုံး ဝယ်ခဲ့ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["りんごを", "四つ", "買いました"]'::jsonb, 'りんごを 四つ 買いました', '「りんごを」(ပန်းသီးကို) +「四つ」(၄ လုံး) +「買いました」(ဝယ်ခဲ့ပါသည်) ဟု စီရပါမည်။', null, 'draft')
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
values ('c932c9f7-3cf3-59ba-993c-8d2e019941b3', 'ec804230-89f4-594b-b2ab-b4e6c3232813', 2, 'sentence_reorder', 'grammar', 'l11_duration_study',
  '次の言葉を正しく並べて文を作ってください。', '「နေ့တိုင်း ၂ နာရီကြာ ဂျပန်စာ လေ့လာပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["毎日", "２時間", "日本語を", "勉強します"]'::jsonb, '毎日 ２時間 日本語を 勉強します', '「毎日」+「２時間」(に မပါ) +「日本語を 勉強します」ဟု စီရပါမည်။', null, 'draft')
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
values ('75e7251d-b684-550b-80d0-984089f182ea', 'ec804230-89f4-594b-b2ab-b4e6c3232813', 3, 'sentence_reorder', 'grammar', 'l11_kakarimasu_order',
  '次の言葉を正しく並べて文を作ってください。', '「တိုကျိုအထိ ၃ နာရီ ကြာပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["東京まで", "３時間", "かかります"]'::jsonb, '東京まで ３時間 かかります', '「東京まで」(တိုကျိုအထိ) +「３時間」(၃ နာရီ) +「かかります」(ကြာပါသည်) ဟု စီရပါမည်။', null, 'draft')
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
values ('141217b2-feee-555d-8470-d4b9dc789282', 'ec804230-89f4-594b-b2ab-b4e6c3232813', 4, 'sentence_reorder', 'grammar', 'l11_frequency_order',
  '次の言葉を正しく並べて文を作ってください。', '「တစ်ပတ်လျှင် ၂ ကြိမ် တင်းနစ်ကစားပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["一週間に", "２回", "テニスを", "します"]'::jsonb, '一週間に ２回 テニスを します', '「一週間に ２回」+「テニスを します」ဟု စီရပါမည်။', null, 'draft')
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
values ('74413cef-4113-5958-88f2-878a6f4024cf', 'ec804230-89f4-594b-b2ab-b4e6c3232813', 5, 'sentence_reorder', 'grammar', 'l11_dake_order',
  '次の言葉を正しく並べて文を作ってください。', '「နားရက်သည် တနင်္ဂနွေနေ့ တစ်ရက်တည်းသာ ဖြစ်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["休みは", "日曜日", "だけです"]'::jsonb, '休みは 日曜日 だけです', '「休みは」+「日曜日 だけです」ဟု စီရပါမည်။', null, 'draft')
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
values ('6a618058-fe36-5c9d-8908-18cdd096dcf8', 'ec804230-89f4-594b-b2ab-b4e6c3232813', 6, 'multiple_choice', 'reading', 'l11_reading_family',
  '「わたしは　大阪に　すんでいます。家族は　全部で　５人です。両親と　姉が　一人と　弟が　一人　います。」この人の　兄弟は　何人ですか。', '「ကျွန်တော် အိုဆာကာမှာ နေပါသည်။ မိသားစု အားလုံးပေါင်း ၅ ယောက်ပါ။ မိဘနှစ်ပါးနှင့် အစ်မ ၁ ယောက်・မောင် ၁ ယောက် ရှိပါသည်」ဟု ရေးထားသည်။ ဤသူ၏ မွေးချင်း (မိမိအပါအဝင်) ဘယ်နှယောက်လဲ။', '["၃ ယောက် (မိမိ・အစ်မ・မောင်)", "၂ ယောက်", "၄ ယောက်", "၅ ယောက်"]'::jsonb, '၃ ယောက် (မိမိ・အစ်မ・မောင်)', 'မိဘ ၂ ပါးကို ဖယ်လိုက်လျှင် အစ်မ ၁ ယောက်၊ မောင် ၁ ယောက်နှင့် မိမိအပါအဝင် ညီအစ်ကိုမောင်နှမ ၃ ယောက် ဖြစ်ပါသည်။', null, 'draft')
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
values ('aaa65748-efc8-5bf3-8065-d8f8d8a1f3c2', 'ec804230-89f4-594b-b2ab-b4e6c3232813', 7, 'multiple_choice', 'reading', 'l11_reading_mail',
  '「８０円の　切手を　５枚と　はがきを　２枚　買いました。はがきは　１枚　５０円です。」全部で　いくらですか。', '「၈၀ ယန်းတန် တံဆိပ်ခေါင်း ၅ ရွက်နှင့် ပို့စကတ် ၂ ရွက် ဝယ်ခဲ့ပါသည်။ ပို့စကတ်သည် ၁ ရွက် ၅၀ ယန်း ဖြစ်ပါသည်」ဟု ရေးထားသည်။ အားလုံးပေါင်း ဘယ်လောက်ကျသလဲ။', '["၅၀၀ ယန်း", "၄၀၀ ယန်း", "၄၅၀ ယန်း", "၅၅၀ ယန်း"]'::jsonb, '၅၀၀ ယန်း', '(၈၀ × ၅ = ၄၀၀) + (၅၀ × ၂ = ၁၀၀) = ၅၀၀ ယန်း ဖြစ်ပါသည်။', null, 'draft')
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
values ('a55818fd-0ef5-5eff-959d-e7c32597ea22', 'ec804230-89f4-594b-b2ab-b4e6c3232813', 8, 'multiple_choice', 'reading', 'l11_reading_japan',
  '「わたしは　日本に　１年　います。会社で　働いています。夏に　１週間だけ　国へ　帰ります。」この人は　どのくらい　国へ　帰りますか。', '「ကျွန်တော် ဂျပန်မှာ ၁ နှစ် နေပါမည်။ ကုမ္ပဏီမှာ အလုပ်လုပ်နေပါသည်။ နွေရာသီတွင် ၁ ပတ်သာ မိမိနိုင်ငံသို့ ပြန်ပါမည်」ဟု ရေးထားသည်။ ဤသူ နိုင်ငံသို့ ဘယ်လောက်ကြာ ပြန်မည်နည်း။', '["၁ ပတ်သာ", "၁ နှစ်", "၁ လ", "၂ ပတ်"]'::jsonb, '၁ ပတ်သာ', '「１週間だけ 国へ 帰ります」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('294d1f98-a903-571d-80e3-4e4109d3d90c', '74370572-2a6b-54ef-9b56-de38d8444f98', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('aac7cf15-6e06-5ee5-b22f-36b100b3a7ae', '294d1f98-a903-571d-80e3-4e4109d3d90c', 1, 'listening', 'listening', 'l11_listening_post',
  '音声を聞いて、男の人は何を買いますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဘာဝယ်မလဲ ရွေးပါ။', '["၈၀ ယန်းတန် တံဆိပ်ခေါင်း ၄ ရွက်", "၈၀ ယန်းတန် တံဆိပ်ခေါင်း ၅ ရွက်", "ပို့စကတ် ၄ ရွက်", "စာအိတ် ၄ အိတ်"]'::jsonb, '၈၀ ယန်းတန် တံဆိပ်ခေါင်း ၄ ရွက်', 'အသံဖိုင်တွင်「８０円の 切手を ４枚 ください」ဟု ပြောထားပါသည်။', 'u11_l04_q01.mp3', 'draft')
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
values ('bd1d0c8d-d3f3-53eb-bf10-801c634651d5', '294d1f98-a903-571d-80e3-4e4109d3d90c', 2, 'listening', 'listening', 'l11_listening_time',
  '音声を聞いて、空港までどのくらいかかりますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး လေဆိပ်အထိ ဘယ်လောက်ကြာသလဲ ရွေးပါ။', '["၁ နာရီခွဲခန့်", "၂ နာရီခန့်", "မိနစ် ၃၀ ခန့်", "၃ နာရီခန့်"]'::jsonb, '၁ နာရီခွဲခန့်', 'အသံဖိုင်တွင်「１時間半ぐらい かかります」ဟု ဖြေထားပါသည်။', 'u11_l04_q02.mp3', 'draft')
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
values ('551a5094-c8d8-5e47-847e-3212f5a96f7c', '294d1f98-a903-571d-80e3-4e4109d3d90c', 3, 'listening', 'listening', 'l11_listening_freq',
  '音声を聞いて、女の人は１週間に何回日本語を勉強しますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး တစ်ပတ်လျှင် ဘယ်နှကြိမ် ဂျပန်စာ လေ့လာသလဲ ရွေးပါ။', '["၃ ကြိမ်", "၂ ကြိမ်", "၁ ကြိမ်", "နေ့တိုင်း"]'::jsonb, '၃ ကြိမ်', 'အသံဖိုင်တွင်「一週間に ３回 勉強します」ဟု ပြောထားပါသည်။', 'u11_l04_q03.mp3', 'draft')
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
values ('69e178a8-c1d4-54cf-bafa-de5d981260cf', '294d1f98-a903-571d-80e3-4e4109d3d90c', 4, 'listening', 'listening', 'l11_listening_kids',
  '音声を聞いて、ワンさんには子どもが何人いますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဝမ်စံမှာ ကလေး ဘယ်နှယောက် ရှိသလဲ ရွေးပါ။', '["၂ ယောက်", "၁ ယောက်", "၃ ယောက်", "မရှိပါ"]'::jsonb, '၂ ယောက်', 'အသံဖိုင်တွင်「子どもが ２人 います」ဟု ဖြေထားပါသည်။', 'u11_l04_q04.mp3', 'draft')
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
values ('5d008ecd-3bc7-5039-8097-34d800a7a45d', '294d1f98-a903-571d-80e3-4e4109d3d90c', 5, 'listening', 'listening', 'l11_listening_airmail',
  '音声を聞いて、オーストラリアまでエアメールでいくらですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဩစတြေးလျအထိ လေကြောင်းစာပို့ခ ဘယ်လောက်ကျသလဲ ရွေးပါ။', '["၁၁၀ ယန်း", "၉၀ ယန်း", "၂၀၀ ယန်း", "၈၀ ယန်း"]'::jsonb, '၁၁၀ ယန်း', 'အသံဖိုင်တွင်「エアメールで １１０円です」ဟု ပြောထားပါသည်။', 'u11_l04_q05.mp3', 'draft')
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
values ('f2cb90ae-120f-518d-8fbb-de92e2d66151', '294d1f98-a903-571d-80e3-4e4109d3d90c', 6, 'listening', 'listening', 'l11_listening_stay',
  '音声を聞いて、サントスさんは日本にどのくらいいますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဆန်တိုစံ ဂျပန်မှာ ဘယ်လောက်ကြာ နေမလဲ ရွေးပါ။', '["၂ နှစ်", "၁ နှစ်", "၆ လ", "၃ လ"]'::jsonb, '၂ နှစ်', 'အသံဖိုင်တွင်「日本に ２年 います」ဟု ပြောထားပါသည်။', 'u11_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('586cd26c-cde0-5f5b-a43a-707ddfcc9bc4', 'N5', 12, '第12課：過去形と比較表現', 'သင်ခန်းစာ ၁၂ - အတိတ်ပုံစံနှင့် နှိုင်းယှဉ်ပြ အသုံးအနှုန်းများ', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('c7dae806-f4a3-5230-95a3-139e8f4be4c2', '586cd26c-cde0-5f5b-a43a-707ddfcc9bc4', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u12_c01", "card_type": "grammar", "title_ja": "Noun / な-Adj の過去形", "title_my": "နာမ်နှင့် な-နာမဝိသေသန၏ အတိတ်ပုံစံ", "grammar_pattern": "〜でした / 〜じゃ ありませんでした", "grammar_tag": "past_tense_noun_and_na_adjective", "body_my": "နာမ်နှင့် な-နာမဝိသေသနများကို အတိတ်ပုံစံပြောင်းလိုလျှင် အဟုတ်တွင် 〜でした၊ အငြင်းတွင် 〜じゃ ありませんでした (သို့မဟုတ် では ありませんでした) ဟု ပြောင်းရသည်။", "examples": [{"ja": "きのうは 雨(あめ)でした。", "my": "မနေ့က မိုးရွာခဲ့ပါသည်။"}, {"ja": "試験(しけん)は 簡単(かんたん)じゃ ありませんでした。", "my": "စာမေးပွဲသည် မလွယ်ကူခဲ့ပါ။"}]}, {"id": "u12_c02", "card_type": "grammar", "title_ja": "い-Adj の過去形 (〜かったです)", "title_my": "い-နာမဝိသေသန၏ အတိတ်ပုံစံ (သတိပြုရန်)", "grammar_pattern": "〜かったです / 〜くなかったです", "grammar_tag": "past_tense_i_adjective", "body_my": "い-နာမဝိသေသန၏ နောက်ဆုံး い ကို ဖြုတ်၍ かったです (အဟုတ်) နှင့် くなかったです (အငြင်း) ဟု ပြောင်းရသည်။ いい သည် よかったです / よくなかったです ဖြစ်သည်။ သတိပြုရန်မှာ 暑かったでした ဟု နှစ်ထပ်မသုံးရပါ။", "examples": [{"ja": "きのうは とても 暑(あつ)かったです。", "my": "မနေ့က အလွန် ပူခဲ့ပါသည်။"}, {"ja": "パーティーは あまり 楽(たの)しくなかったです。", "my": "ပါတီပွဲသည် သိပ်မပျော်စရာကောင်းခဲ့ပါ။"}]}, {"id": "u12_c03", "card_type": "grammar", "title_ja": "N1 は N2 より Adj です", "title_my": "အရာနှစ်ခု နှိုင်းယှဉ်ခြင်း (〜より)", "grammar_pattern": "Noun1 は Noun2 より Adj です", "grammar_tag": "comparative_yori_than", "body_my": "Noun1 သည် Noun2 ထက် ပို၍ 〜 သည်ဟု နှိုင်းယှဉ်လိုလျှင် より (ထက်) ကို သုံးရသည်။ အများကြီးပိုကြောင်း ပိုလေးနက်စေလိုလျှင် ずっと ထည့်သုံးနိုင်သည်။", "examples": [{"ja": "この 車(くるま)は あの 車(くるま)より 大(おお)きいです。", "my": "ဤကားသည် ဟိုကားထက် ပိုကြီးပါသည်။"}, {"ja": "北海道(ほっかいどう)は 九州(きゅうしゅう)より ずっと 涼(すず)しいです。", "my": "ဟော့ကိုင်းဒိုးသည် ကျူးရှူးထက် အများကြီး ပိုအေးမြပါသည်။"}]}, {"id": "u12_c04", "card_type": "grammar", "title_ja": "N1 と N2 と どちらが Adj ですか", "title_my": "နှစ်ခုအနက် ရွေးချယ်မေးမြန်းခြင်း (どちらが)", "grammar_pattern": "N1 と N2 と どちらが Adj ですか / 〜のほうが〜", "grammar_tag": "binary_choice_question_dochira_ga", "body_my": "အရာနှစ်ခုထဲမှ ဘယ်ဟာက ပို〜သလဲဟု မေးလိုလျှင် どちらが ကို သုံးရသည်။ ပြန်ဖြေရာတွင် 〜のほうが Adj です (〜ဘက်က ပို〜ပါသည်) သို့မဟုတ် どちらも Adj です (နှစ်ခုစလုံး 〜ပါသည်) ဟု ဖြေရသည်။", "examples": [{"ja": "サッカーと 野球(やきゅう)と どちらが おもしろいですか。— サッカーのほうが おもしろいです。", "my": "ဘောလုံးနှင့် ဘေ့စ်ဘော ဘယ်ဟာက ပိုစိတ်ဝင်စားစရာ ကောင်းသလဲ။ — ဘောလုံးဘက်က ပိုစိတ်ဝင်စားစရာ ကောင်းပါသည်။"}]}, {"id": "u12_c05", "card_type": "grammar", "title_ja": "［の中で］何・どこ・だれ・いつ が いちばん", "title_my": "အနှိုင်းမဲ့အဆင့် မေးမြန်းခြင်း (いちばん)", "grammar_pattern": "Category の中(なか)で 何(なに)/どこ/だれ/いつ が いちばん Adj ですか", "grammar_tag": "superlative_question_ichiban", "body_my": "အမျိုးအစားတစ်ခုအတွင်း အ〜ဆုံးကို မေးလိုလျှင် Category の中で နောက်၌ အမျိုးအစားအလိုက် 何 (အရာ)၊ どこ (နေရာ)၊ だれ (လူ)၊ いつ (အချိန်) + が いちばん ကို သုံးရသည်။ どちら (၂ ခု) နှင့် どれ (၃ ခုနှင့်အထက် ပစ္စည်း) တို့နှင့် ခွဲခြားသိရမည်။", "examples": [{"ja": "日本料理(にほんりょうり)の中(なか)で 何(なに)が いちばん 好(す)きですか。— てんぷらが いちばん 好(す)きです。", "my": "ဂျပန်ဟင်းလျာတွေထဲမှာ ဘာကို အကြိုက်ဆုံးလဲ။ — တန်ပူရာကို အကြိုက်ဆုံးပါ။"}]}, {"id": "u12_c06", "card_type": "vocab", "title_ja": "多い・少ない / ただいま・お帰りなさい", "title_my": "多い・少ない စည်းမျဉ်းနှင့် အိမ်ပြန်နှုတ်ဆက်စကား", "grammar_pattern": "人が 多いです / ただいま", "grammar_tag": "ooi_sukunai_restriction", "body_my": "多い (များသော) နှင့် 少ない (နည်းသော) ကို နာမ်ရှေ့တွင် တိုက်ရိုက် 多い人 ဟု မသုံးရဘဲ 人が多いです ဟု ဝါကျအဆုံးတွင်သာ သုံးရသည်။ နာမ်ရှေ့တွင် たくさんの人 ဟု သုံးရသည်။ အိမ်ပြန်ရောက်သူက ただいま (ပြန်ရောက်ပါပြီ) ဟု နှုတ်ဆက်လျှင် お帰りなさい ဟု ပြန်ဖြေရသည်။", "examples": [{"ja": "祇園祭(ぎおんまつり)は 人(ひと)が 多(おお)かったです。", "my": "ဂိအွန်ပွဲတော်တွင် လူများခဲ့ပါသည်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c0718f56-c379-5075-977f-244467a20d4e', 'c7dae806-f4a3-5230-95a3-139e8f4be4c2', 1, 'multiple_choice', 'vocab', 'l12_vocab_kantan',
  '「簡単（かんたん）」の意味はどれですか。', '「簡単（かんたん）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["လွယ်ကူသော・ရိုးရှင်းသော", "ခက်ခဲသော", "နီးသော", "ဝေးသော"]'::jsonb, 'လွယ်ကူသော・ရိုးရှင်းသော', '「簡単［な］」(かんたん) သည်「လွယ်ကူသော・ရိုးရှင်းသော」ဟု အဓိပ္ပာယ်ရသော な-နာမဝိသေသန ဖြစ်ပါသည်။', null, 'draft')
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
values ('7c78aaab-000f-5426-bc9e-94528d99faa2', 'c7dae806-f4a3-5230-95a3-139e8f4be4c2', 2, 'multiple_choice', 'vocab', 'l12_vocab_seasons',
  '「春・夏・秋・冬」の読み方の組み合わせはどれですか。', '「春・夏・秋・冬」 ၏ မှန်ကန်သော အသံထွက်အတွဲမှာ အဘယ်နည်း။', '["はる・なつ・あき・ふゆ", "あめ・ゆき・くもり・はれ", "あつい・さむい・すずしい・あたたかい", "ちかい・とおい・はやい・おそい"]'::jsonb, 'はる・なつ・あき・ふゆ', '春 (はる - နွေဦး)၊ 夏 (なつ - နွေ)၊ 秋 (あき - ဆောင်းဦး)၊ 冬 (ふゆ - ဆောင်း) ဖြစ်ပါသည်။', null, 'draft')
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
values ('777dc5d3-06fe-55a6-8102-59e24cf9f214', 'c7dae806-f4a3-5230-95a3-139e8f4be4c2', 3, 'multiple_choice', 'vocab', 'l12_vocab_weather',
  '「雪」と「曇り」の意味の組み合わせはどれですか。', '「雪」 နှင့် 「曇り」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["နှင်း・တိမ်ထူထပ်ခြင်း", "မိုး・နေသာခြင်း", "ပင်လယ်・လေဆိပ်", "နွေးထွေးသော・အေးမြသော"]'::jsonb, 'နှင်း・တိမ်ထူထပ်ခြင်း', '「雪」(ゆき) သည်「နှင်း」ဖြစ်ပြီး「曇り」(くもり) သည်「တိမ်ထူထပ်ခြင်း」ဖြစ်ပါသည်။', null, 'draft')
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
values ('8f05d9a3-f7c5-5cac-a60b-a45b1e30dfed', 'c7dae806-f4a3-5230-95a3-139e8f4be4c2', 4, 'multiple_choice', 'vocab', 'l12_vocab_taste',
  '「甘い」と「辛い」の意味の組み合わせはどれですか。', '「甘い」 နှင့် 「辛い」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ချိုသော・စပ်သော", "လေးလံသော・ပေါ့ပါးသော", "နီးသော・ဝေးသော", "မြန်သော・နှေးသော"]'::jsonb, 'ချိုသော・စပ်သော', '「甘い」(あまい) သည်「ချိုသော」ဖြစ်ပြီး「辛い」(からい) သည်「စပ်သော」ဖြစ်ပါသည်။', null, 'draft')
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
values ('904a9c5e-ef20-5bc2-8ada-e223201a463e', 'c7dae806-f4a3-5230-95a3-139e8f4be4c2', 5, 'multiple_choice', 'vocab', 'l12_vocab_weight',
  '「重い」の反対の言葉はどれですか。', '「重い（おもい）」 ၏ ဆန့်ကျင်ဘက်စကားလုံးမှာ အဘယ်နည်း။', '["軽い（かるい）", "遠い（とおい）", "遅い（おそい）", "少ない（すくない）"]'::jsonb, '軽い（かるい）', '「重い」(လေးလံသော) ၏ ဆန့်ကျင်ဘက်မှာ「軽い」(かるい - ပေါ့ပါးသော) ဖြစ်ပါသည်။', null, 'draft')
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
values ('1d7d4c7d-cc73-503c-b696-faeddbad8cbe', 'c7dae806-f4a3-5230-95a3-139e8f4be4c2', 6, 'multiple_choice', 'vocab', 'l12_vocab_zutto',
  '「ずっと」の意味はどれですか。', 'နှိုင်းယှဉ်ရာတွင် သုံးသော 「ずっと」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["အများကြီးပိုပြီး", "ပထမဆုံးအကြိမ်", "နှစ်ခုစလုံး", "ဘယ်ဟာလဲ"]'::jsonb, 'အများကြီးပိုပြီး', 'နှိုင်းယှဉ်ရာတွင်「ずっと」သည်「အများကြီးပိုပြီး」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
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
values ('2887e75e-ea81-5dac-8ebd-a08b9fc9f90e', 'c7dae806-f4a3-5230-95a3-139e8f4be4c2', 7, 'multiple_choice', 'vocab', 'l12_kanji_kuukou',
  '「空港」の読み方と意味はどれですか。', '「空港」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["くうこう (လေဆိပ်)", "せかい (ကမ္ဘာ)", "しけん (စာမေးပွဲ)", "きせつ (ရာသီဥတု)"]'::jsonb, 'くうこう (လေဆိပ်)', '「空港」ကို「くうこう」(လေဆိပ်) ဟု ဖတ်ပါသည်။', null, 'draft')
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
values ('3d162bf8-9ea1-5a19-a14b-1414d8ba7bfe', 'c7dae806-f4a3-5230-95a3-139e8f4be4c2', 8, 'multiple_choice', 'vocab', 'l12_kanji_matsuri',
  '「お祭り」の読み方はどれですか。', '「お祭り」 ၏ အသံထွက်မှာ အဘယ်နည်း။', '["おまつり", "もみじ", "いけばな", "さしみ"]'::jsonb, 'おまつり', '「お祭り」ကို「おまつり」(ပွဲတော်) ဟု ဖတ်ပါသည်။', null, 'draft')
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
values ('9f42472f-e747-5154-9f1e-f499cf47afbe', 'c7dae806-f4a3-5230-95a3-139e8f4be4c2', 9, 'kanji_draw', 'vocab', 'l12_kanji_ame',
  '「あめ」（မိုး）の漢字「雨」を書いてください。', '「雨」(မိုး) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '雨', '「雨」သည် ကောင်းကင်မှ မိုးစက်များ ကျဆင်းနေပုံကို ပုံဖော်ထားပြီး ၈ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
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
values ('ad9709ab-de4d-56c1-9983-b8c8c6f3b010', 'c7dae806-f4a3-5230-95a3-139e8f4be4c2', 10, 'kanji_draw', 'vocab', 'l12_kanji_umi',
  '「うみ」（ပင်လယ်）の漢字「海」を書いてください。', '「海」(ပင်လယ်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '海', '「海」သည် ဘယ်ဘက်တွင် ရေ (氵) ပါဝင်ပြီး ၉ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('60f4640d-eba0-5e3d-8d54-ab1ac4a95307', '586cd26c-cde0-5f5b-a43a-707ddfcc9bc4', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a85296c6-52b8-52b0-9f88-1f8c619d9d8d', '60f4640d-eba0-5e3d-8d54-ab1ac4a95307', 1, 'multiple_choice', 'grammar', 'l12_past_noun',
  'きのうは　（　　　）。（雨・အငြင်း）', '「မနေ့က မိုးမရွာခဲ့ပါ」ဟု ဆိုလိုလျှင် မှန်ကန်သော အတိတ်အငြင်းပုံစံကို ရွေးပါ။', '["雨じゃ　ありませんでした", "雨くなかったです", "雨でした", "雨じゃ　ありません"]'::jsonb, '雨じゃ　ありませんでした', 'နာမ် (雨) ၏ အတိတ်အငြင်းပုံစံမှာ「雨じゃ ありませんでした」(သို့မဟုတ် では ありませんでした) ဖြစ်ပါသည်။', null, 'draft')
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
values ('9eca5398-e505-50f1-a0a2-d953980dfbab', '60f4640d-eba0-5e3d-8d54-ab1ac4a95307', 2, 'multiple_choice', 'grammar', 'l12_past_i_adj_pos',
  'きのうの　試験は　（　　　）。（むずかしい）', '「မနေ့က စာမေးပွဲ ခက်ခဲခဲ့ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["むずかしかったです", "むずかしいでした", "むずかしかったでした", "むずかしくなかったです"]'::jsonb, 'むずかしかったです', 'い-နာမဝိသေသန ၏ အတိတ်အဟုတ်ပုံစံမှာ い ကို ဖြုတ်၍「かったです」ထည့်ရပါသည်။「かったでした」ဟု မသုံးရပါ။', null, 'draft')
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
values ('3cce790f-ac7e-50cd-ab6a-b4ad53179ef0', '60f4640d-eba0-5e3d-8d54-ab1ac4a95307', 3, 'multiple_choice', 'grammar', 'l12_past_i_adj_neg',
  'きのうは　あまり　（　　　）。（さむい）', '「မနေ့က သိပ်မအေးခဲ့ပါ」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["さむくなかったです", "さむくありませんでした", "さむかったじゃ　ありません", "さむいじゃ　ありませんでした"]'::jsonb, 'さむくなかったです', '「さむい」၏ အတိတ်အငြင်းပုံစံမှာ「さむくなかったです」ဖြစ်ပါသည်။', null, 'draft')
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
values ('6385ec4e-1ac1-5234-b286-385a50faec3d', '60f4640d-eba0-5e3d-8d54-ab1ac4a95307', 4, 'multiple_choice', 'grammar', 'l12_past_ii',
  'きのうの　天気は　（　　　）。（いい）', '「မနေ့က ရာသီဥတု ကောင်းခဲ့ပါသည်」ဟု ဆိုလိုလျှင်「いい」၏ အတိတ်ပုံစံကို ရွေးပါ။', '["よかったです", "いかったです", "いいでした", "よかったでした"]'::jsonb, 'よかったです', '「いい」သည် ခြွင်းချက်ဖြစ်ပြီး အတိတ်ပုံစံတွင်「よかったです」ဟု ပြောင်းပါသည်။', null, 'draft')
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
values ('8f413f08-8ece-5a6e-a801-26469562f085', '60f4640d-eba0-5e3d-8d54-ab1ac4a95307', 5, 'multiple_choice', 'grammar', 'l12_yori_comparative',
  '東京は　大阪（　　　）　大きいです。', '「တိုကျိုသည် အိုဆာကာထက် ပိုကြီးပါသည်」ဟု နှိုင်းယှဉ်လိုလျှင် ရွေးပါ။', '["より", "から", "まで", "ほど"]'::jsonb, 'より', 'နှိုင်းယှဉ်ရာတွင်「ထက်」ဟု အဓိပ္ပာယ်ရသော「より」ကို သုံးရပါသည်။', null, 'draft')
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
values ('b9088b3a-d904-560c-8bab-9ed08ed07f89', '60f4640d-eba0-5e3d-8d54-ab1ac4a95307', 6, 'fill_in_blank', 'grammar', 'l12_dochira_ga',
  '電車と　バスと　（　　　）が　速いですか。', '「ရထားနှင့် ဘတ်စ်ကား ဘယ်ဟာက ပိုမြန်သလဲ」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["どちら", "どれ", "なに", "どこ"]'::jsonb, 'どちら', 'နှစ်ခုထဲမှ ရွေးချယ်မေးမြန်းရာတွင်「どちら」ကို သုံးရပါသည်။', null, 'draft')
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
values ('2c369467-a715-5bb8-9a12-905d38200620', '60f4640d-eba0-5e3d-8d54-ab1ac4a95307', 7, 'multiple_choice', 'grammar', 'l12_no_houga',
  '「すき焼きと　てんぷらと　どちらが　好きですか。」に対する正しい答えはどれですか。', '「ဆုကိယာကိနှင့် တန်ပူရာ ဘယ်ဟာကို ပိုကြိုက်သလဲ」ဟူသော မေးခွန်းကို မည်သို့ ပြန်ဖြေရမည်နည်း။', '["てんぷらのほうが　好きです", "てんぷらが　より　好きです", "てんぷらのほうが　いちばん　好きです", "てんぷらより　好きです"]'::jsonb, 'てんぷらのほうが　好きです', '「どちらが」မေးခွန်းကို「〜のほうが Adj です」သို့မဟုတ်「どちらも Adj です」ဖြင့် ဖြေရပါသည်။', null, 'draft')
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
values ('fc6d0fe0-c7c7-560b-b9ec-6ef9ebccfea4', '60f4640d-eba0-5e3d-8d54-ab1ac4a95307', 8, 'multiple_choice', 'grammar', 'l12_superlative_ichiban',
  '１年で　（　　　）が　いちばん　寒いですか。―　２月です。', '「တစ်နှစ်တာအတွင်း ဘယ်အချိန်က အအေးဆုံးလဲ။ ဖေဖော်ဝါရီလပါ」ဟူသော စကားပြောတွင် ရွေးပါ။', '["いつ", "どこ", "だれ", "どれ"]'::jsonb, 'いつ', 'အချိန် (၂月) ကို မေးနေသဖြင့်「いつ」ကို သုံးရပါသည်။', null, 'draft')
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
values ('761ff304-005b-5865-84f5-169307b9ccf2', '60f4640d-eba0-5e3d-8d54-ab1ac4a95307', 9, 'multiple_choice', 'grammar', 'l12_ooi_restriction',
  '正しい日本語の文はどれですか。（「多い」の使い方）', '「多い」ကို မှန်ကန်စွာ အသုံးပြုထားသော ဝါကျမှာ အဘယ်နည်း။', '["東京は　人が　多いです", "東京には　多い　人が　います", "多い　りんごを　買いました", "多い　本が　あります"]'::jsonb, '東京は　人が　多いです', '「多い」နှင့်「少ない」ကို နာမ်ရှေ့တွင် တိုက်ရိုက် 多い人 ဟု မသုံးရဘဲ ဝါကျအဆုံးတွင်「人が 多いです」ဟုသာ သုံးရပါသည်။', null, 'draft')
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
values ('f06162bf-8088-55b9-887f-05c3dd997dc6', '60f4640d-eba0-5e3d-8d54-ab1ac4a95307', 10, 'multiple_choice', 'grammar', 'l12_greeting_home',
  '家に帰った人：「ただいま。」→ 家族の返事はどれですか。', 'အိမ်ပြန်ရောက်သူက「ただいま」ဟု ပြောလျှင် မိသားစုက မည်သို့ ပြန်နှုတ်ဆက်ရမည်နည်း။', '["お帰りなさい", "行っていらっしゃい", "行ってまいります", "お疲れさまでした"]'::jsonb, 'お帰りなさい', '「ただいま」ကို「お帰りなさい」ဖြင့် ပြန်နှုတ်ဆက်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('42a8e588-c81b-50ab-a863-16bd3a94e74d', '586cd26c-cde0-5f5b-a43a-707ddfcc9bc4', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('49d78bd9-1db1-5855-aded-2e5339ded030', '42a8e588-c81b-50ab-a863-16bd3a94e74d', 1, 'sentence_reorder', 'grammar', 'l12_past_i_order',
  '次の言葉を正しく並べて文を作ってください。', '「မနေ့က အလွန် ပူခဲ့ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["きのうは", "とても", "暑かったです"]'::jsonb, 'きのうは とても 暑かったです', '「きのうは」+「とても」+「暑かったです」ဟု စီရပါမည်။', null, 'draft')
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
values ('f5d8df92-784f-5ee0-bfa9-c0e0189924ec', '42a8e588-c81b-50ab-a863-16bd3a94e74d', 2, 'sentence_reorder', 'grammar', 'l12_yori_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဤလွယ်အိတ်သည် ဟိုလွယ်အိတ်ထက် ပိုလေးပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["この　かばんは", "あの　かばんより", "重いです"]'::jsonb, 'この　かばんは あの　かばんより 重いです', '「この かばんは」+「あの かばんより」+「重いです」ဟု စီရပါမည်။', null, 'draft')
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
values ('9d32ec2f-c69f-59e2-b905-33ac2cf28488', '42a8e588-c81b-50ab-a863-16bd3a94e74d', 3, 'sentence_reorder', 'grammar', 'l12_dochira_order',
  '次の言葉を正しく並べて文を作ってください。', '「နွေရာသီနှင့် ဆောင်းရာသီ ဘယ်ဟာကို ပိုကြိုက်သလဲ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["夏と", "冬と", "どちらが", "好きですか"]'::jsonb, '夏と 冬と どちらが 好きですか', '「夏と 冬と」+「どちらが 好きですか」ဟု စီရပါမည်။', null, 'draft')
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
values ('05c25ae5-b590-5b85-98c7-c556758b3052', '42a8e588-c81b-50ab-a863-16bd3a94e74d', 4, 'sentence_reorder', 'grammar', 'l12_ichiban_order',
  '次の言葉を正しく並べて文を作ってください。', '「အားကစားထဲမှာ ဘောလုံးကို အကြိုက်ဆုံးပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["スポーツの中で", "サッカーが", "いちばん", "好きです"]'::jsonb, 'スポーツの中で サッカーが いちばん 好きです', '「スポーツの中で」+「サッカーが」+「いちばん 好きです」ဟု စီရပါမည်။', null, 'draft')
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
values ('c00a0911-901e-53c7-9980-731a976369df', '42a8e588-c81b-50ab-a863-16bd3a94e74d', 5, 'sentence_reorder', 'grammar', 'l12_zutto_order',
  '次の言葉を正しく並べて文を作ってください。', '「တိုကျိုသည် နာရာထက် အများကြီး ပိုစည်ကားပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["東京は", "奈良より", "ずっと", "にぎやかです"]'::jsonb, '東京は 奈良より ずっと にぎやかです', '「ずっと」ကို နှိုင်းယှဉ်ပြ နာမဝိသေသန「にぎやかです」ရှေ့တွင် ထားရပါမည်။', null, 'draft')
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
values ('81a85a2c-31b1-564b-80ee-fb87b7c42360', '42a8e588-c81b-50ab-a863-16bd3a94e74d', 6, 'multiple_choice', 'reading', 'l12_reading_kyoto',
  '「きのう　京都へ　行きました。天気は　とても　よかったです。祇園祭は　おもしろかったですが、人が　多かったです。少し　疲れました。」京都の　天気は　どうでしたか。', '「မနေ့က ကျိုတိုသို့ သွားခဲ့ပါသည်။ ရာသီဥတု အလွန်ကောင်းခဲ့ပါသည်။ ဂိအွန်ပွဲတော်သည် စိတ်ဝင်စားစရာကောင်းသော်လည်း လူများခဲ့ပါသည်။ နည်းနည်း ပင်ပန်းသွားပါသည်」ဟု ရေးထားသည်။ ကျိုတိုရာသီဥတု ဘယ်လိုနေခဲ့သလဲ။', '["အလွန်ကောင်းခဲ့သည်", "မိုးရွာခဲ့သည်", "နှင်းကျခဲ့သည်", "မကောင်းခဲ့ပါ"]'::jsonb, 'အလွန်ကောင်းခဲ့သည်', '「天気は とても よかったです」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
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
values ('8cfbb827-3335-51ce-b0fa-e134c5acc6e2', '42a8e588-c81b-50ab-a863-16bd3a94e74d', 7, 'multiple_choice', 'reading', 'l12_reading_seasons',
  '「日本の　季節の中で　秋が　いちばん　好きです。涼しいですし、紅葉も　きれいですから。」どうして　秋が　いちばん　好きですか。', '「ဂျပန်ရာသီဥတုများထဲတွင် ဆောင်းဦးရာသီကို အကြိုက်ဆုံးပါ။ အေးမြပြီး မေပယ်ရွက်နီများလည်း လှပသောကြောင့် ဖြစ်ပါသည်」ဟု ရေးထားသည်။ ဘာကြောင့် ဆောင်းဦးရာသီကို အကြိုက်ဆုံးလဲ။', '["အေးမြပြီး မေပယ်ရွက်နီများ လှပသောကြောင့်", "ပူပြီး ပင်လယ်သို့ သွားနိုင်သောကြောင့်", "နှင်းကျသောကြောင့်", "ချယ်ရီပန်းပွင့်သောကြောင့်"]'::jsonb, 'အေးမြပြီး မေပယ်ရွက်နီများ လှပသောကြောင့်', '「涼しいですし、紅葉も きれいですから」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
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
values ('f57ef786-04ff-5e67-bace-917c4e4561d0', '42a8e588-c81b-50ab-a863-16bd3a94e74d', 8, 'multiple_choice', 'reading', 'l12_reading_compare',
  '「ワンさんは　初めて　すしを　食べました。すき焼きより　すしのほうが　おいしかったです。」ワンさんは　どちらが　おいしかったですか。', '「ဝမ်စံသည် ပထမဆုံးအကြိမ် ဆူရှီစားခဲ့ပါသည်။ ဆုကိယာကိထက် ဆူရှီက ပိုအရသာရှိခဲ့ပါသည်」ဟု ရေးထားသည်။ ဝမ်စံအတွက် ဘယ်ဟာက ပိုအရသာရှိခဲ့သလဲ။', '["ဆူရှီ", "ဆုကိယာကိ", "တန်ပူရာ", "နှစ်ခုစလုံး မကြိုက်ပါ"]'::jsonb, 'ဆူရှီ', '「すき焼きより すしのほうが おいしかったです」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('a92ab8d2-681b-59d6-a866-fe55782993e5', '586cd26c-cde0-5f5b-a43a-707ddfcc9bc4', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f95bb252-17cd-5cb4-9eb2-792fb9a22900', 'a92ab8d2-681b-59d6-a866-fe55782993e5', 1, 'listening', 'listening', 'l12_listening_party',
  '音声を聞いて、パーティーはどうでしたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ပါတီပွဲ ဘယ်လိုနေခဲ့သလဲ ရွေးပါ။', '["အလွန်ပျော်စရာကောင်းခဲ့သည်", "မပျော်စရာကောင်းခဲ့ပါ", "လူနည်းခဲ့သည်", "ငြီးငွေ့စရာကောင်းခဲ့သည်"]'::jsonb, 'အလွန်ပျော်စရာကောင်းခဲ့သည်', 'အသံဖိုင်တွင်「とても 楽しかったです」ဟု ဖြေထားပါသည်။', 'u12_l04_q01.mp3', 'draft')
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
values ('f07ac541-2a47-5ed5-9982-4f062f0381b9', 'a92ab8d2-681b-59d6-a866-fe55782993e5', 2, 'listening', 'listening', 'l12_listening_weather',
  '音声を聞いて、きのうの天気はどうでしたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး မနေ့က ရာသီဥတု ဘယ်လိုနေခဲ့သလဲ ရွေးပါ။', '["တိမ်ထူထပ်ခဲ့သည်", "မိုးရွာခဲ့သည်", "နှင်းကျခဲ့သည်", "အလွန်ပူခဲ့သည်"]'::jsonb, 'တိမ်ထူထပ်ခဲ့သည်', 'အသံဖိုင်တွင်「きのうは 曇りでした」ဟု ပြောထားပါသည်။', 'u12_l04_q02.mp3', 'draft')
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
values ('a2160373-e6be-582a-befd-182e44758ea6', 'a92ab8d2-681b-59d6-a866-fe55782993e5', 3, 'listening', 'listening', 'l12_listening_compare',
  '音声を聞いて、正しい答えを選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော အဖြေကို ရွေးပါ။', '["လေယာဉ်သည် ရှင်ကန်ဆန်ထက် ပိုမြန်သည်", "ရှင်ကန်ဆန်သည် လေယာဉ်ထက် ပိုမြန်သည်", "နှစ်ခုစလုံး အတူတူပင် ဖြစ်သည်", "ဘတ်စ်ကားက အမြန်ဆုံးဖြစ်သည်"]'::jsonb, 'လေယာဉ်သည် ရှင်ကန်ဆန်ထက် ပိုမြန်သည်', 'အသံဖိုင်တွင်「飛行機のほうが ずっと 速いです」ဟု ပြောထားပါသည်။', 'u12_l04_q03.mp3', 'draft')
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
values ('2ad1cd53-5f53-5138-a053-507912e94c88', 'a92ab8d2-681b-59d6-a866-fe55782993e5', 4, 'listening', 'listening', 'l12_listening_choice',
  '音声を聞いて、カリナさんはコーヒーと紅茶とどちらがいいですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ခါရီနာစံ ကော်ဖီနှင့် လက်ဖက်ရည် ဘယ်ဟာကို ရွေးသလဲ ရွေးပါ။', '["နှစ်ခုစလုံး ကြိုက်ပါသည်", "ကော်ဖီဘက်က ပိုကောင်းသည်", "လက်ဖက်ရည်ဘက်က ပိုကောင်းသည်", "နှစ်ခုစလုံး မသောက်ပါ"]'::jsonb, 'နှစ်ခုစလုံး ကြိုက်ပါသည်', 'အသံဖိုင်တွင်「どちらも いいです」ဟု ဖြေထားပါသည်။', 'u12_l04_q04.mp3', 'draft')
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
values ('32831166-d6d6-5348-af91-484dde46a406', 'a92ab8d2-681b-59d6-a866-fe55782993e5', 5, 'listening', 'listening', 'l12_listening_superlative',
  '音声を聞いて、女の人はどの季節がいちばん好きですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး ဘယ်ရာသီဥတုကို အကြိုက်ဆုံးလဲ ရွေးပါ။', '["နွေဦးရာသီ (春)", "နွေရာသီ (夏)", "ဆောင်းဦးရာသီ (秋)", "ဆောင်းရာသီ (冬)"]'::jsonb, 'နွေဦးရာသီ (春)', 'အသံဖိုင်တွင်「春が いちばん 好きです」ဟု ပြောထားပါသည်။', 'u12_l04_q05.mp3', 'draft')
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
values ('3a1a1150-4ab4-50a5-955e-262d9ac97697', 'a92ab8d2-681b-59d6-a866-fe55782993e5', 6, 'listening', 'listening', 'l12_listening_exam',
  '音声を聞いて、試験はどうでしたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး စာမေးပွဲ ဘယ်လိုနေခဲ့သလဲ ရွေးပါ။', '["မလွယ်ကူခဲ့ပါ (ခက်ခဲခဲ့သည်)", "အလွန်လွယ်ကူခဲ့သည်", "မဖြေခဲ့ရပါ", "မနက်ဖြန် ဖြေမည်"]'::jsonb, 'မလွယ်ကူခဲ့ပါ (ခက်ခဲခဲ့သည်)', 'အသံဖိုင်တွင်「試験は 簡単じゃ ありませんでした」ဟု ပြောထားပါသည်။', 'u12_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;