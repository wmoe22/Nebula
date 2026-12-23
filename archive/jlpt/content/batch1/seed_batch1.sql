-- Idempotent seed generated from batch1
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('fea85beb-dec2-5640-bfbc-239b0ffe7745', 'N5', 1, '第1課：自己紹介と所属', 'သင်ခန်းစာ ၁ - မိတ်ဆက်ခြင်းနှင့် အလုပ်အကိုင်', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('ffc58e43-4440-5930-8246-f4e4d88d6aa0', 'fea85beb-dec2-5640-bfbc-239b0ffe7745', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u01_c01", "card_type": "grammar", "title_ja": "Noun1 は Noun2 です", "title_my": "နာမ် ၁ သည် နာမ် ၂ ဖြစ်သည် (အဟုတ်ဝါကျ)", "grammar_pattern": "Noun1 は Noun2 です", "grammar_tag": "noun_copula_affirmative", "body_my": "ဂျပန်ဘာသာနှင့် မြန်မာဘာသာသည် ဝါကျတည်ဆောက်ပုံ (SOV) တူညီသည်။ は (wa ဟုဖတ်သည်) သည် ဝါကျ၏ အဓိကအကြောင်းအရာ (Topic) ကို ပြသော ဝိဘတ်ဖြစ်ပြီး です သည် ယဉ်ကျေးသော အဆုံးသတ်စကားဖြစ်သည်။", "examples": [{"ja": "私(わたし)は ミャンマー人(じん)です。", "my": "ကျွန်တော်/ကျွန်မသည် မြန်မာလူမျိုး ဖြစ်ပါသည်။"}, {"ja": "ミンスーさんは 会社員(かいしゃいん)です。", "my": "မင်းသူသည် ကုမ္ပဏီဝန်ထမ်း ဖြစ်ပါသည်။"}]}, {"id": "u01_c02", "card_type": "grammar", "title_ja": "Noun1 は Noun2 じゃありません", "title_my": "မဟုတ်ကြောင်း ငြင်းဆိုခြင်း (အငြင်းဝါကျ)", "grammar_pattern": "Noun1 は Noun2 じゃ（では）ありません", "grammar_tag": "noun_copula_negative", "body_my": "です နေရာတွင် じゃありません ကို အစားထိုးခြင်းဖြင့် မဟုတ်ကြောင်း ငြင်းဆိုနိုင်သည်။ နေ့စဉ်စကားပြောတွင် じゃありません ကို သုံးပြီး တရားဝင်စာနှင့် မိန့်ခွန်းများတွင် ではありません ကို သုံးသည်။", "examples": [{"ja": "私(わたし)は 学生(がくせい)じゃありません。", "my": "ကျွန်တော်/ကျွန်မသည် ကျောင်းသား မဟုတ်ပါ။"}, {"ja": "佐藤(さとう)さんは 医者(いしゃ)ではありません。", "my": "ဆာတိုးသည် ဆရာဝန် မဟုတ်ပါ။"}]}, {"id": "u01_c03", "card_type": "grammar", "title_ja": "Sentence か", "title_my": "မေးခွန်းဝါကျ ဖွဲ့စည်းခြင်း", "grammar_pattern": "Sentence か", "grammar_tag": "question_particle_ka", "body_my": "ဝါကျအဆုံးတွင် か ကို ထည့်ရုံဖြင့် မေးခွန်းဝါကျ ဖြစ်သွားသည်။ မြန်မာလို ဝါကျအဆုံးတွင် ''လား'' / ''လဲ'' ထည့်သကဲ့သို့ စကားလုံးအစီအစဉ် ပြောင်းရန် မလိုပါ။", "examples": [{"ja": "あなたも 銀行員(ぎんこういん)ですか。", "my": "သင်လည်း ဘဏ်ဝန်ထမ်း ဖြစ်ပါသလား။"}, {"ja": "あの方(かた)は だれですか。", "my": "ဟိုပုဂ္ဂိုလ်သည် မည်သူ ဖြစ်ပါသနည်း။"}]}, {"id": "u01_c04", "card_type": "grammar", "title_ja": "Noun も / Noun1 の Noun2", "title_my": "も (လည်း) နှင့် の (ရဲ့ / အဖွဲ့အစည်း)", "grammar_pattern": "Noun も / Noun1 の Noun2", "grammar_tag": "inclusive_particle_mo", "body_my": "ရှေ့ဝါကျနှင့် အခြေအနေတူညီကြောင်း ပြလိုလျှင် は နေရာတွင် も (လည်း) ကို အစားထိုးသည်။ အဖွဲ့အစည်း သို့မဟုတ် တက္ကသိုလ်နှင့် လူကို တွဲဖက်ပြလိုလျှင် の (ရဲ့ / မှ) ဖြင့် ဆက်ပေးရသည်။", "examples": [{"ja": "スースーさんも 留学生(りゅうがくせい)です。", "my": "စုစုသည်လည်း နိုင်ငံခြားပညာတော်သင် ဖြစ်ပါသည်။"}, {"ja": "タナカさんは さくら大学(だいがく)の 教師(きょうし)です。", "my": "တာနာကာသည် ဆာကူရာတက္ကသိုလ်မှ ဆရာ ဖြစ်ပါသည်။"}]}, {"id": "u01_c05", "card_type": "tip", "title_ja": "〜さん・〜ちゃん・先生・教師", "title_my": "ယဉ်ကျေးမှုစည်းမျဉ်းများနှင့် အသုံးများသော အမှားများ", "grammar_pattern": "〜さん / 〜ちゃん", "grammar_tag": "honorific_suffixes_san_chan", "body_my": "၁။ မိမိနာမည်နောက်တွင် 〜さん ကို ဘယ်တော့မှ မထည့်ရပါ။ ၂။ မိမိအလုပ်အကိုင်ကို ပြောလျှင် 先生 ဟု မသုံးဘဲ 教師 ဟု သုံးရသည်။ ၃။ တစ်ဖက်လူ၏ နာမည်ကို သိပြီးနောက် あなた ဟု ခေါ်မည့်အစား နာမည် + さん ဟု ခေါ်ခြင်းက ပိုယဉ်ကျေးသည်။", "examples": [{"ja": "私(わたし)は 教師(きょうし)です。", "my": "ကျွန်တော်/ကျွန်မသည် ကျောင်းဆရာ ဖြစ်ပါသည်။"}, {"ja": "ヤンさんは ２２歳(さい)です。", "my": "ယန်သည် အသက် ၂၂ နှစ် ဖြစ်ပါသည်။"}]}, {"id": "u01_c06", "card_type": "vocab_summary", "title_ja": "第1課の漢字・基本語彙", "title_my": "သင်ခန်းစာ ၁ အခြေခံ ခန်းဂျီးနှင့် ဝေါဟာရများ", "body_my": "မိတ်ဆက်စကားပြောဆိုရာတွင် မဖြစ်မနေ သိထားရမည့် အဓိက စကားလုံးများနှင့် ခန်းဂျီးဖတ်နည်းများကို လေ့လာပါ။", "items": [{"ja": "私", "reading": "わたし", "my": "ကျွန်ုပ်၊ ကျွန်တော်/ကျွန်မ"}, {"ja": "学生", "reading": "がくせい", "my": "ကျောင်းသား/ကျောင်းသူ"}, {"ja": "会社員", "reading": "かいしゃいん", "my": "ကုမ္ပဏီဝန်ထမ်း"}, {"ja": "銀行員", "reading": "ぎんこういん", "my": "ဘဏ်ဝန်ထမ်း"}, {"ja": "医者", "reading": "いしゃ", "my": "ဆရာဝန်"}, {"ja": "研究者", "reading": "けんきゅうしゃ", "my": "သုတေသနပညာရှင်"}, {"ja": "大学", "reading": "だいがく", "my": "တက္ကသိုလ်"}, {"ja": "病院", "reading": "びょういん", "my": "ဆေးရုံ"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d4d663db-e13c-5685-bebf-4b13183d84be', 'ffc58e43-4440-5930-8246-f4e4d88d6aa0', 1, 'multiple_choice', 'vocab', 'vocab_student',
  '学生(がくせい)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ကျောင်းသား/ကျောင်းသူ", "ကုမ္ပဏီဝန်ထမ်း", "ဆရာဝန်", "ဘဏ်ဝန်ထမ်း"]'::jsonb, 'ကျောင်းသား/ကျောင်းသူ', '学生 (がくせい) သည် ကျောင်းသား/ကျောင်းသူ ဟု အဓိပ္ပာယ်ရသည်။', null, 'draft')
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
values ('77a9b79f-f96c-5dd9-8aa0-4f72692515fd', 'ffc58e43-4440-5930-8246-f4e4d88d6aa0', 2, 'multiple_choice', 'vocab', 'vocab_company_employee',
  '会社員(かいしゃいん)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ကုမ္ပဏီဝန်ထမ်း", "သုတေသနပညာရှင်", "တက္ကသိုလ်", "ဆေးရုံ"]'::jsonb, 'ကုမ္ပဏီဝန်ထမ်း', '会社員 (かいしゃいん) သည် ကုမ္ပဏီဝန်ထမ်း ဖြစ်သည်။', null, 'draft')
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
values ('f4f07f36-3e3d-52ec-99c9-a46d3594f90f', 'ffc58e43-4440-5930-8246-f4e4d88d6aa0', 3, 'multiple_choice', 'vocab', 'vocab_kanji_doctor',
  '医者', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["いしゃ", "きょうし", "けんきゅうしゃ", "ぎんこういん"]'::jsonb, 'いしゃ', '医者 ကို いしゃ (ဆရာဝန်) ဟု ဖတ်သည်။', null, 'draft')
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
values ('3fe005eb-699f-5776-ba86-905081b206b1', 'ffc58e43-4440-5930-8246-f4e4d88d6aa0', 4, 'multiple_choice', 'vocab', 'vocab_kanji_university',
  '大学', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["だいがく", "びょういん", "かいしゃ", "にほん"]'::jsonb, 'だいがく', '大学 ကို だいがく (တက္ကသိုလ်) ဟု ဖတ်သည်။', null, 'draft')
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
values ('805617d3-e7df-534e-b617-ba2be30b24e5', 'ffc58e43-4440-5930-8246-f4e4d88d6aa0', 5, 'multiple_choice', 'vocab', 'vocab_kanji_hospital',
  '病院', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["びょういん", "だいがく", "ぎんこう", "がくせい"]'::jsonb, 'びょういん', '病院 ကို びょういん (ဆေးရုံ) ဟု ဖတ်သည်။', null, 'draft')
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
values ('8643a7d2-55cd-52aa-a07e-32cc11beeeb5', 'ffc58e43-4440-5930-8246-f4e4d88d6aa0', 6, 'multiple_choice', 'vocab', 'vocab_teacher_self',
  'ကျောင်းဆရာ (မိမိအလုပ်အကိုင်ပြောရာတွင်)', 'မြန်မာအဓိပ္ပာယ်နှင့် ကိုက်ညီသော ဂျပန်စကားလုံးကို ရွေးပါ။', '["教師(きょうし)", "先生(せんせい)", "医者(いしゃ)", "社員(しゃいん)"]'::jsonb, '教師(きょうし)', 'မိမိကိုယ်တိုင် ဆရာဖြစ်ကြောင်း ပြောရာတွင် 先生 ဟု မသုံးဘဲ 教師 ဟု သုံးရသည်။', null, 'draft')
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
values ('83788267-2c90-579d-b447-57495d147226', 'ffc58e43-4440-5930-8246-f4e4d88d6aa0', 7, 'multiple_choice', 'vocab', 'vocab_greeting_first',
  '初めまして(はじめまして)', 'အောက်ပါနှုတ်ဆက်စကား၏ အဓိပ္ပာယ်ကို ရွေးပါ။', '["တွေ့ရတာဝမ်းသာပါတယ်", "တစ်ဆိတ်လောက်", "ဟုတ်ကဲ့", "ဟင့်အင်း"]'::jsonb, 'တွေ့ရတာဝမ်းသာပါတယ်', '初めまして သည် ပထမဆုံးတွေ့ဆုံချိန်တွင် နှုတ်ဆက်သော စကားဖြစ်သည်။', null, 'draft')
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
values ('36d9e386-dfc3-5fb2-bfa0-362856787765', 'ffc58e43-4440-5930-8246-f4e4d88d6aa0', 8, 'multiple_choice', 'vocab', 'vocab_question_who',
  'だれ（どなた）', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ဘယ်သူ (ဘယ်ပုဂ္ဂိုလ်)", "ဘယ်နှနှစ်", "ဘယ်နိုင်ငံ", "ဘာလဲ"]'::jsonb, 'ဘယ်သူ (ဘယ်ပုဂ္ဂိုလ်)', 'だれ သည် ဘယ်သူ ဖြစ်ပြီး どなた သည် ယဉ်ကျေးသော အသုံးဖြစ်သည်။', null, 'draft')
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
values ('de3e5b34-7d88-5477-883f-912592477a9d', 'ffc58e43-4440-5930-8246-f4e4d88d6aa0', 9, 'multiple_choice', 'vocab', 'vocab_question_age',
  '何歳(なんさい)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ဘယ်နှနှစ်လဲ", "ဘယ်သူလဲ", "ဘယ်ကလာတာလဲ", "နာမည်ဘယ်လိုခေါ်လဲ"]'::jsonb, 'ဘယ်နှနှစ်လဲ', '何歳 (なんさい) သည် အသက်မေးရာတွင် သုံးသည်။', null, 'draft')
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
values ('066e8927-b4c5-5663-ad60-28e2cc041eea', 'ffc58e43-4440-5930-8246-f4e4d88d6aa0', 10, 'multiple_choice', 'vocab', 'vocab_country_japan',
  '日本(にほん)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ဂျပန်", "တရုတ်", "ကိုရီးယား", "ထိုင်း"]'::jsonb, 'ဂျပန်', '日本 (にほん) သည် ဂျပန်နိုင်ငံ ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('d38ffb0a-747c-5208-9202-b8e848524637', 'fea85beb-dec2-5640-bfbc-239b0ffe7745', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('adba5dc6-dcc3-5270-afb9-1c0f5482f18c', 'd38ffb0a-747c-5208-9202-b8e848524637', 1, 'fill_in_blank', 'grammar', 'noun_copula_affirmative',
  '私(わたし)___ ミャンマー人(じん)です。', 'ကွက်လပ်တွင် မှန်ကန်သော ဝိဘတ်ကို ဖြည့်ပါ။', '["は", "を", "に", "へ"]'::jsonb, 'は', 'ဝါကျ၏ အဓိကအကြောင်းအရာ (Topic) ကို ပြရန် は (wa) ကို သုံးသည်။', null, 'draft')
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
values ('5a8aa56e-c4db-5db4-abff-da000acbb232', 'd38ffb0a-747c-5208-9202-b8e848524637', 2, 'fill_in_blank', 'grammar', 'noun_copula_negative',
  '私(わたし)は 医者(いしゃ) ___。', 'ကျွန်တော်/ကျွန်မသည် ဆရာဝန် မဟုတ်ပါ ဟု ဖြည့်ပါ။', '["じゃありません", "です", "ですか", "もです"]'::jsonb, 'じゃありません', 'နာမ်ဝါကျကို ငြင်းဆိုရန် じゃありません (သို့မဟုတ် ではありません) ကို သုံးသည်။', null, 'draft')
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
values ('b12172dd-0fa2-5102-9442-1b439256f756', 'd38ffb0a-747c-5208-9202-b8e848524637', 3, 'fill_in_blank', 'grammar', 'question_particle_ka',
  'あなたも 会社員(かいしゃいん)です___。', 'မေးခွန်းဝါကျဖြစ်အောင် ကွက်လပ်ဖြည့်ပါ။', '["か", "は", "の", "も"]'::jsonb, 'か', 'ဝါကျအဆုံးတွင် か ကို ထည့်ခြင်းဖြင့် မေးခွန်းဝါကျ ဖြစ်လာသည်။', null, 'draft')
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
values ('6290fd0a-3c66-5f61-a856-f2f198e1146c', 'd38ffb0a-747c-5208-9202-b8e848524637', 4, 'fill_in_blank', 'grammar', 'inclusive_particle_mo',
  'ミンスーさんは 学生(がくせい)です。ヤンさん___ 学生(がくせい)です。', 'ယန်သည်လည်း ကျောင်းသားဖြစ်သည် ဟု ဖြည့်ပါ။', '["も", "は", "の", "か"]'::jsonb, 'も', 'ရှေ့ဝါကျနှင့် တူညီကြောင်း ပြလိုလျှင် は နေရာတွင် も (လည်း) ကို သုံးသည်။', null, 'draft')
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
values ('067b745d-7e6d-519c-a8d5-e8bf8c5865c0', 'd38ffb0a-747c-5208-9202-b8e848524637', 5, 'fill_in_blank', 'grammar', 'noun_modifier_no_affiliation',
  'タナカさんは さくら銀行(ぎんこう)___ 社員(しゃいん)です。', 'အဖွဲ့အစည်းကို တွဲဖက်ပြရန် ကွက်လပ်ဖြည့်ပါ။', '["の", "は", "も", "か"]'::jsonb, 'の', 'အဖွဲ့အစည်း (さくら銀行) နှင့် လူ (社員) ကို ဆက်ရန် の ကို သုံးသည်။', null, 'draft')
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
values ('c49f9b53-4282-5806-a4a5-d3d1ad821e4d', 'd38ffb0a-747c-5208-9202-b8e848524637', 6, 'multiple_choice', 'grammar', 'honorific_suffixes_san_chan',
  'မိမိကိုယ်တိုင် မိတ်ဆက်ရာတွင် မှန်ကန်သော ဝါကျကို ရွေးပါ။', 'ယဉ်ကျေးမှုစည်းမျဉ်းအရ မှန်ကန်သော ဝါကျကို ရွေးပါ။', '["私(わたし)は チョーです。", "私(わたし)は チョーさんです。", "私(わたし)は チョーちゃんです。", "チョーさんは 私(わたし)です。"]'::jsonb, '私(わたし)は チョーです。', 'မိမိနာမည်နောက်တွင် 〜さん သို့မဟုတ် 〜ちゃん ကို မထည့်ရပါ။', null, 'draft')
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
values ('32f5a693-d4ab-5462-8756-a1e72ddc37d4', 'd38ffb0a-747c-5208-9202-b8e848524637', 7, 'multiple_choice', 'grammar', 'noun_copula_affirmative',
  'မိမိသည် ကျောင်းဆရာဖြစ်ကြောင်း ပြောလိုလျှင် မည်သို့ပြောမည်နည်း။', 'မှန်ကန်သော ဂျပန်ဝါကျကို ရွေးပါ။', '["私(わたし)は 教師(きょうし)です。", "私(わたし)は 先生(せんせい)です。", "私(わたし)は 教師(きょうし)さんです。", "私(わたし)も 先生(せんせい)ですか。"]'::jsonb, '私(わたし)は 教師(きょうし)です。', 'မိမိအလုပ်အကိုင်ကို ပြောရာတွင် 先生 ဟု မသုံးဘဲ 教師 ဟု သုံးရသည်။', null, 'draft')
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
values ('5fd481de-dfac-5909-b3ef-65fe70c795de', 'd38ffb0a-747c-5208-9202-b8e848524637', 8, 'fill_in_blank', 'grammar', 'question_particle_ka',
  'あの方(かた)は ___ ですか。', 'ဟိုပုဂ္ဂိုလ်က ဘယ်သူလဲ ဟု မေးရန် ကွက်လပ်ဖြည့်ပါ။', '["どなた", "何歳(なんさい)", "どれ", "どちら"]'::jsonb, 'どなた', 'あの方(かた) သည် ယဉ်ကျေးသော အသုံးဖြစ်သောကြောင့် အမေးစကားလုံးကိုလည်း どなた ဟု တွဲသုံးသည်။', null, 'draft')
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
values ('e9f152ca-dc2a-5dd2-823d-f6f8c039ed1f', 'd38ffb0a-747c-5208-9202-b8e848524637', 9, 'multiple_choice', 'grammar', 'noun_copula_negative',
  'တရားဝင်မိန့်ခွန်းနှင့် စာအရေးအသားတွင် သုံးသော အငြင်းပုံစံကို ရွေးပါ။', 'စာအရေးအသားသုံး အငြင်းပုံစံကို ရွေးပါ။', '["ではありません", "じゃありません", "ですか", "もです"]'::jsonb, 'ではありません', 'じゃありません သည် စကားပြောပုံစံဖြစ်ပြီး ではありません သည် တရားဝင်စာနှင့် မိန့်ခွန်းသုံးပုံစံ ဖြစ်သည်။', null, 'draft')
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
values ('3ddd35b9-11fa-5b56-8e36-2d6ecb8476b6', 'd38ffb0a-747c-5208-9202-b8e848524637', 10, 'fill_in_blank', 'grammar', 'noun_modifier_no_affiliation',
  '私(わたし)は タイ___ 来(き)ました。', 'ကျွန်တော်/ကျွန်မ ထိုင်းနိုင်ငံမှ လာပါတယ် ဟု ဖြည့်ပါ။', '["から", "の", "は", "を"]'::jsonb, 'から', 'မူရင်းလာရာနိုင်ငံကို ပြရန် 〜から来ました ဟု သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('9acc1a54-0211-5a32-8fdf-88c9b3deb450', 'fea85beb-dec2-5640-bfbc-239b0ffe7745', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('fad4ff95-c5fd-51a2-9824-6616bb12038a', '9acc1a54-0211-5a32-8fdf-88c9b3deb450', 1, 'sentence_reorder', 'grammar', 'noun_copula_affirmative',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ကျွန်တော်သည် ဘဏ်ဝန်ထမ်း ဖြစ်ပါသည်)', '["銀行員(ぎんこういん)", "です", "私(わたし)", "は"]'::jsonb, '私(わたし) は 銀行員(ぎんこういん) です', 'Topic (私) နောက်တွင် は ထားပြီး ဘဏ်ဝန်ထမ်း (銀行員) နှင့် です ဖြင့် အဆုံးသတ်သည်။', null, 'draft')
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
values ('0621eb1f-594c-5d3a-9fcc-0c9459fba78d', '9acc1a54-0211-5a32-8fdf-88c9b3deb450', 2, 'sentence_reorder', 'grammar', 'noun_copula_negative',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (မင်းသူသည် ဆရာဝန် မဟုတ်ပါ)', '["医者(いしゃ)", "じゃありません", "ミンスーさん", "は"]'::jsonb, 'ミンスーさん は 医者(いしゃ) じゃありません', 'Topic (ミンスーさん) + は + နာမ် (医者) + じゃありません အစီအစဉ်အတိုင်း စီရသည်။', null, 'draft')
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
values ('9bf1f8de-4217-573a-a211-e2da0ad3f5f9', '9acc1a54-0211-5a32-8fdf-88c9b3deb450', 3, 'sentence_reorder', 'grammar', 'question_particle_ka',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (သင်လည်း ကျောင်းသား ဖြစ်ပါသလား)', '["学生(がくせい)", "あなた", "も", "ですか"]'::jsonb, 'あなた も 学生(がくせい) ですか', 'あなた + も (လည်း) + 学生 + ですか ဖြစ်သည်။', null, 'draft')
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
values ('21fbc53f-2933-530e-a8d3-647ec8ee2731', '9acc1a54-0211-5a32-8fdf-88c9b3deb450', 4, 'sentence_reorder', 'grammar', 'noun_modifier_no_affiliation',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ကျွန်မသည် ရန်ကုန်တက္ကသိုလ်မှ ကျောင်းသူဖြစ်ပါသည်)', '["ヤンゴン大学(だいがく)の", "私(わたし)は", "です", "学生(がくせい)"]'::jsonb, '私(わたし)は ヤンゴン大学(だいがく)の 学生(がくせい) です', 'တက္ကသိုလ်အမည် + の + ကျောင်းသား (学生) + です ဟု စီရသည်။', null, 'draft')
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
values ('5e6ecab6-13b4-5d30-8ee1-6e11fc8eff16', '9acc1a54-0211-5a32-8fdf-88c9b3deb450', 5, 'sentence_reorder', 'grammar', 'question_particle_ka',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (ဟိုပုဂ္ဂိုလ်သည် မည်သူ ဖြစ်ပါသနည်း)', '["どなた", "ですか", "あの方(かた)", "は"]'::jsonb, 'あの方(かた) は どなた ですか', 'မေးခွန်းဝါကျဖြစ်သော်လည်း ဂျပန်ဝါကျအစီအစဉ် မပြောင်းဘဲ どなた ကို Predicate နေရာတွင် ထားသည်။', null, 'draft')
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
values ('41d66b2b-ef57-5d9e-a82d-f1543459c1d9', '9acc1a54-0211-5a32-8fdf-88c9b3deb450', 6, 'multiple_choice', 'reading', 'noun_modifier_no_affiliation',
  '初めまして。私(わたし)は リンです。ヤンゴンから 来(き)ました。さくら病院(びょういん)の 医者(いしゃ)です。', 'စာပိုဒ်ကို ဖတ်ပြီး မေးခွန်းကို ဖြေပါ။ လင်းသည် မည်သည့်နေရာမှ အလုပ်လုပ်သနည်း။', '["ဆာကူရာဆေးရုံ", "ဆာကူရာတက္ကသိုလ်", "ရန်ကုန်ဘဏ်", "တိုကျိုကုမ္ပဏီ"]'::jsonb, 'ဆာကူရာဆေးရုံ', 'さくら病院(びょういん)の 医者(いしゃ)です ဟု ဖော်ပြထားသောကြောင့် ဆာကူရာဆေးရုံ ဖြစ်သည်။', null, 'draft')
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
values ('2e654a6a-ec36-5628-b863-21017d768293', '9acc1a54-0211-5a32-8fdf-88c9b3deb450', 7, 'multiple_choice', 'reading', 'inclusive_particle_mo',
  'タナカさんは 会社員(かいしゃいん)です。サトウさんも 会社員(かいしゃいん)です。ヤマダさんは 銀行員(ぎんこういん)です。', 'စာပိုဒ်ကို ဖတ်ပြီး မှန်ကန်သော အချက်ကို ရွေးပါ။', '["ဆာတိုးသည် ကုမ္ပဏီဝန်ထမ်း ဖြစ်သည်။", "ယာမာဒါသည် ကုမ္ပဏီဝန်ထမ်း ဖြစ်သည်။", "တာနာကာသည် ဘဏ်ဝန်ထမ်း ဖြစ်သည်။", "သုံးယောက်စလုံး ကျောင်းသား ဖြစ်သည်။"]'::jsonb, 'ဆာတိုးသည် ကုမ္ပဏီဝန်ထမ်း ဖြစ်သည်။', 'サトウさんも 会社員です ဟု ဖော်ပြထားသောကြောင့် ဆာတိုးသည်လည်း ကုမ္ပဏီဝန်ထမ်း ဖြစ်သည်။', null, 'draft')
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
values ('dc393e96-0e0c-56a0-bb19-f6064292d7a2', '9acc1a54-0211-5a32-8fdf-88c9b3deb450', 8, 'multiple_choice', 'reading', 'noun_copula_negative',
  '私(わたし)は スースーです。20歳(さい)です。学生(がくせい)じゃありません。銀行員(ぎんこういん)です。', 'စာပိုဒ်အရ စုစုသည် မည်သူဖြစ်သနည်း။', '["အသက် ၂၀ နှစ်ရှိ ဘဏ်ဝန်ထမ်း", "အသက် ၂၀ နှစ်ရှိ ကျောင်းသူ", "အသက် ၂၂ နှစ်ရှိ ဘဏ်ဝန်ထမ်း", "ဆရာဝန်"]'::jsonb, 'အသက် ၂၀ နှစ်ရှိ ဘဏ်ဝန်ထမ်း', '学生じゃありません (ကျောင်းသူမဟုတ်) နှင့် 銀行員です (ဘဏ်ဝန်ထမ်းဖြစ်) ဟု ဖော်ပြထားသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('223ea839-6bc6-5b64-a363-49d711d4be77', 'fea85beb-dec2-5640-bfbc-239b0ffe7745', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('97afed7e-53c4-5850-91f7-115d83727a68', '223ea839-6bc6-5b64-a363-49d711d4be77', 1, 'listening', 'listening', 'noun_copula_affirmative',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ပြောသူသည် မည်သည့်နိုင်ငံမှ လာသနည်း။', '["မြန်မာ", "ဂျပန်", "ထိုင်း", "ကိုရီးယား"]'::jsonb, 'မြန်မာ', 'အသံဖိုင်တွင် ミャンマーから来ました ဟု ပြောသွားသောကြောင့် မြန်မာနိုင်ငံ ဖြစ်သည်။', 'u01_l04_q01.mp3', 'draft')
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
values ('b24466a7-3541-5c1f-af22-2bbd2ba15e17', '223ea839-6bc6-5b64-a363-49d711d4be77', 2, 'listening', 'listening', 'noun_modifier_no_affiliation',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ဆာတိုးသည် မည်သည့်အလုပ်အကိုင် ဖြစ်သနည်း။', '["ဆရာဝန်", "ကျောင်းသား", "ကုမ္ပဏီဝန်ထမ်း", "ဘဏ်ဝန်ထမ်း"]'::jsonb, 'ဆရာဝန်', 'အသံဖိုင်တွင် さくら病院の医者です ဟု ပြောသွားသောကြောင့် ဆရာဝန် ဖြစ်သည်။', 'u01_l04_q02.mp3', 'draft')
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
values ('a69fd7f7-9635-5ecc-8b1e-de25b827b24f', '223ea839-6bc6-5b64-a363-49d711d4be77', 3, 'listening', 'listening', 'noun_copula_negative',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'တာနာကာသည် ကျောင်းသား ဖြစ်ပါသလား။', '["မဟုတ်ပါ (ကုမ္ပဏီဝန်ထမ်း ဖြစ်သည်)", "ဟုတ်ပါသည် (ကျောင်းသား ဖြစ်သည်)", "မဟုတ်ပါ (ဆရာ ဖြစ်သည်)", "မဟုတ်ပါ (သုတေသနပညာရှင် ဖြစ်သည်)"]'::jsonb, 'မဟုတ်ပါ (ကုမ္ပဏီဝန်ထမ်း ဖြစ်သည်)', '学生じゃありません。会社員です ဟု ဖြေသွားသောကြောင့် ကုမ္ပဏီဝန်ထမ်း ဖြစ်သည်။', 'u01_l04_q03.mp3', 'draft')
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
values ('7b9416a4-a56e-5c30-b1db-840e9b87b06a', '223ea839-6bc6-5b64-a363-49d711d4be77', 4, 'listening', 'listening', 'inclusive_particle_mo',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'မင်းသူနှင့် စုစုတို့၏ အလုပ်အကိုင်မှာ ဘာလဲ။', '["နှစ်ယောက်စလုံး ကျောင်းသား/သူ ဖြစ်သည်", "မင်းသူက ဘဏ်ဝန်ထမ်းဖြစ်ပြီး စုစုက ကျောင်းသူဖြစ်သည်", "နှစ်ယောက်စလုံး ဆရာဝန် ဖြစ်သည်", "မင်းသူက ဆရာဖြစ်ပြီး စုစုက ကုမ္ပဏီဝန်ထမ်းဖြစ်သည်"]'::jsonb, 'နှစ်ယောက်စလုံး ကျောင်းသား/သူ ဖြစ်သည်', 'ミンスーさんは学生です。スースーさんも学生です ဟု ပြောသွားသည်။', 'u01_l04_q04.mp3', 'draft')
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
values ('d8aa444c-9f6d-59e2-819d-69998190c5a4', '223ea839-6bc6-5b64-a363-49d711d4be77', 5, 'listening', 'listening', 'question_particle_ka',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ယန်သည် အသက် ဘယ်နှနှစ် ဖြစ်သနည်း။', '["၂၃ နှစ်", "၂၀ နှစ်", "၂၅ နှစ်", "၁၉ နှစ်"]'::jsonb, '၂၃ နှစ်', 'အသံဖိုင်တွင် 23歳です ဟု ဖြေသွားသောကြောင့် ၂၃ နှစ် ဖြစ်သည်။', 'u01_l04_q05.mp3', 'draft')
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
values ('fa55b83f-b515-5d4e-935c-279bb8e6f6a0', '223ea839-6bc6-5b64-a363-49d711d4be77', 6, 'listening', 'listening', 'honorific_suffixes_san_chan',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ဟိုပုဂ္ဂိုလ်သည် မည်သူ ဖြစ်သနည်း။', '["တက္ကသိုလ်မှ သုတေသနပညာရှင် ယာမာဒါ", "ဆေးရုံမှ ဆရာဝန် ယာမာဒါ", "ဘဏ်ဝန်ထမ်း ဆာတိုး", "ကျောင်းဆရာ တာနာကာ"]'::jsonb, 'တက္ကသိုလ်မှ သုတေသနပညာရှင် ယာမာဒါ', 'あの方は山田さんです。東京大学の研究者です ဟု ပြောသွားသည်။', 'u01_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('306edfc0-4418-53b0-8de2-3e27cc017790', 'N5', 2, '第2課：指示語と所有', 'သင်ခန်းစာ ၂ - အရာဝတ္ထုညွှန်ပြခြင်းနှင့် ပိုင်ဆိုင်မှု', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('996a7fbb-581a-5353-8d4c-1ed21f4abb6f', '306edfc0-4418-53b0-8de2-3e27cc017790', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u02_c01", "card_type": "grammar", "title_ja": "これ / それ / あれ", "title_my": "အကွာအဝေးအလိုက် အရာဝတ္ထုညွှန်ပြခြင်း", "grammar_pattern": "これ / それ / あれ は Noun です", "grammar_tag": "demonstrative_pronouns_kore_sore_are", "body_my": "これ (ဒါ) သည် ပြောသူအနီးရှိ အရာ၊ それ (အဲဒါ) သည် နားထောင်သူအနီးရှိ အရာ၊ あれ (ဟိုဟာ) သည် နှစ်ဦးစလုံးနှင့် ဝေးသော အရာကို ညွှန်ပြသည်။ ၎င်းတို့သည် နာမ်စားဖြစ်သောကြောင့် နောက်တွင် は ကို တိုက်ရိုက်တွဲသုံးနိုင်သည်။", "examples": [{"ja": "これは 辞書(じしょ)です。", "my": "ဒါက အဘိဓာန် ဖြစ်ပါသည်။"}, {"ja": "それは あなたのかばんですか。", "my": "အဲဒါက သင့်အိတ် ဖြစ်ပါသလား။"}]}, {"id": "u02_c02", "card_type": "grammar", "title_ja": "この Noun / その Noun / あの Noun", "title_my": "နာမ်ကို အထူးပြုသော ညွှန်ပြစကားလုံးများ", "grammar_pattern": "この / その / あの + Noun", "grammar_tag": "demonstrative_determiners_kono_sono_ano", "body_my": "この (ဒီ)၊ その (အဲဒီ)၊ あの (ဟို) တို့သည် တစ်ခုတည်း ရပ်တည်၍ မရဘဲ နောက်တွင် နာမ်တစ်ခု မဖြစ်မနေ တွဲပေးရသည်။", "examples": [{"ja": "この ノートは 私(わたし)のです。", "my": "ဒီမှတ်စုစာအုပ်က ကျွန်တော့်ဟာ ဖြစ်ပါသည်။"}, {"ja": "あの 車(くるま)は 日本(にほん)のです。", "my": "ဟိုကားက ဂျပန်နိုင်ငံထုတ် ဖြစ်ပါသည်။"}]}, {"id": "u02_c03", "card_type": "grammar", "title_ja": "そうです / 違います", "title_my": "ဟုတ်/မဟုတ် ပြန်လည်ဖြေကြားခြင်း", "grammar_pattern": "はい、そうです / いいえ、違います", "grammar_tag": "affirming_denying_noun_predicates", "body_my": "နာမ်ဝါကျမေးခွန်းကို ဟုတ်ကြောင်းဖြေလျှင် はい、そうです ဟု ဖြေသည်။ မဟုတ်ကြောင်း ငြင်းလိုလျှင် いいえ、そうじゃありません ထက် いいえ、違います (မဟုတ်ဘူး၊ မှားပါတယ်) ဟု ဖြေခြင်းက ပိုမိုသဘာဝကျသည်။", "examples": [{"ja": "それは 鉛筆(えんぴつ)ですか。— いいえ、違います。ボールペンです。", "my": "အဲဒါ ခဲတံလား။ — ဟင့်အင်း၊ မဟုတ်ပါဘူး။ ဘောပင်ပါ။"}]}, {"id": "u02_c04", "card_type": "grammar", "title_ja": "Sentence1 か、Sentence2 か", "title_my": "ရွေးချယ်စရာ နှစ်ခုပါသော မေးခွန်း", "grammar_pattern": "Sentence1 か、Sentence2 か", "grammar_tag": "alternative_questions_ka_ka", "body_my": "A လား B လား ဟု ရွေးချယ်စရာ နှစ်ခုမေးသောအခါ はい သို့မဟုတ် いいえ ဖြင့် မဖြေဘဲ မိမိရွေးချယ်သော စကားလုံးဖြင့် တိုက်ရိုက်ဖြေရသည်။", "examples": [{"ja": "これは 「い」ですか、「り」ですか。— 「り」です。", "my": "ဒါက ''い'' လား၊ ''り'' လား။ — ''り'' ပါ။"}]}, {"id": "u02_c05", "card_type": "grammar", "title_ja": "Noun1 の Noun2 နှင့် နာမ်အစား の", "title_my": "အကြောင်းအရာ၊ ပိုင်ဆိုင်မှုနှင့် နာမ်အစားသုံး の", "grammar_pattern": "Noun1 の Noun2 / Noun のです", "grammar_tag": "nominalizer_no_pronoun_substitute", "body_my": "の သည် အရာဝတ္ထု၏ အကြောင်းအရာ (ဥပမာ 日本語の本) နှင့် ပိုင်ရှင် (ဥပမာ 私の傘) ကို ပြသည်။ ထပ်ခါတလဲလဲ မပြောလိုသော အရာဝတ္ထုနာမ်ကို ဖြုတ်၍ 私の です ဟု သုံးနိုင်သော်လည်း လူနာမ် (ဥပမာ ဝန်ထမ်း) အစားတွင်မူ の ကို အစားထိုး၍ မရပါ။", "examples": [{"ja": "これは コンピューターの 本(ほん)です。", "my": "ဒါက ကွန်ပျူတာအကြောင်း စာအုပ် ဖြစ်ပါသည်။"}, {"ja": "その かぎは だれのですか。— 山田(やまだ)さんのです。", "my": "အဲဒီသော့က ဘယ်သူ့ဟာလဲ။ — ယာမာဒါ့ဟာပါ။"}]}, {"id": "u02_c06", "card_type": "vocab_summary", "title_ja": "第2課の漢字・基本語彙", "title_my": "သင်ခန်းစာ ၂ အခြေခံ ခန်းဂျီးနှင့် ဝေါဟာရများ", "body_my": "နေ့စဉ်သုံး ပစ္စည်းများနှင့် ဘာသာစကားဆိုင်ရာ ဝေါဟာရများကို မှတ်သားပါ။", "items": [{"ja": "辞書", "reading": "じしょ", "my": "အဘိဓာန်"}, {"ja": "雑誌", "reading": "ざっし", "my": "မဂ္ဂဇင်း"}, {"ja": "新聞", "reading": "しんぶん", "my": "သတင်းစာ"}, {"ja": "手帳", "reading": "てちょう", "my": "အိတ်ဆောင်မှတ်စု"}, {"ja": "名刺", "reading": "めいし", "my": "လိပ်စာကတ်"}, {"ja": "時計", "reading": "とけい", "my": "နာရီ"}, {"ja": "傘", "reading": "かさ", "my": "ထီး"}, {"ja": "お土産", "reading": "おみやげ", "my": "အပြန်လက်ဆောင်"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7643cda8-97ff-54ef-9b2e-cf7cf9318c9a', '996a7fbb-581a-5353-8d4c-1ed21f4abb6f', 1, 'multiple_choice', 'vocab', 'vocab_dictionary',
  '辞書(じしょ)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["အဘိဓာန်", "မဂ္ဂဇင်း", "သတင်းစာ", "မှတ်စုစာအုပ်"]'::jsonb, 'အဘိဓာန်', '辞書 (じしょ) သည် အဘိဓာန် ဖြစ်သည်။', null, 'draft')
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
values ('e87f6c77-bdf2-539d-ba84-ec1360a5c02d', '996a7fbb-581a-5353-8d4c-1ed21f4abb6f', 2, 'multiple_choice', 'vocab', 'vocab_kanji_newspaper',
  '新聞', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["しんぶん", "ざっし", "てちょう", "めいし"]'::jsonb, 'しんぶん', '新聞 ကို しんぶん (သတင်းစာ) ဟု ဖတ်သည်။', null, 'draft')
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
values ('76bf80d3-e56d-5979-8c01-b97aecf9ff88', '996a7fbb-581a-5353-8d4c-1ed21f4abb6f', 3, 'multiple_choice', 'vocab', 'vocab_kanji_clock',
  '時計', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["とけい", "かさ", "かぎ", "つくえ"]'::jsonb, 'とけい', '時計 ကို とけい (နာရီ) ဟု ဖတ်သည်။', null, 'draft')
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
values ('a68f8ba5-56c4-50f3-9d4b-5eb008d7e077', '996a7fbb-581a-5353-8d4c-1ed21f4abb6f', 4, 'multiple_choice', 'vocab', 'vocab_umbrella',
  '傘(かさ)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ထီး", "သော့", "အိတ်", "စားပွဲ"]'::jsonb, 'ထီး', '傘 (かさ) သည် ထီး ဖြစ်သည်။', null, 'draft')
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
values ('3b2c81c4-85e0-5cec-b99f-b8a92aee2c22', '996a7fbb-581a-5353-8d4c-1ed21f4abb6f', 5, 'multiple_choice', 'vocab', 'vocab_business_card',
  '名刺(めいし)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["လိပ်စာကတ်", "အိတ်ဆောင်မှတ်စု", "ဘောပင်", "ခဲတံ"]'::jsonb, 'လိပ်စာကတ်', '名刺 (めいし) သည် လိပ်စာကတ် ဖြစ်သည်။', null, 'draft')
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
values ('dd336f37-7b14-52f7-9c48-b86a7cbe344d', '996a7fbb-581a-5353-8d4c-1ed21f4abb6f', 6, 'multiple_choice', 'vocab', 'vocab_kanji_car',
  '車', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["くるま", "つくえ", "えいご", "みやげ"]'::jsonb, 'くるま', '車 ကို くるま (ကား) ဟု ဖတ်သည်။', null, 'draft')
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
values ('a330d587-36cb-58ff-81a3-666c8e2bd1dd', '996a7fbb-581a-5353-8d4c-1ed21f4abb6f', 7, 'multiple_choice', 'vocab', 'vocab_souvenir',
  'お土産(おみやげ)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["အပြန်လက်ဆောင်", "ကော်ဖီ", "ချော့ကလက်", "ကင်မရာ"]'::jsonb, 'အပြန်လက်ဆောင်', 'お土産 (おみやげ) သည် ခရီးမှ အပြန်လက်ဆောင် ဖြစ်သည်။', null, 'draft')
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
values ('686fac26-cb53-50b7-8097-9ca8de05d406', '996a7fbb-581a-5353-8d4c-1ed21f4abb6f', 8, 'multiple_choice', 'vocab', 'vocab_japanese_lang',
  '日本語(にほんご)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ဂျပန်စာ", "အင်္ဂလိပ်စာ", "မြန်မာစာ", "တရုတ်စာ"]'::jsonb, 'ဂျပန်စာ', '日本語 (にほんご) သည် ဂျပန်ဘာသာစကား ဖြစ်သည်။', null, 'draft')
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
values ('f04f5654-1950-5f96-bf7b-c3d924fde1c1', '996a7fbb-581a-5353-8d4c-1ed21f4abb6f', 9, 'multiple_choice', 'vocab', 'vocab_pencil',
  'ခဲတံ', 'မြန်မာအဓိပ္ပာယ်နှင့် ကိုက်ညီသော ဂျပန်စကားလုံးကို ရွေးပါ။', '["鉛筆(えんぴつ)", "ボールペン", "シャープペンシル", "ノート"]'::jsonb, '鉛筆(えんぴつ)', '鉛筆 (えんぴつ) သည် ခဲတံ ဖြစ်သည်။ ボールペン သည် ဘောပင် ဖြစ်သည်။', null, 'draft')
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
values ('0b4b2d75-3315-51bd-84c4-400e5bbf4f0a', '996a7fbb-581a-5353-8d4c-1ed21f4abb6f', 10, 'multiple_choice', 'vocab', 'vocab_thank_you',
  'どうもありがとうございます', 'အောက်ပါစကားစု၏ အဓိပ္ပာယ်ကို ရွေးပါ။', '["ကျေးဇူးတင်ပါတယ်", "ယူပါ / လက်ခံပါ", "မဟုတ်ဘူး မှားပါတယ်", "ဟုတ်လား"]'::jsonb, 'ကျေးဇူးတင်ပါတယ်', 'どうもありがとうございます သည် ယဉ်ကျေးစွာ ကျေးဇူးတင်ကြောင်း ပြောခြင်းဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('6f22a92a-0a03-513f-a790-5383a75c899c', '306edfc0-4418-53b0-8de2-3e27cc017790', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('55903545-7e80-5ab0-aea4-6e69ae8b2f13', '6f22a92a-0a03-513f-a790-5383a75c899c', 1, 'fill_in_blank', 'grammar', 'demonstrative_pronouns_kore_sore_are',
  '___ は 私(わたし)の 傘(かさ)です。', 'ပြောသူအနီးရှိ ထီးကို ညွှန်ပြရန် ကွက်လပ်ဖြည့်ပါ။', '["これ", "それ", "あれ", "この"]'::jsonb, 'これ', 'ပြောသူအနီးရှိ အရာဝတ္ထုကို これ (ဒါ) ဖြင့် ညွှန်ပြပြီး နောက်တွင် は တွဲသုံးသည်။', null, 'draft')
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
values ('5cb85d0b-9fc1-5538-9be8-8d72e9aff42a', '6f22a92a-0a03-513f-a790-5383a75c899c', 2, 'fill_in_blank', 'grammar', 'demonstrative_determiners_kono_sono_ano',
  '___ 本(ほん)は 田中(たなか)さんのです。', 'နားထောင်သူအနီးရှိ စာအုပ်ကို ညွှန်ပြရန် ကွက်လပ်ဖြည့်ပါ။', '["その", "それ", "これ", "この"]'::jsonb, 'その', 'နာမ် (本) ၏ ရှေ့တွင် တိုက်ရိုက်တွဲသုံးရန် その ကို သုံးရသည်။ それ ကို နာမ်ရှေ့တွင် မသုံးနိုင်ပါ။', null, 'draft')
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
values ('f213bb42-1967-55e2-9440-faecdeead3d6', '6f22a92a-0a03-513f-a790-5383a75c899c', 3, 'multiple_choice', 'grammar', 'affirming_denying_noun_predicates',
  'それは あなたの かばんですか。', 'မဟုတ်ကြောင်း ယဉ်ကျေးစွာ ငြင်းဆိုမည်ဆိုပါက မည်သို့ဖြေမည်နည်း။', '["いいえ、違(ちが)います。", "いいえ、そうじゃありません。", "はい、そうですか。", "いいえ、これです。"]'::jsonb, 'いいえ、違(ちが)います。', 'နာမ်မေးခွန်းကို ငြင်းဆိုရာတွင် いいえ、違います ဟု ဖြေခြင်းက သဘာဝကျသည်။', null, 'draft')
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
values ('47971ec0-7516-5743-8cee-4b8fb239e2a2', '6f22a92a-0a03-513f-a790-5383a75c899c', 4, 'multiple_choice', 'grammar', 'alternative_questions_ka_ka',
  'これは 「あ」ですか、「お」ですか。', 'ရွေးချယ်စရာ နှစ်ခုပါသော မေးခွန်းအတွက် မှန်ကန်သော အဖြေကို ရွေးပါ။', '["「お」です。", "はい、「お」です。", "いいえ、「あ」です。", "そうです。"]'::jsonb, '「お」です。', 'A လား B လား မေးခွန်းကို はい သို့မဟုတ် いいえ ဖြင့် မဖြေဘဲ ရွေးချယ်သော စကားလုံးဖြင့် တိုက်ရိုက်ဖြေရသည်။', null, 'draft')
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
values ('d64ae8b4-8e99-5917-9650-56a49038e9f7', '6f22a92a-0a03-513f-a790-5383a75c899c', 5, 'fill_in_blank', 'grammar', 'noun_modifier_no_content_possession',
  'これは 日本語(にほんご)___ 辞書(じしょ)です。', 'အကြောင်းအရာ/အမျိုးအစားကို ပြရန် ကွက်လပ်ဖြည့်ပါ။', '["の", "は", "も", "か"]'::jsonb, 'の', 'စာအုပ် သို့မဟုတ် အဘိဓာန်၏ အကြောင်းအရာကို ပြရန် Noun1 の Noun2 ပုံစံကို သုံးသည်။', null, 'draft')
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
values ('fe5bda4d-9f17-53f4-896f-dc110cfe8c2b', '6f22a92a-0a03-513f-a790-5383a75c899c', 6, 'multiple_choice', 'grammar', 'nominalizer_no_pronoun_substitute',
  'この かぎは だれのですか。', 'နာမ်အစား の ကို မှန်ကန်စွာ သုံးထားသော အဖြေကို ရွေးပါ။', '["佐藤(さとう)さんのです。", "佐藤(さとう)さんです。", "佐藤(さとう)さんの かぎはです。", "私(わたし)の 会社(かいしゃ)のです。"]'::jsonb, '佐藤(さとう)さんのです。', 'かぎ (သော့) ဟူသော အရာဝတ္ထုနာမ်ကို ဖြုတ်၍ 佐藤さんのです ဟု ပြန်ဖြေနိုင်သည်။', null, 'draft')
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
values ('6380f841-d46c-5f1d-9a38-6a8fc29e4852', '6f22a92a-0a03-513f-a790-5383a75c899c', 7, 'multiple_choice', 'grammar', 'nominalizer_no_pronoun_substitute',
  'အောက်ပါတို့အနက် သဒ္ဒါမမှန်သော (လူအတွက် の ကို မှားသုံးထားသော) ဝါကျကို ရွေးပါ။', 'သဒ္ဒါအမှားပါသော ဝါကျကို ရှာပါ။', '["タナカさんは さくら銀行(ぎんこう)のです。", "この 時計(とけい)は タナカさんのです。", "それは 私(わたし)のです。", "あの 傘(かさ)は だれのですか。"]'::jsonb, 'タナカさんは さくら銀行(ぎんこう)のです。', 'の သည် အရာဝတ္ထုနာမ်အစားသာ သုံးနိုင်ပြီး လူ/ဝန်ထမ်း (社員) အစားတွင် မသုံးနိုင်ပါ။', null, 'draft')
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
values ('bc381a28-49ab-589f-a8b7-c39337f2e271', '6f22a92a-0a03-513f-a790-5383a75c899c', 8, 'fill_in_blank', 'grammar', 'honorific_prefix_o',
  'どうぞ。これは 日本(にほん)の ___土産(みやげ)です。', 'ယဉ်ကျေးသော ရှေ့ဆက်စကားလုံးကို ဖြည့်ပါ။', '["お", "の", "は", "か"]'::jsonb, 'お', '土産 (みやげ) ရှေ့တွင် ယဉ်ကျေးမှုပြ お ထည့်၍ お土産 ဟု သုံးလေ့ရှိသည်။', null, 'draft')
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
values ('bd5bd82b-b69f-509a-a711-70fa4ad05fc1', '6f22a92a-0a03-513f-a790-5383a75c899c', 9, 'multiple_choice', 'grammar', 'acknowledgment_sou_desu_ka',
  '「この 辞書(じしょ)は 佐藤(さとう)さんのです。」「___。」', 'သတင်းသစ်တစ်ခုကို နားလည်သိရှိကြောင်း တုံ့ပြန်စကားကို ရွေးပါ။', '["そうですか。", "違(ちが)います。", "どうぞ。", "ありがとうございます。"]'::jsonb, 'そうですか。', 'သတင်းအသစ်ကို နားလည်ကြောင်း တုံ့ပြန်ရာတွင် そうですか (အသံအကျဖြင့်) ဟု ပြောသည်။', null, 'draft')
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
values ('2b274942-f46b-5ec6-bf3f-05d9df3c3283', '6f22a92a-0a03-513f-a790-5383a75c899c', 10, 'fill_in_blank', 'grammar', 'demonstrative_pronouns_kore_sore_are',
  '___ は 何(なん)ですか。— それは 名刺(めいし)です。', 'နှစ်ဦးစလုံးနှင့် ဝေးသော အရာမဟုတ်ဘဲ နားထောင်သူက ''အဲဒါ'' ဟု ဖြေနိုင်ရန် ပြောသူအနီးရှိ အရာကို မေးပါ။', '["これ", "あれ", "この", "その"]'::jsonb, 'これ', 'ပြောသူက これ (ဒါ) ဟု မေးလျှင် နားထောင်သူက それ (အဲဒါ) ဟု ပြန်ဖြေသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('f1f89978-9f4c-5a30-9725-2608dac0125d', '306edfc0-4418-53b0-8de2-3e27cc017790', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9a60ca5c-aac0-51ed-906a-f33fcdc260d0', 'f1f89978-9f4c-5a30-9725-2608dac0125d', 1, 'sentence_reorder', 'grammar', 'demonstrative_pronouns_kore_sore_are',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ဒါက အဘိဓာန် ဖြစ်ပါသည်)', '["辞書(じしょ)", "これ", "です", "は"]'::jsonb, 'これ は 辞書(じしょ) です', 'これ + は + 辞書 + です ဟု စီရသည်။', null, 'draft')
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
values ('ef8712e7-bd23-5adf-b2f6-a3e2f671e572', 'f1f89978-9f4c-5a30-9725-2608dac0125d', 2, 'sentence_reorder', 'grammar', 'demonstrative_determiners_kono_sono_ano',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ဒီမှတ်စုစာအုပ်က ကျွန်တော့်ဟာ ဖြစ်ပါသည်)', '["ノートは", "この", "です", "私(わたし)の"]'::jsonb, 'この ノートは 私(わたし)の です', 'この သည် နာမ် (ノート) ရှေ့တွင် ကပ်လျက်ရှိရမည်။', null, 'draft')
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
values ('cc8dec06-ddf7-58f6-95d5-6fa6bf6b7a41', 'f1f89978-9f4c-5a30-9725-2608dac0125d', 3, 'sentence_reorder', 'grammar', 'noun_modifier_no_content_possession',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (အဲဒါက ဂျပန်ဘာသာစာအုပ် ဖြစ်ပါသည်)', '["本(ほん)です", "日本語(にほんご)", "それは", "の"]'::jsonb, 'それは 日本語(にほんご) の 本(ほん)です', 'それは + 日本語 + の + 本です ဟု စီရသည်။', null, 'draft')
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
values ('2ab54088-06fa-5609-8fd6-0057f71705a3', 'f1f89978-9f4c-5a30-9725-2608dac0125d', 4, 'sentence_reorder', 'grammar', 'nominalizer_no_pronoun_substitute',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (ဟိုထီးက ဘယ်သူ့ဟာ ဖြစ်ပါသနည်း)', '["傘(かさ)は", "だれの", "あの", "ですか"]'::jsonb, 'あの 傘(かさ)は だれの ですか', 'あの + 傘は + だれの + ですか အစီအစဉ်အတိုင်း စီရသည်။', null, 'draft')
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
values ('53d1a3c1-a7b5-5be8-b8ae-c9349c9790d0', 'f1f89978-9f4c-5a30-9725-2608dac0125d', 5, 'sentence_reorder', 'grammar', 'demonstrative_determiners_kono_sono_ano',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (အဲဒီနာရီက ကျွန်မဟာ မဟုတ်ပါ)', '["時計(とけい)は", "私(わたし)の", "その", "じゃありません"]'::jsonb, 'その 時計(とけい)は 私(わたし)の じゃありません', 'その + 時計は + 私の + じゃありません ဖြစ်သည်။', null, 'draft')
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
values ('062b786a-0a9a-5bb8-b3ba-8f4e2db6814a', 'f1f89978-9f4c-5a30-9725-2608dac0125d', 6, 'multiple_choice', 'reading', 'demonstrative_pronouns_kore_sore_are',
  'A: これは だれの 手帳(てちょう)ですか。B: ああ、それは 佐藤(さとう)さんのです。', 'စာပိုဒ်ကို ဖတ်ပြီး မှန်ကန်သော အချက်ကို ရွေးပါ။', '["အိတ်ဆောင်မှတ်စုသည် ဆာတိုး၏ ပစ္စည်းဖြစ်သည်။", "အိတ်ဆောင်မှတ်စုသည် A ၏ ပစ္စည်းဖြစ်သည်။", "A သည် ဆာတိုးထံမှ စာအုပ်ငှားထားသည်။", "B သည် မှတ်စုစာအုပ်ကို ပိုင်ဆိုင်သည်။"]'::jsonb, 'အိတ်ဆောင်မှတ်စုသည် ဆာတိုး၏ ပစ္စည်းဖြစ်သည်။', 'それは 佐藤さんのです ဟု ဖြေထားသောကြောင့် ဆာတိုး၏ ပစ္စည်းဖြစ်သည်။', null, 'draft')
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
values ('5d470c45-8dbe-5129-8a7e-83f395da0c34', 'f1f89978-9f4c-5a30-9725-2608dac0125d', 7, 'multiple_choice', 'reading', 'alternative_questions_ka_ka',
  'A: この 雑誌(ざっし)は 英語(えいご)のですか、日本語(にほんご)のですか。B: 日本語(にほんご)のです。', 'မဂ္ဂဇင်းသည် မည်သည့်ဘာသာစကားဖြင့် ရေးထားသနည်း။', '["ဂျပန်ဘာသာ", "အင်္ဂလိပ်ဘာသာ", "မြန်မာဘာသာ", "တရုတ်ဘာသာ"]'::jsonb, 'ဂျပန်ဘာသာ', 'B က 日本語のです ဟု ဖြေထားသောကြောင့် ဂျပန်ဘာသာမဂ္ဂဇင်း ဖြစ်သည်။', null, 'draft')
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
values ('74c25cce-2823-59f0-8624-f68cea257cc4', 'f1f89978-9f4c-5a30-9725-2608dac0125d', 8, 'multiple_choice', 'reading', 'affirming_denying_noun_predicates',
  'A: あれは ミンスーさんの 車(くるま)ですか。B: いいえ、違(ちが)います。タナカさんのです。', 'ဟိုကားသည် မည်သူ့ကား ဖြစ်သနည်း။', '["တာနာကာ၏ ကား", "မင်းသူ၏ ကား", "A ၏ ကား", "B ၏ ကား"]'::jsonb, 'တာနာကာ၏ ကား', 'いいえ、違います。タナカさんのです ဟု ဖော်ပြထားသောကြောင့် တာနာကာ၏ ကားဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('2f3774ef-2214-59c4-bdfd-fa387a617761', '306edfc0-4418-53b0-8de2-3e27cc017790', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e58566fc-7831-5180-bb71-e8fa48a0e4e3', '2f3774ef-2214-59c4-bdfd-fa387a617761', 1, 'listening', 'listening', 'demonstrative_pronouns_kore_sore_are',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'စားပွဲပေါ်ရှိ ပစ္စည်းသည် ဘာလဲ။', '["အဘိဓာန်", "သတင်းစာ", "မဂ္ဂဇင်း", "မှတ်စုစာအုပ်"]'::jsonb, 'အဘိဓာန်', 'これは辞書です ဟု ပြောသွားသောကြောင့် အဘိဓာန် ဖြစ်သည်။', 'u02_l04_q01.mp3', 'draft')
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
values ('84431d2f-6c14-5bc8-8c1d-8485e8994c7d', '2f3774ef-2214-59c4-bdfd-fa387a617761', 2, 'listening', 'listening', 'nominalizer_no_pronoun_substitute',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ထီးသည် မည်သူ့ဟာ ဖြစ်သနည်း။', '["စုစု", "မင်းသူ", "တာနာကာ", "ဆာတိုး"]'::jsonb, 'စုစု', 'スースーさんのです ဟု ဖြေသွားသောကြောင့် စုစု၏ ထီးဖြစ်သည်။', 'u02_l04_q02.mp3', 'draft')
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
values ('1458388c-35b1-547d-9b65-0c70e222a4ae', '2f3774ef-2214-59c4-bdfd-fa387a617761', 3, 'listening', 'listening', 'affirming_denying_noun_predicates',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'အဲဒါက ခဲတံ ဖြစ်ပါသလား။', '["မဟုတ်ပါ (ဘောပင် ဖြစ်သည်)", "ဟုတ်ပါသည် (ခဲတံ ဖြစ်သည်)", "မဟုတ်ပါ (ခဲဆံဘောပင် ဖြစ်သည်)", "မဟုတ်ပါ (သော့ ဖြစ်သည်)"]'::jsonb, 'မဟုတ်ပါ (ဘောပင် ဖြစ်သည်)', 'いいえ、違います。ボールペンです ဟု ဖြေသွားသည်။', 'u02_l04_q03.mp3', 'draft')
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
values ('bada7896-0a31-5e74-a718-5e7e6039e399', '2f3774ef-2214-59c4-bdfd-fa387a617761', 4, 'listening', 'listening', 'alternative_questions_ka_ka',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ဒီစာအုပ်သည် မည်သည့်အကြောင်းအရာ စာအုပ်ဖြစ်သနည်း။', '["ကွန်ပျူတာ", "ကား", "ကင်မရာ", "ဂျပန်ဘာသာ"]'::jsonb, 'ကွန်ပျူတာ', 'コンピューターの本です ဟု ဖြေသွားသောကြောင့် ကွန်ပျူတာစာအုပ် ဖြစ်သည်။', 'u02_l04_q04.mp3', 'draft')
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
values ('5c62ed6d-92c8-54e1-b2f9-e56a84e7f8d3', '2f3774ef-2214-59c4-bdfd-fa387a617761', 5, 'listening', 'listening', 'honorific_prefix_o',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'A က B ကို ဘာပေးလိုက်သနည်း။', '["မြန်မာပြည်မှ အပြန်လက်ဆောင်", "ဂျပန်ကော်ဖီ", "လိပ်စာကတ်", "နာရီ"]'::jsonb, 'မြန်မာပြည်မှ အပြန်လက်ဆောင်', 'ミャンマーのお土産です。どうぞ ဟု ပြောသွားသည်။', 'u02_l04_q05.mp3', 'draft')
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
values ('083df4ef-e177-57e5-b2a3-c6b88f6ff99d', '2f3774ef-2214-59c4-bdfd-fa387a617761', 6, 'listening', 'listening', 'acknowledgment_sou_desu_ka',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ဟိုကားသည် မည်သည့်နိုင်ငံထုတ် ဖြစ်သနည်း။', '["ဂျပန်", "ဂျာမနီ", "အမေရိက", "တရုတ်"]'::jsonb, 'ဂျပန်', '日本の車です ဟု ပြောသွားသောကြောင့် ဂျပန်ကား ဖြစ်သည်။', 'u02_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;