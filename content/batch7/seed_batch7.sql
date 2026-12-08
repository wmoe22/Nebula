-- Idempotent seed generated from batch7
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('174daeb9-7fc2-5b17-891a-062bf2a11509', 'N5', 13, '第13課：願望と移動の目的', 'သင်ခန်းစာ ၁၃ - ဆန္ဒဖော်ပြခြင်းနှင့် သွားလာမှုရည်ရွယ်ချက်', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('77ab689d-ca12-520d-b65e-fbe13d709396', '174daeb9-7fc2-5b17-891a-062bf2a11509', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u13_c01", "card_type": "grammar", "title_ja": "Noun が ほしいです", "title_my": "ပစ္စည်းလိုချင်ကြောင်း ဖော်ပြခြင်း (ほしい)", "grammar_pattern": "Noun が ほしいです / ほしくないです", "grammar_tag": "desire_for_object_noun_ga_hoshii", "body_my": "ပစ္စည်းတစ်ခုခုကို လိုချင်ကြောင်း ပြောလိုလျှင် လိုချင်သည့်နာမ်နောက်တွင် が ကို ထည့်ပြီး ほしいです (い-နာမဝိသေသန) ကို သုံးရသည်။ မိမိ (私) ၏ ဆန္ဒနှင့် တစ်ဖက်လူ (あなた) ကို မေးရာတွင်သာ သုံးနိုင်ပြီး တတိယလူအတွက် မသုံးရပါ။", "examples": [{"ja": "わたしは 新(あたら)しい パソコンが ほしいです。", "my": "ကျွန်တော် ကွန်ပျူတာအသစ်တစ်လုံး လိုချင်ပါသည်။"}, {"ja": "今(いま)、何(なに)が いちばん ほしいですか。", "my": "အခု ဘာကို အလိုချင်ဆုံးလဲ။"}]}, {"id": "u13_c02", "card_type": "grammar", "title_ja": "Vます-stem + たいです", "title_my": "ပြုလုပ်ချင်ကြောင်း ဖော်ပြခြင်း (〜たいです)", "grammar_pattern": "Vます-stem + たいです / たくないです", "grammar_tag": "desire_for_action_v_tai", "body_my": "ကြိယာ ます-stem တွင် たいです ကပ်၍「〜ချင်ပါသည်」ဟု ပြောနိုင်သည်။ い-နာမဝိသေသနကဲ့သို့ ပြောင်းလဲနိုင်ပြီး (〜たくないです, 〜たかったです) を အစား が ကိုလည်း သုံးနိုင်သည်။", "examples": [{"ja": "わたしは 沖縄(おきなわ)へ 行(い)きたいです。", "my": "ကျွန်တော် အိုကီနာဝါသို့ သွားချင်ပါသည်။"}, {"ja": "冷(つめ)たい 水(みず)を / が 飲(の)みたいです。", "my": "ရေအေးအေး သောက်ချင်ပါသည်။"}]}, {"id": "u13_c03", "card_type": "grammar", "title_ja": "Place へ Vます / Action Noun に 行きます", "title_my": "သွားလာမှု ရည်ရွယ်ချက်ပြ ဝိဘတ် に", "grammar_pattern": "Place へ Vます-stem / Action Noun に 行(い)きます・来(き)ます・帰(かえ)ります", "grammar_tag": "purpose_of_movement_ni", "body_my": "တစ်နေရာသို့ ဘာလုပ်ရန် သွား/လာ/ပြန်ကြောင်း ပြောလိုလျှင် ကြိယာ ます-stem သို့မဟုတ် ပြုလုပ်မှုပြနာမ် (買い物, 食事, 釣り စသည်) နောက်တွင် に ထည့်ရသည်။ ရိုးရိုးပစ္စည်းနာမ် (靴 に 行きます) ကို မသုံးရပါ။", "examples": [{"ja": "デパートへ 靴(くつ)を 買(か)いに 行(い)きます。", "my": "ကုန်တိုက်သို့ ဖိနပ်ဝယ်ရန် သွားပါသည်။"}, {"ja": "京都(きょうと)へ 花見(はなみ)に 行(い)きました。", "my": "ကျိုတိုသို့ ပန်းကြည့်ရန် သွားခဲ့ပါသည်။"}]}, {"id": "u13_c04", "card_type": "grammar", "title_ja": "どこか / 何か・〜ごろ", "title_my": "မတိကျသော နေရာ/အရာ နှင့် အချိန်ခန့်မှန်းခြေ 〜ごろ", "grammar_pattern": "どこか / 何か (へ・を မပါ) / Time ごろ", "grammar_tag": "indefinite_pronouns_dokoka_nanika", "body_my": "どこか (တစ်နေရာရာ) နှင့် 何か (တစ်ခုခု) တို့နောက်တွင် へ နှင့် を ကို ဖြုတ်ထားလေ့ရှိသည်။ 〜ごろ သည် အချိန်အမှတ်အသား (၃時ごろ - ၃ နာရီလောက်) ဖြစ်ပြီး ကြာချိန် 〜ぐらい (၃時間ぐらい) နှင့် မမှားရပါ။", "examples": [{"ja": "冬休(ふゆやす)みは どこか 行(い)きましたか。", "my": "ဆောင်းရာသီကျောင်းပိတ်ရက်မှာ တစ်နေရာရာ သွားခဲ့သလား။"}, {"ja": "のどが 渇(かわ)きましたから、何(なに)か 飲(の)みたいです。", "my": "ရေငတ်သောကြောင့် တစ်ခုခု သောက်ချင်ပါသည်။"}]}, {"id": "u13_c05", "card_type": "grammar", "title_ja": "〜で いいです / 〜に します", "title_my": "ရွေးချယ်မှုနှင့် မှာယူမှု (〜で いい / 〜に します)", "grammar_pattern": "Noun で いいです / Noun に します", "grammar_tag": "expressing_choice_de_ii_ni_shimasu", "body_my": "Noun で いいです သည်「〜နဲ့ပဲ ရပါတယ်」ဟု လက်ခံနိုင်ကြောင်း ပြောခြင်းဖြစ်ပြီး Noun に します သည် စားသောက်ဆိုင်စသည်တို့တွင်「〜ကို ရွေးပါမယ် / မှာပါမယ်」ဟု ဆုံးဖြတ်ရွေးချယ်ခြင်း ဖြစ်သည်။", "examples": [{"ja": "ご注文(ちゅうもん)は？ — わたしは 牛(ぎゅう)どんに します。", "my": "ဘာများမှာယူပါမလဲ။ — ကျွန်တော် အမဲသားထမင်းပေါင်း မှာပါမယ်။"}]}, {"id": "u13_c06", "card_type": "vocab", "title_ja": "入ります・出ます・散歩します", "title_my": "ဝင်ခြင်း၊ ထွက်ခြင်းနှင့် လမ်းလျှောက်ခြင်း ဝိဘတ်များ", "grammar_pattern": "Place に 入(はい)ります / Place を 出(で)ます・散歩(さんぽ)します", "grammar_tag": "spatial_motion_particles", "body_my": "အထဲသို့ ဝင်လျှင် に (喫茶店に入ります)၊ အပြင်သို့ ထွက်လျှင် を (喫茶店を出ます)၊ နေရာတစ်ခုအတွင်း လှည့်ပတ်လမ်းလျှောက်လျှင် を (公園を散歩します) ကို သုံးရပါသည်။", "examples": [{"ja": "毎朝(まいあさ) 公園(こうえん)を 散歩(さんぽ)します。", "my": "မနက်တိုင်း ပန်းခြံထဲမှာ လမ်းလျှောက်ပါသည်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('86c8cd7f-0196-5d05-a5ea-f4c2451cdb5d', '77ab689d-ca12-520d-b65e-fbe13d709396', 1, 'multiple_choice', 'vocab', 'l13_vocab_oyogu',
  '「泳ぎます」の意味はどれですか。', '「泳ぎます（およぎます）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ရေကူးသည်", "ကစားသည်", "ကြိုဆိုသည်", "ပင်ပန်းသည်"]'::jsonb, 'ရေကူးသည်', '「泳ぎます」(およぎます) သည်「ရေကူးသည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f1b7b8a6-5860-5b42-9072-5e95fbe8917e', '77ab689d-ca12-520d-b65e-fbe13d709396', 2, 'multiple_choice', 'vocab', 'l13_vocab_mukaeru',
  '「迎えます」の意味はどれですか。', '「迎えます（むかえます）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["သွားကြိုသည်・ကြိုဆိုသည်", "လမ်းလျှောက်သည်", "ဈေးဝယ်သည်", "လက်ထပ်သည်"]'::jsonb, 'သွားကြိုသည်・ကြိုဆိုသည်', '「迎えます」(むかえます) သည် လေဆိပ်・ဘူတာ စသည်သို့「သွားကြိုသည်・ကြိုဆိုသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('07c6196b-b1a3-5160-85cf-391cc1cbc522', '77ab689d-ca12-520d-b65e-fbe13d709396', 3, 'multiple_choice', 'vocab', 'l13_vocab_hiroi',
  '「広い」と「狭い」の意味の組み合わせはどれですか。', '「広い（ひろい）」 နှင့် 「狭い（せまい）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ကျယ်ဝန်းသော・ကျဉ်းမြောင်းသော", "ကြီးမားသော・သေးငယ်သော", "ဝေးသော・နီးသော", "လေးလံသော・ပေါ့ပါးသော"]'::jsonb, 'ကျယ်ဝန်းသော・ကျဉ်းမြောင်းသော', '「広い」သည်「ကျယ်ဝန်းသော」ဖြစ်ပြီး「狭い」သည်「ကျဉ်းမြောင်းသော」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ed5a7a51-8b24-5497-ac26-5d9ea352ffd4', '77ab689d-ca12-520d-b65e-fbe13d709396', 4, 'multiple_choice', 'vocab', 'l13_vocab_shiyakusho',
  '「市役所」の読み方と意味はどれですか。', '「市役所」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["しやくしょ (မြို့တော်ခန်းမ・မြူနီစီပယ်ရုံး)", "びじゅつかん (အနုပညာပြတိုက်)", "けいざい (စီးပွားရေး)", "かいぎ (အစည်းအဝေး)"]'::jsonb, 'しやくしょ (မြို့တော်ခန်းမ・မြူနီစီပယ်ရုံး)', '「市役所」ကို「しやくしょ」(မြို့တော်ခန်းမ・မြူနီစီပယ်ရုံး) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7dc6ca44-5917-5eee-89ec-bdc58f4fdf9c', '77ab689d-ca12-520d-b65e-fbe13d709396', 5, 'multiple_choice', 'vocab', 'l13_vocab_hungry',
  '「おなかがすきました」の意味はどれですか。', '「おなかがすきました」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ဗိုက်ဆာပြီ", "ဗိုက်ပြည့်ပြီ", "ရေငတ်ပြီ", "ပင်ပန်းပြီ"]'::jsonb, 'ဗိုက်ဆာပြီ', '「おなかがすきました」သည်「ဗိုက်ဆာပြီ」ဖြစ်ပြီး「おなかがいっぱいです」သည်「ဗိုက်ပြည့်ပြီ」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7f77831b-d7a5-58f3-bca0-716f2363fa31', '77ab689d-ca12-520d-b65e-fbe13d709396', 6, 'multiple_choice', 'vocab', 'l13_vocab_betsubetsu',
  '「別々に」の意味はどれですか。', '「別々に（べつべつに）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["သီးခြားစီ・ခွဲပြီး", "အတူတူ", "ချက်ချင်း", "အမြန်"]'::jsonb, 'သီးခြားစီ・ခွဲပြီး', 'ငွေရှင်းရာတွင်「別々に お願いします」ဟု ပြောလျှင်「သီးခြားစီ ခွဲရှင်းပါမယ်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('839b7607-1a6c-5598-8735-858c5bdeda66', '77ab689d-ca12-520d-b65e-fbe13d709396', 7, 'multiple_choice', 'vocab', 'l13_kanji_kaimono',
  '「買い物」の読み方はどれですか。', '「買い物」 ၏ အသံထွက်မှာ အဘယ်နည်း။', '["かいもの", "しょくじ", "さんぽ", "けっこん"]'::jsonb, 'かいもの', '「買い物」ကို「かいもの」(ဈေးဝယ်ခြင်း) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1d58d5f2-2ff2-5150-9b8a-4a0d12da689a', '77ab689d-ca12-520d-b65e-fbe13d709396', 8, 'multiple_choice', 'vocab', 'l13_kanji_shuumatsu',
  '「週末」の読み方と意味はどれですか。', '「週末」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["しゅうまつ (ရက်သတ္တပတ်ကုန်)", "とうろく (မှတ်ပုံတင်)", "ちゅうもん (မှာယူခြင်း)", "ていしょく (Set meal)"]'::jsonb, 'しゅうまつ (ရက်သတ္တပတ်ကုန်)', '「週末」ကို「しゅうまつ」(ရက်သတ္တပတ်ကုန်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1498b13b-d2e4-5bef-8fc4-11ea57380fde', '77ab689d-ca12-520d-b65e-fbe13d709396', 9, 'kanji_draw', 'vocab', 'l13_kanji_kawa',
  '「かわ」（မြစ်・ချောင်း）の漢字「川」を書いてください。', '「川」(မြစ်・ချောင်း) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '川', '「川」သည် မြစ်ရေစီးဆင်းနေပုံကို ပုံဖော်ထားပြီး ဘယ်မှညာသို့ ၃ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7c31c50e-beca-5043-b699-8fd0b6fe3395', '77ab689d-ca12-520d-b65e-fbe13d709396', 10, 'kanji_draw', 'vocab', 'l13_kanji_ushi',
  '「ぎゅう（どん）」（နွား・အမဲသား）の漢字「牛」を書いてください。', '「牛」(နွား・အမဲသား) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '牛', '「牛」သည် နွားဦးခေါင်းနှင့် ချိုပုံစံဖြစ်ပြီး ၄ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('206006d5-a668-5c51-9310-d0deb77cbfab', '174daeb9-7fc2-5b17-891a-062bf2a11509', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b4e4e2ee-4e47-5aa3-af3d-a9740e17cf3c', '206006d5-a668-5c51-9310-d0deb77cbfab', 1, 'multiple_choice', 'grammar', 'l13_ga_hoshii',
  'わたしは　車が　（　　　）。', '「ကျွန်တော် ကားတစ်စီး လိုချင်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော စကားလုံးကို ရွေးပါ။', '["ほしいです", "したいです", "あります", "います"]'::jsonb, 'ほしいです', 'ပစ္စည်းလိုချင်ကြောင်း ပြောရာတွင်「Noun が ほしいです」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('125b1c06-e8d9-5a4d-9c3a-87873c8f72ae', '206006d5-a668-5c51-9310-d0deb77cbfab', 2, 'multiple_choice', 'grammar', 'l13_v_tai',
  'わたしは　すしを　（　　　）。（食べる）', '「ကျွန်တော် ဆူရှီ စားချင်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["食べたいです", "食べるたいです", "食べほしいです", "食べたいます"]'::jsonb, '食べたいです', 'ကြိယာ ます-stem (食べ) တွင်「たいです」ကပ်၍「食べたいです」ဟု ပြောင်းရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('044d2b80-fe82-5bc4-995e-9b57698b97d3', '206006d5-a668-5c51-9310-d0deb77cbfab', 3, 'multiple_choice', 'grammar', 'l13_v_tai_past',
  '子どもの　とき、パイロットに　（　　　）。（なる・အတိတ်）', '「ကလေးဘဝတုန်းက လေယာဉ်မှူး ဖြစ်ချင်ခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["なりたかったです", "なりたいでした", "なったいたいです", "なりたくなかったでした"]'::jsonb, 'なりたかったです', '「〜たい」သည် い-နာမဝိသေသနကဲ့သို့ ပြောင်းလဲသဖြင့် အတိတ်တွင်「〜たかったです」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2e0e7323-3f83-5c92-885c-87160157a9b8', '206006d5-a668-5c51-9310-d0deb77cbfab', 4, 'multiple_choice', 'grammar', 'l13_purpose_ni_verb',
  'デパートへ　シャツを　（　　　）　行きます。', '「ကုန်တိုက်သို့ ရှပ်အင်္ကျီ ဝယ်ရန် သွားပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["買いに", "買ってに", "買うに", "買い物に"]'::jsonb, '買いに', '「Vます-stem + に 行きます」ပုံစံဖြင့်「買います」→「買いに 行きます」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4f61859d-2509-5495-bcb2-1bd31659dcb0', '206006d5-a668-5c51-9310-d0deb77cbfab', 5, 'multiple_choice', 'grammar', 'l13_purpose_ni_noun',
  '正しい日本語の文はどれですか。（ရည်ရွယ်ချက်ပြ に）', '「ဖိနပ်ဝယ်ရန် ကုန်တိုက်သို့ သွားပါသည်」ဟူသော ဝါကျအတွက် မှန်ကန်သော ဝါကျကို ရွေးပါ။', '["デパートへ　靴を　買いに　行きます", "デパートへ　靴に　行きます", "デパートへ　靴を　買い物に　行きます", "デパートへ　靴を　買うに　行きます"]'::jsonb, 'デパートへ　靴を　買いに　行きます', 'ရည်ရွယ်ချက်ပြ「に」ရှေ့တွင် ရိုးရိုးပစ္စည်းနာမ် (靴) ကို တိုက်ရိုက်မသုံးရဘဲ「靴を 買いに」ဟု သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8436f985-c0d3-5f97-9b41-a1e98dfaa66a', '206006d5-a668-5c51-9310-d0deb77cbfab', 6, 'fill_in_blank', 'grammar', 'l13_indefinite_dokoka',
  '日曜日　（　　　）　行きましたか。―　いいえ、どこも　行きませんでした。', '「တနင်္ဂနွေနေ့က တစ်နေရာရာ သွားခဲ့သလား」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["どこか", "どこへ", "どこに", "どこで"]'::jsonb, 'どこか', '「どこか」(တစ်နေရာရာ) နောက်တွင်「へ」ကို ဖြုတ်ထားလေ့ရှိပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e90a2b8d-abc7-5fca-8b18-bf074fff0a75', '206006d5-a668-5c51-9310-d0deb77cbfab', 7, 'multiple_choice', 'grammar', 'l13_ni_shimasu',
  '「ご注文は？」―「わたしは　カレーライス（　　　）。」', '「ဘာများမှာယူပါမလဲ」―「ကျွန်တော် ကာရီထမင်း မှာပါမယ်」ဟု ဖြေလိုလျှင် ရွေးပါ။', '["にします", "がします", "をほしいです", "であります"]'::jsonb, 'にします', 'မှာယူခြင်း・ရွေးချယ်ခြင်းတွင်「Noun に します」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2a0c818a-e908-5259-943f-8ca39e465cb0', '206006d5-a668-5c51-9310-d0deb77cbfab', 8, 'multiple_choice', 'grammar', 'l13_hairu_deru',
  '７時に　喫茶店（　　　）　入りました。８時に　喫茶店（　　　）　出ました。', '「၇ နာရီတွင် ကော်ဖီဆိုင်ထဲ ဝင်ခဲ့ပြီး ၈ နာရီတွင် ကော်ဖီဆိုင်မှ ထွက်ခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ဝိဘတ်အတွဲကို ရွေးပါ။', '["に・を", "を・に", "で・から", "へ・に"]'::jsonb, 'に・を', '「入ります」သည်「に」ကို ယူပြီး「出ます」သည်「を」ကို ယူပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6a062143-5c8e-5e25-963b-56f0acfc8da9', '206006d5-a668-5c51-9310-d0deb77cbfab', 9, 'multiple_choice', 'grammar', 'l13_sanpo_wo',
  '毎朝　公園（　　　）　散歩します。', '「မနက်တိုင်း ပန်းခြံထဲမှာ လမ်းလျှောက်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["を", "に", "へ", "が"]'::jsonb, 'を', '「散歩します」ကဲ့သို့ နေရာတစ်ခုအတွင်း ဖြတ်သန်းလှုပ်ရှားမှုတွင်「を」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e1cc3c63-060b-5540-b584-a7e1f712f3cf', '206006d5-a668-5c51-9310-d0deb77cbfab', 10, 'multiple_choice', 'grammar', 'l13_goro_vs_gurai',
  '「３時（　　　）　会います。」と「３時間（　　　）　勉強します。」の正しい組み合わせはどれですか。', '「၃ နာရီလောက် တွေ့မယ်」နှင့်「၃ နာရီကြာလောက် လေ့လာမယ်」တို့အတွက် မှန်ကန်သော အတွဲကို ရွေးပါ။', '["ごろ・ぐらい", "ぐらい・ごろ", "ごろ・ごろ", "ぐらい・ぐらい"]'::jsonb, 'ごろ・ぐらい', 'အချိန်အမှတ်အသား (３時) အတွက်「ごろ」သုံးပြီး ကြာချိန် (３時間) အတွက်「ぐらい」သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('d0af61e5-7622-5470-a6be-5aa72484f24f', '174daeb9-7fc2-5b17-891a-062bf2a11509', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7f15db25-92ea-559c-8564-1e78ab245298', 'd0af61e5-7622-5470-a6be-5aa72484f24f', 1, 'sentence_reorder', 'grammar', 'l13_hoshii_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော် ကင်မရာတစ်လုံး လိုချင်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "カメラが", "ほしいです"]'::jsonb, 'わたしは カメラが ほしいです', '「わたしは」+「カメラが」+「ほしいです」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a5dc9147-f5a6-59c6-8046-8475c41a6062', 'd0af61e5-7622-5470-a6be-5aa72484f24f', 2, 'sentence_reorder', 'grammar', 'l13_tai_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော် ဂျပန်သို့ သွားချင်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "日本へ", "行きたいです"]'::jsonb, 'わたしは 日本へ 行きたいです', '「わたしは」+「日本へ」+「行きたいです」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('db57646a-502d-532f-bafe-603b0ffae325', 'd0af61e5-7622-5470-a6be-5aa72484f24f', 3, 'sentence_reorder', 'grammar', 'l13_purpose_order',
  '次の言葉を正しく並べて文を作ってください。', '「ပန်းခြံသို့ ဓာတ်ပုံရိုက်ရန် သွားပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["公園へ", "写真を", "撮りに", "行きます"]'::jsonb, '公園へ 写真を 撮りに 行きます', '「公園へ」+「写真を 撮りに」+「行きます」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('13a51536-4eef-52df-b49d-c0235461df28', 'd0af61e5-7622-5470-a6be-5aa72484f24f', 4, 'sentence_reorder', 'grammar', 'l13_nanika_order',
  '次の言葉を正しく並べて文を作ってください。', '「တစ်ခုခု သောက်ကြမလား」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["何か", "飲みませんか"]'::jsonb, '何か 飲みませんか', '「何か」နောက်တွင်「を」မထည့်ဘဲ「何か 飲みませんか」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('dd6e6311-eca4-5336-9951-ae0f88039ad7', 'd0af61e5-7622-5470-a6be-5aa72484f24f', 5, 'sentence_reorder', 'grammar', 'l13_sanpo_order',
  '次の言葉を正しく並べて文を作ってください。', '「မနက်တိုင်း ပန်းခြံထဲမှာ လမ်းလျှောက်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["毎朝", "公園を", "散歩します"]'::jsonb, '毎朝 公園を 散歩します', '「毎朝」+「公園を」+「散歩します」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7ceca4fe-5ed9-53a7-8f7d-0f3ab2c78cb2', 'd0af61e5-7622-5470-a6be-5aa72484f24f', 6, 'multiple_choice', 'reading', 'l13_reading_weekend',
  '「週末は　友達と　海へ　泳ぎに　行きます。それから、近くで　食事します。」週末に　何を　しに　行きますか。', '「စနေ・တနင်္ဂနွေတွင် သူငယ်ချင်းနှင့် ပင်လယ်သို့ ရေကူးရန် သွားပါမည်။ ပြီးတော့ အနီးအနားမှာ ထမင်းစားပါမည်」ဟု ရေးထားသည်။ ရက်သတ္တပတ်ကုန်တွင် ဘာလုပ်ရန် သွားမည်နည်း။', '["ရေကူးရန်", "ငါးမျှားရန်", "နှင်းလျှောစီးရန်", "ဈေးဝယ်ရန်"]'::jsonb, 'ရေကူးရန်', '「海へ 泳ぎに 行きます」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('68b8179f-73d9-553f-ae9b-83d7f7e5c332', 'd0af61e5-7622-5470-a6be-5aa72484f24f', 7, 'multiple_choice', 'reading', 'l13_reading_econ',
  '「ワットさんは　日本の　経済を　勉強しに　日本へ　来ました。」ワットさんは　何の　ために　日本へ　来ましたか。', '「ဝပ်တ်စံသည် ဂျပန်စီးပွားရေးကို လေ့လာရန် ဂျပန်သို့ လာခဲ့ပါသည်」ဟု ရေးထားသည်။ ဝပ်တ်စံ ဘာလုပ်ရန် ဂျပန်သို့ လာခဲ့သလဲ။', '["ဂျပန်စီးပွားရေးကို လေ့လာရန်", "အနုပညာ လေ့လာရန်", "ကုမ္ပဏီမှာ အလုပ်လုပ်ရန်", "လက်ထပ်ရန်"]'::jsonb, 'ဂျပန်စီးပွားရေးကို လေ့လာရန်', '「日本の 経済を 勉強しに 日本へ 来ました」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3018907b-346a-568c-b625-bf595d8a67e1', 'd0af61e5-7622-5470-a6be-5aa72484f24f', 8, 'multiple_choice', 'reading', 'l13_reading_lunch',
  '「おなかが　すきました。近くの　食堂へ　食事に　行きましょう。わたしは　牛どんに　します。」この人は　何を　注文しますか。', '「ဗိုက်ဆာပြီ။ အနီးက ထမင်းဆိုင်သို့ ထမင်းစားရန် သွားကြရအောင်။ ကျွန်တော်ကတော့ အမဲသားထမင်းပေါင်း မှာပါမယ်」ဟု ရေးထားသည်။ ဤသူ ဘာမှာမည်နည်း။', '["အမဲသားထမင်းပေါင်း (牛どん)", "ထမင်းဟင်းအစုံတွဲ (定食)", "ကာရီထမင်း", "ဆူရှီ"]'::jsonb, 'အမဲသားထမင်းပေါင်း (牛どん)', '「わたしは 牛どんに します」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('c6ce8056-204b-5bb5-bea3-8b3d6a1d6d1a', '174daeb9-7fc2-5b17-891a-062bf2a11509', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('882d8a3f-3ab0-5f3b-8bbb-55350a2fc481', 'c6ce8056-204b-5bb5-bea3-8b3d6a1d6d1a', 1, 'listening', 'listening', 'l13_listening_hoshii',
  '音声を聞いて、女の人は今何がほしいですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး အခု ဘာလိုချင်သလဲ ရွေးပါ။', '["အချိန်", "ပိုက်ဆံ", "ကား", "ကွန်ပျူတာ"]'::jsonb, 'အချိန်', 'အသံဖိုင်တွင်「今 いちばん 時間が ほしいです」ဟု ဖြေထားပါသည်။', 'u13_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('64394bca-8c1f-5bf3-bb23-94857a6efcbf', 'c6ce8056-204b-5bb5-bea3-8b3d6a1d6d1a', 2, 'listening', 'listening', 'l13_listening_tai',
  '音声を聞いて、男の人は何をしたいですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဘာလုပ်ချင်သလဲ ရွေးပါ။', '["တစ်ခုခု သောက်ချင်သည်", "အိမ်ပြန်ချင်သည်", "အိပ်ချင်သည်", "စာအုပ်ဖတ်ချင်သည်"]'::jsonb, 'တစ်ခုခု သောက်ချင်သည်', 'အသံဖိုင်တွင်「のどが 渇きましたから、何か 飲みたいです」ဟု ပြောထားပါသည်။', 'u13_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('77eafaa2-78d6-5926-bba9-14dacecdbce9', 'c6ce8056-204b-5bb5-bea3-8b3d6a1d6d1a', 3, 'listening', 'listening', 'l13_listening_purpose',
  '音声を聞いて、サントスさんはどこへ何をしに行きますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဆန်တိုစံ ဘယ်ကို ဘာလုပ်ရန် သွားမလဲ ရွေးပါ။', '["ကျိုတိုသို့ ဓာတ်ပုံရိုက်ရန်", "တိုကျိုသို့ ဈေးဝယ်ရန်", "ဘူတာသို့ သူငယ်ချင်းကြိုရန်", "ပန်းခြံသို့ လမ်းလျှောက်ရန်"]'::jsonb, 'ကျိုတိုသို့ ဓာတ်ပုံရိုက်ရန်', 'အသံဖိုင်တွင်「京都へ 写真を 撮りに 行きます」ဟု ပြောထားပါသည်။', 'u13_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('aeac4c5b-67b5-51c2-8d98-04f52c98b715', 'c6ce8056-204b-5bb5-bea3-8b3d6a1d6d1a', 4, 'listening', 'listening', 'l13_listening_order',
  '音声を聞いて、二人は何を注文しますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နှစ်ဦးသား ဘာမှာယူကြသလဲ ရွေးပါ။', '["အမဲသားထမင်းပေါင်းနှင့် ထမင်းဟင်းအစုံတွဲ", "ကာရီထမင်း ၂ ပွဲ", "ဆူရှီနှင့် တန်ပူရာ", "ကော်ဖီ ၂ ခွက်"]'::jsonb, 'အမဲသားထမင်းပေါင်းနှင့် ထမင်းဟင်းအစုံတွဲ', 'အသံဖိုင်တွင်「わたしは 牛どんに します。わたしは 定食に します」ဟု မှာယူထားပါသည်။', 'u13_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0236d55c-1e90-5668-9a4e-0b078335acf1', 'c6ce8056-204b-5bb5-bea3-8b3d6a1d6d1a', 5, 'listening', 'listening', 'l13_listening_airport',
  '音声を聞いて、女の人はこれからどこへ行きますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး အခု ဘယ်သွားမလဲ ရွေးပါ။', '["လေဆိပ်သို့ မိသားစုကို သွားကြိုမည်", "မြို့တော်ခန်းမသို့ သွားမည်", "ရေကူးကန်သို့ သွားမည်", "စာတိုက်သို့ သွားမည်"]'::jsonb, 'လေဆိပ်သို့ မိသားစုကို သွားကြိုမည်', 'အသံဖိုင်တွင်「空港へ 家族を 迎えに 行きます」ဟု ပြောထားပါသည်။', 'u13_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('fd1b0a44-41fa-588e-853c-db2a4e704f23', 'c6ce8056-204b-5bb5-bea3-8b3d6a1d6d1a', 6, 'listening', 'listening', 'l13_listening_museum',
  '音声を聞いて、二人はいつ美術館へ行きますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နှစ်ဦးသား ဘယ်တော့ အနုပညာပြတိုက် သွားမလဲ ရွေးပါ။', '["စနေနေ့ ၁၀ နာရီလောက်", "တနင်္ဂနွေနေ့ ၂ နာရီလောက်", "သောကြာနေ့ ၃ နာရီလောက်", "မနက်ဖြန် ၉ နာရီလောက်"]'::jsonb, 'စနေနေ့ ၁၀ နာရီလောက်', 'အသံဖိုင်တွင်「土曜日の １０時ごろ 行きましょう」ဟု ပြောထားပါသည်။', 'u13_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('288666b5-c895-5f2b-9dfa-0f6efc25fa83', 'N5', 14, '第14課：動詞のグループとて形', 'သင်ခန်းစာ ၁၄ - ကြိယာအုပ်စုများနှင့် て-ပုံစံ', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('58a25d1b-c7d9-5c4c-b7f5-0569d203e435', '288666b5-c895-5f2b-9dfa-0f6efc25fa83', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u14_c01", "card_type": "grammar", "title_ja": "動詞のグループ (I・II・III)", "title_my": "ဂျပန်ကြိယာအုပ်စု ၃ စု ခွဲခြားခြင်း", "grammar_pattern": "Group I (-i) / Group II (-e, special -i) / Group III (します・来ます)", "grammar_tag": "verb_groups_classification", "body_my": "Group III တွင် します နှင့် 来ます (きます) ပါသည်။ Group II တွင် ます ရှေ့၌ -e အသံရှိသော ကြိယာများ (食べます) နှင့် အထူး -i ကြိယာများ (起きます, 見ます, 借ります, います) ပါသည်။ ကျန် -i အသံကြိယာများ (書きます, 切ります, 帰ります) သည် Group I ဖြစ်သည်။", "examples": [{"ja": "見(み)ます・起(お)きます・借(か)ります → Group II", "my": "ကြည့်သည်・အိပ်ရာထသည်・ငှားယူသည် → အုပ်စု ၂"}, {"ja": "切(き)ります・帰(かえ)ります・知(し)ります → Group I", "my": "ဖြတ်သည်・ပြန်သည်・သိသည် → အုပ်စု ၁"}]}, {"id": "u14_c02", "card_type": "grammar", "title_ja": "て形 (て-Form) の作り方", "title_my": "て-ပုံစံ ပြောင်းလဲနည်း စည်းမျဉ်းများ", "grammar_pattern": "い・ち・り→って / み・び・に→んで / き→いて / ぎ→いで / し→して", "grammar_tag": "verb_groups_and_te_form_conjugation", "body_my": "Group II နှင့် III တွင် ます ဖြုတ်၍ て ထည့်ရုံသာ (食べて, 見て, して, 来て)။ Group I တွင် い・ち・り → って (会って, 待って, 取って)၊ み・び・に → んで (飲んで, 呼んで)၊ き → いて (書いて)၊ ぎ → いで (急いで)၊ し → して (話して) ဖြစ်ပြီး 行きます မှာ ခြွင်းချက် 行って ဖြစ်သည်။", "examples": [{"ja": "書(か)きます → 書(か)いて / 急(いそ)ぎます → 急(いそ)いで", "my": "ရေးသည် → 書(か)いて / အလျင်လိုသည် → 急(いそ)いで"}, {"ja": "待(ま)ちます → 待(ま)って / 行(い)きます → 行(い)って", "my": "စောင့်သည် → 待(ま)って / သွားသည် → 行(い)って"}]}, {"id": "u14_c03", "card_type": "grammar", "title_ja": "Vて ください", "title_my": "ယဉ်ကျေးစွာ တောင်းဆိုခြင်းနှင့် ညွှန်ကြားခြင်း (〜てください)", "grammar_pattern": "Vて ください / すみませんが、〜", "grammar_tag": "polite_request_te_kudasai", "body_my": "တစ်စုံတစ်ခု ပြုလုပ်ပေးရန် တောင်းဆိုခြင်း သို့မဟုတ် ညွှန်ကြားခြင်း ပြုလိုလျှင် Vて ください (ကျေးဇူးပြု၍ 〜ပါ) ကို သုံးရသည်။ တောင်းဆိုမှုကို ပိုမိုယဉ်ကျေးစေရန် すみませんが ဖြင့် စတင်ပြောနိုင်သည်။", "examples": [{"ja": "すみませんが、もう少(すこ)し ゆっくり 話(はな)してください。", "my": "တောင်းပန်ပါတယ်၊ နောက်နည်းနည်းလောက် ဖြည်းဖြည်း ပြောပေးပါ။"}]}, {"id": "u14_c04", "card_type": "grammar", "title_ja": "Vて います (進行形) / 雨が 降っています", "title_my": "လက်ရှိဖြစ်ပေါ်နေဆဲ ပြုလုပ်မှု (〜ています)", "grammar_pattern": "Vて います / Noun が Vて います", "grammar_tag": "present_progressive_te_imasu", "body_my": "ယခုလက်ရှိ အချိန်တွင် ပြုလုပ်နေဆဲ ဖြစ်ကြောင်း ပြောလိုလျှင် Vて います (〜နေပါသည်) ကို သုံးရသည်။ မိုးရွာခြင်း၊ နှင်းကျခြင်းစသည့် သဘာဝဖြစ်စဉ်များတွင် が ကို သုံး၍ 雨が 降っています ဟု ပြောရသည်။", "examples": [{"ja": "ミラーさんは 今(いま) 電話(でんわ)を かけています。", "my": "မီလာစံသည် အခု ဖုန်းဆက်နေပါသည်။"}, {"ja": "今(いま)、雨(あめ)が 降(ふ)っています。", "my": "အခု မိုးရွာနေပါသည်။"}]}, {"id": "u14_c05", "card_type": "grammar", "title_ja": "Vます-stem + ましょうか", "title_my": "အကူအညီကမ်းလှမ်းခြင်း (〜ましょうか)", "grammar_pattern": "Vます-stem + ましょうか", "grammar_tag": "offering_assistance_mashouka", "body_my": "တစ်ဖက်လူအတွက် မိမိက ကူညီလုပ်ဆောင်ပေးမည်လားဟု မေးမြန်းကမ်းလှမ်းလိုလျှင် 〜ましょうか (〜ပေးရမလား) ကို သုံးရသည်။ လက်ခံလျှင် ええ、お願いします ဟု ဖြေရသည်။", "examples": [{"ja": "荷物(にもつ)を 持(も)ちましょうか。— ええ、お願(ねが)いします。", "my": "အထုပ်ကို သယ်ပေးရမလား။ — ဟုတ်ကဲ့၊ ကျေးဇူးပြု၍ ကူညီပါ။"}]}, {"id": "u14_c06", "card_type": "vocab", "title_ja": "Vます-stem + 方 / 信号を右へ曲がる", "title_my": "ပြုလုပ်နည်း 〜方 နှင့် လမ်းညွှန်ပြောဆိုခြင်း", "grammar_pattern": "Vます-stem + 方(かた) / 信号(しんごう)を 右(みぎ)へ 曲(ま)がります", "grammar_tag": "way_of_doing_kata", "body_my": "ကြိယာ ます-stem နောက်တွင် 方 (かた) ကပ်လျှင်「〜နည်း」(読み方 - ဖတ်နည်း၊ 書き方 - ရေးနည်း) ဖြစ်လာသည်။ လမ်းညွှန်ရာတွင် မီးပွိုင့်・လမ်းထောင့်ကို を ဖြင့် ပြပြီး ဘက်ကို へ ဖြင့် ပြရသည်။", "examples": [{"ja": "次(つぎ)の 信号(しんごう)を 右(みぎ)へ 曲(ま)がってください。", "my": "နောက်မီးပွိုင့်မှာ ညာဘက်ကို ကွေ့ပါ။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('fddb0e60-e8ad-509a-a758-52707518f921', '58a25d1b-c7d9-5c4c-b7f5-0569d203e435', 1, 'multiple_choice', 'vocab', 'l14_vocab_tsukeru_kesu',
  '「つけます」と「消します」の意味の組み合わせはどれですか。', '「つけます」 နှင့် 「消します（けします）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["မီး・အဲယားကွန်း ဖွင့်သည်・ပိတ်သည်", "တံခါး ဖွင့်သည်・ပိတ်သည်", "ကား ရပ်သည်・ကွေ့သည်", "ဖုန်း ခေါ်သည်・ပြောသည်"]'::jsonb, 'မီး・အဲယားကွန်း ဖွင့်သည်・ပိတ်သည်', '「つけます」(ဖွင့်သည်) နှင့်「消します」(ပိတ်သည်) ကို မီး・အဲယားကွန်း စသည့် လျှပ်စစ်ပစ္စည်းများအတွက် သုံးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('01da0ecf-0baa-57cd-ad6a-d7838e2706b0', '58a25d1b-c7d9-5c4c-b7f5-0569d203e435', 2, 'multiple_choice', 'vocab', 'l14_vocab_akeru_shimeru',
  '「開けます」と「閉めます」はどんな時に使いますか。', '「開けます（あけます）」 နှင့် 「閉めます（しめます）」 ကို မည်သည့်အရာများအတွက် သုံးသနည်း။', '["တံခါး・ပြတင်းပေါက် ဖွင့်ခြင်း・ပိတ်ခြင်း", "မီး・တီဗီ ဖွင့်ခြင်း・ပိတ်ခြင်း", "ရေဘုံဘိုင် ဖွင့်ခြင်း・ပိတ်ခြင်း", "စက် ရပ်ခြင်း"]'::jsonb, 'တံခါး・ပြတင်းပေါက် ဖွင့်ခြင်း・ပိတ်ခြင်း', 'တံခါး・ပြတင်းပေါက်・သေတ္တာ စသည်တို့ကို ဖွင့်လျှင်「開けます」၊ ပိတ်လျှင်「閉めます」ကို သုံးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ce6e7911-8848-5a3a-8bf2-ab747c590154', '58a25d1b-c7d9-5c4c-b7f5-0569d203e435', 3, 'multiple_choice', 'vocab', 'l14_vocab_tetsudau',
  '「手伝います」の意味はどれですか。', '「手伝います（てつだいます）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ကူညီသည်", "စောင့်သည်", "သယ်သည်", "လှမ်းယူသည်"]'::jsonb, 'ကူညီသည်', '「手伝います」(てつだいます) သည်「ကူညီသည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c7115e1b-5107-551a-8406-db66ab7db6c9', '58a25d1b-c7d9-5c4c-b7f5-0569d203e435', 4, 'multiple_choice', 'vocab', 'l14_vocab_jisho_address',
  '「住所」の読み方と意味はどれですか。', '「住所」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["じゅうしょ (လိပ်စာ)", "なまえ (နာမည်)", "ちず (မြေပုံ)", "おつり (ပြန်အမ်းငွေ)"]'::jsonb, 'じゅうしょ (လိပ်စာ)', '「住所」ကို「じゅうしょ」(လိပ်စာ) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('29a281ac-9663-5419-803d-24a5b04a5fdf', '58a25d1b-c7d9-5c4c-b7f5-0569d203e435', 5, 'multiple_choice', 'vocab', 'l14_vocab_shio_satou',
  '「塩」と「砂糖」の意味の組み合わせはどれですか。', '「塩（しお）」 နှင့် 「砂糖（さとう）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ဆား・သကြား", "ငရုတ်ဆီ・ပဲငံပြာရည်", "လက်ဖက်ရည်・ကော်ဖီ", "မြေပုံ・လိပ်စာ"]'::jsonb, 'ဆား・သကြား', '「塩」(しお) သည်「ဆား」ဖြစ်ပြီး「砂糖」(さとう) သည်「သကြား」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('297af823-75b5-51dd-be64-3b5b9edf9b40', '58a25d1b-c7d9-5c4c-b7f5-0569d203e435', 6, 'multiple_choice', 'vocab', 'l14_vocab_yukkuri',
  '「ゆっくり」の意味はどれですか。', '「ゆっくり」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ဖြည်းဖြည်း・အေးအေးဆေးဆေး", "ချက်ချင်း", "တည့်တည့်", "နောက်ထပ်"]'::jsonb, 'ဖြည်းဖြည်း・အေးအေးဆေးဆေး', '「ゆっくり」သည်「ဖြည်းဖြည်း・အေးအေးဆေးဆေး」ဖြစ်ပြီး「すぐ」သည်「ချက်ချင်း」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('426718a9-098c-5052-ab02-3eca109a919c', '58a25d1b-c7d9-5c4c-b7f5-0569d203e435', 7, 'multiple_choice', 'vocab', 'l14_kanji_chizu',
  '「地図」の読み方と意味はどれですか。', '「地図」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ちず (မြေပုံ)", "しんごう (မီးပွိုင့်)", "よみかた (ဖတ်နည်း)", "じゅうしょ (လိပ်စာ)"]'::jsonb, 'ちず (မြေပုံ)', '「地図」ကို「ちず」(မြေပုံ) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b421901c-0c8c-56c4-ac91-be410f704690', '58a25d1b-c7d9-5c4c-b7f5-0569d203e435', 8, 'multiple_choice', 'vocab', 'l14_kanji_otsuri',
  '「お釣り」の読み方はどれですか。', '「お釣り」 ၏ အသံထွက်မှာ အဘယ်နည်း။', '["おつり", "おてがみ", "おまつり", "おみやげ"]'::jsonb, 'おつり', '「お釣り」ကို「おつり」(ပြန်အမ်းငွေ) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b8659283-d943-5e1a-9109-7e9921c4cdc7', '58a25d1b-c7d9-5c4c-b7f5-0569d203e435', 9, 'kanji_draw', 'vocab', 'l14_kanji_mi',
  '「み（せます）」（ပြသည်・ကြည့်သည်）の漢字「見」を書いてください。', '「見」(ကြည့်သည်・ပြသည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '見', '「見」သည် မျက်လုံး (目) အောက်တွင် ခြေထောက် (儿) ပါဝင်ပြီး ၇ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('38b21971-13f6-541d-9930-37e6081d0022', '58a25d1b-c7d9-5c4c-b7f5-0569d203e435', 10, 'kanji_draw', 'vocab', 'l14_kanji_na',
  '「な（まえ）」（နာမည်）の漢字「名」を書いてください。', '「名」(နာမည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '名', '「名」သည် 夕 (ညနေ) နှင့် 口 (ပါးစပ်) ပေါင်းစပ်ထားပြီး ၆ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('8084f9f1-ec10-5f49-8640-299c195af92c', '288666b5-c895-5f2b-9dfa-0f6efc25fa83', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('89cf34bc-d739-5d36-b8eb-4159ae26a012', '8084f9f1-ec10-5f49-8640-299c195af92c', 1, 'multiple_choice', 'grammar', 'l14_verb_groups',
  'グループII（Group II）の動詞はどれですか。', 'အောက်ပါတို့အနက် Group II ကြိယာမှာ အဘယ်နည်း။', '["見ます（みます）", "帰ります（かえります）", "切ります（きります）", "行きます（いきます）"]'::jsonb, '見ます（みます）', '「見ます・起きます・借ります・います」တို့သည် -i နှင့် ဆုံးသော်လည်း Group II ဖြစ်ပြီး「帰ります・切ります・行きます」တို့သည် Group I ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('661eb694-d958-5f31-98cb-df2cae5b1dad', '8084f9f1-ec10-5f49-8640-299c195af92c', 2, 'multiple_choice', 'grammar', 'l14_te_form_iku',
  '「行きます」のて形はどれですか。', '「行きます」 ၏ て-ပုံစံ မှာ အဘယ်နည်း။', '["行って", "行いて", "行んで", "行して"]'::jsonb, '行って', '「行きます」သည် ခြွင်းချက် Group I ကြိယာဖြစ်ပြီး て-ပုံစံတွင်「行って」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a0c27cca-43d5-59ac-ad73-35bda9779eab', '8084f9f1-ec10-5f49-8640-299c195af92c', 3, 'multiple_choice', 'grammar', 'l14_te_form_group1',
  '「書きます」「急ぎます」「待ちます」のて形の組み合わせはどれですか。', '「書きます」「急ぎます」「待ちます」 တို့၏ て-ပုံစံ အတွဲမှာ အဘယ်နည်း။', '["書いて・急いで・待って", "書いで・急いて・待って", "書いて・急いで・待んで", "書って・急いで・待って"]'::jsonb, '書いて・急いで・待って', 'き→いて (書いて)၊ ぎ→いで (急いで)၊ ち→って (待って) ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1cbe2d7f-e44f-5c6f-a4f1-a973dd999f75', '8084f9f1-ec10-5f49-8640-299c195af92c', 4, 'multiple_choice', 'grammar', 'l14_te_form_yobu',
  '「呼びます」と「話します」のて形の組み合わせはどれですか。', '「呼びます」 နှင့် 「話します」 ၏ て-ပုံစံ အတွဲမှာ အဘယ်နည်း။', '["呼んで・話して", "呼って・話いて", "呼んで・話って", "呼いて・話して"]'::jsonb, '呼んで・話して', 'び→んで (呼んで)၊ し→して (話して) ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('67292869-0b18-5e30-993c-9c34d45fe59c', '8084f9f1-ec10-5f49-8640-299c195af92c', 5, 'multiple_choice', 'grammar', 'l14_te_kudasai',
  'すみませんが、ここに　名前を　（　　　）。（書く）', '「တောင်းပန်ပါတယ်၊ ဒီမှာ နာမည် ရေးပေးပါ」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["書いて　ください", "書きて　ください", "書って　ください", "書いて　います"]'::jsonb, '書いて　ください', '「書きます」၏ て-ပုံစံ「書いて」+「ください」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('62466546-f6b6-53d3-8562-822d08ec8edf', '8084f9f1-ec10-5f49-8640-299c195af92c', 6, 'fill_in_blank', 'grammar', 'l14_te_imasu',
  'ミラーさんは　今　電話を　（　　　）　います。（かける）', '「မီလာစံသည် အခု ဖုန်းဆက်နေပါသည်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["かけて", "かいて", "かって", "かけって"]'::jsonb, 'かけて', '「かけます」သည် Group II ဖြစ်သဖြင့် て-ပုံစံ「かけて」+「います」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('fb778c0a-7e92-5d38-9ea4-46446b35d4d0', '8084f9f1-ec10-5f49-8640-299c195af92c', 7, 'multiple_choice', 'grammar', 'l14_natural_ga',
  '今　外は　雨（　　　）　降っています。', '「အခု အပြင်မှာ မိုးရွာနေပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["が", "を", "に", "で"]'::jsonb, 'が', 'မိုးရွာခြင်းစသည့် သဘာဝဖြစ်စဉ်များတွင်「雨が 降っています」ဟု「が」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('916b2229-4986-5640-8ee6-70b3656b5153', '8084f9f1-ec10-5f49-8640-299c195af92c', 8, 'multiple_choice', 'grammar', 'l14_mashouka',
  '「荷物を　（　　　）。」―「すみません、お願いします。」（持つ）', '「အထုပ်ကို သယ်ပေးရမလား」ဟု အကူအညီကမ်းလှမ်းလိုလျှင် ရွေးပါ။', '["持ちましょうか", "持ってください", "持っていますか", "持ちたいですか"]'::jsonb, '持ちましょうか', 'သူတစ်ပါးအတွက် ကူညီပေးရန် ကမ်းလှမ်းရာတွင်「Vます-stem + ましょうか」ကို သုံးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5c19b4ba-b529-5ad0-9eac-3fd6a5e61114', '8084f9f1-ec10-5f49-8640-299c195af92c', 9, 'multiple_choice', 'grammar', 'l14_kata',
  'すみませんが、この　漢字の　（　　　）を　教えてください。（読む）', '「တောင်းပန်ပါတယ်၊ ဒီခန်းဂျီးရဲ့ ဖတ်နည်းကို ပြောပြပေးပါ」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["読み方", "読んで方", "読む方", "読みかたに"]'::jsonb, '読み方', '「読みます」၏ ます-stem +「方」→「読み方」(ဖတ်နည်း) ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8950ee7c-0386-5c12-b529-07db34a2af54', '8084f9f1-ec10-5f49-8640-299c195af92c', 10, 'multiple_choice', 'grammar', 'l14_direction_particles',
  '「次の　信号（　　）　左（　　）　曲がってください。」', '「နောက်မီးပွိုင့်မှာ ဘယ်ဘက်ကို ကွေ့ပါ」ဟူသော ဝါကျအတွက် ဝိဘတ်အတွဲကို ရွေးပါ။', '["を・へ", "に・を", "で・へ", "が・に"]'::jsonb, 'を・へ', 'ဖြတ်ကျော်・ကွေ့ရမည့် နေရာအမှတ်အသား (信号) တွင်「を」သုံးပြီး ဘက် (左) တွင်「へ」သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('261e8b08-13b3-5d8e-89b1-86a3669b97c7', '288666b5-c895-5f2b-9dfa-0f6efc25fa83', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ec67d33b-df21-5663-9965-28d09c6a4782', '261e8b08-13b3-5d8e-89b1-86a3669b97c7', 1, 'sentence_reorder', 'grammar', 'l14_kudasai_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျေးဇူးပြု၍ ဖြည်းဖြည်း ပြောပေးပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["すみませんが", "ゆっくり", "話してください"]'::jsonb, 'すみませんが ゆっくり 話してください', '「すみませんが」+「ゆっくり」+「話してください」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('aee02286-c716-5c42-b889-c4d8356dd84f', '261e8b08-13b3-5d8e-89b1-86a3669b97c7', 2, 'sentence_reorder', 'grammar', 'l14_te_imasu_order',
  '次の言葉を正しく並べて文を作ってください。', '「မီလာစံသည် အခု ဖုန်းဆက်နေပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["ミラーさんは", "今", "電話を", "かけています"]'::jsonb, 'ミラーさんは 今 電話を かけています', '「ミラーさんは」+「今」+「電話を かけています」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('10ef79c8-1ad7-58e4-8ac4-54467cba4fd9', '261e8b08-13b3-5d8e-89b1-86a3669b97c7', 3, 'sentence_reorder', 'grammar', 'l14_rain_order',
  '次の言葉を正しく並べて文を作ってください。', '「အပြင်မှာ မိုးရွာနေပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["外は", "雨が", "降っています"]'::jsonb, '外は 雨が 降っています', '「外は」+「雨が」+「降っています」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6ab84cf5-6c8e-50c6-ae45-45d426b1ba66', '261e8b08-13b3-5d8e-89b1-86a3669b97c7', 4, 'sentence_reorder', 'grammar', 'l14_mashouka_order',
  '次の言葉を正しく並べて文を作ってください。', '「ပြတင်းပေါက်ကို ဖွင့်ပေးရမလား」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["窓を", "開けましょうか"]'::jsonb, '窓を 開けましょうか', '「窓を」(ပြတင်းပေါက်ကို) +「開けましょうか」(ဖွင့်ပေးရမလား) ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d5bf41ec-0953-5371-9ff0-40ca747b002b', '261e8b08-13b3-5d8e-89b1-86a3669b97c7', 5, 'sentence_reorder', 'grammar', 'l14_turn_order',
  '次の言葉を正しく並べて文を作ってください。', '「နောက်မီးပွိုင့်မှာ ညာဘက်ကို ကွေ့ပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["次の", "信号を", "右へ", "曲がってください"]'::jsonb, '次の 信号を 右へ 曲がってください', '「次の 信号を」+「右へ」+「曲がってください」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d0dca48f-3550-5dea-a1de-d10b969a7a21', '261e8b08-13b3-5d8e-89b1-86a3669b97c7', 6, 'multiple_choice', 'reading', 'l14_reading_office',
  '「サントスさんは　今　会議室で　資料を　コピーしています。あとで　コーヒーを　飲みます。」サントスさんは　今　何を　していますか。', '「ဆန်တိုစံသည် အခု အစည်းအဝေးခန်းထဲမှာ စာရွက်စာတမ်း မိတ္တူကူးနေပါသည်။ ခဏနေမှ ကော်ဖီသောက်ပါမည်」ဟု ရေးထားသည်။ ဆန်တိုစံ အခု ဘာလုပ်နေသလဲ။', '["စာရွက်စာတမ်း မိတ္တူကူးနေသည်", "ကော်ဖီသောက်နေသည်", "ဖုန်းဆက်နေသည်", "အိမ်ပြန်နေသည်"]'::jsonb, 'စာရွက်စာတမ်း မိတ္တူကူးနေသည်', '「今 会議室で 資料を コピーしています」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5801980b-87a3-5bfd-8269-aa29ddabe44a', '261e8b08-13b3-5d8e-89b1-86a3669b97c7', 7, 'multiple_choice', 'reading', 'l14_reading_taxi',
  '「みどり町の　角を　左へ　曲がって、まっすぐ　行ってください。右に　白い　ビルが　あります。」白い　ビルは　どちらに　ありますか。', '「မိဒိုရိမြို့ ထောင့်တွင် ဘယ်ဘက်သို့ ကွေ့ပြီး တည့်တည့် သွားပါ။ ညာဘက်တွင် အဖြူရောင် အဆောက်အအုံ ရှိပါသည်」ဟု ရေးထားသည်။ အဖြူရောင် အဆောက်အအုံ ဘယ်ဘက်မှာ ရှိသလဲ။', '["ညာဘက်တွင်", "ဘယ်ဘက်တွင်", "တည့်တည့်တွင်", "အနောက်တွင်"]'::jsonb, 'ညာဘက်တွင်', '「右に 白い ビルが あります」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4c9ee884-9793-5c74-8fbf-0a527d637e0c', '261e8b08-13b3-5d8e-89b1-86a3669b97c7', 8, 'multiple_choice', 'reading', 'l14_reading_help',
  '「A：暑いですね。エアコンを　つけましょうか。B：すみません、お願いします。」Bさんは　どう　言いましたか。', '「A: ပူတယ်နော်။ အဲယားကွန်း ဖွင့်ပေးရမလား။ B: တောင်းပန်ပါတယ်၊ ဖွင့်ပေးပါ (ကျေးဇူးပြု၍)」ဟု ရေးထားသည်။ B သည် ဘာကို လက်ခံခဲ့သနည်း။', '["အဲယားကွန်း ဖွင့်ပေးရန် လက်ခံခဲ့သည်", "ပြတင်းပေါက် ပိတ်ရန် ပြောခဲ့သည်", "အဲယားကွန်း ပိတ်ရန် ပြောခဲ့သည်", "ငြင်းဆိုခဲ့သည်"]'::jsonb, 'အဲယားကွန်း ဖွင့်ပေးရန် လက်ခံခဲ့သည်', '「すみません、お願いします」ဖြင့် ကမ်းလှမ်းမှုကို လက်ခံခဲ့ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('602b2aed-257f-50bd-a65e-89d7c32dadf8', '288666b5-c895-5f2b-9dfa-0f6efc25fa83', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f2373117-55b7-53ff-9c06-4a1c3b998914', '602b2aed-257f-50bd-a65e-89d7c32dadf8', 1, 'listening', 'listening', 'l14_listening_ac',
  '音声を聞いて、女の人は何をしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး ဘာလုပ်မလဲ ရွေးပါ။', '["မီးပိတ်မည်", "တံခါးဖွင့်မည်", "ပြတင်းပေါက်ပိတ်မည်", "အဲယားကွန်းဖွင့်မည်"]'::jsonb, 'မီးပိတ်မည်', 'အသံဖိုင်တွင်「電気を 消してください」ဟု တောင်းဆိုထားပါသည်။', 'u14_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6750db78-73bc-5393-8b3b-e286dcce0d19', '602b2aed-257f-50bd-a65e-89d7c32dadf8', 2, 'listening', 'listening', 'l14_listening_prog',
  '音声を聞いて、ワンさんは今何をしていますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဝမ်စံ အခု ဘာလုပ်နေသလဲ ရွေးပါ။', '["မိတ္တူကူးနေသည်", "ဖုန်းဆက်နေသည်", "စာရေးနေသည်", "ကော်ဖီသောက်နေသည်"]'::jsonb, 'မိတ္တူကူးနေသည်', 'အသံဖိုင်တွင်「今 コピーしています」ဟု ဖြေထားပါသည်။', 'u14_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c02e9f78-0cc7-5e0c-a7d0-6b5a8adf6b65', '602b2aed-257f-50bd-a65e-89d7c32dadf8', 3, 'listening', 'listening', 'l14_listening_offer',
  '音声を聞いて、男の人は何を手伝いますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဘာကူညီမလဲ ရွေးပါ။', '["မြေပုံ ရေးဆွဲပေးမည်", "အထုပ် သယ်ပေးမည်", "တက္ကစီ ခေါ်ပေးမည်", "စာဖတ်ပြမည်"]'::jsonb, 'မြေပုံ ရေးဆွဲပေးမည်', 'အသံဖိုင်တွင်「地図を 書きましょうか」ဟု ကမ်းလှမ်းထားပါသည်။', 'u14_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3c7b3d6c-6d7b-5279-b081-d489a099bfdc', '602b2aed-257f-50bd-a65e-89d7c32dadf8', 4, 'listening', 'listening', 'l14_listening_weather',
  '音声を聞いて、今外はどうですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အခု အပြင်မှာ ဘယ်လိုနေသလဲ ရွေးပါ။', '["မိုးရွာနေသည်", "နှင်းကျနေသည်", "နေသာနေသည်", "တိမ်ထူနေသည်"]'::jsonb, 'မိုးရွာနေသည်', 'အသံဖိုင်တွင်「外は 雨が 降っています」ဟု ပြောထားပါသည်။', 'u14_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ec08a36b-076c-5799-ae06-ae4cbdde3039', '602b2aed-257f-50bd-a65e-89d7c32dadf8', 5, 'listening', 'listening', 'l14_listening_direction',
  '音声を聞いて、どこで曲がりますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဘယ်နေရာမှာ ကွေ့ရမလဲ ရွေးပါ။', '["နောက်မီးပွိုင့်တွင် ညာဘက်သို့", "နောက်မီးပွိုင့်တွင် ဘယ်ဘက်သို့", "ဘဏ်ရှေ့တွင် ညာဘက်သို့", "ပန်းခြံအနီးတွင် ဘယ်ဘက်သို့"]'::jsonb, 'နောက်မီးပွိုင့်တွင် ညာဘက်သို့', 'အသံဖိုင်တွင်「次の 信号を 右へ 曲がってください」ဟု ပြောထားပါသည်။', 'u14_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('649d12c5-5dad-5bd6-8006-0444b696cbfe', '602b2aed-257f-50bd-a65e-89d7c32dadf8', 6, 'listening', 'listening', 'l14_listening_salt',
  '音声を聞いて、女の人は何を取ってほしいですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး ဘာကို လှမ်းယူပေးစေချင်သလဲ ရွေးပါ။', '["ဆား", "သကြား", "ပတ်စ်ပို့", "မြေပုံ"]'::jsonb, 'ဆား', 'အသံဖိုင်တွင်「すみませんが、塩を 取ってください」ဟု ပြောထားပါသည်။', 'u14_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;