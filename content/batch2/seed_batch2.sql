-- Idempotent seed generated from batch2
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('de6135b1-a84b-5e49-82fa-f63448d693ed', 'N5', 3, '第3課：場所と値段', 'သင်ခန်းစာ ၃ - နေရာ၊ နိုင်ငံ/ကုမ္ပဏီနှင့် ဈေးနှုန်းများ', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('38ab8cf1-9ef6-568f-9fb1-75877d722551', 'de6135b1-a84b-5e49-82fa-f63448d693ed', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u03_c01", "card_type": "grammar", "title_ja": "ここ / そこ / あそこ / こちら / そちら / あちら", "title_my": "နေရာညွှန်ပြစကားလုံးများ (ရိုးရိုးနှင့် ယဉ်ကျေး)", "grammar_pattern": "ここ / そこ / あそこ は Place です", "grammar_tag": "demonstrative_places_koko_soko_asoko", "body_my": "ここ (ဒီနေရာ) သည် ပြောသူအနီး၊ そこ (အဲဒီနေရာ) သည် နားထောင်သူအနီး၊ あそこ (ဟိုနေရာ) သည် နှစ်ဦးစလုံးနှင့် ဝေးသော နေရာကို ပြသည်။ こちら / そちら / あちら သည် ဦးတည်ရာအရပ်နှင့် ပိုမိုယဉ်ကျေးသော နေရာအသုံး ဖြစ်သည်။", "examples": [{"ja": "ここは 教室(きょうしつ)です。", "my": "ဒီနေရာက စာသင်ခန်း ဖြစ်ပါသည်။"}, {"ja": "お手洗(てあらい)は あちらです。", "my": "သန့်စင်ခန်းက ဟိုဘက်မှာ ဖြစ်ပါသည်။"}]}, {"id": "u03_c02", "card_type": "grammar", "title_ja": "Noun1 は Noun2（place）です", "title_my": "နေရာတည်ရှိမှုကို ပြောခြင်း", "grammar_pattern": "Noun1 は Place です", "grammar_tag": "location_copula_noun_wa_place_desu", "body_my": "အရာဝတ္ထု၊ ဌာန သို့မဟုတ် လူတစ်ဦး မည်သည့်နေရာတွင် ရှိကြောင်း ပြောလိုလျှင် Noun1 は Place です ပုံစံကို သုံးသည်။ နေရာကို မေးလိုလျှင် どこ သို့မဟုတ် どちら ကို သုံးသည်။", "examples": [{"ja": "食堂(しょくどう)は 地下(ちか) 1階(いっかい)です。", "my": "ထမင်းစားဆောင်က မြေအောက် ၁ ထပ်မှာ ဖြစ်ပါသည်။"}, {"ja": "佐藤(さとう)さんは 会議室(かいぎしつ)です。", "my": "ဆာတိုးက အစည်းအဝေးခန်းထဲမှာ ရှိပါသည်။"}]}, {"id": "u03_c03", "card_type": "grammar", "title_ja": "どこ / どちら（国・会社・学校）", "title_my": "နိုင်ငံ၊ ကုမ္ပဏီနှင့် ကျောင်းအမည် မေးခြင်း", "grammar_pattern": "お国(くに) / 会社(かいしゃ) は どちらですか", "grammar_tag": "interrogative_place_doko_dochira", "body_my": "တစ်စုံတစ်ဦး၏ နိုင်ငံ၊ ကုမ္ပဏီ သို့မဟုတ် ကျောင်းအမည်ကို မေးလိုလျှင် なん (ဘာ) ဟု မမေးဘဲ どこ သို့မဟုတ် どちら (ယဉ်ကျေး) ဖြင့် မေးရသည်။ တစ်ဖက်လူ၏ နိုင်ငံကို မေးလျှင် お国(くに) ဟု お ထည့်သုံးသည်။", "examples": [{"ja": "お国(くに)は どちらですか。— ミャンマーです。", "my": "လူကြီးမင်း၏ နိုင်ငံက ဘယ်နိုင်ငံပါလဲ။ — မြန်မာနိုင်ငံပါ။"}, {"ja": "大学(だいがく)は どこですか。— ヤンゴン大学(だいがく)です。", "my": "တက္ကသိုလ်က ဘယ်တက္ကသိုလ်ပါလဲ။ — ရန်ကုန်တက္ကသိုလ်ပါ။"}]}, {"id": "u03_c04", "card_type": "grammar", "title_ja": "Noun1 の Noun2（Origin & Brand）", "title_my": "ထုတ်လုပ်သည့် နိုင်ငံ/ကုမ္ပဏီနှင့် ဈေးနှုန်းမေးခြင်း", "grammar_pattern": "どこの Noun ですか / 〜は いくらですか", "grammar_tag": "noun_modifier_no_origin_brand", "body_my": "ပစ္စည်းတစ်ခု၏ ထုတ်လုပ်ရာ နိုင်ငံ သို့မဟုတ် ကုမ္ပဏီကို မေးလိုလျှင် どこの + Noun ကို သုံးသည်။ ဈေးနှုန်းမေးလိုလျှင် いくら ကို သုံးပြီး ပစ္စည်းဝယ်လိုလျှင် 〜をください ဟု ပြောသည်။", "examples": [{"ja": "それは どこの 靴(くつ)ですか。— イタリアの 靴(くつ)です。", "my": "အဲဒါ ဘယ်နိုင်ငံထုတ် ဖိနပ်လဲ။ — အီတလီထုတ် ဖိနပ်ပါ။"}, {"ja": "この ネクタイは いくらですか。— 3,500円(えん)です。", "my": "ဒီနက်ကတိုင်က ဘယ်လောက်လဲ။ — ၃,၅၀၀ ယန်းပါ။"}]}, {"id": "u03_c05", "card_type": "tip", "title_ja": "こ・そ・あ・ど 指示語まとめ", "title_my": "こ / そ / あ / ど အညွှန်းစကားလုံးဇယား", "grammar_pattern": "これ・この・ここ・こちら", "grammar_tag": "ko_so_a_do_system_overview", "body_my": "こ (ပြောသူအနီး)၊ そ (နားထောင်သူအနီး)၊ あ (နှစ်ဦးစလုံးနှင့်ဝေး)၊ ど (မေးခွန်း) ဟူ၍ စနစ်တကျ တွဲမှတ်ပါ။ အရာဝတ္ထု (これ/それ/あれ/どれ)၊ နာမ်ရှေ့တွဲ (この/その/あの/どの)၊ နေရာ (ここ/そこ/あそこ/どこ)၊ ယဉ်ကျေး/အရပ် (こちら/そちら/あちら/どちら) ဖြစ်သည်။", "items": [{"ja": "これ / この / ここ / こちら", "reading": "ko-", "my": "ပြောသူအနီး (ဒါ / ဒီ〜 / ဒီနေရာ / ဒီဘက်)"}, {"ja": "それ / その / そこ / そちら", "reading": "so-", "my": "နားထောင်သူအနီး (အဲဒါ / အဲဒီ〜 / အဲဒီနေရာ / အဲဒီဘက်)"}, {"ja": "あれ / あの / あそこ / あちら", "reading": "a-", "my": "နှစ်ဦးစလုံးနှင့်ဝေး (ဟိုဟာ / ဟို〜 / ဟိုနေရာ / ဟိုဘက်)"}, {"ja": "どれ / どの / どこ / どちら", "reading": "do-", "my": "မေးခွန်း (ဘယ်ဟာ / ဘယ်〜 / ဘယ်နေရာ / ဘယ်ဘက်)"}]}, {"id": "u03_c06", "card_type": "vocab_summary", "title_ja": "第3課の漢字・基本語彙", "title_my": "သင်ခန်းစာ ၃ အခြေခံ ခန်းဂျီးနှင့် ဝေါဟာရများ", "body_my": "အဆောက်အဦးနေရာများ၊ အထပ်နှင့် ငွေကြေးရေတွက်ပုံများကို မှတ်သားပါ။", "items": [{"ja": "教室", "reading": "きょうしつ", "my": "စာသင်ခန်း"}, {"ja": "食堂", "reading": "しょくどう", "my": "ထမင်းစားဆောင်"}, {"ja": "事務所", "reading": "じむしょ", "my": "ရုံးခန်း"}, {"ja": "会議室", "reading": "かいぎしつ", "my": "အစည်းအဝေးခန်း"}, {"ja": "受付", "reading": "うけつけ", "my": "ဧည့်ကြိုကောင်တာ"}, {"ja": "階段", "reading": "かいだん", "my": "လှေကား"}, {"ja": "自動販売機", "reading": "じどうはんばいき", "my": "အလိုအလျောက်ဈေးရောင်းစက်"}, {"ja": "売り場", "reading": "うりば", "my": "အရောင်းနေရာ"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3e7915de-357e-515c-8b5c-cc9decf3a18c', '38ab8cf1-9ef6-568f-9fb1-75877d722551', 1, 'multiple_choice', 'vocab', 'vocab_classroom',
  '教室(きょうしつ)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["စာသင်ခန်း", "ထမင်းစားဆောင်", "ရုံးခန်း", "အစည်းအဝေးခန်း"]'::jsonb, 'စာသင်ခန်း', '教室 (きょうしつ) သည် စာသင်ခန်း ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2eafdfe8-4f32-54bc-808a-5e3662ca36b5', '38ab8cf1-9ef6-568f-9fb1-75877d722551', 2, 'multiple_choice', 'vocab', 'vocab_cafeteria',
  '食堂(しょくどう)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ထမင်းစားဆောင် / ကန်တင်း", "ဧည့်ကြိုကောင်တာ", "နားနေခန်း", "လှေကား"]'::jsonb, 'ထမင်းစားဆောင် / ကန်တင်း', '食堂 (しょくどう) သည် ထမင်းစားဆောင် / ကန်တင်း ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ef4e3dd4-8e0e-558c-a725-ff6528b99d16', '38ab8cf1-9ef6-568f-9fb1-75877d722551', 3, 'multiple_choice', 'vocab', 'vocab_kanji_office',
  '事務所', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["じむしょ", "かいぎしつ", "うけつけ", "きょうしつ"]'::jsonb, 'じむしょ', '事務所 ကို じむしょ (ရုံးခန်း) ဟု ဖတ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d82ed344-c736-5347-b4f0-5fe8e3d39f75', '38ab8cf1-9ef6-568f-9fb1-75877d722551', 4, 'multiple_choice', 'vocab', 'vocab_kanji_reception',
  '受付', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["うけつけ", "かいだん", "うりば", "ちか"]'::jsonb, 'うけつけ', '受付 ကို うけつけ (ဧည့်ကြိုကောင်တာ) ဟု ဖတ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3bcc2beb-3323-54c4-b01e-f6b44008aad3', '38ab8cf1-9ef6-568f-9fb1-75877d722551', 5, 'multiple_choice', 'vocab', 'vocab_vending_machine',
  '自動販売機(じどうはんばいき)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["အလိုအလျောက်ဈေးရောင်းစက်", "ဓာတ်လှေကား", "ရွေ့လျားစက်လှေကား", "တယ်လီဖုန်း"]'::jsonb, 'အလိုအလျောက်ဈေးရောင်းစက်', '自動販売機 (じどうはんばいき) သည် အလိုအလျောက်ဈေးရောင်းစက် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9a9f9f51-726c-57e7-917e-eadb9b7a01fd', '38ab8cf1-9ef6-568f-9fb1-75877d722551', 6, 'multiple_choice', 'vocab', 'vocab_shoes',
  '靴(くつ)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ဖိနပ်", "နက်ကတိုင်", "ဝိုင်အရက်", "အိမ်"]'::jsonb, 'ဖိနပ်', '靴 (くつ) သည် ဖိနပ် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('24a24f07-3f15-5aa6-9ca9-5063a7e3dff8', '38ab8cf1-9ef6-568f-9fb1-75877d722551', 7, 'multiple_choice', 'vocab', 'vocab_basement',
  '地下(ちか)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["မြေအောက်", "အရောင်းနေရာ", "လှေကား", "အခန်း"]'::jsonb, 'မြေအောက်', '地下 (ちか) သည် မြေအောက် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('599e2245-c4cb-55ab-bada-95b7dd8b991f', '38ab8cf1-9ef6-568f-9fb1-75877d722551', 8, 'multiple_choice', 'vocab', 'vocab_which_floor',
  '何階(なんがい)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ဘယ်နှထပ်လဲ", "ဘယ်လောက်လဲ", "ဘယ်နိုင်ငံလဲ", "ဘယ်နေရာလဲ"]'::jsonb, 'ဘယ်နှထပ်လဲ', '何階 (なんがい) သည် ဘယ်နှထပ်လဲ ဟု မေးရာတွင် သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b78d2fe4-7fb8-523b-bff0-86120b1877f9', '38ab8cf1-9ef6-568f-9fb1-75877d722551', 9, 'multiple_choice', 'vocab', 'vocab_how_much',
  'いくら', 'ငွေကြေးဈေးနှုန်း မေးမြန်းရာတွင် သုံးသော စကားလုံးကို ရွေးပါ။', '["いくら", "いくつ", "だれ", "どこ"]'::jsonb, 'いくら', 'いくら ကို ငွေကြေးဈေးနှုန်းမေးရာတွင်သာ သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ee86f31b-0ac7-500c-823f-eff543a85f15', '38ab8cf1-9ef6-568f-9fb1-75877d722551', 10, 'multiple_choice', 'vocab', 'vocab_please_give',
  '〜を ください', 'ဆိုင်တွင် ပစ္စည်းတစ်ခု ဝယ်လိုသောအခါ မည်သို့ပြောမည်နည်း။', '["〜を ください", "〜を みます", "〜は どこですか", "いらっしゃいませ"]'::jsonb, '〜を ください', '〜をください သည် 〜ကို ပေးပါ ဟု တောင်းဆိုခြင်းဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('2675b9fb-0fbf-5c73-895e-f4f530f3e815', 'de6135b1-a84b-5e49-82fa-f63448d693ed', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e09fd6b5-19d5-532e-ae5a-89fe784cd9fc', '2675b9fb-0fbf-5c73-895e-f4f530f3e815', 1, 'fill_in_blank', 'grammar', 'demonstrative_places_koko_soko_asoko',
  '___ は 受付(うけつけ)です。', 'ပြောသူအနီးရှိ နေရာကို ညွှန်ပြရန် ကွက်လပ်ဖြည့်ပါ။', '["ここ", "そこ", "あそこ", "これ"]'::jsonb, 'ここ', 'ပြောသူအနီးရှိ နေရာကို ここ (ဒီနေရာ) ဖြင့် ညွှန်ပြသည်။ これ သည် အရာဝတ္ထုအတွက်သာ ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('34accb2c-dfc0-5a53-8064-f60fa04886d1', '2675b9fb-0fbf-5c73-895e-f4f530f3e815', 2, 'fill_in_blank', 'grammar', 'location_copula_noun_wa_place_desu',
  'トイレは ___ ですか。— あちらです。', 'သန့်စင်ခန်း ဘယ်ဘက်မှာလဲ ဟု ယဉ်ကျေးစွာ မေးရန် ဖြည့်ပါ။', '["どちら", "だれ", "どれ", "いくら"]'::jsonb, 'どちら', 'あちら ဟု ယဉ်ကျေးစွာ ဖြေထားသောကြောင့် မေးခွန်းတွင်လည်း どちら ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ef122c8c-007e-537d-b9d9-4d29228b62b9', '2675b9fb-0fbf-5c73-895e-f4f530f3e815', 3, 'fill_in_blank', 'grammar', 'interrogative_place_doko_dochira',
  'お国(くに)は ___ ですか。— ミャンマーです。', 'တစ်ဖက်လူ၏ နိုင်ငံကို ယဉ်ကျေးစွာ မေးရန် ဖြည့်ပါ။', '["どちら", "なん", "だれ", "どれ"]'::jsonb, 'どちら', 'နိုင်ငံ၊ ကုမ္ပဏီ၊ ကျောင်းအမည် မေးရာတွင် なん ဟု မမေးဘဲ どこ သို့မဟုတ် どちら ဖြင့် မေးရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5e3e36a4-d7e5-5bab-8348-0006c7a4a503', '2675b9fb-0fbf-5c73-895e-f4f530f3e815', 4, 'fill_in_blank', 'grammar', 'noun_modifier_no_origin_brand',
  'これは ___ の ワインですか。— フランスの ワインです。', 'ဒီဝိုင်က ဘယ်နိုင်ငံထုတ်လဲ ဟု မေးရန် ဖြည့်ပါ။', '["どこ", "だれ", "なん", "いくら"]'::jsonb, 'どこ', 'ထုတ်လုပ်ရာနိုင်ငံ/ကုမ္ပဏီကို မေးလျှင် どこの + Noun ပုံစံကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('05e1042b-5e79-5a28-9a47-aa30ece3b01a', '2675b9fb-0fbf-5c73-895e-f4f530f3e815', 5, 'multiple_choice', 'grammar', 'honorific_prefix_o_country',
  'တစ်ဖက်လူ၏ နိုင်ငံကို ယဉ်ကျေးစွာ မေးသော ဝါကျကို ရွေးပါ။', 'ယဉ်ကျေးမှုစည်းမျဉ်းအရ မှန်ကန်သော မေးခွန်းကို ရွေးပါ။', '["お国(くに)は どちらですか。", "私(わたし)の お国(くに)は ミャンマーです。", "お国(くに)は だれですか。", "国(くに)は なんですか。"]'::jsonb, 'お国(くに)は どちらですか。', 'お国 ဟူသော お〜 ရှေ့ဆက်ကို တစ်ဖက်လူ၏ နိုင်ငံမေးရာတွင်သာ သုံးပြီး မိမိနိုင်ငံအတွက် မသုံးရပါ။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('90991e36-5c52-5b22-9103-bd38f97ce93a', '2675b9fb-0fbf-5c73-895e-f4f530f3e815', 6, 'fill_in_blank', 'grammar', 'ko_so_a_do_system_overview',
  '自動販売機(じどうはんばいき)は ロビー___ です。', 'အလိုအလျောက်ဈေးရောင်းစက်က နားနေခန်းမှာပါ ဟု ပြောရန် ဝိဘတ်ဖြည့်ပါ။', '["は", "を", "の", "か"]'::jsonb, 'は', 'တည်နေရာပြ ဝါကျတွင် Topic နောက်၌ は ကို သုံးသည်။ (自動販売機は ロビーです ဟု တိုက်ရိုက်သုံးနိုင်သည်)', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4a9fd246-6e27-5cad-8633-63da26724596', '2675b9fb-0fbf-5c73-895e-f4f530f3e815', 7, 'multiple_choice', 'grammar', 'ko_so_a_do_system_overview',
  '「エレベーターは どこですか。」— ယဉ်ကျေးသော အဖြေကို ရွေးပါ။', 'ယဉ်ကျေးစွာ နေရာညွှန်ပြသော အဖြေကို ရွေးပါ။', '["あちらです。", "あれです。", "あのう。", "これです。"]'::jsonb, 'あちらです。', 'どこ/どちら မေးခွန်းကို こちら/そちら/あちら ဖြင့် ယဉ်ကျေးစွာ ဖြေနိုင်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('60a8f139-a196-5a70-983f-f08c2ed6dadf', '2675b9fb-0fbf-5c73-895e-f4f530f3e815', 8, 'fill_in_blank', 'grammar', 'noun_modifier_no_origin_brand',
  'この 靴(くつ)は ___ ですか。— 4800円(えん)です。', 'ဈေးနှုန်းမေးရန် ကွက်လပ်ဖြည့်ပါ။', '["いくら", "どこ", "何階(なんがい)", "どちら"]'::jsonb, 'いくら', 'ဈေးနှုန်းမေးမြန်းရာတွင် いくら ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('48f3f2d8-139f-5d6e-91b7-0d2846f1589d', '2675b9fb-0fbf-5c73-895e-f4f530f3e815', 9, 'multiple_choice', 'grammar', 'demonstrative_places_koko_soko_asoko',
  'စာသင်ခန်းထဲတွင် ဆရာနှင့်ကျောင်းသား အတူရှိနေစဉ် ''ဒီနေရာက စာသင်ခန်းပါ'' ဟု ပြောလိုလျှင် မည်သို့ပြောမည်နည်း။', 'နှစ်ဦးစလုံး တစ်နေရာတည်း ရှိနေချိန် သုံးရမည့် စကားလုံးကို ရွေးပါ။', '["ここは 教室(きょうしつ)です。", "そこは 教室(きょうしつ)です。", "あそこは 教室(きょうしつ)です。", "これは 教室(きょうしつ)です。"]'::jsonb, 'ここは 教室(きょうしつ)です。', 'ပြောသူနှင့် နားထောင်သူ နေရာတူအတွင်း ရှိနေလျှင် ここ ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('fc58e5c3-d480-5000-8b9f-1c33dc28fc4f', '2675b9fb-0fbf-5c73-895e-f4f530f3e815', 10, 'fill_in_blank', 'grammar', 'location_copula_noun_wa_place_desu',
  'すみません、ネクタイ売(う)り場(ば)は ___ ですか。— 3階(さんがい)です。', 'ဘယ်နှထပ်မှာလဲ ဟု မေးရန် ဖြည့်ပါ။', '["何階(なんがい)", "いくら", "だれ", "どなた"]'::jsonb, '何階(なんがい)', 'အထပ်ကို မေးလိုလျှင် 何階 (なんがい) ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('feb3d8c0-f7d3-5a0d-bc92-844c5a223c68', 'de6135b1-a84b-5e49-82fa-f63448d693ed', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b9f9aab6-ccb8-50bc-ae07-0167a79d48a0', 'feb3d8c0-f7d3-5a0d-bc92-844c5a223c68', 1, 'sentence_reorder', 'grammar', 'demonstrative_places_koko_soko_asoko',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ဒီနေရာက အစည်းအဝေးခန်း ဖြစ်ပါသည်)', '["会議室(かいぎしつ)", "は", "ここ", "です"]'::jsonb, 'ここ は 会議室(かいぎしつ) です', 'ここ + は + 会議室 + です ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('baefad2e-1a28-51f5-87c9-4c57f229b6ee', 'feb3d8c0-f7d3-5a0d-bc92-844c5a223c68', 2, 'sentence_reorder', 'grammar', 'location_copula_noun_wa_place_desu',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (ဓာတ်လှေကားက ဘယ်နေရာမှာ ရှိပါသနည်း)', '["エレベーター", "どこ", "は", "ですか"]'::jsonb, 'エレベーター は どこ ですか', 'エレベーター + は + どこ + ですか အစီအစဉ်အတိုင်း စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('07778516-f745-5d2b-8e62-559b9d3ab5da', 'feb3d8c0-f7d3-5a0d-bc92-844c5a223c68', 3, 'sentence_reorder', 'grammar', 'noun_modifier_no_origin_brand',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (အဲဒါက ဘယ်နိုင်ငံထုတ် ကင်မရာ ဖြစ်ပါသနည်း)', '["どこの", "カメラ", "それは", "ですか"]'::jsonb, 'それは どこの カメラ ですか', 'それは + どこの + カメラ + ですか ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('214b43d8-e2c6-53ab-896f-29ff0ccdab9b', 'feb3d8c0-f7d3-5a0d-bc92-844c5a223c68', 4, 'sentence_reorder', 'grammar', 'interrogative_place_doko_dochira',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (လူကြီးမင်း၏ ကုမ္ပဏီက ဘယ်ကုမ္ပဏီပါလဲ)', '["会社(かいしゃ)", "は", "どちら", "ですか"]'::jsonb, '会社(かいしゃ) は どちら ですか', '会社 + は + どちら + ですか ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('fa36cb5d-3800-5da2-bbb7-34f485956f06', 'feb3d8c0-f7d3-5a0d-bc92-844c5a223c68', 5, 'sentence_reorder', 'grammar', 'noun_modifier_no_origin_brand',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (အဲဒီ ဝိုင်အရက်ကို ပေးပါ)', '["ワインを", "その", "ください", "、"]'::jsonb, 'その ワインを 、 ください', 'その + ワインを + ください ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2224e178-62e1-5eac-a510-b0ea84cab93d', 'feb3d8c0-f7d3-5a0d-bc92-844c5a223c68', 6, 'multiple_choice', 'reading', 'location_copula_noun_wa_place_desu',
  'A: すみません、靴(くつ)売(う)り場(ば)は どこですか。B: 地下(ちか) 1階(いっかい)です。エレベーターは あちらです。', 'စာပိုဒ်ကို ဖတ်ပြီး ဖြေပါ။ ဖိနပ်အရောင်းနေရာသည် မည်သည့်အထပ်တွင် ရှိသနည်း။', '["မြေအောက် ၁ ထပ်", "မြေညီထပ်", "၂ ထပ်", "၃ ထပ်"]'::jsonb, 'မြေအောက် ၁ ထပ်', '地下 1階です ဟု ဖြေထားသောကြောင့် မြေအောက် ၁ ထပ် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6bbbf807-c9fb-58b0-b637-76a0de69e644', 'feb3d8c0-f7d3-5a0d-bc92-844c5a223c68', 7, 'multiple_choice', 'reading', 'noun_modifier_no_origin_brand',
  '店員(てんいん): いらっしゃいませ。客(きゃく): すみません、その ネクタイを 見(み)せてください。これは どこのですか。店員(てんいん): イタリアのです。3000円(えん)です。', 'ဖောက်သည်သည် နက်ကတိုင်အကြောင်း ဘာသိရသနည်း။', '["အီတလီထုတ်ဖြစ်ပြီး ၃၀၀၀ ယန်း ဖြစ်သည်", "ပြင်သစ်ထုတ်ဖြစ်ပြီး ၃၀၀၀ ယန်း ဖြစ်သည်", "အီတလီထုတ်ဖြစ်ပြီး ၃၀၀ ယန်း ဖြစ်သည်", "ဂျပန်ထုတ် ဖြစ်သည်"]'::jsonb, 'အီတလီထုတ်ဖြစ်ပြီး ၃၀၀၀ ယန်း ဖြစ်သည်', 'イタリアのです。3000円です ဟု ဆိုင်ဝန်ထမ်းက ဖြေထားသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9486a43d-79ec-5cf7-a7f6-9018979f20a9', 'feb3d8c0-f7d3-5a0d-bc92-844c5a223c68', 8, 'multiple_choice', 'reading', 'interrogative_place_doko_dochira',
  'リン: ミンスーさんの 大学(だいがく)は どちらですか。ミンスー: ヤンゴン大学(だいがく)です。そちらは？ リン: さくら大学(だいがく)です。', 'စာပိုဒ်အရ လင်း၏ တက္ကသိုလ်မှာ အဘယ်နည်း။', '["ဆာကူရာတက္ကသိုလ်", "ရန်ကုန်တက္ကသိုလ်", "တိုကျိုတက္ကသိုလ်", "အိုဆာကာတက္ကသိုလ်"]'::jsonb, 'ဆာကူရာတက္ကသိုလ်', 'リン က さくら大学です ဟု ဖြေထားသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('f13c9f7a-5cb0-584d-8b4c-0b85ee0ba881', 'de6135b1-a84b-5e49-82fa-f63448d693ed', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1a8ed293-9773-538e-bb5d-14488cdbae88', 'f13c9f7a-5cb0-584d-8b4c-0b85ee0ba881', 1, 'listening', 'listening', 'location_copula_noun_wa_place_desu',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ထမင်းစားဆောင်သည် မည်သည့်နေရာတွင် ရှိသနည်း။', '["၂ ထပ်", "မြေအောက် ၁ ထပ်", "၃ ထပ်", "၁ ထပ်"]'::jsonb, '၂ ထပ်', '食堂は 2階です ဟု ဖြေသွားသောကြောင့် ၂ ထပ် ဖြစ်သည်။', 'u03_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9b5b6c70-5576-5f0a-9b8e-7a9a00e01d8d', 'f13c9f7a-5cb0-584d-8b4c-0b85ee0ba881', 2, 'listening', 'listening', 'interrogative_place_doko_dochira',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'အမျိုးသမီး၏ နိုင်ငံမှာ မည်သည့်နိုင်ငံ ဖြစ်သနည်း။', '["ထိုင်း", "အင်ဒိုနီးရှား", "မြန်မာ", "ဂျပန်"]'::jsonb, 'ထိုင်း', 'タイです (バンコクから来ました) ဟု ဖြေသွားသောကြောင့် ထိုင်းနိုင်ငံ ဖြစ်သည်။', 'u03_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('afacf821-cdbe-5b5b-b036-a6fdcf5b9ace', 'f13c9f7a-5cb0-584d-8b4c-0b85ee0ba881', 3, 'listening', 'listening', 'noun_modifier_no_origin_brand',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ကွန်ပျူတာသည် မည်သည့်နိုင်ငံထုတ် ဖြစ်သနည်း။', '["ဂျပန်", "အမေရိက", "ဂျာမနီ", "တရုတ်"]'::jsonb, 'ဂျပန်', '日本のコンピューターです ဟု ဖြေသွားသောကြောင့် ဂျပန်ထုတ် ဖြစ်သည်။', 'u03_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ea35e887-0381-5a94-b586-df846a81709f', 'f13c9f7a-5cb0-584d-8b4c-0b85ee0ba881', 4, 'listening', 'listening', 'noun_modifier_no_origin_brand',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ဝိုင်အရက်၏ ဈေးနှုန်းမှာ ဘယ်လောက်လဲ။', '["၂၅၀၀ ယန်း", "၁၅၀၀ ယန်း", "၃၅၀၀ ယန်း", "၅၀၀ ယန်း"]'::jsonb, '၂၅၀၀ ယန်း', '2500円です ဟု ပြောသွားသောကြောင့် ၂၅၀၀ ယန်း ဖြစ်သည်။', 'u03_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3c0a926b-5f8d-573a-9a6d-29d0f28162cd', 'f13c9f7a-5cb0-584d-8b4c-0b85ee0ba881', 5, 'listening', 'listening', 'demonstrative_places_koko_soko_asoko',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ရုံးခန်းသည် မည်သည့်နေရာတွင် ရှိသနည်း။', '["ဟိုဘက် ၃ ထပ်မှာ", "ဒီဘက် ၁ ထပ်မှာ", "မြေအောက်ထပ်မှာ", "၂ ထပ်မှာ"]'::jsonb, 'ဟိုဘက် ၃ ထပ်မှာ', 'あちらです。3階です ဟု ပြောသွားသည်။', 'u03_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7db792bc-37af-50aa-8db1-d7a5877f5d7c', 'f13c9f7a-5cb0-584d-8b4c-0b85ee0ba881', 6, 'listening', 'listening', 'location_copula_noun_wa_place_desu',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'တာနာကာသည် မည်သည့်အခန်းတွင် ရှိသနည်း။', '["အစည်းအဝေးခန်း", "စာသင်ခန်း", "ဧည့်ကြိုကောင်တာ", "ထမင်းစားဆောင်"]'::jsonb, 'အစည်းအဝေးခန်း', '田中さんは会議室です ဟု ပြောသွားသောကြောင့် အစည်းအဝေးခန်း ဖြစ်သည်။', 'u03_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('3e314558-ad77-5a7b-85fc-43a015af2fe6', 'N5', 4, '第4課：時間と動詞', 'သင်ခန်းစာ ၄ - အချိန်၊ နေ့စဉ်လုပ်ငန်းနှင့် ကြိယာကာလများ', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', '3e314558-ad77-5a7b-85fc-43a015af2fe6', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u04_c01", "card_type": "grammar", "title_ja": "今 〜時 〜分 です", "title_my": "နာရီနှင့် မိနစ် ပြောဆိုခြင်း", "grammar_pattern": "今(いま) 〜時(じ) 〜分(ふん/ぷん) です", "grammar_tag": "telling_time_ima_ji_fun_desu", "body_my": "နာရီကို 〜時 (じ) ဖြင့် ပြောပြီး ၄ နာရီ (よじ)၊ ၇ နာရီ (しちじ)၊ ၉ နာရီ (くじ) ကို သတိပြုပါ။ မိနစ်တွင် ၂၊ ၅၊ ၇၊ ၉ နောက်၌ ふん ဖြစ်ပြီး ၁ (いっぷん)၊ ၃ (さんぷん)၊ ၄ (よんぷん)၊ ၆ (ろっぷん)၊ ၈ (はっぷん)၊ ၁၀ (じゅっぷん) နောက်၌ ぷん ဟု အသံပြောင်းသည်။", "examples": [{"ja": "今(いま) 午前(ごぜん) 9時(くじ) 15分(じゅうごふん)です。", "my": "အခု နံနက် ၉ နာရီ ၁၅ မိနစ် ဖြစ်ပါသည်။"}, {"ja": "ニューヨークは 今(いま) 何時(なんじ)ですか。", "my": "နယူးယောက်မှာ အခု ဘယ်နှနာရီ ဖြစ်ပါသလဲ။"}]}, {"id": "u04_c02", "card_type": "grammar", "title_ja": "Vます / Vません / Vました / Vませんでした", "title_my": "ယဉ်ကျေးသော ကြိယာကာလ ၄ မျိုး", "grammar_pattern": "Vます / Vません / Vました / Vませんでした", "grammar_tag": "polite_verb_conjugation_masu_tenses", "body_my": "ます သည် ပစ္စုပ္ပန်/အနာဂတ် အဟုတ်၊ ません သည် အငြင်း၊ ました သည် အတိတ် အဟုတ်၊ ませんでした သည် အတိတ် အငြင်း ဖြစ်သည်။ သတိပြုရန်မှာ ကြိယာမေးခွန်းကို はい、そうです ဟု မဖြေရဘဲ ကြိယာကိုယ်တိုင် (ဥပမာ はい、勉強しました) ဖြင့် ပြန်ဖြေရသည်။", "examples": [{"ja": "きのう 勉強(べんきょう)しましたか。— いいえ、勉強(べんきょう)しませんでした。", "my": "မနေ့က စာလေ့လာခဲ့သလား။ — ဟင့်အင်း၊ မလေ့လာခဲ့ပါဘူး။"}]}, {"id": "u04_c03", "card_type": "grammar", "title_ja": "Noun（time）に V", "title_my": "အချိန်ဝိဘတ် に အသုံးပြုပုံ စည်းမျဉ်း ၃ မျိုး", "grammar_pattern": "Time に Verb", "grammar_tag": "time_particle_ni_with_verbs", "body_my": "၁။ တိကျသော နာရီ/ရက်စွဲ (ဥပမာ 6時, 7月10日) နောက်တွင် に မဖြစ်မနေ ထည့်ရသည်။ ၂။ きょう, きのう, あした, いま, まいにち ကဲ့သို့ နှိုင်းယှဉ်အချိန်စကားလုံးများ နောက်တွင် に လုံးဝ မထည့်ရပါ။ ၃။ ရက်သတ္တပတ်နေ့ (月曜日) နှင့် မနက်/ည (あさ) နောက်တွင် に ထည့်နိုင်သလို ဖြုတ်နိုင်သည်။", "examples": [{"ja": "毎朝(まいあさ) 6時(ろくじ)に 起(お)きます。", "my": "မနက်တိုင်း ၆ နာရီမှာ အိပ်ရာထပါသည်။"}, {"ja": "あした 働(はたら)きます。", "my": "မနက်ဖြန် အလုပ်လုပ်ပါမည်။ (あした နောက်တွင် に မထည့်ပါ)"}]}, {"id": "u04_c04", "card_type": "grammar", "title_ja": "Noun1 から Noun2 まで", "title_my": "စမှတ် (から) နှင့် ဆုံးမှတ် (まで)", "grammar_pattern": "Noun1 から Noun2 まで", "grammar_tag": "range_particles_kara_made", "body_my": "မြန်မာလို ''〜ကနေ 〜အထိ'' နှင့် တူညီသည်။ အချိန် သို့မဟုတ် နေရာ၏ အစနှင့် အဆုံးကို ပြရန် သုံးသည်။ から သို့မဟုတ် まで ကို တစ်ခုတည်းလည်း သုံးနိုင်ပြီး နောက်တွင် です ကို တိုက်ရိုက်တွဲနိုင်သည်။", "examples": [{"ja": "銀行(ぎんこう)は 9時(くじ)から 3時(さんじ)までです。", "my": "ဘဏ်က ၉ နာရီကနေ ၃ နာရီအထိ ဖြစ်ပါသည်။"}, {"ja": "月曜日(げつようび)から 金曜日(きんようび)まで 働(はたら)きます。", "my": "တနင်္လာနေ့ကနေ သောကြာနေ့အထိ အလုပ်လုပ်ပါသည်။"}]}, {"id": "u04_c05", "card_type": "grammar", "title_ja": "Noun1 と Noun2 / Sentence ね", "title_my": "နာမ်တွဲဆက် と နှင့် အဆုံးသတ် ね", "grammar_pattern": "Noun1 と Noun2 / Sentence ね", "grammar_tag": "noun_conjunction_particle_to", "body_my": "နာမ်နှစ်ခုကို ''နှင့်'' ဟု ဆက်လိုလျှင် と ကို သုံးသည်။ ဝါကျအဆုံးတွင် ね ထည့်ခြင်းဖြင့် နားထောင်သူ၏ သဘောတူညီမှု သို့မဟုတ် စာနာနားလည်မှု (ဥပမာ 大変ですね = မလွယ်ဘူးနော်) ကို ဖော်ပြသည်။", "examples": [{"ja": "銀行(ぎんこう)の 休(やす)みは 土曜日(どようび)と 日曜日(にちようび)です。", "my": "ဘဏ်ပိတ်ရက်က စနေနေ့နှင့် တနင်္ဂနွေနေ့ ဖြစ်ပါသည်။"}, {"ja": "毎日(まいにち) 10時(じゅうじ)まで 働(はたら)きますか。大変(たいへん)ですね。", "my": "နေ့တိုင်း ၁၀ နာရီအထိ အလုပ်လုပ်ရသလား။ မလွယ်ဘူးနော်။"}]}, {"id": "u04_c06", "card_type": "vocab_summary", "title_ja": "第4課の動詞と曜日", "title_my": "သင်ခန်းစာ ၄ အခြေခံ ကြိယာများနှင့် နေ့ရက်များ", "body_my": "နေ့စဉ်သုံး ကြိယာ ၆ ခုနှင့် ရက်သတ္တပတ် ၇ ရက်ကို မှတ်သားပါ။", "items": [{"ja": "起きます", "reading": "おきます", "my": "အိပ်ရာထသည်"}, {"ja": "寝ます", "reading": "ねます", "my": "အိပ်သည်"}, {"ja": "働きます", "reading": "はたらきます", "my": "အလုပ်လုပ်သည်"}, {"ja": "休みます", "reading": "やすみます", "my": "အနားယူသည်"}, {"ja": "勉強します", "reading": "べんきょうします", "my": "လေ့လာသည်"}, {"ja": "終わります", "reading": "おわります", "my": "ပြီးဆုံးသည်"}, {"ja": "月・火・水・木", "reading": "げつ・か・すい・もく", "my": "တနင်္လာ၊ အင်္ဂါ၊ ဗုဒ္ဓဟူး၊ ကြာသပတေး"}, {"ja": "金・土・日", "reading": "きん・ど・にち", "my": "သောကြာ၊ စနေ၊ တနင်္ဂနွေ"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b536a69c-ee45-5a39-8632-70895f572487', 'acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', 1, 'multiple_choice', 'vocab', 'vocab_wake_up',
  '起(お)きます', 'အောက်ပါကြိယာ၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["အိပ်ရာထသည်", "အိပ်သည်", "အလုပ်လုပ်သည်", "အနားယူသည်"]'::jsonb, 'အိပ်ရာထသည်', '起きます (おきます) သည် အိပ်ရာထသည် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('667eb455-d694-5340-9834-d57a277d9353', 'acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', 2, 'multiple_choice', 'vocab', 'vocab_study',
  '勉強(べんきょう)します', 'အောက်ပါကြိယာ၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["လေ့လာသည်", "ပြီးဆုံးသည်", "အလုပ်လုပ်သည်", "အိပ်သည်"]'::jsonb, 'လေ့လာသည်', '勉強します (べんきょうします) သည် လေ့လာသည် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4491b9b3-6091-514a-b6d2-f8f03c62f6be', 'acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', 3, 'multiple_choice', 'vocab', 'vocab_kanji_post_office',
  '郵便局', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["ゆうびんきょく", "としょかん", "びじゅつかん", "ぎんこう"]'::jsonb, 'ゆうびんきょく', '郵便局 ကို ゆうびんきょく (စာတိုက်) ဟု ဖတ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b1282369-e0df-51ae-9bac-16bd75022eb0', 'acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', 4, 'multiple_choice', 'vocab', 'vocab_kanji_library',
  '図書館', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["としょかん", "びじゅつかん", "ゆうびんきょく", "かいぎしつ"]'::jsonb, 'としょかん', '図書館 ကို としょかん (စာကြည့်တိုက်) ဟု ဖတ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('aab3e409-882a-5e2d-b52d-e1986bb2d86d', 'acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', 5, 'multiple_choice', 'vocab', 'vocab_art_museum',
  '美術館(びじゅつかん)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["အနုပညာပြတိုက်", "စာကြည့်တိုက်", "ကုန်တိုက်", "စာတိုက်"]'::jsonb, 'အနုပညာပြတိုက်', '美術館 (びじゅつかん) သည် အနုပညာပြတိုက် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('89a6640f-5147-5060-b721-9a937f9b3057', 'acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', 6, 'multiple_choice', 'vocab', 'vocab_yesterday',
  'きのう', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["မနေ့က", "ဒီနေ့", "မနက်ဖြန်", "တစ်နေ့က"]'::jsonb, 'မနေ့က', 'きのう သည် မနေ့က၊ きょう သည် ဒီနေ့၊ あした သည် မနက်ဖြန် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('792ed145-7b2f-5069-9a98-68f0ce268543', 'acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', 7, 'multiple_choice', 'vocab', 'vocab_wednesday',
  '水曜日(すいようび)', 'အောက်ပါနေ့ရက်၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ဗုဒ္ဓဟူးနေ့", "တနင်္လာနေ့", "အင်္ဂါနေ့", "ကြာသပတေးနေ့"]'::jsonb, 'ဗုဒ္ဓဟူးနေ့', '水曜日 (すいようび) သည် ဗုဒ္ဓဟူးနေ့ ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d310565f-ac76-55a0-82e8-c99bc036f98a', 'acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', 8, 'multiple_choice', 'vocab', 'vocab_saturday',
  '土曜日(どようび)', 'အောက်ပါနေ့ရက်၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["စနေနေ့", "သောကြာနေ့", "တနင်္ဂနွေနေ့", "ကြာသပတေးနေ့"]'::jsonb, 'စနေနေ့', '土曜日 (どようび) သည် စနေနေ့ ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('50a8205a-57fb-57e7-be62-c510cdb159fa', 'acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', 9, 'multiple_choice', 'vocab', 'vocab_every_morning',
  '毎朝(まいあさ)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["မနက်တိုင်း", "နေ့တိုင်း", "ညတိုင်း", "ဒီနေ့မနက်"]'::jsonb, 'မနက်တိုင်း', '毎朝 (まいあさ) သည် မနက်တိုင်း ဖြစ်သည်။ けさ သည် ဒီနေ့မနက် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3bfa9b0c-26a5-5cfe-9786-1acbc9e4690f', 'acec1373-4b6f-59ac-9bb2-a3aaac23c9d3', 10, 'multiple_choice', 'vocab', 'vocab_exam',
  '試験(しけん)', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["စာမေးပွဲ", "အစည်းအဝေး", "ရုပ်ရှင်", "နေ့ခင်းနားချိန်"]'::jsonb, 'စာမေးပွဲ', '試験 (しけん) သည် စာမေးပွဲ ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('62447f89-3f88-5d5c-98b0-801c43fbbab1', '3e314558-ad77-5a7b-85fc-43a015af2fe6', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e752d956-c6cb-5d82-9c9b-728f4818e1e6', '62447f89-3f88-5d5c-98b0-801c43fbbab1', 1, 'multiple_choice', 'grammar', 'telling_time_ima_ji_fun_desu',
  '4時 10分', 'အောက်ပါအချိန်၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["よじ じゅっぷん", "よんじ じゅうふん", "しじ じゅっぷん", "よじ じゅうふん"]'::jsonb, 'よじ じゅっぷん', '၄ နာရီကို よじ ဟု ဖတ်ပြီး ၁၀ မိနစ်ကို じゅっぷん ဟု ဖတ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('85f80ad6-8c11-5a2e-a80e-faee121f5812', '62447f89-3f88-5d5c-98b0-801c43fbbab1', 2, 'multiple_choice', 'grammar', 'telling_time_ima_ji_fun_desu',
  '9時 5分', 'အောက်ပါအချိန်၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["くじ ごふん", "きゅうじ ごぷん", "くじ ごぷん", "くうじ ごふん"]'::jsonb, 'くじ ごふん', '၉ နာရီကို くじ ဟု ဖတ်ပြီး ၅ မိနစ်ကို ごふん ဟု ဖတ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bb1548ff-5230-5bf8-8240-fdb29ed5fcd0', '62447f89-3f88-5d5c-98b0-801c43fbbab1', 3, 'fill_in_blank', 'grammar', 'polite_verb_conjugation_masu_tenses',
  'きのう 10時(じゅうじ)まで 勉強(べんきょう)___。', 'မနေ့က ၁၀ နာရီအထိ စာလေ့လာခဲ့သည် ဟု အတိတ်ကာလ ဖြည့်ပါ။', '["しました", "します", "しません", "しませんです"]'::jsonb, 'しました', 'きのう (မနေ့က) ဖြစ်သောကြောင့် အတိတ်အဟုတ် しました ကို သုံးရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('25145565-b4ce-503c-adb5-3da0a2a4a63e', '62447f89-3f88-5d5c-98b0-801c43fbbab1', 4, 'multiple_choice', 'grammar', 'polite_verb_conjugation_masu_tenses',
  '「きのう 働(はたら)きましたか。」— မှန်ကန်သော အငြင်းအဖြေကို ရွေးပါ။', 'ကြိယာမေးခွန်းအတွက် မှန်ကန်သော အဖြေကို ရွေးပါ။', '["いいえ、働(はたら)きませんでした。", "いいえ、そうじゃありません。", "いいえ、違(ちが)います。", "いいえ、働(はたら)きません。"]'::jsonb, 'いいえ、働(はたら)きませんでした。', 'ကြိယာမေးခွန်းကို そうです/違います ဟု မဖြေရဘဲ မေးသောကြိယာ၏ အတိတ်အငြင်း 働きませんでした ဖြင့် ဖြေရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('cafc3a57-ade1-561d-af3b-6483c153afaa', '62447f89-3f88-5d5c-98b0-801c43fbbab1', 5, 'fill_in_blank', 'grammar', 'time_particle_ni_with_verbs',
  '私(わたし)は 毎朝(まいあさ) 6時(ろくじ)___ 起(お)きます。', 'တိကျသော နာရီနောက်တွင် မှန်ကန်သော ဝိဘတ်ကို ဖြည့်ပါ။', '["に", "を", "は", "へ"]'::jsonb, 'に', '၆ နာရီကဲ့သို့ တိကျသော အချိန်နောက်တွင် に ကို ထည့်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('fd04a570-3d1d-5f36-9d33-1280550a72a9', '62447f89-3f88-5d5c-98b0-801c43fbbab1', 6, 'multiple_choice', 'grammar', 'time_particle_ni_with_verbs',
  'အောက်ပါတို့အနက် に ထည့်ရန် မလိုသော (ထည့်လျှင်မှားသော) ဝါကျကို ရွေးပါ။', 'に အသုံးမှန်သော ဝါကျကို ရွေးပါ။', '["あした 休(やす)みます。", "あしたに 休(やす)みます。", "いまに 勉強(べんきょう)します。", "きのうに 寝(ね)ました。"]'::jsonb, 'あした 休(やす)みます。', 'きょう・きのう・あした・いま ကဲ့သို့ နှိုင်းယှဉ်အချိန်စကားလုံးများ နောက်တွင် に လုံးဝ မထည့်ရပါ။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5268949a-5e15-565e-9c4b-a1d95e58a2d0', '62447f89-3f88-5d5c-98b0-801c43fbbab1', 7, 'fill_in_blank', 'grammar', 'range_particles_kara_made',
  '図書館(としょかん)は 9時(くじ)___ 5時(ごじ)までです。', '၉ နာရီကနေ ၅ နာရီအထိ ဟု ဖြည့်ပါ။', '["から", "に", "と", "は"]'::jsonb, 'から', 'စမှတ်ကို ပြရန် から (ကနေ) ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5c082f63-9e5f-5abc-b292-8b12571e008d', '62447f89-3f88-5d5c-98b0-801c43fbbab1', 8, 'fill_in_blank', 'grammar', 'noun_conjunction_particle_to',
  'デパートの 休(やす)みは 火曜日(かようび)___ 水曜日(すいようび)です。', 'အင်္ဂါနေ့နှင့် ဗုဒ္ဓဟူးနေ့ ဟု ဖြည့်ပါ။', '["と", "に", "から", "まで"]'::jsonb, 'と', 'နာမ်နှစ်ခုကို ''နှင့်'' ဟု ဆက်ရန် と ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5de86f41-6bb2-514c-9802-ffe1f455d38e', '62447f89-3f88-5d5c-98b0-801c43fbbab1', 9, 'fill_in_blank', 'grammar', 'sentence_final_particle_ne',
  '毎日(まいにち) 夜(よる) 11時(じゅういちじ)まで 働(はたら)きますか。大変(たいへん)です___。', 'စာနာနားလည်ကြောင်း ပြောရန် ဝါကျအဆုံးသတ် ဝိဘတ်ဖြည့်ပါ။', '["ね", "か", "は", "を"]'::jsonb, 'ね', 'နားထောင်သူ၏ စာနာမှု/သဘောတူမှုကို ပြရန် ね ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8f6c2ea8-51f5-5185-8687-f1d9910f9f41', '62447f89-3f88-5d5c-98b0-801c43fbbab1', 10, 'fill_in_blank', 'grammar', 'polite_verb_conjugation_masu_tenses',
  'おととい 映画(えいが)を 見(み)___。忙(いそが)しかったです。', 'တစ်နေ့က ရုပ်ရှင် မကြည့်ခဲ့ပါ ဟု အတိတ်အငြင်း ဖြည့်ပါ။', '["ませんでした", "ません", "ました", "ます"]'::jsonb, 'ませんでした', 'おととい (တစ်နေ့က) အတိတ်အငြင်းအတွက် ませんでした ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('45aeb035-d4d1-5167-9881-0ea5e4808b0a', '3e314558-ad77-5a7b-85fc-43a015af2fe6', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c1bb7ddc-fd0b-50a6-a7a3-79a03ecb7e3d', '45aeb035-d4d1-5167-9881-0ea5e4808b0a', 1, 'sentence_reorder', 'grammar', 'time_particle_ni_with_verbs',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ကျွန်တော်သည် မနက်တိုင်း ၆ နာရီခွဲမှာ အိပ်ရာထပါသည်)', '["6時半(ろくじはん)に", "毎朝(まいあさ)", "起(お)きます", "私(わたし)は"]'::jsonb, '私(わたし)は 毎朝(まいあさ) 6時半(ろくじはん)に 起(お)きます', '私(わたし)は + 毎朝 + 6時半に + 起きます ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('937db52b-6488-5f02-adea-e3ef5a0fd97c', '45aeb035-d4d1-5167-9881-0ea5e4808b0a', 2, 'sentence_reorder', 'grammar', 'range_particles_kara_made',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (စာတိုက်က ၉ နာရီကနေ ၄ နာရီအထိ ဖြစ်ပါသည်)', '["4時(よじ)までです", "郵便局(ゆうびんきょく)は", "から", "9時(くじ)"]'::jsonb, '郵便局(ゆうびんきょく)は 9時(くじ) から 4時(よじ)までです', '郵便局は + 9時から + 4時までです ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6529b217-229b-5ca7-b36d-4f7d2516982d', '45aeb035-d4d1-5167-9881-0ea5e4808b0a', 3, 'sentence_reorder', 'grammar', 'polite_verb_conjugation_masu_tenses',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (မနေ့ညက ၁၁ နာရီမှာ အိပ်ခဲ့ပါသည်)', '["寝(ね)ました", "11時(じゅういちじ)に", "きのうの", "晩(ばん)"]'::jsonb, 'きのうの 晩(ばん) 11時(じゅういちじ)に 寝(ね)ました', 'きのうの晩 (မနေ့ည) + 11時に + 寝ました ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6d46d749-75ef-5e11-a849-d4c28fad9188', '45aeb035-d4d1-5167-9881-0ea5e4808b0a', 4, 'sentence_reorder', 'grammar', 'noun_conjunction_particle_to',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ဘဏ်ပိတ်ရက်က စနေနေ့နှင့် တနင်္ဂနွေနေ့ ဖြစ်ပါသည်)', '["日曜日(にちようび)です", "土曜日(どようび)と", "休(やす)みは", "銀行(ぎんこう)の"]'::jsonb, '銀行(ぎんこう)の 休(やす)みは 土曜日(どようび)と 日曜日(にちようび)です', '銀行の休みは + 土曜日と + 日曜日です ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('dddb7f65-6ac5-5e18-9cd8-046b6d2dd1a6', '45aeb035-d4d1-5167-9881-0ea5e4808b0a', 5, 'sentence_reorder', 'grammar', 'telling_time_ima_ji_fun_desu',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (အခု ဘယ်နှနာရီ ဘယ်နှမိနစ် ဖြစ်ပါသလဲ)', '["今(いま)", "ですか", "何分(なんぷん)", "何時(なんじ)"]'::jsonb, '今(いま) 何時(なんじ) 何分(なんぷん) ですか', '今 + 何時 + 何分 + ですか ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f9ccb748-6f50-51c4-86b2-65e61b62da8f', '45aeb035-d4d1-5167-9881-0ea5e4808b0a', 6, 'multiple_choice', 'reading', 'range_particles_kara_made',
  'さくら銀行(ぎんこう)は 午前(ごぜん) 9時(くじ)から 午後(ごご) 3時(さんじ)までです。休(やす)みは 土曜日(どようび)と 日曜日(にちようび)です。', 'စာပိုဒ်ကို ဖတ်ပြီး ဖြေပါ။ စနေနေ့တွင် ဆာကူရာဘဏ် ဖွင့်ပါသလား။', '["မဖွင့်ပါ (ပိတ်ရက် ဖြစ်သည်)", "နံနက် ၉ နာရီမှ ၃ နာရီအထိ ဖွင့်သည်", "နံနက်ပိုင်းသာ ဖွင့်သည်", "တနင်္ဂနွေနေ့သာ ပိတ်သည်"]'::jsonb, 'မဖွင့်ပါ (ပိတ်ရက် ဖြစ်သည်)', '休みは 土曜日と 日曜日です ဟု ဖော်ပြထားသောကြောင့် စနေနေ့တွင် ပိတ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('24e6cdaa-f3de-58a2-bfcd-70a471a68868', '45aeb035-d4d1-5167-9881-0ea5e4808b0a', 7, 'multiple_choice', 'reading', 'polite_verb_conjugation_masu_tenses',
  'A: ミンスーさん、きのう 勉強(べんきょう)しましたか。B: いいえ、きのうは 休(やす)みました。おととい 勉強(べんきょう)しました。', 'မင်းသူသည် မည်သည့်နေ့က စာလေ့လာခဲ့သနည်း။', '["တစ်နေ့က (おととい)", "မနေ့က (きのう)", "ဒီနေ့ (きょう)", "မလေ့လာခဲ့ပါ"]'::jsonb, 'တစ်နေ့က (おととい)', 'きのうは 休みました。おととい 勉強しました ဟု ဖြေထားသောကြောင့် တစ်နေ့က လေ့လာခဲ့သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d4ce489f-d5a9-56da-bdf3-e3b70313a948', '45aeb035-d4d1-5167-9881-0ea5e4808b0a', 8, 'multiple_choice', 'reading', 'time_particle_ni_with_verbs',
  '私(わたし)は 毎日(まいにち) 7時(しちじ)に 起(お)きます。会社(かいしゃ)は 8時半(はちじはん)から 5時半(ごじはん)までです。夜(よる) 11時半(じゅういちじはん)に 寝(ね)ます。', 'စာပိုဒ်အရ ကုမ္ပဏီအလုပ်ချိန်မှာ မည်မျှကြာသနည်း။', '["၉ နာရီ (၈:၃၀ မှ ၅:၃၀ အထိ)", "၈ နာရီ", "၇ နာရီ", "၁၀ နာရီ"]'::jsonb, '၉ နာရီ (၈:၃၀ မှ ၅:၃၀ အထိ)', '8時半から 5時半まで (နံနက် ၈:၃၀ မှ ညနေ ၅:၃၀ အထိ) ဖြစ်သောကြောင့် ၉ နာရီကြာသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('b4e422ce-ffcd-5ef9-b84a-a6ec63f06676', '3e314558-ad77-5a7b-85fc-43a015af2fe6', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4ab1a01b-c609-585d-873a-3111305352f0', 'b4e422ce-ffcd-5ef9-b84a-a6ec63f06676', 1, 'listening', 'listening', 'telling_time_ima_ji_fun_desu',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'အခု ဘယ်နှနာရီ ဖြစ်သနည်း။', '["နံနက် ၈ နာရီ ၁၅ မိနစ်", "နံနက် ၉ နာရီ ၁၅ မိနစ်", "ညနေ ၈ နာရီ ၁၅ မိနစ်", "နံနက် ၈ နာရီ ၅၀ မိနစ်"]'::jsonb, 'နံနက် ၈ နာရီ ၁၅ မိနစ်', '午前 8時15分です ဟု ပြောသွားသောကြောင့် နံနက် ၈ နာရီ ၁၅ မိနစ် ဖြစ်သည်။', 'u04_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('03d309aa-fc6b-5bba-9f80-cb9b3b825a15', 'b4e422ce-ffcd-5ef9-b84a-a6ec63f06676', 2, 'listening', 'listening', 'range_particles_kara_made',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'စာကြည့်တိုက်သည် ဘယ်အချိန်အထိ ဖွင့်သနည်း။', '["ညနေ ၆ နာရီ", "ညနေ ၅ နာရီ", "ညနေ ၄ နာရီ", "ည ၇ နာရီ"]'::jsonb, 'ညနေ ၆ နာရီ', '9時半から 6時までです ဟု ဖြေသွားသောကြောင့် ညနေ ၆ နာရီအထိ ဖြစ်သည်။', 'u04_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('67a703f1-8a9a-5687-ad0e-a427aa73aa7d', 'b4e422ce-ffcd-5ef9-b84a-a6ec63f06676', 3, 'listening', 'listening', 'polite_verb_conjugation_masu_tenses',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'ပြောသူသည် မနေ့ညက ဘယ်အချိန်တွင် အိပ်ခဲ့သနည်း။', '["၁၂ နာရီ", "၁၁ နာရီ", "၁၀ နာရီ", "၁ နာရီ"]'::jsonb, '၁၂ နာရီ', '12時に 寝ました ဟု ပြောသွားသောကြောင့် ၁၂ နာရီ ဖြစ်သည်။', 'u04_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e5abfb00-630e-5170-ae5f-4c0b098c5acd', 'b4e422ce-ffcd-5ef9-b84a-a6ec63f06676', 4, 'listening', 'listening', 'noun_conjunction_particle_to',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'အနုပညာပြတိုက် ပိတ်ရက်မှာ မည်သည့်နေ့ ဖြစ်သနည်း။', '["တနင်္လာနေ့", "အင်္ဂါနေ့", "စနေနေ့", "တနင်္ဂနွေနေ့"]'::jsonb, 'တနင်္လာနေ့', '月曜日です ဟု ပြောသွားသောကြောင့် တနင်္လာနေ့ ဖြစ်သည်။', 'u04_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('45b8a38a-e427-5756-94eb-0e5d2227da02', 'b4e422ce-ffcd-5ef9-b84a-a6ec63f06676', 5, 'listening', 'listening', 'polite_verb_conjugation_masu_tenses',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'မင်းသူသည် မနေ့က အလုပ်လုပ်ခဲ့ပါသလား။', '["မလုပ်ခဲ့ပါ (နားခဲ့သည်)", "လုပ်ခဲ့ပါသည်", "နံနက်ပိုင်းသာ လုပ်ခဲ့သည်", "စာလေ့လာခဲ့သည်"]'::jsonb, 'မလုပ်ခဲ့ပါ (နားခဲ့သည်)', 'いいえ、働きませんでした。休みました ဟု ဖြေသွားသည်။', 'u04_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b18ffc28-7dbe-5395-bf73-fc71cc4ec2e8', 'b4e422ce-ffcd-5ef9-b84a-a6ec63f06676', 6, 'listening', 'listening', 'time_particle_ni_with_verbs',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'စာမေးပွဲသည် မည်သည့်နေ့တွင် ရှိသနည်း။', '["သောကြာနေ့", "ကြာသပတေးနေ့", "ဗုဒ္ဓဟူးနေ့", "စနေနေ့"]'::jsonb, 'သောကြာနေ့', '金曜日です ဟု ပြောသွားသောကြောင့် သောကြာနေ့ ဖြစ်သည်။', 'u04_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;