-- Idempotent seed generated from batch3
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('357e605f-9756-5c82-b550-dd3e0ec35882', 'N5', 5, '第5課：移動と日付', 'သင်ခန်းစာ ၅ - သွားလာခြင်း၊ ယာဉ်များနှင့် နေ့ရက်များ', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('8c214372-4c0c-5476-854e-48497cba92f4', '357e605f-9756-5c82-b550-dd3e0ec35882', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u05_c01", "card_type": "grammar", "title_ja": "Place へ 行きます / 来ます / 帰ります", "title_my": "ရွေ့လျားမှုပြကြိယာများနှင့် ဦးတည်ရာဝိဘတ် へ", "grammar_pattern": "Place へ 行(い)きます / 来(き)ます / 帰(かえ)ります", "grammar_tag": "destination_particle_e_motion_verbs", "body_my": "သွားသည် (行きます)၊ လာသည် (来ます)၊ ပြန်သည် (帰ります) တို့နှင့် တွဲသုံးသောအခါ ဦးတည်ရာနေရာနောက်တွင် へ (e ဟုဖတ်သည်) ကို ထည့်ရသည်။ 帰ります သည် မိမိနေအိမ်၊ ဇာတိမြို့ သို့မဟုတ် နိုင်ငံသို့ ပြန်ခြင်းအတွက်သာ သုံးသည်။", "examples": [{"ja": "あした 京都(きょうと)へ 行(い)きます。", "my": "မနက်ဖြန် ကျိုတိုသို့ သွားပါမည်။"}, {"ja": "来月(らいげつ) ミャンマーへ 帰(かえ)ります。", "my": "နောက်လ မြန်မာနိုင်ငံသို့ ပြန်ပါမည်။"}]}, {"id": "u05_c02", "card_type": "grammar", "title_ja": "どこ［へ］も 行きません", "title_my": "အလုံးစုံငြင်းပယ်ခြင်း (どこも / だれも / なにも)", "grammar_pattern": "Question word + も + Negative verb", "grammar_tag": "interrogative_plus_mo_total_negation", "body_my": "အမေးစကားလုံး (どこ, だれ, なに) နောက်တွင် も ထည့်၍ အငြင်းကြိယာဖြင့် ဆုံးလျှင် ''ဘယ်မှမသွား''၊ ''ဘယ်သူမှမလာ''၊ ''ဘာမှမလုပ်'' ဟု အလုံးစုံငြင်းပယ်ခြင်း ဖြစ်သွားသည်။", "examples": [{"ja": "きのう どこへも 行(い)きませんでした。", "my": "မနေ့က ဘယ်နေရာမှ မသွားခဲ့ပါ။"}]}, {"id": "u05_c03", "card_type": "grammar", "title_ja": "Vehicle で 行きます / 歩いて 行きます", "title_my": "သွားလာရေးယာဉ်ပြ ဝိဘတ် で နှင့် ခြေလျင် (歩いて)", "grammar_pattern": "Vehicle で V / 歩(ある)いて V", "grammar_tag": "means_of_transport_particle_de", "body_my": "စီးနင်းသွားသော ယာဉ်အမျိုးအစားနောက်တွင် で (ဖြင့်) ကို ထည့်ရသည်။ သို့သော် လမ်းလျှောက်သွားလျှင် 歩いて (လမ်းလျှောက်ပြီး) ဟုသာ သုံးရပြီး နောက်တွင် で မထည့်ရပါ။", "examples": [{"ja": "電車(でんしゃ)で 会社(かいしゃ)へ 行(い)きます。", "my": "ရထားဖြင့် ကုမ္ပဏီသို့ သွားပါသည်။"}, {"ja": "駅(えき)から 歩(ある)いて 帰(かえ)ります。", "my": "ဘူတာရုံကနေ လမ်းလျှောက်ပြီး ပြန်ပါသည်။"}]}, {"id": "u05_c04", "card_type": "grammar", "title_ja": "Person と V / 一人で V", "title_my": "အတူလုပ်ဆောင်သူပြ ဝိဘတ် と နှင့် တစ်ယောက်တည်း (一人で)", "grammar_pattern": "Person と V / 一人(ひとり)で V", "grammar_tag": "companion_particle_to", "body_my": "တစ်စုံတစ်ဦးနှင့်အတူ သွား/လုပ်လျှင် ထိုသူနောက်တွင် と (နှင့်အတူ) ကို ထည့်သည်။ တစ်ယောက်တည်း ဖြစ်လျှင် 一人で ဟု သုံးပြီး と မထည့်ရပါ။", "examples": [{"ja": "家族(かぞく)と 日本(にほん)へ 来(き)ました。", "my": "မိသားစုနှင့်အတူ ဂျပန်သို့ လာခဲ့ပါသည်။"}, {"ja": "一人(ひとり)で スーパーへ 行(い)きます。", "my": "တစ်ယောက်တည်း စူပါမားကတ်သို့ သွားပါမည်။"}]}, {"id": "u05_c05", "card_type": "grammar", "title_ja": "いつ / 日付の読み方 / Sentence よ", "title_my": "いつ (ဘယ်တော့)၊ ရက်စွဲအထူးဖတ်နည်းများနှင့် よ", "grammar_pattern": "いつ Vますか / Sentence よ", "grammar_tag": "interrogative_time_itsu", "body_my": "いつ (ဘယ်တော့) နောက်တွင် に မထည့်ရပါ။ ရက်စွဲ ၁ မှ ၁၀ (ついたち〜とおか)၊ ၁၄ (じゅうよっか)၊ ၂၀ (はつか)၊ ၂၄ (にじゅうよっか) တို့သည် အထူးဖတ်နည်းများ ဖြစ်သည်။ နားထောင်သူ မသိသေးသော သတင်းအသစ်ကို အသိပေးလိုလျှင် ဝါကျအဆုံးတွင် よ ထည့်သည်။", "examples": [{"ja": "誕生日(たんじょうび)は 5月(ごがつ) 20日(はつか)です。", "my": "မွေးနေ့က မေလ ၂၀ ရက်နေ့ ဖြစ်ပါသည်။"}, {"ja": "この 電車(でんしゃ)は 急行(きゅうこう)ですよ。", "my": "ဒီရထားက အမြန်ရထားပါနော်။"}]}, {"id": "u05_c06", "card_type": "vocab_summary", "title_ja": "第5課の漢字・日付・乗り物", "title_my": "သင်ခန်းစာ ၅ အဓိက ယာဉ်များနှင့် ရက်စွဲများ", "body_my": "နေ့စဉ်သုံး သွားလာရေးယာဉ်များနှင့် အထူးရက်စွဲ ဖတ်နည်းများကို မှတ်သားပါ။", "items": [{"ja": "電車 / 地下鉄", "reading": "でんしゃ / ちかてつ", "my": "ရထား / မြေအောက်ရထား"}, {"ja": "新幹線 / 飛行機", "reading": "しんかんせん / ひこうき", "my": "ကျည်ဆန်ရထား / လေယာဉ်ပျံ"}, {"ja": "自転車 / 船", "reading": "じてんしゃ / ふね", "my": "စက်ဘီး / သင်္ဘော"}, {"ja": "一日 / 二日 / 三日", "reading": "ついたち / ふつか / みっか", "my": "၁ ရက် / ၂ ရက် / ၃ ရက်"}, {"ja": "四日 / 五日 / 六日", "reading": "よっか / いつか / むいか", "my": "၄ ရက် / ၅ ရက် / ၆ ရက်"}, {"ja": "七日 / 八日 / 九日 / 十日", "reading": "なのか / ようか / ここのか / とおか", "my": "၇ / ၈ / ၉ / ၁၀ ရက်"}, {"ja": "十四日 / 二十日 / 二十四日", "reading": "じゅうよっか / はつか / にじゅうよっか", "my": "၁၄ ရက် / ၂၀ ရက် / ၂၄ ရက်"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('fe533668-8a56-5ca5-b03a-f85fdd4f618e', '8c214372-4c0c-5476-854e-48497cba92f4', 1, 'multiple_choice', 'vocab', 'vocab_station',
  '駅(えき)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ဘူတာရုံ", "ကျောင်း", "စူပါမားကတ်", "လေယာဉ်ပျံ"]'::jsonb, 'ဘူတာရုံ', '駅 (えき) သည် ဘူတာရုံ ဖြစ်သည်။', null, 'draft')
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
values ('e66491bc-c9c4-5cf4-ade0-50035e4e4143', '8c214372-4c0c-5476-854e-48497cba92f4', 2, 'multiple_choice', 'vocab', 'vocab_kanji_train',
  '電車', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["でんしゃ", "ちかてつ", "しんかんせん", "じてんしゃ"]'::jsonb, 'でんしゃ', '電車 ကို でんしゃ (လျှပ်စစ်ရထား) ဟု ဖတ်သည်။', null, 'draft')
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
values ('3e38b59c-d130-5e5b-89be-f12b08a165e4', '8c214372-4c0c-5476-854e-48497cba92f4', 3, 'multiple_choice', 'vocab', 'vocab_kanji_bicycle',
  '自転車', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["じてんしゃ", "じどうはんばいき", "ちかてつ", "ひこうき"]'::jsonb, 'じてんしゃ', '自転車 ကို じてんしゃ (စက်ဘီး) ဟု ဖတ်သည်။', null, 'draft')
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
values ('abaaafc2-40bb-5afb-a282-846769d558ac', '8c214372-4c0c-5476-854e-48497cba92f4', 4, 'multiple_choice', 'vocab', 'vocab_walk',
  '歩(ある)いて', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["လမ်းလျှောက်ပြီး", "တစ်ယောက်တည်း", "နောက်အပတ်", "မနှစ်က"]'::jsonb, 'လမ်းလျှောက်ပြီး', '歩いて (あるいて) သည် လမ်းလျှောက်ပြီး ဖြစ်သည်။', null, 'draft')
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
values ('8933c0e3-54ac-5d40-99d9-14d6b3780de4', '8c214372-4c0c-5476-854e-48497cba92f4', 5, 'multiple_choice', 'vocab', 'vocab_birthday',
  '誕生日(たんじょうび)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["မွေးနေ့", "မိသားစု", "သူငယ်ချင်း", "နောက်နှစ်"]'::jsonb, 'မွေးနေ့', '誕生日 (たんじょうび) သည် မွေးနေ့ ဖြစ်သည်။', null, 'draft')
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
values ('896a521b-0055-57ed-be0c-b73457e68c6d', '8c214372-4c0c-5476-854e-48497cba92f4', 6, 'multiple_choice', 'vocab', 'vocab_date_20th',
  '二十日', '၂၀ ရက်နေ့ (二十日) ၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["はつか", "にじゅうにち", "じゅうよっか", "ついたち"]'::jsonb, 'はつか', '၂၀ ရက်နေ့ (二十日) ကို はつか ဟု အထူးဖတ်ရသည်။', null, 'draft')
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
values ('de373107-d1bd-5dbd-9327-ebb693bce32b', '8c214372-4c0c-5476-854e-48497cba92f4', 7, 'multiple_choice', 'vocab', 'vocab_date_4th',
  '四日', '၄ ရက်နေ့ (四日) ၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["よっか", "よんにち", "みっか", "いつか"]'::jsonb, 'よっか', '၄ ရက်နေ့ (四日) ကို よっか ဟု ဖတ်သည်။', null, 'draft')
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
values ('5e8413a7-3191-5b5b-9ca3-98984da8088e', '8c214372-4c0c-5476-854e-48497cba92f4', 8, 'multiple_choice', 'vocab', 'vocab_next_week',
  '来週(らいしゅう)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["နောက်အပတ်", "ပြီးခဲ့တဲ့အပတ်", "ဒီအပတ်", "နောက်လ"]'::jsonb, 'နောက်အပတ်', '来週 (らいしゅう) သည် နောက်အပတ် ဖြစ်သည်။', null, 'draft')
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
values ('42b52dc7-2a7c-59f2-a7a8-2e05bbeadc98', '8c214372-4c0c-5476-854e-48497cba92f4', 9, 'kanji_draw', 'vocab', 'kanji_draw_iku',
  'い(きます) — သွားသည်', 'သွားသည် (行きます) ၏ ခန်းဂျီး ''行'' ကို လက် သို့မဟုတ် stylus ဖြင့် ရေးဆွဲပါ။', '[]'::jsonb, '行', '行 (い) သည် သွားသည် ဟု အဓိပ္ပာယ်ရသော ခန်းဂျီးဖြစ်သည်။', null, 'draft')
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
values ('15d66ae8-91dd-5a4d-9890-34ea55d67340', '8c214372-4c0c-5476-854e-48497cba92f4', 10, 'kanji_draw', 'vocab', 'kanji_draw_hito',
  'ひと(りで) — တစ်ယောက်တည်း', 'တစ် (一) ခန်းဂျီးကို လက် သို့မဟုတ် stylus ဖြင့် ရေးဆွဲပါ။', '[]'::jsonb, '一', '一 (いち/ひと) သည် တစ် ဟု အဓိပ္ပာယ်ရသော ခန်းဂျီးဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('09a3b505-15bb-58d0-a4b2-ac98ef017aac', '357e605f-9756-5c82-b550-dd3e0ec35882', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('393d5fe3-5fe9-5f65-b9a8-6eca993ac2ed', '09a3b505-15bb-58d0-a4b2-ac98ef017aac', 1, 'fill_in_blank', 'grammar', 'destination_particle_e_motion_verbs',
  'あした 学校(がっこう)___ 行(い)きます。', 'ဦးတည်ရာနေရာကို ပြရန် မှန်ကန်သော ဝိဘတ်ကို ဖြည့်ပါ။', '["へ", "で", "を", "と"]'::jsonb, 'へ', 'သွားသည် (行きます) ၏ ဦးတည်ရာကို ပြရန် へ (e ဟုဖတ်သည်) ကို သုံးသည်။', null, 'draft')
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
values ('abd78c04-a97a-5501-9e10-670ac4325fc0', '09a3b505-15bb-58d0-a4b2-ac98ef017aac', 2, 'multiple_choice', 'grammar', 'destination_particle_e_motion_verbs',
  '帰(かえ)ります ကို မည်သည့်နေရာသို့ ပြန်ရာတွင် သုံးနိုင်သနည်း။', '帰ります အသုံးမှန်သော ဝါကျကို ရွေးပါ။', '["国(くに)へ 帰(かえ)ります。", "学校(がっこう)へ 帰(かえ)ります。", "スーパーへ 帰(かえ)ります。", "駅(えき)へ 帰(かえ)ります。"]'::jsonb, '国(くに)へ 帰(かえ)ります。', '帰ります သည် မိမိနေအိမ်・ဇာတိ・နိုင်ငံသို့ ပြန်ခြင်းအတွက်သာ သုံးနိုင်သည်။', null, 'draft')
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
values ('ec42ed96-d57a-5211-9d17-e6576742144e', '09a3b505-15bb-58d0-a4b2-ac98ef017aac', 3, 'fill_in_blank', 'grammar', 'interrogative_plus_mo_total_negation',
  '日曜日(にちようび) ___ へも 行(い)きませんでした。', 'တနင်္ဂနွေနေ့ ဘယ်နေရာမှ မသွားခဲ့ပါ ဟု ဖြည့်ပါ။', '["どこ", "だれ", "いつ", "なに"]'::jsonb, 'どこ', 'どこへも 行きませんでした သည် ဘယ်နေရာမှ မသွားခဲ့ပါ ဟု အဓိပ္ပာယ်ရသည်။', null, 'draft')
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
values ('86f3b9be-6da2-567a-b81f-657313629e12', '09a3b505-15bb-58d0-a4b2-ac98ef017aac', 4, 'fill_in_blank', 'grammar', 'means_of_transport_particle_de',
  'バス___ 会社(かいしゃ)へ 行(い)きます。', 'ဘတ်စ်ကားဖြင့် သွားသည် ဟု ဖြည့်ပါ။', '["で", "へ", "と", "を"]'::jsonb, 'で', 'စီးနင်းသွားသော ယာဉ်အမျိုးအစားနောက်တွင် で ကို ထည့်ရသည်။', null, 'draft')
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
values ('5d4c5d0a-bee1-5245-9523-2cd17527f9c7', '09a3b505-15bb-58d0-a4b2-ac98ef017aac', 5, 'multiple_choice', 'grammar', 'means_of_transport_particle_de',
  'လမ်းလျှောက်ပြီး အိမ်ပြန်သည် ဟု ပြောလိုလျှင် မှန်ကန်သော ဝါကျကို ရွေးပါ။', 'မှန်ကန်သော ဂျပန်ဝါကျကို ရွေးပါ။', '["歩(ある)いて うちへ 帰(かえ)ります。", "歩(ある)いてで うちへ 帰(かえ)ります。", "歩(ある)いてと うちへ 帰(かえ)ります。", "歩(ある)くで うちへ 帰(かえ)ります。"]'::jsonb, '歩(ある)いて うちへ 帰(かえ)ります。', '歩いて တွင် で ပါပြီးသားဖြစ်၍ 歩いてで ဟု မသုံးရပါ။', null, 'draft')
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
values ('b13ae217-32c5-5afd-b81c-53c3118fe05f', '09a3b505-15bb-58d0-a4b2-ac98ef017aac', 6, 'fill_in_blank', 'grammar', 'companion_particle_to',
  '友達(ともだち)___ 京都(きょうと)へ 行(い)きました。', 'သူငယ်ချင်းနှင့်အတူ သွားခဲ့သည် ဟု ဖြည့်ပါ။', '["と", "で", "へ", "に"]'::jsonb, 'と', 'အတူလုပ်ဆောင်သူ လူနောက်တွင် と ကို ထည့်ရသည်။', null, 'draft')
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
values ('72a32d63-a544-5659-bf4e-4911d66fb51a', '09a3b505-15bb-58d0-a4b2-ac98ef017aac', 7, 'multiple_choice', 'grammar', 'companion_particle_to',
  'တစ်ယောက်တည်း စူပါမားကတ်သို့ သွားသည် ဟု ပြောလိုလျှင် မှန်ကန်သော ဝါကျကို ရွေးပါ။', 'မှန်ကန်သော ဂျပန်ဝါကျကို ရွေးပါ။', '["一人(ひとり)で スーパーへ 行(い)きます。", "一人(ひとり)と スーパーへ 行(い)きます。", "一人(ひとり)でと スーパーへ 行(い)きます。", "一人(ひとり)へ スーパーへ 行(い)きます。"]'::jsonb, '一人(ひとり)で スーパーへ 行(い)きます。', 'တစ်ယောက်တည်း ဟု ပြောလျှင် 一人で ဟုသာ သုံးပြီး と မထည့်ရပါ။', null, 'draft')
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
values ('d92af880-a578-5085-8443-31d4be7ad981', '09a3b505-15bb-58d0-a4b2-ac98ef017aac', 8, 'fill_in_blank', 'grammar', 'interrogative_time_itsu',
  '___ 日本(にほん)へ 来(き)ましたか。— 去年(きょねん)の 4月(しがつ)に 来(き)ました。', 'ဘယ်တော့ ဂျပန်ကို လာခဲ့သလဲ ဟု မေးရန် ဖြည့်ပါ။', '["いつ", "どこ", "だれ", "なん"]'::jsonb, 'いつ', 'ဘယ်တော့ ဟု မေးလိုလျှင် いつ (နောက်တွင် に မပါဘဲ) ကို သုံးသည်။', null, 'draft')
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
values ('666b6015-9fc8-586b-abd1-9389f6b9f252', '09a3b505-15bb-58d0-a4b2-ac98ef017aac', 9, 'fill_in_blank', 'grammar', 'sentence_final_particle_yo',
  'この 電車(でんしゃ)は 甲子園(こうしえん)へ 行(い)きますか。— いいえ、行(い)きません___。次(つぎ)の 普通(ふつう)ですよ。', 'နားထောင်သူ မသိသေးသော အချက်ကို အသိပေးရန် ဝါကျအဆုံးသတ် ဖြည့်ပါ။', '["よ", "ね", "か", "は"]'::jsonb, 'よ', 'သတင်းအသစ်ကို အသိပေးပြောကြားရာတွင် よ ကို သုံးသည်။', null, 'draft')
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
values ('e5f485ab-c5d2-5961-a8a0-540814a34ecd', '09a3b505-15bb-58d0-a4b2-ac98ef017aac', 10, 'multiple_choice', 'grammar', 'interrogative_time_itsu',
  '「いつ 誕生日(たんじょうび)ですか」ထက် ပို၍ ယဉ်ကျေးမှန်ကန်သော မွေးနေ့မေးခွန်းကို ရွေးပါ။', 'မှန်ကန်သော ရက်စွဲမေးခွန်းကို ရွေးပါ။', '["誕生日(たんじょうび)は 何月(なんがつ) 何日(なんにち)ですか。", "誕生日(たんじょうび)は いつに ですか。", "誕生日(たんじょうび)は だれですか。", "誕生日(たんじょうび)は いくらですか。"]'::jsonb, '誕生日(たんじょうび)は 何月(なんがつ) 何日(なんにち)ですか。', 'မွေးနေ့ရက်စွဲ မေးလိုလျှင် 何月 何日ですか ဟု မေးလေ့ရှိသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('f589c5f5-0066-5eb7-9bc3-6a5b6981417e', '357e605f-9756-5c82-b550-dd3e0ec35882', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c84257fa-1a94-5911-985e-14beee196457', 'f589c5f5-0066-5eb7-9bc3-6a5b6981417e', 1, 'sentence_reorder', 'grammar', 'destination_particle_e_motion_verbs',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (မနက်ဖြန် ဘူတာရုံသို့ သွားပါမည်)', '["行(い)きます", "へ", "駅(えき)", "あした"]'::jsonb, 'あした 駅(えき) へ 行(い)きます', 'あした + 駅 + へ + 行きます ဟု စီရသည်။', null, 'draft')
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
values ('27a9eba8-82e3-5a94-b3ef-dd0ba65ebc32', 'f589c5f5-0066-5eb7-9bc3-6a5b6981417e', 2, 'sentence_reorder', 'grammar', 'means_of_transport_particle_de',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ကျည်ဆန်ရထားဖြင့် တိုကျိုသို့ သွားခဲ့ပါသည်)', '["行(い)きました", "東京(とうきょう)へ", "で", "新幹線(しんかんせん)"]'::jsonb, '新幹線(しんかんせん) で 東京(とうきょう)へ 行(い)きました', '新幹線 + で + 東京へ + 行きました ဟု စီရသည်။', null, 'draft')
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
values ('c2482ce5-04fc-5e61-a08e-1a9a06cfc31f', 'f589c5f5-0066-5eb7-9bc3-6a5b6981417e', 3, 'sentence_reorder', 'grammar', 'companion_particle_to',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (မိသားစုနှင့်အတူ ဂျပန်သို့ လာခဲ့ပါသည်)', '["来(き)ました", "日本(にほん)へ", "と", "家族(かぞく)"]'::jsonb, '家族(かぞく) と 日本(にほん)へ 来(き)ました', '家族 + と + 日本へ + 来ました ဟု စီရသည်။', null, 'draft')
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
values ('d74b9fd4-a5d3-5fb2-a2b6-86daee685df9', 'f589c5f5-0066-5eb7-9bc3-6a5b6981417e', 4, 'sentence_reorder', 'grammar', 'interrogative_plus_mo_total_negation',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ပြီးခဲ့တဲ့အပတ်က ဘယ်မှ မသွားခဲ့ပါ)', '["行(い)きませんでした", "へも", "先週(せんしゅう)", "どこ"]'::jsonb, '先週(せんしゅう) どこ へも 行(い)きませんでした', '先週 + どこ + へも + 行きませんでした ဟု စီရသည်။', null, 'draft')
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
values ('93759a7d-00dd-5c22-b4a3-147abaa91105', 'f589c5f5-0066-5eb7-9bc3-6a5b6981417e', 5, 'sentence_reorder', 'grammar', 'interrogative_time_itsu',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (ဘယ်တော့ မြန်မာနိုင်ငံသို့ ပြန်မည်နည်း)', '["帰(かえ)りますか", "ミャンマーへ", "いつ", "あなた"]'::jsonb, 'あなた いつ ミャンマーへ 帰(かえ)りますか', 'いつ နောက်တွင် に မပါဘဲ いつ + ミャンマーへ + 帰りますか ဟု စီရသည်။', null, 'draft')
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
values ('ac998923-f60d-51c1-9b42-c0543fa10d0d', 'f589c5f5-0066-5eb7-9bc3-6a5b6981417e', 6, 'multiple_choice', 'reading', 'means_of_transport_particle_de',
  '私(わたし)は 毎日(まいにち) 自転車(じてんしゃ)で 駅(えき)へ 行(い)きます。駅(えき)から 電車(でんしゃ)で 会社(かいしゃ)へ 行(い)きます。', 'စာပိုဒ်ကို ဖတ်ပြီး ဖြေပါ။ စာရေးသူသည် ဘူတာရုံမှ ကုမ္ပဏီသို့ ဘာဖြင့် သွားသနည်း။', '["ရထားဖြင့်", "စက်ဘီးဖြင့်", "ဘတ်စ်ကားဖြင့်", "လမ်းလျှောက်ပြီး"]'::jsonb, 'ရထားဖြင့်', '駅から 電車で 会社へ 行きます ဟု ဖော်ပြထားသောကြောင့် ရထားဖြင့် သွားသည်။', null, 'draft')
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
values ('886ae47b-e818-5004-b6a5-6bffbb2803fd', 'f589c5f5-0066-5eb7-9bc3-6a5b6981417e', 7, 'multiple_choice', 'reading', 'companion_particle_to',
  'ミンスーさんは 先週(せんしゅう) 友達(ともだち)と 飛行機(ひこうき)で バンコクへ 行(い)きました。来週(らいしゅう) 一人(ひとり)で 東京(とうきょう)へ 帰(かえ)ります。', 'စာပိုဒ်အရ မင်းသူသည် နောက်အပတ် တိုကျိုသို့ မည်သူနှင့် ပြန်မည်နည်း။', '["တစ်ယောက်တည်း", "သူငယ်ချင်းနှင့်အတူ", "မိသားစုနှင့်အတူ", "ချစ်သူနှင့်အတူ"]'::jsonb, 'တစ်ယောက်တည်း', '来週 一人で 東京へ 帰ります ဟု ဖော်ပြထားသည်။', null, 'draft')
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
values ('bb2fdabb-527a-5ecc-9585-71bce50ec7f8', 'f589c5f5-0066-5eb7-9bc3-6a5b6981417e', 8, 'multiple_choice', 'reading', 'interrogative_time_itsu',
  'A: リンさんの 誕生日(たんじょうび)は いつですか。B: 10月(じゅうがつ) 14日(じゅうよっか)です。A: そうですか。私(わたし)のは 10月(じゅうがつ) 24日(にじゅうよっか)です。', 'လင်း၏ မွေးနေ့မှာ မည်သည့်နေ့ ဖြစ်သနည်း။', '["အောက်တိုဘာ ၁၄ ရက်နေ့", "အောက်တိုဘာ ၂၄ ရက်နေ့", "အောက်တိုဘာ ၄ ရက်နေ့", "အောက်တိုဘာ ၂၀ ရက်နေ့"]'::jsonb, 'အောက်တိုဘာ ၁၄ ရက်နေ့', 'B (လင်း) က 10月 14日です ဟု ဖြေထားသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('6959dab6-ff4f-54b4-9f84-9ed6a2e1cf4b', '357e605f-9756-5c82-b550-dd3e0ec35882', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3b988956-7e2f-513f-a24c-29e1baff2cd7', '6959dab6-ff4f-54b4-9f84-9ed6a2e1cf4b', 1, 'listening', 'listening', 'means_of_transport_particle_de',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ပြောသူသည် ကျောင်းသို့ ဘာဖြင့် သွားသနည်း။', '["မြေအောက်ရထား", "ဘတ်စ်ကား", "စက်ဘီး", "လမ်းလျှောက်ပြီး"]'::jsonb, 'မြေအောက်ရထား', '地下鉄で 学校へ 行きます ဟု ပြောသွားသောကြောင့် မြေအောက်ရထား ဖြစ်သည်။', 'u05_l04_q01.mp3', 'draft')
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
values ('43c7d668-d620-5904-b83d-8c5887b6dbad', '6959dab6-ff4f-54b4-9f84-9ed6a2e1cf4b', 2, 'listening', 'listening', 'companion_particle_to',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'အမျိုးသားသည် ဘယ်သူနှင့် ကျိုတိုသို့ သွားခဲ့သနည်း။', '["မိသားစု", "သူငယ်ချင်း", "တစ်ယောက်တည်း", "ဆရာ"]'::jsonb, 'မိသားစု', '家族と 京都へ 行きました ဟု ဖြေသွားသောကြောင့် မိသားစု ဖြစ်သည်။', 'u05_l04_q02.mp3', 'draft')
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
values ('a55f9dbf-5f30-5c66-946f-d7e6380d941e', '6959dab6-ff4f-54b4-9f84-9ed6a2e1cf4b', 3, 'listening', 'listening', 'interrogative_time_itsu',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'အမျိုးသမီး၏ မွေးနေ့မှာ မည်သည့်နေ့ ဖြစ်သနည်း။', '["ဧပြီ ၈ ရက်နေ့", "ဧပြီ ၄ ရက်နေ့", "ဧပြီ ၂၀ ရက်နေ့", "မေ ၈ ရက်နေ့"]'::jsonb, 'ဧပြီ ၈ ရက်နေ့', '4月8日 (しがつ ようか) です ဟု ဖြေသွားသောကြောင့် ဧပြီ ၈ ရက်နေ့ ဖြစ်သည်။', 'u05_l04_q03.mp3', 'draft')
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
values ('4f85ea08-2d8c-579b-9ff8-8f370692e5d6', '6959dab6-ff4f-54b4-9f84-9ed6a2e1cf4b', 4, 'listening', 'listening', 'interrogative_plus_mo_total_negation',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ပြီးခဲ့တဲ့ တနင်္ဂနွေနေ့က မင်းသူသည် ဘယ်နေရာသို့ သွားခဲ့သနည်း။', '["ဘယ်မှ မသွားခဲ့ပါ", "စူပါမားကတ်သို့ သွားခဲ့သည်", "ဘူတာရုံသို့ သွားခဲ့သည်", "တိုကျိုသို့ သွားခဲ့သည်"]'::jsonb, 'ဘယ်မှ မသွားခဲ့ပါ', 'どこへも 行きませんでした ဟု ဖြေသွားသောကြောင့် ဘယ်မှ မသွားခဲ့ပါ။', 'u05_l04_q04.mp3', 'draft')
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
values ('0d0ab7ff-270c-5084-85bc-7272c2070445', '6959dab6-ff4f-54b4-9f84-9ed6a2e1cf4b', 5, 'listening', 'listening', 'sentence_final_particle_yo',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'နောက်လာမည့် အထူးအမြန်ရထား (特急) သည် မည်သည့်ပလက်ဖောင်းမှ ထွက်မည်နည်း။', '["ပလက်ဖောင်း ၃", "ပလက်ဖောင်း ၁", "ပလက်ဖောင်း ၂", "ပလက်ဖောင်း ၅"]'::jsonb, 'ပလက်ဖောင်း ၃', '3番線ですよ ဟု ဖြေသွားသောကြောင့် ပလက်ဖောင်း ၃ ဖြစ်သည်။', 'u05_l04_q05.mp3', 'draft')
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
values ('ae75f4b1-c365-5c45-8203-4a0cf4aaf2c3', '6959dab6-ff4f-54b4-9f84-9ed6a2e1cf4b', 6, 'listening', 'listening', 'destination_particle_e_motion_verbs',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'စုစုသည် နောက်နှစ် ဘယ်တော့ ဂျပန်သို့ လာမည်နည်း။', '["မတ်လ", "ဖေဖော်ဝါရီလ", "ဧပြီလ", "ဇန်နဝါရီလ"]'::jsonb, 'မတ်လ', '来年の 3月に 来ます ဟု ပြောသွားသောကြောင့် မတ်လ ဖြစ်သည်။', 'u05_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('26e89f23-fec8-5869-a068-6570ddd53aa8', 'N5', 6, '第6課：動作の対象と誘い', 'သင်ခန်းစာ ၆ - နေ့စဉ်လုပ်ဆောင်မှုများနှင့် ဖိတ်ခေါ်ခြင်း', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('5b00e5e9-4c1a-5b36-996d-072e5ee28525', '26e89f23-fec8-5869-a068-6570ddd53aa8', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u06_c01", "card_type": "grammar", "title_ja": "Noun を V（transitive）", "title_my": "ကံပုဒ်ပြ ဝိဘတ် を (o ဟုဖတ်သည်)", "grammar_pattern": "Object を Transitive Verb", "grammar_tag": "direct_object_particle_o", "body_my": "စားသည်၊ သောက်သည်၊ ဖတ်သည်၊ ဝယ်သည် ကဲ့သို့ ပြုလုပ်ခြင်းခံရသော အရာဝတ္ထု (Object) ပါသည့် ကြိယာများတွင် Object နောက်၌ を (o ဟု ဖတ်သည်) ကို ထည့်ရသည်။ ခြွင်းချက်အနေဖြင့် ''တွေ့ဆုံသည်'' (会います) တွင်မူ လူနောက်၌ に ကို သုံးသည်။", "examples": [{"ja": "朝(あさ)ごはんを 食(た)べます。", "my": "မနက်စာ စားပါသည်။"}, {"ja": "駅(えき)で 友達(ともだち)に 会(あ)います。", "my": "ဘူတာရုံမှာ သူငယ်ချင်းနှင့် တွေ့ပါမည်။"}]}, {"id": "u06_c02", "card_type": "grammar", "title_ja": "Noun を します / 何をしますか", "title_my": "します (လုပ်သည်) နှင့် なに vs なん စည်းမျဉ်း", "grammar_pattern": "Activity を します / 何(なに)をしますか", "grammar_tag": "interrogative_nani_o_shimasuka", "body_my": "အားကစား (テニス)၊ ပါတီ၊ အိမ်စာ (宿題) တို့နောက်တွင် を します ထည့်၍ ''လုပ်သည်/ကစားသည်'' ဟု ပြောနိုင်သည်။ 何 ကို t, d, n အသံရှေ့နှင့် မျိုးပြစကားလုံးရှေ့တွင် なん ဟု ဖတ်ပြီး ကျန်နေရာများ (ဥပမာ 何をしますか) တွင် なに ဟု ဖတ်သည်။", "examples": [{"ja": "日曜日(にちようび) 何(なに)を しますか。— サッカーを します。", "my": "တနင်္ဂနွေနေ့ ဘာလုပ်မလဲ။ — ဘောလုံးကစားပါမည်။"}]}, {"id": "u06_c03", "card_type": "grammar", "title_ja": "Place で V", "title_my": "ပြုလုပ်ရာနေရာပြ ဝိဘတ် で", "grammar_pattern": "Place で Action Verb", "grammar_tag": "action_location_particle_de", "body_my": "လှုပ်ရှားမှုတစ်ခု ပြုလုပ်ရာ နေရာကို ပြလိုလျှင် နေရာနောက်တွင် で (မှာ) ကို ထည့်ရသည်။ (သင်ခန်းစာ ၅ ၏ ဦးတည်ရာပြ へ နှင့် မမှားပါစေနှင့်)", "examples": [{"ja": "図書館(としょかん)で 本(ほん)を 読(よ)みます。", "my": "စာကြည့်တိုက်မှာ စာအုပ် ဖတ်ပါသည်။"}, {"ja": "デパートで 靴(くつ)を 買(か)いました。", "my": "ကုန်တိုက်မှာ ဖိနပ် ဝယ်ခဲ့ပါသည်။"}]}, {"id": "u06_c04", "card_type": "grammar", "title_ja": "Vませんか（Polite Invitation）", "title_my": "ယဉ်ကျေးစွာ ဖိတ်ခေါ်ခြင်း (〜ませんか)", "grammar_pattern": "一緒に Verbませんか", "grammar_tag": "polite_invitation_masenka", "body_my": "တစ်စုံတစ်ဦးကို အတူတကွ လုပ်ဆောင်ရန် ယဉ်ကျေးစွာ ဖိတ်ခေါ်လိုလျှင် ကြိယာ + ませんか ကို သုံးသည်။ တစ်ဖက်လူ ငြင်းပယ်ရလွယ်ကူစေရန် ယဉ်ကျေးစွာ မေးမြန်းခြင်း ဖြစ်သည်။", "examples": [{"ja": "一緒(いっしょ)に お茶(ちゃ)を 飲(の)みませんか。", "my": "အတူတူ လက်ဖက်ရည် မသောက်ချင်ဘူးလား။"}]}, {"id": "u06_c05", "card_type": "grammar", "title_ja": "Vましょう（Proposal & Acceptance）", "title_my": "တိုက်တွန်းခြင်းနှင့် လက်ခံခြင်း (〜ましょう)", "grammar_pattern": "Verbましょう", "grammar_tag": "positive_proposal_mashou", "body_my": "''〜ကြစို့'' ဟု အတူလုပ်ရန် တိုက်တွန်းရာတွင်လည်းကောင်း、 〜ませんか ဖိတ်ခေါ်ချက်ကို ဝမ်းသာအားရ လက်ခံရာတွင်လည်းကောင်း ကြိယာ + ましょう ကို သုံးသည်။", "examples": [{"ja": "ちょっと 休(やす)みましょう。", "my": "ခဏလောက် နားကြစို့။"}, {"ja": "ええ、見(み)ましょう。", "my": "အင်း၊ ကြည့်ကြစို့။"}]}, {"id": "u06_c06", "card_type": "vocab_summary", "title_ja": "第6課の動詞・食べ物・飲み物", "title_my": "သင်ခန်းစာ ၆ အခြေခံ ကြိယာများနှင့် အစားအသောက်", "body_my": "နေ့စဉ်သုံး ကြိယာများနှင့် အစားအသောက် ခန်းဂျီးများကို မှတ်သားပါ။", "items": [{"ja": "食べます / 飲みます", "reading": "たべます / のみます", "my": "စားသည် / သောက်သည်"}, {"ja": "見ます / 聞きます", "reading": "みます / ききます", "my": "ကြည့်သည် / နားထောင်သည်"}, {"ja": "読みます / 書きます", "reading": "よみます / かきます", "my": "ဖတ်သည် / ရေးသည်"}, {"ja": "買います / 撮ります", "reading": "かいます / とります", "my": "ဝယ်သည် / ဓာတ်ပုံရိုက်သည်"}, {"ja": "肉 / 魚 / 卵", "reading": "にく / さかな / たまご", "my": "အသား / ငါး / ဥ"}, {"ja": "野菜 / 果物", "reading": "やさい / くだもの", "my": "ဟင်းသီးဟင်းရွက် / သစ်သီး"}, {"ja": "水 / お茶 / 牛乳", "reading": "みず / おちゃ / ぎゅうにゅう", "my": "ရေ / လက်ဖက်ရည်ကြမ်း / နွားနို့"}, {"ja": "写真 / 手紙 / 宿題", "reading": "しゃしん / てがみ / しゅくだい", "my": "ဓာတ်ပုံ / စာ / အိမ်စာ"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6ba3d8ce-c920-54d2-8021-5d7617ace38b', '5b00e5e9-4c1a-5b36-996d-072e5ee28525', 1, 'multiple_choice', 'vocab', 'vocab_eat',
  '食(た)べます', 'အောက်ပါကြိယာ၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["စားသည်", "သောက်သည်", "ကြည့်သည်", "ဖတ်သည်"]'::jsonb, 'စားသည်', '食べます (たべます) သည် စားသည် ဖြစ်သည်။', null, 'draft')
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
values ('54c37d96-1684-548a-8d98-856d2dcce37f', '5b00e5e9-4c1a-5b36-996d-072e5ee28525', 2, 'multiple_choice', 'vocab', 'vocab_kanji_read',
  '読(よ)みます', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["よみます", "かきます", "かいます", "とります"]'::jsonb, 'よみます', '読みます ကို よみます (ဖတ်သည်) ဟု ဖတ်သည်။', null, 'draft')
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
values ('df81ded6-6745-5c6b-89a0-6a8233e97b11', '5b00e5e9-4c1a-5b36-996d-072e5ee28525', 3, 'multiple_choice', 'vocab', 'vocab_kanji_vegetables',
  '野菜', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["やさい", "くだもの", "さかな", "たまご"]'::jsonb, 'やさい', '野菜 ကို やさい (ဟင်းသီးဟင်းရွက်) ဟု ဖတ်သည်။', null, 'draft')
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
values ('490492eb-0a19-503a-8ab8-d05aa3883e26', '5b00e5e9-4c1a-5b36-996d-072e5ee28525', 4, 'multiple_choice', 'vocab', 'vocab_kanji_milk',
  '牛乳', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["ぎゅうにゅう", "こうちゃ", "おちゃ", "みず"]'::jsonb, 'ぎゅうにゅう', '牛乳 ကို ぎゅうにゅう (နွားနို့) ဟု ဖတ်သည်။', null, 'draft')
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
values ('8297a15d-7ae9-59b5-a5d7-83e9a448cc52', '5b00e5e9-4c1a-5b36-996d-072e5ee28525', 5, 'multiple_choice', 'vocab', 'vocab_photo',
  '写真(しゃしん)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ဓာတ်ပုံ", "စာ (ပေးစာ)", "အိမ်စာ", "အစီရင်ခံစာ"]'::jsonb, 'ဓာတ်ပုံ', '写真 (しゃしん) သည် ဓာတ်ပုံ ဖြစ်သည်။', null, 'draft')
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
values ('29947391-f1e3-5580-ac1a-280101f7256a', '5b00e5e9-4c1a-5b36-996d-072e5ee28525', 6, 'multiple_choice', 'vocab', 'vocab_homework',
  '宿題(しゅくだい)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["အိမ်စာ", "စာမေးပွဲ", "အစည်းအဝေး", "ရုပ်ရှင်"]'::jsonb, 'အိမ်စာ', '宿題 (しゅくだい) သည် အိမ်စာ ဖြစ်သည်။', null, 'draft')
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
values ('6ab52053-478a-5a78-bae4-a92726be4e9d', '5b00e5e9-4c1a-5b36-996d-072e5ee28525', 7, 'multiple_choice', 'vocab', 'vocab_garden',
  '庭(にわ)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ဥယျာဉ် / ခြံဝင်း", "ဆိုင်", "စားသောက်ဆိုင်", "ချယ်ရီပန်းကြည့်ပွဲ"]'::jsonb, 'ဥယျာဉ် / ခြံဝင်း', '庭 (にわ) သည် ဥယျာဉ် / ခြံဝင်း ဖြစ်သည်။', null, 'draft')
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
values ('234634a8-25de-5ea7-915b-caa674e0d334', '5b00e5e9-4c1a-5b36-996d-072e5ee28525', 8, 'multiple_choice', 'vocab', 'vocab_sometimes',
  '時々(ときどき)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["တစ်ခါတစ်ရံ", "အမြဲတမ်း", "အတူတကွ", "ခဏလောက်"]'::jsonb, 'တစ်ခါတစ်ရံ', '時々 (ときどき) သည် တစ်ခါတစ်ရံ ဖြစ်သည်။', null, 'draft')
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
values ('f21e8151-28ef-5eb0-bdbe-3c300ec07524', '5b00e5e9-4c1a-5b36-996d-072e5ee28525', 9, 'kanji_draw', 'vocab', 'kanji_draw_mizu',
  'みず — ရေ', 'ရေ (みず) ၏ ခန်းဂျီး ''水'' ကို လက် သို့မဟုတ် stylus ဖြင့် ရေးဆွဲပါ။', '[]'::jsonb, '水', '水 (みず) သည် ရေ ဟု အဓိပ္ပာယ်ရသော ခန်းဂျီးဖြစ်သည်။', null, 'draft')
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
values ('18d22ef2-8e6b-5708-b8c0-833f3cc330db', '5b00e5e9-4c1a-5b36-996d-072e5ee28525', 10, 'kanji_draw', 'vocab', 'kanji_draw_miru',
  'み(ます) — ကြည့်သည်', 'ကြည့်သည် (見ます) ၏ ခန်းဂျီး ''見'' ကို လက် သို့မဟုတ် stylus ဖြင့် ရေးဆွဲပါ။', '[]'::jsonb, '見', '見 (み) သည် ကြည့်သည် ဟု အဓိပ္ပာယ်ရသော ခန်းဂျီးဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('b91e446e-c07f-5712-929d-5831ce88c3fd', '26e89f23-fec8-5869-a068-6570ddd53aa8', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('790eebea-6e6a-55f3-86de-af21a044ec0e', 'b91e446e-c07f-5712-929d-5831ce88c3fd', 1, 'fill_in_blank', 'grammar', 'direct_object_particle_o',
  '毎朝(まいあさ) パンと 卵(たまご)___ 食(た)べます。', 'ကံပုဒ် (Object) ကို ပြရန် မှန်ကန်သော ဝိဘတ်ကို ဖြည့်ပါ။', '["を", "で", "へ", "に"]'::jsonb, 'を', 'စားသည် (食べます) ၏ Object နောက်တွင် を (o ဟုဖတ်သည်) ကို ထည့်ရသည်။', null, 'draft')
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
values ('40a4c0ff-0f11-5b67-8435-9859e972fd20', 'b91e446e-c07f-5712-929d-5831ce88c3fd', 2, 'fill_in_blank', 'grammar', 'direct_object_particle_o',
  '駅(えき)で 友達(ともだち)___ 会(あ)います。', 'သူငယ်ချင်းနှင့် တွေ့သည် ဟု ပြောရန် မှန်ကန်သော ဝိဘတ်ကို ဖြည့်ပါ။', '["に", "を", "で", "へ"]'::jsonb, 'に', '会います (တွေ့ဆုံသည်) ကြိယာသည် ခြွင်းချက်အနေဖြင့် を မသုံးဘဲ に ကို သုံးသည်။', null, 'draft')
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
values ('55eea899-1011-5b17-bafd-d3cc33689549', 'b91e446e-c07f-5712-929d-5831ce88c3fd', 3, 'fill_in_blank', 'grammar', 'noun_plus_shimasu_activities',
  'きのう 公園(こうえん)で サッカーを ___。', 'မနေ့က ဘောလုံးကစားခဲ့သည် ဟု ဖြည့်ပါ။', '["しました", "します", "しません", "しますか"]'::jsonb, 'しました', 'きのう (မနေ့က) ဖြစ်သောကြောင့် しました ကို သုံးရသည်။', null, 'draft')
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
values ('446bc8b8-3a8b-5df4-b76c-b1c6cd43261a', 'b91e446e-c07f-5712-929d-5831ce88c3fd', 4, 'multiple_choice', 'grammar', 'interrogative_nani_o_shimasuka',
  '「___ を 買(か)いますか。」— なに နှင့် なん အနက် မှန်ကန်သော အသံထွက်ကို ရွေးပါ။', 'を ရှေ့တွင် 何 ကို မည်သို့ ဖတ်မည်နည်း။', '["なに", "なん", "どちら", "だれ"]'::jsonb, 'なに', 'を ရှေ့တွင် 何 ကို なに ဟု ဖတ်ရသည်။ (t/d/n နှင့် မျိုးပြစကားလုံးရှေ့တွင်သာ なん ဟု ဖတ်သည်)', null, 'draft')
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
values ('be29666b-c40c-5d8e-b18d-25da8a53efa9', 'b91e446e-c07f-5712-929d-5831ce88c3fd', 5, 'multiple_choice', 'grammar', 'interrogative_nani_o_shimasuka',
  'အောက်ပါတို့အနက် 何 ကို ''なん'' ဟု ဖတ်ရသော စကားစုကို ရွေးပါ။', 'なん ဟု ဖတ်ရသော စကားစုကို ရွေးပါ။', '["何(なん)の 本(ほん)ですか", "何(なに)を 食(た)べますか", "何(なに)を 飲(の)みますか", "何(なに)を 見(み)ますか"]'::jsonb, '何(なん)の 本(ほん)ですか', 'の (n အသံ) ရှေ့တွင် 何 ကို なん ဟု ဖတ်ရသည်။', null, 'draft')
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
values ('2c412b58-e229-5bde-b227-502c564c253c', 'b91e446e-c07f-5712-929d-5831ce88c3fd', 6, 'fill_in_blank', 'grammar', 'action_location_particle_de',
  'レストラン___ 昼(ひる)ごはんを 食(た)べます。', 'စားသောက်ဆိုင်မှာ နေ့လယ်စာစားသည် ဟု ပြောရန် နေရာဝိဘတ် ဖြည့်ပါ။', '["で", "へ", "を", "と"]'::jsonb, 'で', 'ပြုလုပ်ရာနေရာကို ပြရန် で ကို သုံးသည်။', null, 'draft')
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
values ('bd7cb28b-18b0-5c09-8059-6d976aaaf774', 'b91e446e-c07f-5712-929d-5831ce88c3fd', 7, 'multiple_choice', 'grammar', 'action_location_particle_de',
  'နေရာဝိဘတ် で နှင့် へ အသုံးမှန်သော ဝါကျကို ရွေးပါ။', 'သဒ္ဒါမှန်ကန်သော ဝါကျကို ရွေးပါ။', '["デパートで シャツを 買(か)いました。", "デパートへ シャツを 買(か)いました。", "デパートを シャツで 買(か)いました。", "デパートに シャツを 買(か)いました。"]'::jsonb, 'デパートで シャツを 買(か)いました。', '買います သည် လှုပ်ရှားမှုပြကြိယာ ဖြစ်သောကြောင့် နေရာနောက်တွင် で ကို သုံးရသည်။', null, 'draft')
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
values ('c3a28371-cd1c-5d39-9a18-748c5423319c', 'b91e446e-c07f-5712-929d-5831ce88c3fd', 8, 'fill_in_blank', 'grammar', 'polite_invitation_masenka',
  '一緒(いっしょ)に コーヒーを 飲(の)み___。', 'အတူတူ ကော်ဖီမသောက်ချင်ဘူးလား ဟု ယဉ်ကျေးစွာ ဖိတ်ခေါ်ပါ။', '["ませんか", "ましょう", "ます", "ました"]'::jsonb, 'ませんか', 'ယဉ်ကျေးစွာ ဖိတ်ခေါ်လိုလျှင် ကြိယာ + ませんか ကို သုံးသည်။', null, 'draft')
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
values ('7fb43823-92b8-5f03-9f97-e5cb0af5cb2a', 'b91e446e-c07f-5712-929d-5831ce88c3fd', 9, 'multiple_choice', 'grammar', 'positive_proposal_mashou',
  'A: 「一緒(いっしょ)に お花見(はなみ)に 行(い)きませんか。」B: ဝမ်းသာစွာ လက်ခံသော အဖြေကို ရွေးပါ။', 'ဖိတ်ခေါ်ချက်ကို လက်ခံသော အဖြေကို ရွေးပါ။', '["ええ、行(い)きましょう。", "ええ、行(い)きません。", "いいえ、行(い)きましょう。", "はい、そうです。"]'::jsonb, 'ええ、行(い)きましょう。', '〜ませんか ဖိတ်ခေါ်ချက်ကို လက်ခံရာတွင် ええ、〜ましょう ဟု ဖြေသည်။', null, 'draft')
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
values ('1810257b-0186-5f37-aa23-74b9b1221fb2', 'b91e446e-c07f-5712-929d-5831ce88c3fd', 10, 'fill_in_blank', 'grammar', 'positive_proposal_mashou',
  '12時(じゅうにじ)ですね。ちょっと 昼(ひる)ごはんを 食(た)べ___。', 'နေ့လယ်စာ စားကြစို့ ဟု တိုက်တွန်းရန် ဖြည့်ပါ။', '["ましょう", "ません", "ました", "ませんか"]'::jsonb, 'ましょう', 'အတူလုပ်ရန် တိုက်တွန်းရာတွင် 〜ましょう ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('5b3322e9-0b05-559f-a578-7fbd8471d826', '26e89f23-fec8-5869-a068-6570ddd53aa8', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bdf07a74-b3ce-5238-aca2-89c144fe47c2', '5b3322e9-0b05-559f-a578-7fbd8471d826', 1, 'sentence_reorder', 'grammar', 'direct_object_particle_o',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ကျွန်တော်သည် နေ့တိုင်း သတင်းစာ ဖတ်ပါသည်)', '["読(よ)みます", "私(わたし)は", "新聞(しんぶん)を", "毎日(まいにち)"]'::jsonb, '私(わたし)は 毎日(まいにち) 新聞(しんぶん)を 読(よ)みます', '私(わたし)は + 毎日 + 新聞を + 読みます ဟု စီရသည်။', null, 'draft')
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
values ('56e519ac-5b60-5150-bdde-affeec5e1b75', '5b3322e9-0b05-559f-a578-7fbd8471d826', 2, 'sentence_reorder', 'grammar', 'action_location_particle_de',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (စာကြည့်တိုက်မှာ ဂျပန်စာ လေ့လာခဲ့ပါသည်)', '["勉強(べんきょう)しました", "日本語(にほんご)を", "で", "図書館(としょかん)"]'::jsonb, '図書館(としょかん) で 日本語(にほんご)を 勉強(べんきょう)しました', '図書館 + で + 日本語を + 勉強しました ဟု စီရသည်။', null, 'draft')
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
values ('913b2abf-9841-56a4-a50c-160594083da9', '5b3322e9-0b05-559f-a578-7fbd8471d826', 3, 'sentence_reorder', 'grammar', 'polite_invitation_masenka',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (အတူတူ ရုပ်ရှင် မကြည့်ချင်ဘူးလား)', '["映画(えいが)を", "一緒(いっしょ)に", "見(み)ませんか", "あした"]'::jsonb, 'あした 一緒(いっしょ)に 映画(えいが)を 見(み)ませんか', 'あした + 一緒に + 映画を + 見ませんか ဟု စီရသည်။', null, 'draft')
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
values ('b9fd4bf5-c2e7-502f-8c10-f6b57cf42697', '5b3322e9-0b05-559f-a578-7fbd8471d826', 4, 'sentence_reorder', 'grammar', 'direct_object_particle_o',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ဘူတာရုံမှာ သူငယ်ချင်းနှင့် တွေ့ခဲ့ပါသည်)', '["会(あ)いました", "友達(ともだち)に", "で", "駅(えき)"]'::jsonb, '駅(えき) で 友達(ともだち)に 会(あ)いました', '駅 + で + 友達に + 会いました (会います သည် に ကို သုံးသည်) ဟု စီရသည်။', null, 'draft')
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
values ('8d3c6468-22c6-52f3-ba07-7f93b34c70b0', '5b3322e9-0b05-559f-a578-7fbd8471d826', 5, 'sentence_reorder', 'grammar', 'interrogative_nani_o_shimasuka',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (စနေနေ့မှာ ဘာလုပ်ခဲ့ပါသနည်း)', '["何(なに)を", "土曜日(どようび)に", "しましたか", "あなた"]'::jsonb, 'あなた 土曜日(どようび)に 何(なに)を しましたか', 'あなた + 土曜日に + 何を + しましたか ဟု စီရသည်။', null, 'draft')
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
values ('3d7026a4-b149-5b90-9a67-8b5b4830c774', '5b3322e9-0b05-559f-a578-7fbd8471d826', 6, 'multiple_choice', 'reading', 'action_location_particle_de',
  '私(わたし)は いつも 家(うち)で 朝(あさ)ごはんを 食(た)べます。時々(ときどき) 会社(かいしゃ)の 食堂(しょくどう)で コーヒーを 飲(の)みます。', 'စာပိုဒ်ကို ဖတ်ပြီး ဖြေပါ။ စာရေးသူသည် မနက်စာကို ဘယ်နေရာမှာ စားသနည်း။', '["အိမ်မှာ", "ကုမ္ပဏီထမင်းစားဆောင်မှာ", "စားသောက်ဆိုင်မှာ", "ဘူတာရုံမှာ"]'::jsonb, 'အိမ်မှာ', 'いつも 家で 朝ごはんを 食べます ဟု ဖော်ပြထားသောကြောင့် အိမ်မှာ စားသည်။', null, 'draft')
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
values ('fdcff76b-bdc5-5742-9ea8-92ec6134e42e', '5b3322e9-0b05-559f-a578-7fbd8471d826', 7, 'multiple_choice', 'reading', 'polite_invitation_masenka',
  'A: あした 日曜日(にちようび)ですね。一緒(いっしょ)に テニスを しませんか。B: いいですね。しましょう。A: じゃ、午前(ごぜん) 10時(じゅうじ)に 駅(えき)で 会(あ)いましょう。', 'A နှင့် B တို့သည် ဘယ်အချိန် ဘယ်နေရာတွင် တွေ့ကြမည်နည်း။', '["မနက် ၁၀ နာရီ ဘူတာရုံမှာ", "မနက် ၁၀ နာရီ စားသောက်ဆိုင်မှာ", "ညနေ ၁၀ နာရီ ဘူတာရုံမှာ", "ဒီနေ့ ၁၀ နာရီ ဘူတာရုံမှာ"]'::jsonb, 'မနက် ၁၀ နာရီ ဘူတာရုံမှာ', '午前 10時に 駅で 会いましょう ဟု ပြောထားသည်။', null, 'draft')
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
values ('c3b76a8f-ea07-5956-a28d-125dca0296db', '5b3322e9-0b05-559f-a578-7fbd8471d826', 8, 'multiple_choice', 'reading', 'direct_object_particle_o',
  'ミンスーさんは きのう 町(まち)へ 行(い)きました。デパートで 新(あたら)しい 靴(くつ)を 買(か)いました。それから 喫茶店(きっさてん)で レポートを 書(か)きました。', 'စာပိုဒ်အရ မင်းသူသည် ကုန်တိုက်မှာ ဘာဝယ်ခဲ့သနည်း။', '["ဖိနပ်", "အစီရင်ခံစာ", "ဓာတ်ပုံ", "လက်ဖက်ရည်"]'::jsonb, 'ဖိနပ်', 'デパートで 新しい 靴を 買いました ဟု ဖော်ပြထားသောကြောင့် ဖိနပ်ဝယ်ခဲ့သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('5cc8010c-c3ab-56a3-9ba4-f95c7e211937', '26e89f23-fec8-5869-a068-6570ddd53aa8', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a265e5ed-af46-5643-b031-0c24edc680b2', '5cc8010c-c3ab-56a3-9ba4-f95c7e211937', 1, 'listening', 'listening', 'direct_object_particle_o',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'အမျိုးသမီးသည် မနက်တိုင်း ဘာသောက်သနည်း။', '["နွားနို့", "လက်ဖက်ရည်ကြမ်း", "ကော်ဖီ", "ဖျော်ရည်"]'::jsonb, 'နွားနို့', '毎朝 牛乳を 飲みます ဟု ပြောသွားသောကြောင့် နွားနို့ ဖြစ်သည်။', 'u06_l04_q01.mp3', 'draft')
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
values ('35e17c12-f8f4-5ab4-8f66-0d84f83c6237', '5cc8010c-c3ab-56a3-9ba4-f95c7e211937', 2, 'listening', 'listening', 'action_location_particle_de',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'မင်းသူသည် ဘယ်နေရာမှာ အိမ်စာလုပ်သနည်း။', '["စာကြည့်တိုက်", "အိမ်", "စာသင်ခန်း", "စားသောက်ဆိုင်"]'::jsonb, 'စာကြည့်တိုက်', '図書館で 宿題を します ဟု ဖြေသွားသောကြောင့် စာကြည့်တိုက် ဖြစ်သည်။', 'u06_l04_q02.mp3', 'draft')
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
values ('c10c2b70-09b8-55bd-8081-77b35a61ff26', '5cc8010c-c3ab-56a3-9ba4-f95c7e211937', 3, 'listening', 'listening', 'polite_invitation_masenka',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'နှစ်ယောက်သား အတူတူ ဘာလုပ်ကြမည်နည်း။', '["နေ့လယ်စာစားမည်", "ရုပ်ရှင်ကြည့်မည်", "တင်းနစ်ကစားမည်", "ဓာတ်ပုံရိုက်မည်"]'::jsonb, 'နေ့လယ်စာစားမည်', '一緒に 昼ごはんを 食べませんか。ええ、食べましょう ဟု ပြောသွားသည်။', 'u06_l04_q03.mp3', 'draft')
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
values ('07f6d48a-a0c4-5f87-9bfb-dfc0d0f3796d', '5cc8010c-c3ab-56a3-9ba4-f95c7e211937', 4, 'listening', 'listening', 'interrogative_nani_o_shimasuka',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'အမျိုးသားသည် မနေ့က ဘာလုပ်ခဲ့သနည်း။', '["ခြံထဲမှာ ဓာတ်ပုံရိုက်ခဲ့သည်", "စာအုပ်ဖတ်ခဲ့သည်", "ဘောလုံးကစားခဲ့သည်", "စာရေးခဲ့သည်"]'::jsonb, 'ခြံထဲမှာ ဓာတ်ပုံရိုက်ခဲ့သည်', '庭で 写真を 撮りました ဟု ဖြေသွားသည်။', 'u06_l04_q04.mp3', 'draft')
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
values ('a2514f89-00e4-570e-865d-7c267b4eddb1', '5cc8010c-c3ab-56a3-9ba4-f95c7e211937', 5, 'listening', 'listening', 'direct_object_particle_o',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'စုစုသည် မနက်ဖြန် ဘယ်သူနှင့် တွေ့မည်နည်း။', '["သူငယ်ချင်း", "ဆရာ", "မိသားစု", "ကုမ္ပဏီဝန်ထမ်း"]'::jsonb, 'သူငယ်ချင်း', 'あした 友達に 会います ဟု ပြောသွားသောကြောင့် သူငယ်ချင်း ဖြစ်သည်။', 'u06_l04_q05.mp3', 'draft')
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
values ('9a906dbc-c4e7-590d-a3d2-1f9c5a77cd40', '5cc8010c-c3ab-56a3-9ba4-f95c7e211937', 6, 'listening', 'listening', 'positive_proposal_mashou',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'သူတို့ ဘယ်အချိန်မှာ နားကြမည်နည်း။', '["အခု ခဏနားကြမည်", "၅ နာရီမှ နားမည်", "မနက်ဖြန် နားမည်", "အလုပ်ပြီးမှ နားမည်"]'::jsonb, 'အခု ခဏနားကြမည်', 'ちょっと 休みましょう。ええ、いいですね ဟု ပြောသွားသည်။', 'u06_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;