-- Idempotent seed generated from batch5
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('d1bcc527-7467-5edb-aefd-fac473b9e3db', 'N5', 10, '第10課：存在と位置表現', 'သင်ခန်းစာ ၁၀ - တည်ရှိမှုနှင့် တည်နေရာပြ အသုံးအနှုန်းများ', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('6bf398ab-726c-5c74-92f2-94d7c409bc7a', 'd1bcc527-7467-5edb-aefd-fac473b9e3db', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u10_c01", "card_type": "grammar", "title_ja": "Noun が います / あります", "title_my": "သက်ရှိ います နှင့် သက်မဲ့ あります ခွဲခြားသုံးစွဲခြင်း", "grammar_pattern": "Animate が います / Inanimate が あります", "grammar_tag": "existence_verbs_imasu_arimasu", "body_my": "လူနှင့် တိရစ္ဆာန် (သက်ရှိ) များ ရှိကြောင်းပြောလျှင် います ကို သုံးပြီး ပစ္စည်း၊ အပင်နှင့် နေရာ (သက်မဲ့) များ ရှိကြောင်းပြောလျှင် あります ကို သုံးရသည်။ တည်ရှိသည့်အရာနောက်တွင် が ထည့်ရသည်။", "examples": [{"ja": "あそこに 男(おとこ)の人(ひと)が います。", "my": "ဟိုမှာ အမျိုးသားတစ်ယောက် ရှိပါသည်။"}, {"ja": "テーブルの上(うえ)に 電池(でんち)が あります。", "my": "စားပွဲပေါ်မှာ ဓာတ်ခဲ ရှိပါသည်။"}]}, {"id": "u10_c02", "card_type": "grammar", "title_ja": "Place に Noun が います / あります", "title_my": "တည်ရှိရာနေရာပြ ဝိဘတ် に (で နှင့် နှိုင်းယှဉ်ချက်)", "grammar_pattern": "Place に Noun が います / あります", "grammar_tag": "existence_location_particle_ni", "body_my": "အရာတစ်ခု သို့မဟုတ် လူတစ်ဦး တည်ရှိနေသော နေရာကို に ဖြင့် ပြရသည်။ ပြုလုပ်မှုနေရာပြ で (公園で遊びます) နှင့် မမှားစေရန် သတိပြုပါ။", "examples": [{"ja": "部屋(へや)に 猫(ねこ)が います。", "my": "အခန်းထဲမှာ ကြောင် ရှိပါသည်။"}, {"ja": "公園(こうえん)に 木(き)が あります。", "my": "ပန်းခြံထဲမှာ သစ်ပင် ရှိပါသည်။"}]}, {"id": "u10_c03", "card_type": "grammar", "title_ja": "Noun1 は Place に います / あります", "title_my": "သိပြီးသားအရာ ဘယ်မှာရှိသလဲ မေးခြင်းနှင့် ဖြေခြင်း", "grammar_pattern": "Topic は Place に います / あります", "grammar_tag": "topicalized_subject_location_wa_ni", "body_my": "လူ သို့မဟုတ် ပစ္စည်းတစ်ခု ဘယ်နေရာမှာ ရှိသလဲဟု မေးမြန်းဖြေကြားသောအခါ ထိုအရာကို は ဖြင့် ဝါကျအစတွင် ထား၍ နေရာကို に ဖြင့် ဖော်ပြရသည်။", "examples": [{"ja": "ミラーさんは どこに いますか。— 会議室(かいぎしつ)に います。", "my": "မီလာစံ ဘယ်မှာ ရှိသလဲ။ — အစည်းအဝေးခန်းထဲမှာ ရှိပါသည်။"}]}, {"id": "u10_c04", "card_type": "grammar", "title_ja": "Noun1 の Position (上・下・前・隣)", "title_my": "တည်နေရာပြ နာမ်များနှင့် 隣 စည်းမျဉ်း", "grammar_pattern": "Noun1 の 上(うえ) / 下(した) / 中(なか) / 隣(となり) / 近(ちか)く / 間(あいだ)", "grammar_tag": "spatial_position_nouns_with_no", "body_my": "နာမ်နှင့် တည်နေရာပြနာမ် (上 အပေါ်၊ 下 အောက်၊ 前 အရှေ့၊ うしろ အနောက်၊ 右 ညာ၊ 左 ဘယ်၊ 中 အထဲ၊ 外 အပြင်၊ 隣 ဘေးကပ်လျက်၊ 近く အနီး၊ 間 အကြား) တို့ကို の ဖြင့် ဆက်ရသည်။ 隣 ကို အမျိုးအစားတူသည့် အရာနှစ်ခုကြားတွင်သာ သုံးရသည်။", "examples": [{"ja": "銀行(ぎんこう)は 郵便局(ゆうびんきょく)の 隣(となり)に あります。", "my": "ဘဏ်သည် စာတိုက်၏ ဘေးကပ်လျက်တွင် ရှိပါသည်။"}, {"ja": "本屋(ほんや)は 花屋(はなや)と スーパーの 間(あいだ)に あります。", "my": "စာအုပ်ဆိုင်သည် ပန်းဆိုင်နှင့် စူပါမားကတ်ကြားတွင် ရှိပါသည်။"}]}, {"id": "u10_c05", "card_type": "grammar", "title_ja": "Noun1 や Noun2 ［など］", "title_my": "နမူနာဖော်ပြစကားဆက် や〜など", "grammar_pattern": "Noun1 や Noun2 ［など］", "grammar_tag": "non_exhaustive_listing_particle_ya", "body_my": "အရာများစွာထဲမှ နမူနာအချို့ကိုသာ ရွေးထုတ်ဖော်ပြလိုလျှင် や (နှင့်〜စသည်ဖြင့်) ကို သုံးသည်။ အကုန်လုံးကို ရေတွက်ပြသော と နှင့် မတူပါ။", "examples": [{"ja": "箱(はこ)の中(なか)に 手紙(てがみ)や 写真(しゃしん)などが あります。", "my": "သေတ္တာထဲမှာ စာနှင့် ဓာတ်ပုံ စသည်တို့ ရှိပါသည်။"}]}, {"id": "u10_c06", "card_type": "vocab", "title_ja": "いちばん〜 / 〜段目", "title_my": "အ〜ဆုံး (いちばん) နှင့် 〜ဆင့်မြောက် (〜段目)", "grammar_pattern": "いちばん + Position / Adj", "grammar_tag": "superlative_ichiban_danme", "body_my": "နေရာအဆင့် သို့မဟုတ် အနှိုင်းမဲ့အဆင့်ကို ပြောလိုလျှင် いちばん (အ〜ဆုံး) နှင့် စင်အဆင့်ကို ရေတွက်လျှင် 〜段目 (〜ဆင့်မြောက်) ကို သုံးပါသည်။", "examples": [{"ja": "チリソースは いちばん 上(うえ)の 段(だん)に あります。", "my": "ငရုတ်ဆီသည် အပေါ်ဆုံး အဆင့်တွင် ရှိပါသည်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('878b6d82-111b-5aca-b690-923fba548fcb', '6bf398ab-726c-5c74-92f2-94d7c409bc7a', 1, 'multiple_choice', 'vocab', 'l10_vocab_denchi',
  '「電池」の読み方と意味はどれですか。', '「電池」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["でんち (ဓာတ်ခဲ)", "れいぞうこ (ရေခဲသေတ္တာ)", "まど (ပြတင်းပေါက်)", "はこ (သေတ္တာ)"]'::jsonb, 'でんち (ဓာတ်ခဲ)', '「電池」(でんち) သည်「ဓာတ်ခဲ」ဖြစ်ပါသည်။', null, 'draft')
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
values ('f6657e7a-2be2-5ffb-a459-83be5a4f50af', '6bf398ab-726c-5c74-92f2-94d7c409bc7a', 2, 'multiple_choice', 'vocab', 'l10_vocab_reizouko',
  '「冷蔵庫」の意味はどれですか。', '「冷蔵庫」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ရေခဲသေတ္တာ", "စာအုပ်စင်", "စားပွဲ", "တံခါး"]'::jsonb, 'ရေခဲသေတ္တာ', '「冷蔵庫」(れいぞうこ) သည်「ရေခဲသေတ္တာ」ဖြစ်ပါသည်။', null, 'draft')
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
values ('504115bb-8b18-5402-a6d1-5ba6eef55ef4', '6bf398ab-726c-5c74-92f2-94d7c409bc7a', 3, 'multiple_choice', 'vocab', 'l10_vocab_kissaten',
  '「喫茶店」の意味はどれですか。', '「喫茶店」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ကော်ဖီဆိုင်・လက်ဖက်ရည်ဆိုင်", "စာအုပ်ဆိုင်", "ပန်းခြံ", "စာတိုက်ပုံး"]'::jsonb, 'ကော်ဖီဆိုင်・လက်ဖက်ရည်ဆိုင်', '「喫茶店」(きっさてん) သည်「ကော်ဖီဆိုင်・လက်ဖက်ရည်ဆိုင်」ဖြစ်ပါသည်။', null, 'draft')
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
values ('b820ef5e-8474-5c4c-b411-3dedf9409de1', '6bf398ab-726c-5c74-92f2-94d7c409bc7a', 4, 'multiple_choice', 'vocab', 'l10_vocab_tonari',
  '「隣（となり）」の意味はどれですか。', '「隣（となり）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ဘေးချင်းကပ်လျက်", "အနီးအနား", "အကြား・ကြားထဲ", "အနောက်"]'::jsonb, 'ဘေးချင်းကပ်လျက်', '「隣」(となり) သည် အမျိုးအစားတူသည့် အရာနှစ်ခု「ဘေးချင်းကပ်လျက်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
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
values ('025d7d0a-1697-5803-9e74-82c5cf58e39c', '6bf398ab-726c-5c74-92f2-94d7c409bc7a', 5, 'multiple_choice', 'vocab', 'l10_vocab_aida',
  '「間（あいだ）」の意味はどれですか。', '「間（あいだ）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["အကြား・ကြားထဲ", "အထဲ・အတွင်း", "အပြင်", "အရှေ့"]'::jsonb, 'အကြား・ကြားထဲ', '「間」(あいだ) သည် နှစ်ခုကြား「အကြား・ကြားထဲ」ဖြစ်ပါသည်။', null, 'draft')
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
values ('a9a37bd8-6cb6-5a49-9a62-5620fc34668f', '6bf398ab-726c-5c74-92f2-94d7c409bc7a', 6, 'multiple_choice', 'vocab', 'l10_vocab_noriba',
  '「乗り場」の読み方と意味はどれですか。', '「乗り場」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["のりば (ယာဉ်စီးရန်နေရာ・ဂိတ်)", "ほんや (စာအုပ်ဆိုင်)", "こうえん (ပန်းခြံ)", "たな (စင်)"]'::jsonb, 'のりば (ယာဉ်စီးရန်နေရာ・ဂိတ်)', '「乗り場」(のりば) သည် ဘတ်စ်ကား・တက္ကစီ စသည့်「ယာဉ်စီးရန်နေရာ」ဖြစ်ပါသည်။', null, 'draft')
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
values ('cbf7560e-80e6-5589-99f2-e0be149f4848', '6bf398ab-726c-5c74-92f2-94d7c409bc7a', 7, 'multiple_choice', 'vocab', 'l10_kanji_otoko',
  '「男の人」の読み方はどれですか。', '「男の人」 ၏ အသံထွက်မှာ အဘယ်နည်း။', '["おとこのひと", "おんなのひと", "おとこのこ", "おんなのこ"]'::jsonb, 'おとこのひと', '「男の人」ကို「おとこのひと」(အမျိုးသား) ဟု ဖတ်ပါသည်။', null, 'draft')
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
values ('3cfbd4be-dddd-5abe-9db9-634bd3c07dba', '6bf398ab-726c-5c74-92f2-94d7c409bc7a', 8, 'multiple_choice', 'vocab', 'l10_kanji_migi_hidari',
  '「右」と「左」の読み方の組み合わせはどれですか。', '「右」 နှင့် 「左」 ၏ အသံထွက်အတွဲမှာ အဘယ်နည်း။', '["みぎ・ひだり", "うえ・した", "まえ・うしろ", "なか・そと"]'::jsonb, 'みぎ・ひだり', '「右」ကို「みぎ」(ညာဘက်) ဟု ဖတ်ပြီး「左」ကို「ひだり」(ဘယ်ဘက်) ဟု ဖတ်ပါသည်။', null, 'draft')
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
values ('23671c49-4efd-5ce2-a95d-cf7e0277463b', '6bf398ab-726c-5c74-92f2-94d7c409bc7a', 9, 'kanji_draw', 'vocab', 'l10_kanji_ki',
  '「き」（သစ်ပင်）の漢字「木」を書いてください。', '「木」(သစ်ပင်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '木', '「木」သည် သစ်ပင်၏ ပင်စည်နှင့် အကိုင်းအခက်ပုံစံဖြစ်ပြီး ၄ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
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
values ('a51a09e5-b846-599a-b53c-5447b41d6834', '6bf398ab-726c-5c74-92f2-94d7c409bc7a', 10, 'kanji_draw', 'vocab', 'l10_kanji_naka',
  '「なか」（အထဲ・အတွင်း）の漢字「中」を書いてください。', '「中」(အထဲ・အလယ်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '中', '「中」သည် လေးထောင့်ကွက်အလယ်တွင် ဒေါင်လိုက်မျဉ်းဖြတ်ထားပုံဖြစ်ပြီး ၄ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('b8e457af-10fd-581d-bba4-b04db9f79a5b', 'd1bcc527-7467-5edb-aefd-fac473b9e3db', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('11b7313b-1650-527d-9ffd-a154a72f7a27', 'b8e457af-10fd-581d-bba4-b04db9f79a5b', 1, 'multiple_choice', 'grammar', 'l10_imasu_arimasu_anim',
  'あそこに　犬が　（　　　）。', '「ဟိုမှာ ခွေး ရှိပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ကြိယာကို ရွေးပါ။', '["います", "あります", "いきます", "きます"]'::jsonb, 'います', 'ခွေး (犬) သည် သက်ရှိဖြစ်သောကြောင့်「います」ကို သုံးရပါသည်။', null, 'draft')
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
values ('00f3c195-789b-59a6-969a-54b90d55fb8b', 'b8e457af-10fd-581d-bba4-b04db9f79a5b', 2, 'multiple_choice', 'grammar', 'l10_imasu_arimasu_tree',
  '庭に　大きい　木が　（　　　）。', '「ခြံထဲမှာ သစ်ပင်ကြီး ရှိပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ကြိယာကို ရွေးပါ။', '["あります", "います", "します", "みます"]'::jsonb, 'あります', 'သစ်ပင် (木) သည် လှုပ်ရှားသွားလာနိုင်သော သက်ရှိမဟုတ်သဖြင့်「あります」ကို သုံးရပါသည်။', null, 'draft')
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
values ('ffb2ebd5-20ab-5ed6-83a9-eeacfbee2767', 'b8e457af-10fd-581d-bba4-b04db9f79a5b', 3, 'multiple_choice', 'grammar', 'l10_ni_vs_de',
  '部屋（　　　）　テレビが　あります。', '「အခန်းထဲမှာ တီဗီ ရှိပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["に", "で", "を", "へ"]'::jsonb, 'に', 'တည်ရှိရာနေရာကို ပြသောအခါ「に」ကို သုံးရပြီး ပြုလုပ်မှုနေရာ「で」နှင့် မမှားရပါ။', null, 'draft')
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
values ('df83d778-7212-5b3a-b97f-c0f19855f3ca', 'b8e457af-10fd-581d-bba4-b04db9f79a5b', 4, 'multiple_choice', 'grammar', 'l10_wa_ni_location',
  'ミラーさんは　事務所（　　　）　います。', '「မီလာစံသည် ရုံးခန်းထဲမှာ ရှိပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["に", "で", "が", "を"]'::jsonb, 'に', '「Noun1 は Noun2 に います」ပုံစံဖြင့် တည်ရှိရာနေရာနောက်တွင်「に」ထည့်ရပါသည်။', null, 'draft')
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
values ('6b16f6a5-27c5-52b3-b7ae-f459873f7dcc', 'b8e457af-10fd-581d-bba4-b04db9f79a5b', 5, 'multiple_choice', 'grammar', 'l10_spatial_no',
  'テーブル（　　　）　上に　本が　あります。', '「စားပွဲပေါ်မှာ စာအုပ် ရှိပါသည်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["の", "に", "で", "が"]'::jsonb, 'の', 'နာမ်「テーブル」နှင့် တည်နေရာပြနာမ်「上」ကို「の」ဖြင့် ဆက်ပေးရပါသည်။', null, 'draft')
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
values ('53c74fff-16a7-5ee9-be7c-2659e917eff6', 'b8e457af-10fd-581d-bba4-b04db9f79a5b', 6, 'fill_in_blank', 'grammar', 'l10_aida',
  'スーパーは　銀行と　本屋の　（　　　）に　あります。', '「စူပါမားကတ်သည် ဘဏ်နှင့် စာအုပ်ဆိုင်ကြားတွင် ရှိပါသည်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["あいだ", "となり", "ちかく", "なか"]'::jsonb, 'あいだ', '「A と B の あいだ」သည်「A နှင့် B ကြား」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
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
values ('e03ba58a-f782-5a97-ab08-2fa08b23d55b', 'b8e457af-10fd-581d-bba4-b04db9f79a5b', 7, 'multiple_choice', 'grammar', 'l10_tonari_rule',
  '「箱の　（　　　）に　猫が　います。」（「隣」は同じ種類だけ）', 'သေတ္တာဘေးတွင် ကြောင်ရှိကြောင်း ပြောရာ၌「隣」ကို မသုံးဘဲ မည်သည့်စကားလုံးကို သုံးသင့်သနည်း။', '["ちかく", "となり", "うえ", "おく"]'::jsonb, 'ちかく', 'သေတ္တာ (ပစ္စည်း) နှင့် ကြောင် (သတ္တဝါ) သည် အမျိုးအစားမတူသဖြင့်「隣」အစား「ちかく」(အနီး) ကို သုံးရပါသည်။', null, 'draft')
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
values ('e6615899-a053-5f08-b007-3d8b4fea7aff', 'b8e457af-10fd-581d-bba4-b04db9f79a5b', 8, 'multiple_choice', 'grammar', 'l10_ya_nado',
  'かばんの　中に　本（　　　）　ペンなどが　あります。', '「အိတ်ထဲမှာ စာအုပ်နှင့် ဘောပင် စသည်တို့ ရှိပါသည်」ဟု နမူနာဖော်ပြလိုလျှင် ရွေးပါ။', '["や", "と", "に", "が"]'::jsonb, 'や', 'အားလုံးမဟုတ်ဘဲ နမူနာအချို့ကိုသာ ရွေးပြလိုလျှင်「や〜など」ကို သုံးရပါသည်။', null, 'draft')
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
values ('d5644975-121f-52d0-985c-69e45f1e436b', 'b8e457af-10fd-581d-bba4-b04db9f79a5b', 9, 'multiple_choice', 'grammar', 'l10_ichiban',
  'チリソースは　（　　　）　下の　段に　あります。', '「ငရုတ်ဆီသည် အောက်ဆုံး အဆင့်တွင် ရှိပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["いちばん", "とても", "あまり", "たくさん"]'::jsonb, 'いちばん', '「အ〜ဆုံး」ဟု ပြောလိုလျှင်「いちばん」ကို သုံးရပါသည်။', null, 'draft')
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
values ('b4592a9a-567d-5e83-b00c-16ff44ad5df7', 'b8e457af-10fd-581d-bba4-b04db9f79a5b', 10, 'multiple_choice', 'grammar', 'l10_danme',
  'ワインは　下から　２（　　　）に　あります。', '「ဝိုင်သည် အောက်မှ ၂ ဆင့်မြောက်တွင် ရှိပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["段目", "階", "番", "つ"]'::jsonb, '段目', 'စင်အဆင့်ကို ရေတွက်ရာတွင်「〜段目」(〜だんめ) ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('79233f9a-9619-5f6d-822a-699875e194ea', 'd1bcc527-7467-5edb-aefd-fac473b9e3db', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('296e02dd-7a8b-5635-bf40-3669b2cf4914', '79233f9a-9619-5f6d-822a-699875e194ea', 1, 'sentence_reorder', 'grammar', 'l10_place_ni_ga',
  '次の言葉を正しく並べて文を作ってください。', '「အခန်းထဲမှာ ကြောင် ရှိပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["へやに", "ねこが", "います"]'::jsonb, 'へやに ねこが います', '「へやに」(အခန်းထဲမှာ) +「ねこが」(ကြောင်) +「います」(ရှိပါသည်) ဟု စီရပါမည်။', null, 'draft')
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
values ('9be64060-5021-55d8-a6d3-8378b10fef87', '79233f9a-9619-5f6d-822a-699875e194ea', 2, 'sentence_reorder', 'grammar', 'l10_wa_ni',
  '次の言葉を正しく並べて文を作ってください。', '「စာအုပ်ဆိုင်သည် ဘူတာရုံရှေ့မှာ ရှိပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["本屋は", "えきの", "まえに", "あります"]'::jsonb, '本屋は えきの まえに あります', '「本屋は」(စာအုပ်ဆိုင်သည်) +「えきの まえに」(ဘူတာရုံရှေ့မှာ) +「あります」(ရှိပါသည်) ဟု စီရပါမည်။', null, 'draft')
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
values ('fbc49526-1bd1-535d-b578-e71efcf4c5fd', '79233f9a-9619-5f6d-822a-699875e194ea', 3, 'sentence_reorder', 'grammar', 'l10_spatial_between',
  '次の言葉を正しく並べて文を作ってください。', '「စာတိုက်သည် ဘဏ်နှင့် စူပါမားကတ်ကြားတွင် ရှိပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["郵便局は", "銀行と", "スーパーの", "間に", "あります"]'::jsonb, '郵便局は 銀行と スーパーの 間に あります', '「銀行と スーパーの 間に」(ဘဏ်နှင့် စူပါမားကတ်ကြားတွင်) ဟု စီရပါမည်။', null, 'draft')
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
values ('f87eecc8-afc3-5040-8a92-2393a8c24611', '79233f9a-9619-5f6d-822a-699875e194ea', 4, 'sentence_reorder', 'grammar', 'l10_ya_nado_order',
  '次の言葉を正しく並べて文を作ってください。', '「စားပွဲပေါ်မှာ စာအုပ်နှင့် ဓာတ်ပုံ စသည်တို့ ရှိပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["つくえの上に", "本や", "写真などが", "あります"]'::jsonb, 'つくえの上に 本や 写真などが あります', '「つくえの上に」+「本や 写真などが」+「あります」ဟု စီရပါမည်။', null, 'draft')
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
values ('09dae206-b825-5d8c-b21b-31939015ec09', '79233f9a-9619-5f6d-822a-699875e194ea', 5, 'sentence_reorder', 'grammar', 'l10_where_is',
  '次の言葉を正しく並べて文を作ってください。', '「မီလာစံ ဘယ်မှာ ရှိသလဲ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["ミラーさんは", "どこに", "いますか"]'::jsonb, 'ミラーさんは どこに いますか', 'သက်ရှိ (ミラーさん) အတွက်「どこに いますか」ဟု မေးရပါမည်။', null, 'draft')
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
values ('4bfc5bb9-a272-565e-b976-d99996d27bf0', '79233f9a-9619-5f6d-822a-699875e194ea', 6, 'multiple_choice', 'reading', 'l10_reading_room',
  '「わたしの　へやに　ベッドと　つくえが　あります。つくえの上に　パソコンや　カメラなどが　あります。」つくえの上に　何が　ありますか。', '「ကျွန်တော့်အခန်းထဲမှာ ခုတင်နှင့် စားပွဲ ရှိပါသည်။ စားပွဲပေါ်မှာ ကွန်ပျူတာနှင့် ကင်မရာ စသည်တို့ ရှိပါသည်」ဟု ရေးထားသည်။ စားပွဲပေါ်မှာ ဘာရှိသလဲ။', '["ကွန်ပျူတာနှင့် ကင်မရာ စသည်တို့", "ခုတင်နှင့် စားပွဲ", "ရေခဲသေတ္တာ", "တီဗီ"]'::jsonb, 'ကွန်ပျူတာနှင့် ကင်မရာ စသည်တို့', '「つくえの上に パソコンや カメラなどが あります」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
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
values ('b0f01b12-0c87-51cb-931f-e9be836802f3', '79233f9a-9619-5f6d-822a-699875e194ea', 7, 'multiple_choice', 'reading', 'l10_reading_town',
  '「駅の　近くに　大きい　公園が　あります。公園の　隣に　喫茶店が　あります。」喫茶店は　どこに　ありますか。', '「ဘူတာရုံအနီးတွင် ပန်းခြံကြီး ရှိပါသည်။ ပန်းခြံဘေးတွင် ကော်ဖီဆိုင် ရှိပါသည်」ဟု ရေးထားသည်။ ကော်ဖီဆိုင် ဘယ်မှာ ရှိသလဲ။', '["ပန်းခြံဘေးကပ်လျက်တွင်", "ဘူတာရုံထဲတွင်", "ပန်းခြံထဲတွင်", "စာအုပ်ဆိုင်ဘေးတွင်"]'::jsonb, 'ပန်းခြံဘေးကပ်လျက်တွင်', '「公園の 隣に 喫茶店が あります」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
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
values ('7414a819-1ed0-51d0-8283-1c38fc6ac933', '79233f9a-9619-5f6d-822a-699875e194ea', 8, 'multiple_choice', 'reading', 'l10_reading_supermarket',
  '「スパイス・コーナーは　奥に　あります。チリソースは　右の　棚の　いちばん　上の　段に　あります。」チリソースは　どこですか。', '「ဟင်းခတ်အမွှေးအကြိုင်ကောင်တာသည် အတွင်းဘက်တွင် ရှိပါသည်။ ငရုတ်ဆီသည် ညာဘက်စင်၏ အပေါ်ဆုံးအဆင့်တွင် ရှိပါသည်」ဟု ရေးထားသည်။ ငရုတ်ဆီ ဘယ်မှာလဲ။', '["ညာဘက်စင်၏ အပေါ်ဆုံးအဆင့်", "ဘယ်ဘက်စင်၏ အောက်ဆုံးအဆင့်", "ညာဘက်စင်၏ အောက်ဆုံးအဆင့်", "အပြင်ဘက်စင်"]'::jsonb, 'ညာဘက်စင်၏ အပေါ်ဆုံးအဆင့်', '「右の 棚の いちばん 上の 段に あります」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('0a407991-f35a-530f-82ab-4da8e25bb320', 'd1bcc527-7467-5edb-aefd-fac473b9e3db', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a49133cd-b53b-5751-98a7-8faf7acad384', '0a407991-f35a-530f-82ab-4da8e25bb320', 1, 'listening', 'listening', 'l10_listening_person',
  '音声を聞いて、男の人はどこにいますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဘယ်မှာရှိသလဲ ရွေးပါ။', '["ဧည့်ခန်း (ロビー) တွင်", "အစည်းအဝေးခန်းတွင်", "ကော်ဖီဆိုင်တွင်", "ပန်းခြံတွင်"]'::jsonb, 'ဧည့်ခန်း (ロビー) တွင်', 'အသံဖိုင်တွင်「ロビーに います」ဟု ဖြေထားပါသည်။', 'u10_l04_q01.mp3', 'draft')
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
values ('e21a0fa6-175d-5200-8391-ed747c713f80', '0a407991-f35a-530f-82ab-4da8e25bb320', 2, 'listening', 'listening', 'l10_listening_box',
  '音声を聞いて、箱の中に何がありますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး သေတ္တာထဲမှာ ဘာရှိသလဲ ရွေးပါ။', '["ဓာတ်ခဲနှင့် ဖလင်လိပ် စသည်တို့", "စာအုပ်နှင့် ဘောပင်", "ပန်းသီးနှင့် လိမ္မော်သီး", "သော့နှင့် နာရီ"]'::jsonb, 'ဓာတ်ခဲနှင့် ဖလင်လိပ် စသည်တို့', 'အသံဖိုင်တွင်「電池や フィルムなどが あります」ဟု ပြောထားပါသည်။', 'u10_l04_q02.mp3', 'draft')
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
values ('63be122e-2cdd-5818-92c3-8b8bc8e8998e', '0a407991-f35a-530f-82ab-4da8e25bb320', 3, 'listening', 'listening', 'l10_listening_cat',
  '音声を聞いて、猫はどこにいますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ကြောင် ဘယ်မှာရှိသလဲ ရွေးပါ။', '["စားပွဲအောက်တွင်", "စားပွဲပေါ်တွင်", "ခုတင်ပေါ်တွင်", "သေတ္တာထဲတွင်"]'::jsonb, 'စားပွဲအောက်တွင်', 'အသံဖိုင်တွင်「テーブルの 下に います」ဟု ပြောထားပါသည်။', 'u10_l04_q03.mp3', 'draft')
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
values ('5b6abbbf-e33f-5967-8b38-d79a6ff102fa', '0a407991-f35a-530f-82ab-4da8e25bb320', 4, 'listening', 'listening', 'l10_listening_post',
  '音声を聞いて、郵便局はどこにありますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး စာတိုက် ဘယ်မှာရှိသလဲ ရွေးပါ။', '["ဘဏ်နှင့် စူပါမားကတ်ကြားတွင်", "ဘူတာရုံအနောက်တွင်", "ပန်းခြံအထဲတွင်", "စာအုပ်ဆိုင်ပေါ်တွင်"]'::jsonb, 'ဘဏ်နှင့် စူပါမားကတ်ကြားတွင်', 'အသံဖိုင်တွင်「銀行と スーパーの 間に あります」ဟု ပြောထားပါသည်။', 'u10_l04_q04.mp3', 'draft')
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
values ('5a59940d-577f-571b-a01a-cf93444a4dab', '0a407991-f35a-530f-82ab-4da8e25bb320', 5, 'listening', 'listening', 'l10_listening_taxi',
  '音声を聞いて、タクシー乗り場はどこにありますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး တက္ကစီဂိတ် ဘယ်မှာရှိသလဲ ရွေးပါ။', '["ဘူတာရုံရှေ့တွင်", "စူပါမားကတ်အနောက်တွင်", "ပန်းခြံဘေးတွင်", "ဘဏ်အတွင်းတွင်"]'::jsonb, 'ဘူတာရုံရှေ့တွင်', 'အသံဖိုင်တွင်「駅の 前に あります」ဟု ပြောထားပါသည်။', 'u10_l04_q05.mp3', 'draft')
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
values ('6101ed1e-8386-5ff0-a07d-f8bf4fbf05d4', '0a407991-f35a-530f-82ab-4da8e25bb320', 6, 'listening', 'listening', 'l10_listening_switch',
  '音声を聞いて、スイッチはどこにありますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ခလုတ် ဘယ်မှာရှိသလဲ ရွေးပါ။', '["တံခါး၏ ညာဘက်တွင်", "တံခါး၏ ဘယ်ဘက်တွင်", "ပြတင်းပေါက်အောက်တွင်", "စားပွဲပေါ်တွင်"]'::jsonb, 'တံခါး၏ ညာဘက်တွင်', 'အသံဖိုင်တွင်「ドアの 右に あります」ဟု ပြောထားပါသည်။', 'u10_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('0acadcb5-7db6-5d22-a4a8-45cdaaa1e79a', 'N5', 9, '第9課：好み・能力と理由', 'သင်ခန်းစာ ၉ - နှစ်သက်မှု၊ စွမ်းရည်နှင့် အကြောင်းပြချက်', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', '0acadcb5-7db6-5d22-a4a8-45cdaaa1e79a', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u09_c01", "card_type": "grammar", "title_ja": "Noun が あります / わかります", "title_my": "ပိုင်ဆိုင်မှုနှင့် နားလည်မှုပြ ဝိဘတ် が", "grammar_pattern": "Noun が あります / わかります", "grammar_tag": "stative_verbs_arimasu_wakarimasu_ga", "body_my": "ပိုင်ဆိုင်ကြောင်း (あります - သက်မဲ့အရာ・အချိန်・ကိစ္စ) နှင့် နားလည်ကြောင်း (わかります) ပြောရာတွင် အရာဝတ္ထုနောက်၌ を မသုံးဘဲ が ကို သုံးရပါသည်။", "examples": [{"ja": "わたしは 時間(じかん)が あります。", "my": "ကျွန်တော့်မှာ အချိန် ရှိပါသည်။"}, {"ja": "わたしは 日本語(にほんご)が わかります。", "my": "ကျွန်တော် ဂျပန်စာ နားလည်ပါသည်။"}]}, {"id": "u09_c02", "card_type": "grammar", "title_ja": "Noun が 好き・嫌い・上手・下手です", "title_my": "နှစ်သက်မှုနှင့် ကျွမ်းကျင်မှုပြ が (သတိပြုရန်စည်းမျဉ်း)", "grammar_pattern": "Noun が 好(す)き / 嫌(きら)い / 上手(じょうず) / 下手(へた)です", "grammar_tag": "adjectives_of_preference_ability_ga", "body_my": "好き (ကြိုက်)၊ 嫌い (မုန်း)၊ 上手 (တော်)၊ 下手 (ညံ့) တို့သည် な-နာမဝိသေသနများ ဖြစ်ပြီး ၎င်းတို့၏ ဦးတည်ရာနာမ်နောက်တွင် が ကို သုံးရသည်။ သတိပြုရန်မှာ 上手です ကို မိမိနှင့် မိမိမိသားစုအတွက် မသုံးဘဲ သူတစ်ပါးကို ချီးကျူးရာတွင်သာ သုံးရသည်။", "examples": [{"ja": "わたしは イタリア料理(りょうり)が 好(す)きです。", "my": "ကျွန်တော် အီတလီဟင်းလျာကို ကြိုက်ပါသည်။"}, {"ja": "ミラーさんは 料理(りょうり)が 上手(じょうず)です。", "my": "မီလာစံသည် ဟင်းချက် တော်ပါသည်။"}]}, {"id": "u09_c03", "card_type": "grammar", "title_ja": "どんな Noun", "title_my": "ဘယ်လို အမျိုးအစားလဲဟု မေးခြင်း (どんな)", "grammar_pattern": "どんな Noun が 好(す)きですか", "grammar_tag": "interrogative_donna_noun_preference", "body_my": "အကြိုက်・ဝါသနာနှင့် ပတ်သက်၍ ဘယ်လိုအမျိုးအစားလဲဟု အသေးစိတ် မေးမြန်းလိုသောအခါ どんな + နာမ် ကို သုံးပါသည်။", "examples": [{"ja": "どんな スポーツが 好(す)きですか。— サッカーが 好(す)きです。", "my": "ဘယ်လို အားကစားမျိုး ကြိုက်သလဲ။ — ဘောလုံးကစားတာ ကြိုက်ပါသည်။"}]}, {"id": "u09_c04", "card_type": "grammar", "title_ja": "よく・だいたい・たくさん・少し・あまり・全然", "title_my": "အတိုင်းအတာနှင့် ပမာဏပြ ကြိယာဝိသေသနများ", "grammar_pattern": "Adverb + Verb / Adj", "grammar_tag": "adverbs_of_degree_and_quantity", "body_my": "よく (ကောင်းကောင်း) နှင့် だいたい (အတော်အသင့်) သည် အတိုင်းအတာကို ပြပြီး たくさん (အများကြီး) သည် ပမာဏကို ပြသည်။ 少し (နည်းနည်း)၊ あまり (သိပ်မ〜)၊ 全然 (လုံးဝမ〜) သည် နှစ်မျိုးလုံးအတွက် သုံးနိုင်သည်။ あまり နှင့် 全然 ကို အငြင်းဝါကျနှင့်သာ တွဲသုံးရသည်။", "examples": [{"ja": "英語(えいご)が よく わかります。", "my": "အင်္ဂလိပ်စာကို ကောင်းကောင်း နားလည်ပါသည်။"}, {"ja": "漢字(かんじ)が 全然(ぜんぜん) わかりません。", "my": "ခန်းဂျီးကို လုံးဝ နားမလည်ပါ။"}]}, {"id": "u09_c05", "card_type": "grammar", "title_ja": "Sentence1 から、Sentence2", "title_my": "အကြောင်းပြချက်ပြ စကားဆက် から", "grammar_pattern": "Reason から、Result / 〜からです", "grammar_tag": "causal_conjunction_kara", "body_my": "အကြောင်းပြချက်ဝါကျနောက်တွင် から (သောကြောင့်) ကို ထည့်၍ ရလဒ်ဝါကျနှင့် ဆက်နိုင်သည်။ どうして (ဘာကြောင့်လဲ) ဟု မေးလျှင် 〜からです ဖြင့် ဖြေရသည်။", "examples": [{"ja": "時間(じかん)が ありませんから、新聞(しんぶん)を 読(よ)みません。", "my": "အချိန်မရှိသောကြောင့် သတင်းစာ မဖတ်ပါ။"}, {"ja": "どうして 早(はや)く 帰(かえ)りますか。— 用事(ようじ)が ありますから。", "my": "ဘာကြောင့် စောစော ပြန်မှာလဲ။ — ကိစ္စရှိလို့ပါ။"}]}, {"id": "u09_c06", "card_type": "culture", "title_ja": "［〜は］ちょっと……", "title_my": "ယဉ်ကျေးစွာ သွယ်ဝိုက်ငြင်းပယ်ခြင်း", "grammar_pattern": "〜は ちょっと……", "grammar_tag": "soft_refusal_chotto", "body_my": "ဖိတ်ခေါ်မှုတစ်ခုကို いいえ、行きません ဟု တိုက်ရိုက်ငြင်းလျှင် ရိုင်းစိုင်းသကဲ့သို့ ဖြစ်တတ်သဖြင့် ဂျပန်လူမျိုးများသည် 〜は ちょっと…… ဟု အဆုံးသတ်မပြောဘဲ ယဉ်ကျေးစွာ ငြင်းပယ်လေ့ရှိသည်။", "examples": [{"ja": "日曜日(にちようび)は ちょっと……。また 今度(こんど) お願(ねが)いします。", "my": "တနင်္ဂနွေနေ့ကတော့ နည်းနည်း...။ နောက်တစ်ခေါက်ကျမှပဲ လုပ်ကြတာပေါ့နော်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ae01ce19-67d3-52fb-a420-720f4797089c', '417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', 1, 'multiple_choice', 'vocab', 'l9_vocab_wakaru',
  '「わかります」の意味はどれですか。', '「わかります」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["နားလည်သည်・သိသည်", "မေ့သည်", "မေးသည်", "ရေးသည်"]'::jsonb, 'နားလည်သည်・သိသည်', '「わかります」သည်「နားလည်သည်・သိသည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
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
values ('81e2d2bd-2f81-5506-8150-ee83154c1601', '417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', 2, 'multiple_choice', 'vocab', 'l9_vocab_jouzu',
  '「上手（じょうず）」の意味はどれですか。', '「上手（じょうず）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["တော်သော・ကျွမ်းကျင်သော", "ညံ့သော", "မုန်းသော", "ကြိုက်သော"]'::jsonb, 'တော်သော・ကျွမ်းကျင်သော', '「上手［な］」(じょうず) သည်「တော်သော・ကျွမ်းကျင်သော」ဖြစ်ပြီး ဆန့်ကျင်ဘက်မှာ「下手」(へた) ဖြစ်ပါသည်။', null, 'draft')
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
values ('538f2f2d-85b6-51a5-84cc-e6b155e4c2b8', '417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', 3, 'multiple_choice', 'vocab', 'l9_vocab_ryouri',
  '「料理」の読み方と意味はどれですか。', '「料理」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["りょうり (ဟင်းလျာ・ချက်ပြုတ်ခြင်း)", "のみもの (သောက်စရာ)", "おんがく (ဂီတ)", "やきゅう (ဘေ့စ်ဘော)"]'::jsonb, 'りょうり (ဟင်းလျာ・ချက်ပြုတ်ခြင်း)', '「料理」ကို「りょうり」ဟု ဖတ်ပြီး「ဟင်းလျာ・ချက်ပြုတ်ခြင်း」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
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
values ('ffe737b9-ce12-518b-8ffd-e28f88e72811', '417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', 4, 'multiple_choice', 'vocab', 'l9_vocab_komakai',
  '「細かいお金」の意味はどれですか。', '「細かいお金」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["အကြွေစေ့・ငွေအကြွေ", "ငွေစက္ကူအကြီး", "ပိုက်ဆံအိတ်", "ဘဏ်ကတ်"]'::jsonb, 'အကြွေစေ့・ငွေအကြွေ', '「細かいお金」(こまかいおかね) သည်「ငွေအကြွေ」ဖြစ်ပါသည်။', null, 'draft')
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
values ('ec9d98b0-e52a-59a0-992b-4ec66e07d380', '417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', 5, 'multiple_choice', 'vocab', 'l9_vocab_youji',
  '「用事」と「約束」の意味の組み合わせはどれですか。', '「用事」 နှင့် 「約束」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ကိစ္စ・ချိန်းဆိုမှု", "အချိန်・လက်မှတ်", "သီချင်း・ပန်းချီ", "အစားအစာ・သောက်စရာ"]'::jsonb, 'ကိစ္စ・ချိန်းဆိုမှု', '「用事」(ようじ) သည်「ကိစ္စ」ဖြစ်ပြီး「約束」(やくそく) သည်「ချိန်းဆိုမှု・ကတိ」ဖြစ်ပါသည်။', null, 'draft')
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
values ('122e5423-67dd-5d5c-8581-7662647b7999', '417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', 6, 'multiple_choice', 'vocab', 'l9_vocab_spouse',
  '「ご主人」と「奥さん」は誰の家族ですか。', '「ご主人」 နှင့် 「奥さん」 သည် မည်သူ၏ မိသားစုကို ခေါ်ဆိုသနည်း။', '["သူတစ်ပါး၏ ခင်ပွန်းနှင့် ဇနီး", "မိမိ၏ ခင်ပွန်းနှင့် ဇနီး", "သူတစ်ပါး၏ သားနှင့် သမီး", "မိမိ၏ အဖေနှင့် အမေ"]'::jsonb, 'သူတစ်ပါး၏ ခင်ပွန်းနှင့် ဇနီး', '「ご主人」သည် သူတစ်ပါး၏ ခင်ပွန်းဖြစ်ပြီး「奥さん」သည် သူတစ်ပါး၏ ဇနီးဖြစ်ပါသည်။ မိမိအတွက်မူ「主人・夫」နှင့်「妻・家内」ကို သုံးရပါသည်။', null, 'draft')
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
values ('e09bd9d1-0c72-5d7e-8369-b72a1f0ba4f4', '417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', 7, 'multiple_choice', 'vocab', 'l9_kanji_kanji',
  '「漢字」の読み方はどれですか。', '「漢字」 ၏ အသံထွက်မှာ အဘယ်နည်း။', '["かんじ", "ひらがな", "カタカナ", "ローマじ"]'::jsonb, 'かんじ', '「漢字」ကို「かんじ」ဟု ဖတ်ပါသည်။', null, 'draft')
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
values ('20de1e92-1692-5461-8a1e-8096926139d7', '417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', 8, 'multiple_choice', 'vocab', 'l9_kanji_sukoshi',
  '「少し」の読み方と意味はどれですか。', '「少し」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["すこし (နည်းနည်း)", "たくさん (အများကြီး)", "ぜんぜん (လုံးဝ)", "はやく (စောစော)"]'::jsonb, 'すこし (နည်းနည်း)', '「少し」ကို「すこし」(နည်းနည်း) ဟု ဖတ်ပါသည်။', null, 'draft')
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
values ('171fdf94-f607-5334-99fd-47d538343f01', '417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', 9, 'kanji_draw', 'vocab', 'l9_kanji_ue_jou',
  '「じょう（ず）」（တော်သော）၏ ပထမဆုံး ခန်ဂျိ「上」ကို ရေးဆွဲပါ။', '「上」(အပေါ်・တော်သော) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '上', '「上」သည် မျဉ်းတစ်ကြောင်းအပေါ်တွင် တည်ရှိနေပုံဖြစ်ပြီး ဒေါင်လိုက်မျဉ်းမှ စတင်ကာ ၃ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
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
values ('264a9de2-b343-5927-911e-f9f00f941835', '417ee9f5-99c5-5f1d-bf27-0f0ffd02188b', 10, 'kanji_draw', 'vocab', 'l9_kanji_ko',
  '「こ（ども）」（ကလေး）၏ ခန်ဂျိ「子」ကို ရေးဆွဲပါ။', '「子」(ကလေး) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '子', '「子」သည် ကလေးငယ် လက်နှစ်ဖက်ဆန့်ထားပုံဖြစ်ပြီး ၃ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('c6b0150e-f80c-5e92-a7af-33eed9db32f4', '0acadcb5-7db6-5d22-a4a8-45cdaaa1e79a', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('daa531ac-06fe-56d7-ad8a-088ebfc1c13a', 'c6b0150e-f80c-5e92-a7af-33eed9db32f4', 1, 'multiple_choice', 'grammar', 'l9_particle_ga_suki',
  'わたしは　スポーツ（　　　）　すきです。', '「ကျွန်တော် အားကစားကို ကြိုက်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["が", "を", "に", "で"]'::jsonb, 'が', '「好き・嫌い・上手・下手」တို့နှင့် တွဲသုံးသောအခါ ဦးတည်ရာနာမ်နောက်တွင်「が」ကို သုံးရပါသည်။', null, 'draft')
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
values ('f8fdf68f-4644-5c23-a469-be219ac5f02d', 'c6b0150e-f80c-5e92-a7af-33eed9db32f4', 2, 'multiple_choice', 'grammar', 'l9_particle_ga_wakaru',
  'ミラーさんは　日本語（　　　）　わかります。', '「မီလာစံ ဂျပန်စာ နားလည်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["が", "を", "へ", "と"]'::jsonb, 'が', '「わかります」နှင့်「あります」တို့သည်「が」ဝိဘတ်ကို ယူပါသည်။', null, 'draft')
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
values ('89f54ced-7eab-507e-8ab3-d70e7a8fd260', 'c6b0150e-f80c-5e92-a7af-33eed9db32f4', 3, 'multiple_choice', 'grammar', 'l9_modesty_jouzu',
  '自分のこと（မိမိအကြောင်း）を話すとき、どれを使いますか。', 'မိမိကိုယ်တိုင် ဂျပန်စာတော်ကြောင်း ယဉ်ကျေးစွာ ပြောလိုလျှင် မည်သည့်ဝါကျကို မသုံးသင့်သနည်း။', '["わたしは　日本語が　上手です", "わたしは　日本語が　少し　わかります", "わたしは　日本語が　下手です", "わたしは　日本語が　好きです"]'::jsonb, 'わたしは　日本語が　上手です', '「上手です」ကို သူတစ်ပါးကို ချီးကျူးရာတွင်သာ သုံးရပြီး မိမိကိုယ်တိုင်အတွက် မသုံးရပါ။', null, 'draft')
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
values ('154ba1b0-6092-5964-b749-da378e9da907', 'c6b0150e-f80c-5e92-a7af-33eed9db32f4', 4, 'multiple_choice', 'grammar', 'l9_donna_noun',
  '（　　　）　音楽が　好きですか。―　ジャズが　好きです。', '「ဘယ်လို ဂီတမျိုး ကြိုက်သလဲ」ဟု မေးလိုလျှင် ရွေးပါ။', '["どんな", "どう", "どれ", "なんの"]'::jsonb, 'どんな', 'အမျိုးအစား သို့မဟုတ် နှစ်သက်ရာပုံစံကို မေးလိုလျှင်「どんな + နာမ်」ကို သုံးပါသည်။', null, 'draft')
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
values ('0d225e4b-5e57-5133-a442-8dc51334a4f1', 'c6b0150e-f80c-5e92-a7af-33eed9db32f4', 5, 'fill_in_blank', 'grammar', 'l9_adverb_zenzen',
  'わたしは　英語が　（　　　）　わかりません。', '「ကျွန်တော် အင်္ဂလိပ်စာ လုံးဝ နားမလည်ပါ」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["ぜんぜん", "よく", "だいたい", "たくさん"]'::jsonb, 'ぜんぜん', '「わかりません」ကဲ့သို့ အငြင်းဝါကျတွင်「ぜんぜん」(လုံးဝ) ကို သုံးရပါသည်။', null, 'draft')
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
values ('5eb74f40-d72f-5c4d-b1ef-cf655fda115f', 'c6b0150e-f80c-5e92-a7af-33eed9db32f4', 6, 'multiple_choice', 'grammar', 'l9_adverb_amari_neg',
  'カリナさんは　時間が　あまり　（　　　）。', '「ခါရီနာစံမှာ အချိန် သိပ်မရှိပါ」ဟု ဖြစ်စေရန် ရွေးပါ။', '["ありません", "あります", "ありました", "よく　あります"]'::jsonb, 'ありません', '「あまり」သည် အငြင်းပုံစံ (ありません) နှင့်သာ တွဲသုံးရပါသည်။', null, 'draft')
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
values ('08cf47cd-e974-56d8-997b-9631ff988db6', 'c6b0150e-f80c-5e92-a7af-33eed9db32f4', 7, 'multiple_choice', 'grammar', 'l9_adverb_degree',
  'ワンさんは　漢字が　（　　　）　わかります。', '「ဝမ်စံသည် ခန်းဂျီးကို ကောင်းကောင်း နားလည်ပါသည်」ဟု ဖြစ်စေရန် ရွေးပါ။', '["よく", "たくさん", "あまり", "ぜんぜん"]'::jsonb, 'よく', '「わかります」၏ အတိုင်းအတာကို ဖော်ပြရာတွင်「よく」(ကောင်းကောင်း) သို့မဟုတ်「だいたい」ကို သုံးရပြီး「たくさん」ကို မသုံးရပါ။', null, 'draft')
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
values ('3dce3dfe-4da4-5bf9-8a16-f1726a20cdfe', 'c6b0150e-f80c-5e92-a7af-33eed9db32f4', 8, 'multiple_choice', 'grammar', 'l9_kara_reason',
  'あしたは　テストが　あります（　　　）、きょうは　早く　寝ます。', '「မနက်ဖြန် စာမေးပွဲရှိသောကြောင့် ယနေ့ စောစော အိပ်ပါမည်」ဟု ဆက်စပ်ပြောလိုလျှင် ရွေးပါ။', '["から", "が", "で", "と"]'::jsonb, 'から', 'အကြောင်းပြချက်ကို ဖော်ပြရာတွင်「〜から」ကို သုံးရပါသည်။', null, 'draft')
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
values ('083e9b79-c23e-5749-b501-f11b03fef7ae', 'c6b0150e-f80c-5e92-a7af-33eed9db32f4', 9, 'multiple_choice', 'grammar', 'l9_doushite',
  '（　　　）　きのう　会社を　休みましたか。―　頭が　痛かったですから。', '「ဘာကြောင့် မနေ့က ကုမ္ပဏီ ခွင့်ယူခဲ့သလဲ」ဟု မေးလိုလျှင် ရွေးပါ။', '["どうして", "どんな", "どちら", "いくら"]'::jsonb, 'どうして', 'အကြောင်းပြချက်ကို「ဘာကြောင့်လဲ」ဟု မေးလိုလျှင်「どうして」ကို သုံးရပါသည်။', null, 'draft')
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
values ('8471d37d-b3d2-51ff-9594-ab4ad0bf8035', 'c6b0150e-f80c-5e92-a7af-33eed9db32f4', 10, 'multiple_choice', 'grammar', 'l9_polite_refusal',
  '「土曜日は　一緒に　映画を　見ませんか。」に対する丁寧な断り方はどれですか。', '「စနေနေ့ကျရင် အတူတူ ရုပ်ရှင်သွားကြည့်ကြမလား」ဟူသော ဖိတ်ခေါ်မှုကို ယဉ်ကျေးစွာ ငြင်းပယ်ပုံမှာ အဘယ်နည်း။', '["すみません・土曜日は　ちょっと……", "いいえ・行きません", "土曜日は　嫌いです", "だめです"]'::jsonb, 'すみません・土曜日は　ちょっと……', 'ဂျပန်စကားတွင် တိုက်ရိုက်ငြင်းပယ်ခြင်းထက်「〜は ちょっと……」ဟု သွယ်ဝိုက်ငြင်းပယ်ခြင်းက ပိုမိုယဉ်ကျေးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('1c75941f-7dde-5b8f-a4eb-3d5e6df54465', '0acadcb5-7db6-5d22-a4a8-45cdaaa1e79a', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bbf179a7-53c9-5f35-ac6e-9adc628ea8df', '1c75941f-7dde-5b8f-a4eb-3d5e6df54465', 1, 'sentence_reorder', 'grammar', 'l9_suki',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော် ဂီတကို ကြိုက်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "音楽が", "好きです"]'::jsonb, 'わたしは 音楽が 好きです', '「わたしは」(ကျွန်တော်) +「音楽が」(ဂီတကို) +「好きです」(ကြိုက်ပါသည်) ဟု စီရပါမည်။', null, 'draft')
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
values ('fdf49f26-d5f9-515c-b76f-b340889187af', '1c75941f-7dde-5b8f-a4eb-3d5e6df54465', 2, 'sentence_reorder', 'grammar', 'l9_donna_pref',
  '次の言葉を正しく並べて文を作ってください。', '「ဘယ်လို အားကစားမျိုး ကြိုက်သလဲ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["どんな", "スポーツが", "好きですか"]'::jsonb, 'どんな スポーツが 好きですか', '「どんな スポーツが」(ဘယ်လိုအားကစားမျိုး) +「好きですか」(ကြိုက်သလဲ) ဟု စီရပါမည်။', null, 'draft')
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
values ('3322d7c3-4722-516a-a229-eba9c1a8f68c', '1c75941f-7dde-5b8f-a4eb-3d5e6df54465', 3, 'sentence_reorder', 'grammar', 'l9_adverb_sukoshi',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော် ဂျပန်စာကို နည်းနည်း နားလည်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "日本語が", "少し", "わかります"]'::jsonb, 'わたしは 日本語が 少し わかります', '「少し」ကို ကြိယာ「わかります」၏ ရှေ့တွင် ထားရပါမည်။', null, 'draft')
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
values ('f0189d8d-7646-5d99-9e89-7d80dda3205b', '1c75941f-7dde-5b8f-a4eb-3d5e6df54465', 4, 'sentence_reorder', 'grammar', 'l9_kara_clause',
  '次の言葉を正しく並べて文を作ってください。', '「အချိန်မရှိသောကြောင့် မသွားပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["時間が", "ありませんから", "行きません"]'::jsonb, '時間が ありませんから 行きません', 'အကြောင်းပြချက်「時間が ありませんから」နောက်တွင် ရလဒ်「行きません」လိုက်ရပါမည်။', null, 'draft')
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
values ('f32f027c-2196-5be3-b1e2-9d4cddb4caa5', '1c75941f-7dde-5b8f-a4eb-3d5e6df54465', 5, 'sentence_reorder', 'grammar', 'l9_doushite_q',
  '次の言葉を正しく並べて文を作ってください。', '「ဘာကြောင့် ဂျပန်စာကို လေ့လာနေသလဲ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["どうして", "日本語を", "勉強しますか"]'::jsonb, 'どうして 日本語を 勉強しますか', 'မေးခွန်းစကားလုံး「どうして」ကို ဝါကျအစတွင် ထား၍ မေးမြန်းရပါမည်။', null, 'draft')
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
values ('69f64ec3-f825-5db1-9f8b-78049bae7ae7', '1c75941f-7dde-5b8f-a4eb-3d5e6df54465', 6, 'multiple_choice', 'reading', 'l9_reading_concert',
  '「サントスさんは　クラシックが　好きです。来週　コンサートへ　行きます。」サントスさんは　何が　好きですか。', '「ဆန်တိုစံသည် ဂန္ထဝင်ဂီတကို ကြိုက်ပါသည်။ နောက်တစ်ပတ် တေးဂီတဖျော်ဖြေပွဲသို့ သွားပါမည်」ဟု ရေးထားသည်။ ဆန်တိုစံ ဘာကို ကြိုက်သလဲ။', '["ဂန္ထဝင်ဂီတ (クラシック)", "ဂျက်ဇ်ဂီတ", "ကာရာအိုကေ", "ဘေ့စ်ဘော"]'::jsonb, 'ဂန္ထဝင်ဂီတ (クラシック)', 'စာပိုဒ်တွင်「クラシックが 好きです」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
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
values ('8980c1dd-a5cb-50da-aa2d-05119470846c', '1c75941f-7dde-5b8f-a4eb-3d5e6df54465', 7, 'multiple_choice', 'reading', 'l9_reading_reason',
  '「きょうは　子どもの　誕生日ですから、早く　帰ります。」どうして　早く　帰りますか。', '「ယနေ့ ကလေး၏ မွေးနေ့ဖြစ်သောကြောင့် စောစော ပြန်ပါမည်」ဟု ရေးထားသည်။ ဘာကြောင့် စောစော ပြန်မှာလဲ။', '["ကလေး၏ မွေးနေ့ဖြစ်သောကြောင့်", "ကုမ္ပဏီကိစ္စ ရှိသောကြောင့်", "နေမကောင်းသောကြောင့်", "အချိန်မရှိသောကြောင့်"]'::jsonb, 'ကလေး၏ မွေးနေ့ဖြစ်သောကြောင့်', '「子どもの 誕生日ですから」ဟု အကြောင်းပြချက် ပေးထားပါသည်။', null, 'draft')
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
values ('c34198aa-7d9e-5865-94e3-c14858398440', '1c75941f-7dde-5b8f-a4eb-3d5e6df54465', 8, 'multiple_choice', 'reading', 'l9_reading_money',
  '「細かい　お金が　ありませんから、バスに　乗りません。」この人は　どうして　バスに　乗りませんか。', '「ငွေအကြွေ မရှိသောကြောင့် ဘတ်စ်ကား မစီးပါ」ဟု ရေးထားသည်။ ဤသူ ဘာကြောင့် ဘတ်စ်ကား မစီးသလဲ။', '["ငွေအကြွေ မရှိသောကြောင့်", "အချိန်မရှိသောကြောင့်", "လက်မှတ် မရှိသောကြောင့်", "ဘတ်စ်ကား မကြိုက်သောကြောင့်"]'::jsonb, 'ငွေအကြွေ မရှိသောကြောင့်', '「細かい お金が ありませんから」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('bdffdd80-ff8c-5036-b81c-e8ba2387b530', '0acadcb5-7db6-5d22-a4a8-45cdaaa1e79a', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('533d04fb-c89f-5315-9ad6-203fa0d08108', 'bdffdd80-ff8c-5036-b81c-e8ba2387b530', 1, 'listening', 'listening', 'l9_listening_food',
  '音声を聞いて、正しい答えを選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော အဖြေကို ရွေးပါ။', '["ဂျပန်ဟင်းလျာကို ကြိုက်ပြီး ငါးစိမ်းကို မကြိုက်ပါ", "ဂျပန်ဟင်းလျာကို မကြိုက်ပါ", "ငါးစိမ်းကို အလွန်ကြိုက်ပါသည်", "ဟင်းချက်ခြင်းကို မကြိုက်ပါ"]'::jsonb, 'ဂျပန်ဟင်းလျာကို ကြိုက်ပြီး ငါးစိမ်းကို မကြိုက်ပါ', 'အသံဖိုင်တွင်「日本料理は 好きですが、さしみは 嫌いです」ဟု ပြောထားပါသည်။', 'u09_l04_q01.mp3', 'draft')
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
values ('44dbca40-eac6-5f70-932d-f4c08fbf76f3', 'bdffdd80-ff8c-5036-b81c-e8ba2387b530', 2, 'listening', 'listening', 'l9_listening_ability',
  '音声を聞いて、ミラーさんは何が上手か選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး မီလာစံ ဘာတော်သလဲ ရွေးပါ။', '["ပန်းချီဆွဲခြင်း", "သီချင်းဆိုခြင်း", "အကကခြင်း", "ဟင်းချက်ခြင်း"]'::jsonb, 'ပန်းချီဆွဲခြင်း', 'အသံဖိုင်တွင်「ミラーさんは 絵が 上手です」ဟု ပြောထားပါသည်။', 'u09_l04_q02.mp3', 'draft')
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
values ('b3943180-7569-55b9-918c-626b382ab447', 'bdffdd80-ff8c-5036-b81c-e8ba2387b530', 3, 'listening', 'listening', 'l9_listening_kanji',
  '音声を聞いて、正しい答えを選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော အဖြေကို ရွေးပါ။', '["ဟိရဂန နားလည်သော်လည်း ခန်းဂျီး လုံးဝ နားမလည်ပါ", "ဟိရဂနနှင့် ခန်းဂျီး နှစ်မျိုးလုံး ကောင်းကောင်း နားလည်သည်", "ခန်းဂျီး ကောင်းကောင်း နားလည်သည်", "ဟိရဂန လုံးဝ နားမလည်ပါ"]'::jsonb, 'ဟိရဂန နားလည်သော်လည်း ခန်းဂျီး လုံးဝ နားမလည်ပါ', 'အသံဖိုင်တွင်「ひらがなは わかりますが、漢字は 全然 わかりません」ဟု ပြောထားပါသည်။', 'u09_l04_q03.mp3', 'draft')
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
values ('e710c018-9779-532b-8171-a2ff64b818a0', 'bdffdd80-ff8c-5036-b81c-e8ba2387b530', 4, 'listening', 'listening', 'l9_listening_reason',
  '音声を聞いて、どうして映画を見に行かないか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဘာကြောင့် ရုပ်ရှင်သွားမကြည့်သလဲ ရွေးပါ။', '["အလုပ်ကိစ္စ ရှိသောကြောင့်", "ပိုက်ဆံ မရှိသောကြောင့်", "ရုပ်ရှင် မကြိုက်သောကြောင့်", "နေမကောင်းသောကြောင့်"]'::jsonb, 'အလုပ်ကိစ္စ ရှိသောကြောင့်', 'အသံဖိုင်တွင်「用事が ありますから」ဟု ဖြေထားပါသည်။', 'u09_l04_q04.mp3', 'draft')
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
values ('77eef857-9576-5704-ad25-0d0722fd0fab', 'bdffdd80-ff8c-5036-b81c-e8ba2387b530', 5, 'listening', 'listening', 'l9_listening_concert',
  '音声を聞いて、二人はいつコンサートへ行きますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နှစ်ဦးသား ဘယ်တော့ ဖျော်ဖြေပွဲ သွားမလဲ ရွေးပါ။', '["နောက်တစ်ခေါက်မှ သွားမည် (ယနေ့ မသွားပါ)", "ယနေ့ ညနေ သွားမည်", "မနက်ဖြန် သွားမည်", "သွားပြီးပြီ"]'::jsonb, 'နောက်တစ်ခေါက်မှ သွားမည် (ယနေ့ မသွားပါ)', 'အသံဖိုင်တွင်「ちょっと……また 今度 お願いします」ဟု ယဉ်ကျေးစွာ ငြင်းဆိုထားပါသည်။', 'u09_l04_q05.mp3', 'draft')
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
values ('616db49f-7499-5209-9225-b935436494ca', 'bdffdd80-ff8c-5036-b81c-e8ba2387b530', 6, 'listening', 'listening', 'l9_listening_sport',
  '音声を聞いて、ワンさんはどんなスポーツが好きか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဝမ်စံ ဘယ်လိုအားကစားမျိုး ကြိုက်သလဲ ရွေးပါ။', '["ဘေ့စ်ဘော", "ဘောလုံး", "ရေကူး", "တင်းနစ်"]'::jsonb, 'ဘေ့စ်ဘော', 'အသံဖိုင်တွင်「野球が 好きです」ဟု ဖြေထားပါသည်။', 'u09_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;