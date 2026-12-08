-- Idempotent seed generated from batch9
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('25169fb2-142e-576c-b466-a3df28054674', 'N5', 17, '第17課：ない形・禁止の依頼・義務', 'သင်ခန်းစာ ၁၇ - ない-ပုံစံ၊ မလုပ်ရန်တောင်းဆိုခြင်းနှင့် ဝတ္တရား', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('fd796051-13dd-58be-ad61-7a9fecda2605', '25169fb2-142e-576c-b466-a3df28054674', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u17_c01", "card_type": "grammar", "title_ja": "Verb ない-Form (အငြင်းပုံစံ)", "title_my": "ကြိယာ ない-ပုံစံ ပြောင်းလဲနည်း (အုပ်စု ၁၊ ၂၊ ၃)", "grammar_pattern": "Group I (-i→-a + ない / い→わ + ない) / Group II (-ない) / Group III (来ない・しない)", "grammar_tag": "verb_nai_form_conjugation", "body_my": "အုပ်စု ၁ ကြိယာများတွင် ます ရှေ့ရှိ -i အသံကို -a အသံသို့ ပြောင်းပြီး ない ထည့်ရသည် (書きます → 書かない)။ သို့သော် い ဖြင့် ဆုံးလျှင် あ မဟုတ်ဘဲ わ သို့ ပြောင်းရသည် (買います → 買わない)။ あります ၏ ない-ပုံစံမှာ ない ဖြစ်သည်။ အုပ်စု ၂ သည် ます ဖြုတ်၍ ない ထည့်ပြီး (食べない) အုပ်စု ၃ သည် 来ます → 来ない (こない) နှင့် します → しない ဖြစ်သည်။", "examples": [{"ja": "買(か)います → 買(か)わない / 書(か)きます → 書(か)かない", "my": "ဝယ်သည် → မဝယ်ဘူး / ရေးသည် → မရေးဘူး"}, {"ja": "食(た)べます → 食(た)べない / 来(き)ます → 来(こ)ない", "my": "စားသည် → မစားဘူး / လာသည် → မလာဘူး"}]}, {"id": "u17_c02", "card_type": "grammar", "title_ja": "Vないで ください", "title_my": "「〜မလုပ်ပါနဲ့」ဟု တောင်းဆိုခြင်း (〜ないで ください)", "grammar_pattern": "Vない-form + で ください", "grammar_tag": "negative_request_naide_kudasai", "body_my": "တစ်စုံတစ်ယောက်ကို「ကျေးဇူးပြု၍ 〜မလုပ်ပါနဲ့」ဟု ယဉ်ကျေးစွာ တားမြစ်တောင်းဆိုလိုလျှင် ကြိယာ ない-ပုံစံနောက်တွင် で ください ကို ထည့်သုံးရသည်။", "examples": [{"ja": "ここで 写真(しゃしん)を 撮(と)らないで ください。", "my": "ကျေးဇူးပြု၍ ဒီမှာ ဓာတ်ပုံမရိုက်ပါနဲ့။"}, {"ja": "パスポートを 忘(わす)れないで ください。", "my": "ပတ်စ်ပို့ကို မမေ့ပါနဲ့နော်။"}]}, {"id": "u17_c03", "card_type": "grammar", "title_ja": "Vなければ なりません", "title_my": "မဖြစ်မနေ လုပ်ဆောင်ရမည် (〜なければ なりません)", "grammar_pattern": "Vない (〜い → 〜ければ) + なりません", "grammar_tag": "obligation_nakereba_narimasen", "body_my": "「〜မဖြစ်မနေ လုပ်ရမည် / လုပ်ရန်လိုအပ်သည်」ဟု ဝတ္တရား သို့မဟုတ် စည်းကမ်းအရ လိုအပ်ချက်ကို ပြောလိုလျှင် ကြိယာ ない ၏ နောက်ဆုံး い ကို ဖြုတ်၍ ければなりません ဟု ပြောင်းရသည်။", "examples": [{"ja": "毎日(まいにち) 薬(くすり)を 飲(の)まなければ なりません。", "my": "နေ့တိုင်း ဆေးသောက်ရပါမည်။"}, {"ja": "あした 残業(ざんぎょう)しなければ なりません。", "my": "မနက်ဖြန် အချိန်ပိုဆင်းရပါမည်။"}]}, {"id": "u17_c04", "card_type": "grammar", "title_ja": "Vなくても いいです", "title_my": "「〜မလုပ်လည်း ရပါတယ်」 (〜なくても いいです)", "grammar_pattern": "Vない (〜い → 〜くても) + いいです", "grammar_tag": "lack_of_necessity_nakutemo_ii_desu", "body_my": "「〜မလုပ်လည်း ရပါတယ် / လုပ်စရာမလိုပါ」ဟု ပြောလိုလျှင် ကြိယာ ない ၏ နောက်ဆုံး い ကို ဖြုတ်၍ くてもいいです ဟု ပြောင်းရသည်။「〜なければなりませんか」ဟူသော မေးခွန်းကို အငြင်းဖြင့် ဖြေလိုလျှင်「いいえ、〜なくてもいいです」ဟု ဖြေရမည်။", "examples": [{"ja": "あした 来(こ)なくても いいです。", "my": "မနက်ဖြန် မလာလည်း ရပါတယ်။"}, {"ja": "靴(くつ)を 脱(ぬ)がなければ なりませんか。― いいえ、脱(ぬ)がなくても いいです。", "my": "ဖိနပ်ချွတ်ရပါမလား။ ― ဟင့်အင်း၊ မချွတ်လည်း ရပါတယ်။"}]}, {"id": "u17_c05", "card_type": "grammar", "title_ja": "Object は (အရာဝတ္ထုကို Topic ပြုခြင်း)", "title_my": "ကံပုဒ်ကို ခေါင်းစဉ်တင်ခြင်း (Noun は)", "grammar_pattern": "Object は + Subject が / Place に + V", "grammar_tag": "object_topicalization_wa", "body_my": "ပုံမှန်အားဖြင့် を ဖြင့် ပြသော ကံပုဒ် (Object) ကို အလေးပေး၍ ဝါကျရှေ့ဆုံးတွင် ခေါင်းစဉ်တင်လိုလျှင် を အစား は ကို သုံးရသည်။", "examples": [{"ja": "荷物(にもつ)は ここに 置(お)かないで ください。", "my": "အထုပ်အပိုးတွေကို ဒီမှာ မထားပါနဲ့။"}, {"ja": "この 本(ほん)は もう 返(かえ)さなければ なりません。", "my": "ဒီစာအုပ်ကိုတော့ ပြန်ပေးရတော့မယ်။"}]}, {"id": "u17_c06", "card_type": "grammar", "title_ja": "Time までに (နောက်ဆုံးသတ်မှတ်ချိန်)", "title_my": "နောက်ဆုံးသတ်မှတ်ချိန်ပြ「〜までに」နှင့်「〜まで」ကွာခြားချက်", "grammar_pattern": "Time までに V (Deadline) vs Time まで V (Duration)", "grammar_tag": "deadline_particle_madeni", "body_my": "「〜までに」သည် လုပ်ဆောင်ချက်တစ်ခုကို မဖြစ်မနေ ပြီးစီးရမည့် နောက်ဆုံးသတ်မှတ်ချိန် (Deadline - 〜မတိုင်ခင်အထိ) ကို ပြသည်။「〜まで」သည် အဆက်မပြတ် လုပ်ဆောင်နေသော အချိန်ကာလအဆုံးသတ် (၅ နာရီအထိ အလုပ်လုပ်သည်) ကို ပြသည်။", "examples": [{"ja": "土曜日(どようび)までに 本(ほん)を 返(かえ)さなければ なりません。", "my": "စနေနေ့မတိုင်ခင် စာအုပ်ကို ပြန်ပေးရပါမည်။"}, {"ja": "５時(ごじ)まで 働(はたら)きます。", "my": "၅ နာရီအထိ အလုပ်လုပ်ပါသည်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('46b1bcd6-5fbd-5a79-ad1a-a14be0d560d7', 'fd796051-13dd-58be-ad61-7a9fecda2605', 1, 'multiple_choice', 'vocab', 'l17_vocab_oboe_wasure',
  '「覚えます」と「忘れます」の意味の組み合わせはどれですか。', '「覚えます（おぼえます）」 နှင့် 「忘れます（わすれます）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["မှတ်မိသည်・မေ့လျော့သည်", "ပေးချေသည်・ပြန်ပေးသည်", "ချွတ်သည်・ဝတ်သည်", "ပျောက်ဆုံးသည်・ရှာတွေ့သည်"]'::jsonb, 'မှတ်မိသည်・မေ့လျော့သည်', '「覚えます」သည်「မှတ်မိသည်・အလွတ်ကျက်သည်」ဖြစ်ပြီး「忘れます」သည်「မေ့လျော့သည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a8604721-a6ad-52f1-97e6-5e984d649f97', 'fd796051-13dd-58be-ad61-7a9fecda2605', 2, 'multiple_choice', 'vocab', 'l17_vocab_haraimasu_kaeshimasu',
  '「払います」と「返します」の意味の組み合わせはどれですか。', '「払います（はらいます）」 နှင့် 「返します（かえします）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ပေးချေသည်・ပြန်ပေးသည်", "ယူသွားသည်・ယူလာသည်", "အပြင်ထွက်သည်・ဝင်သည်", "စိတ်ပူသည်・အချိန်ပိုဆင်းသည်"]'::jsonb, 'ပေးချေသည်・ပြန်ပေးသည်', '「払います」သည် ငွေ「ပေးချေသည်」ဖြစ်ပြီး「返します」သည် ငှားထားသည်ကို「ပြန်ပေးသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3d29ea87-b98e-53c6-85c0-1e44f832dae5', 'fd796051-13dd-58be-ad61-7a9fecda2605', 3, 'multiple_choice', 'vocab', 'l17_vocab_motte_iku_kuru',
  '「持って行きます」と「持って来ます」の意味の組み合わせはどれですか。', '「持って行きます」 နှင့် 「持って来ます」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ယူသွားသည်・ယူလာသည်", "တင်သွင်းသည်・ပျောက်ဆုံးသည်", "ချွတ်သည်・သောက်သည်", "အချိန်ပိုဆင်းသည်・ခရီးထွက်သည်"]'::jsonb, 'ယူသွားသည်・ယူလာသည်', '「持って行きます」(もっていきます) သည်「ယူသွားသည်」ဖြစ်ပြီး「持って来ます」(もってきます) သည်「ယူလာသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('15f78792-e22d-58ae-8328-6160128775c7', 'fd796051-13dd-58be-ad61-7a9fecda2605', 4, 'multiple_choice', 'vocab', 'l17_vocab_zangyou_shutchou',
  '「残業します」と「出張します」の意味の組み合わせはどれですか。', '「残業します」 နှင့် 「出張します」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["အချိန်ပိုဆင်းသည်・အလုပ်ခရီးထွက်သည်", "စိတ်ပူသည်・အပြင်ထွက်သည်", "ဆေးသောက်သည်・ရေချိုးသည်", "မေ့လျော့သည်・မှတ်မိသည်"]'::jsonb, 'အချိန်ပိုဆင်းသည်・အလုပ်ခရီးထွက်သည်', '「残業します」(ざんぎょうします) သည်「အချိန်ပိုဆင်းသည်」ဖြစ်ပြီး「出張します」(しゅっちょうします) သည်「အလုပ်ခရီးထွက်သည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('947b406d-b196-5b20-b060-8d398185bb36', 'fd796051-13dd-58be-ad61-7a9fecda2605', 5, 'multiple_choice', 'vocab', 'l17_vocab_taisetsu_abunai',
  '「大切［な］」と「危ない」の意味の組み合わせはどれですか。', '「大切（たいせつ）」 နှင့် 「危ない（あぶない）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["အရေးကြီးသော・အန္တရာယ်ရှိသော", "အဆင်ပြေသော・နာကျင်သော", "ဖျားနာသော・အေးမြသော", "လုံခြုံသော・ကျယ်ဝန်းသော"]'::jsonb, 'အရေးကြီးသော・အန္တရာယ်ရှိသော', '「大切」သည်「အရေးကြီးသော・တန်ဖိုးရှိသော」ဖြစ်ပြီး「危ない」သည်「အန္တရာယ်ရှိသော」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('df691b17-d266-533c-b4d8-8c89d98811d2', 'fd796051-13dd-58be-ad61-7a9fecda2605', 6, 'multiple_choice', 'vocab', 'l17_vocab_hokenshou',
  '「保険証」の読み方と意味はどれですか。', '「保険証」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ほけんしょう (အာမခံကတ်ပြား)", "きんえん (ဆေးလိပ်မသောက်ရ)", "もんだい (ပြဿနာ)", "びょうき (ရောဂါ)"]'::jsonb, 'ほけんしょう (အာမခံကတ်ပြား)', '「保険証」ကို「ほけんしょう」(ကျန်းမာရေးအာမခံကတ်ပြား) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5f1ccb03-81f7-5717-beac-107994eb5b89', 'fd796051-13dd-58be-ad61-7a9fecda2605', 7, 'multiple_choice', 'vocab', 'l17_vocab_illness',
  '「かぜ」「熱」「のど」の正しい組み合わせはどれですか。', '「かぜ・熱・のど」 ၏ မှန်ကန်သော အဓိပ္ပာယ်အစီအစဉ်ကို ရွေးပါ။', '["အအေးမိခြင်း・အဖျား・လည်ချောင်း", "ဆေးဝါး・ရောဂါ・အဖြေ", "အပေါ်ဝတ်・အတွင်းခံ・ရေချိုးခန်း", "ဆရာဝန်・ဆေးရုံ・အဖျား"]'::jsonb, 'အအေးမိခြင်း・အဖျား・လည်ချောင်း', '「かぜ」＝အအေးမိခြင်း・「熱」(ねつ)＝အဖျား・「のど」＝လည်ချောင်း ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ee422216-19e9-5239-ba52-88a9747747f1', 'fd796051-13dd-58be-ad61-7a9fecda2605', 8, 'multiple_choice', 'vocab', 'l17_vocab_odaijini',
  '病院で　帰るとき、医者や　看護師が　言う　言葉は　どれですか。', 'ဆေးရုံမှ ပြန်သည့်အခါ ဆရာဝန် သို့မဟုတ် သူနာပြုက ပြောလေ့ရှိသော နှုတ်ဆက်စကားမှာ အဘယ်နည်း။', '["お大事に", "どうしましたか", "大丈夫ですか", "禁煙です"]'::jsonb, 'お大事に', 'နေမကောင်းဖြစ်သူကို「お大事に」(ကျန်းမာရေး ဂရုစိုက်ပါနော်) ဟု နှုတ်ဆက်လေ့ရှိပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3189add7-53e2-5cb7-8c95-184244d3c799', 'fd796051-13dd-58be-ad61-7a9fecda2605', 9, 'kanji_draw', 'vocab', 'l17_kanji_wasureru',
  '「わす（れます）」（မေ့လျော့သည်）の漢字「忘」を書いてください。', '「忘」(မေ့လျော့သည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '忘', '「忘」သည် 亡 (ပျောက်ကွယ်) နှင့် 心 (စိတ်) ပေါင်းစပ်ထားပြီး ၇ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9cdc9e34-050d-59a0-89ec-c403cf02b870', 'fd796051-13dd-58be-ad61-7a9fecda2605', 10, 'kanji_draw', 'vocab', 'l17_kanji_kusuri',
  '「くすり」（ဆေးဝါး）の漢字「薬」を書いてください。', '「薬」(ဆေးဝါး) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '薬', '「薬」သည် ဆေးဖက်ဝင်အပင် (艹) နှင့် 楽 ပေါင်းစပ်ထားပြီး ၁၆ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('d36b170f-52b3-5fe6-815f-12bb09b449f6', '25169fb2-142e-576c-b466-a3df28054674', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3ae802b9-df91-59a9-982a-86d2ff98aebf', 'd36b170f-52b3-5fe6-815f-12bb09b449f6', 1, 'multiple_choice', 'grammar', 'l17_nai_form_wa',
  '「買います」「会います」の　ない形は　どれですか。', '「買います」 နှင့် 「会います」 ၏ ない-ပုံစံ မှန်ကန်သော အတွဲကို ရွေးပါ။', '["買わない・会わない", "買あない・会あない", "買いない・会いない", "買ない・会ない"]'::jsonb, '買わない・会わない', 'ます ရှေ့တွင်「い」ဖြင့် ဆုံးသော အုပ်စု ၁ ကြိယာများသည်「わ」သို့ ပြောင်းပြီး「ない」ထည့်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f4a08a4f-8f54-5dd5-98ce-89510fc95268', 'd36b170f-52b3-5fe6-815f-12bb09b449f6', 2, 'multiple_choice', 'grammar', 'l17_nai_form_arimasu',
  '「あります」の　ない形は　どれですか。', '「あります」 ၏ ない-ပုံစံ မှာ အဘယ်နည်း။', '["ない", "あらない", "ありない", "あわいない"]'::jsonb, 'ない', '「あります」၏ ない-ပုံစံ ခြွင်းချက်မှာ「ない」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('04a01745-c425-5c8a-9292-bb595ac64c9f', 'd36b170f-52b3-5fe6-815f-12bb09b449f6', 3, 'multiple_choice', 'grammar', 'l17_nai_form_kuru',
  '「来ます」の　ない形は　どれですか。', '「来ます（きます）」 ၏ ない-ပုံစံ မှာ အဘယ်နည်း။', '["来ない（こない）", "来ない（きない）", "来らない（こらない）", "来わない（きわない）"]'::jsonb, '来ない（こない）', 'အုပ်စု ၃ ကြိယာ「来ます」(きます) ၏ ない-ပုံစံမှာ「来ない」(こない) ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('24da77b1-8322-517b-bb2a-e5b8d5c749da', 'd36b170f-52b3-5fe6-815f-12bb09b449f6', 4, 'multiple_choice', 'grammar', 'l17_naide_kudasai',
  'ここで　写真を　（　　　）。（撮る・မရိုက်ပါနဲ့）', '「ဒီမှာ ဓာတ်ပုံမရိုက်ပါနဲ့」ဟု တောင်းဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["撮らないで　ください", "撮りないで　ください", "撮って　ください", "撮らなくて　ください"]'::jsonb, '撮らないで　ください', '「Vない-form + で ください」ပုံစံဖြင့်「撮ります」→「撮らないで ください」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bdc7ae8a-5082-5652-b395-4d4951dceabc', 'd36b170f-52b3-5fe6-815f-12bb09b449f6', 5, 'multiple_choice', 'grammar', 'l17_nakereba_narimasen',
  'きょうは　早く　家へ　（　　　）。（帰る・ပြန်ရမယ်）', '「ဒီနေ့ စောစော အိမ်ပြန်ရပါမည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["帰らなければ　なりません", "帰らなくても　いいです", "帰らないで　ください", "帰りなければ　なりません"]'::jsonb, '帰らなければ　なりません', '「帰ります」→「帰らない」→「帰らなければ なりません」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('41cf1d77-1744-5523-a379-3faa73dfaf89', 'd36b170f-52b3-5fe6-815f-12bb09b449f6', 6, 'fill_in_blank', 'grammar', 'l17_nakutemo_ii',
  '「あしたも　来なければ　なりませんか。」―「いいえ、（　　　）。」', '「မနက်ဖြန်လည်း လာရပါမလား」―「ဟင့်အင်း မလာလည်း ရပါတယ်」ဟု ဖြေရန် ကွက်လပ်ဖြည့်ပါ။', '["来なくても　いいです", "来ては　いけません", "来なければ　なりません", "来ないで　ください"]'::jsonb, '来なくても　いいです', '「〜なければなりませんか」ကို အငြင်းဖြင့် ဖြေလျှင်「いいえ、〜なくても いいです」ဟု ဖြေရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('14384ae2-5a46-5bd8-8176-aeee5873924c', 'd36b170f-52b3-5fe6-815f-12bb09b449f6', 7, 'multiple_choice', 'grammar', 'l17_madeni',
  'レポートは　金曜日（　　　）　出さなければ　なりません。', '「အစီရင်ခံစာကို သောကြာနေ့မတိုင်ခင် တင်သွင်းရပါမည်」ဟု နောက်ဆုံးသတ်မှတ်ချိန်ကို ပြလိုလျှင် ရွေးပါ။', '["までに", "まで", "に", "で"]'::jsonb, 'までに', 'နောက်ဆုံးသတ်မှတ်ချိန် (Deadline) ကို「までに」ဖြင့် ဖော်ပြရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6fe2bb33-f2dc-57a5-8516-dd1e30c81a9d', 'd36b170f-52b3-5fe6-815f-12bb09b449f6', 8, 'multiple_choice', 'grammar', 'l17_made_vs_madeni',
  '「５時（　　　）　働きます。」と「５時（　　　）　帰らなければ　なりません。」の正しい組み合わせはどれですか。', '「၅ နာရီအထိ အလုပ်လုပ်သည်」နှင့်「၅ နာရီမတိုင်ခင် ပြန်ရမည်」အတွက် ဝိဘတ်အတွဲကို ရွေးပါ။', '["まで・までに", "までに・まで", "まで・まで", "までに・までに"]'::jsonb, 'まで・までに', 'အဆက်မပြတ်ကြာချိန်အဆုံးသတ်တွင်「まで」သုံးပြီး နောက်ဆုံးသတ်မှတ်ချိန်တွင်「までに」သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('70908518-3023-5ee2-9551-ec78e5bc375c', 'd36b170f-52b3-5fe6-815f-12bb09b449f6', 9, 'multiple_choice', 'grammar', 'l17_object_wa',
  '荷物は　ここに　（　　　）。', '「အထုပ်အပိုးတွေကို ဒီမှာ မထားပါနဲ့」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["置かないで　ください", "置きないで　ください", "置かなくて　ください", "置きますな"]'::jsonb, '置かないで　ください', '「置きます」၏ ない-ပုံစံမှာ「置かない」ဖြစ်သောကြောင့်「置かないで ください」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2f57ed7e-7013-5579-bdf8-f74188e7d74a', 'd36b170f-52b3-5fe6-815f-12bb09b449f6', 10, 'multiple_choice', 'grammar', 'l17_nakutemo_ii_arimasu',
  'あした　時間が　（　　　）　いいです。（ある・မရှိလည်း）', '「မနက်ဖြန် အချိန်မရှိလည်း ရပါတယ်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["なくても", "あらなくても", "ありなくても", "ないでも"]'::jsonb, 'なくても', '「あります」၏ ない-ပုံစံမှာ「ない」ဖြစ်သောကြောင့်「なくても いいです」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('506d813a-9c6a-5330-94d1-d3a4f4ee47a8', '25169fb2-142e-576c-b466-a3df28054674', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8029ad80-0ce2-51ba-92ab-843e1707a450', '506d813a-9c6a-5330-94d1-d3a4f4ee47a8', 1, 'sentence_reorder', 'grammar', 'l17_naide_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျေးဇူးပြု၍ စိတ်မပူပါနဲ့」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["どうぞ", "心配", "しないで", "ください"]'::jsonb, 'どうぞ 心配 しないで ください', '「どうぞ」+「心配」+「しないで」+「ください」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('05923aec-72cb-5751-8d83-6ba467da0e43', '506d813a-9c6a-5330-94d1-d3a4f4ee47a8', 2, 'sentence_reorder', 'grammar', 'l17_nakereba_order',
  '次の言葉を正しく並べて文を作ってください。', '「ပတ်စ်ပို့ကို ပြရပါမည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["パスポートを", "見せなければ", "なりません"]'::jsonb, 'パスポートを 見せなければ なりません', '「パスポートを」+「見せなければ」+「なりません」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d50a54f3-a8f1-5c08-9be5-c6f2cf5014fb', '506d813a-9c6a-5330-94d1-d3a4f4ee47a8', 3, 'sentence_reorder', 'grammar', 'l17_nakutemo_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဖိနပ် မချွတ်လည်း ရပါတယ်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["靴を", "脱がなくても", "いいです"]'::jsonb, '靴を 脱がなくても いいです', '「靴を」+「脱がなくても」+「いいです」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bb3e76a8-ef2a-55d6-b1ef-c5050a919c96', '506d813a-9c6a-5330-94d1-d3a4f4ee47a8', 4, 'sentence_reorder', 'grammar', 'l17_madeni_order',
  '次の言葉を正しく並べて文を作ってください。', '「စနေနေ့မတိုင်ခင် စာအုပ်ကို ပြန်ပေးရပါမည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["土曜日までに", "本を", "返さなければ", "なりません"]'::jsonb, '土曜日までに 本を 返さなければ なりません', '「土曜日までに」+「本を」+「返さなければ」+「なりません」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('daa9895e-bfee-5f57-8e8d-d1884790bcf5', '506d813a-9c6a-5330-94d1-d3a4f4ee47a8', 5, 'sentence_reorder', 'grammar', 'l17_object_wa_order',
  '次の言葉を正しく並べて文を作ってください。', '「အထုပ်အပိုးတွေကို ဒီမှာ မထားပါနဲ့」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["荷物は", "ここに", "置かないで", "ください"]'::jsonb, '荷物は ここに 置かないで ください', '「荷物は」+「ここに」+「置かないで」+「ください」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7c096608-7efb-5885-bd5d-28f33727a12d', '506d813a-9c6a-5330-94d1-d3a4f4ee47a8', 6, 'multiple_choice', 'reading', 'l17_reading_hospital',
  '「熱が　ありますから、きょうは　おふろに　入らないで　ください。そして、２、３日　薬を　飲まなければ　なりません。」きょう　何をしては　いけませんか。', '「အဖျားရှိသောကြောင့် ဒီနေ့ ရေမချိုးပါနဲ့။ ပြီးတော့ ၂ ရက် ၃ ရက် ဆေးသောက်ရပါမယ်」ဟု ရေးထားသည်။ ဒီနေ့ ဘာမလုပ်ရသနည်း။', '["ရေချိုးခြင်း", "ဆေးသောက်ခြင်း", "အိပ်ခြင်း", "ရေသောက်ခြင်း"]'::jsonb, 'ရေချိုးခြင်း', '「きょうは おふろに 入らないで ください」ဟု တားမြစ်ထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e83e0df4-0232-57df-8388-56701359bb00', '506d813a-9c6a-5330-94d1-d3a4f4ee47a8', 7, 'multiple_choice', 'reading', 'l17_reading_exam',
  '「試験の　とき、隣の　人の　答えを　見ないで　ください。名前は　ボールペンで　書かなければ　なりません。」名前は　何で　書きますか。', '「စာမေးပွဲဖြေချိန်တွင် ဘေးလူ၏ အဖြေကို မကြည့်ပါနဲ့။ နာမည်ကို ဘောပင်ဖြင့် ရေးရပါမည်」ဟု ရေးထားသည်။ နာမည်ကို ဘာဖြင့် ရေးရမည်နည်း။', '["ဘောပင် (ボールペン)", "ခဲတံ", "စုတ်တံ", "မရေးရပါ"]'::jsonb, 'ဘောပင် (ボールペン)', '「名前は ボールペンで 書かなければ なりません」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8b06b01f-271c-56ce-9f91-196f2c5389d6', '506d813a-9c6a-5330-94d1-d3a4f4ee47a8', 8, 'multiple_choice', 'reading', 'l17_reading_report',
  '「レポートは　あしたまでに　出さなければ　なりませんが、きょう　出さなくても　いいです。」レポートは　いつ　出しますか。', '「အစီရင်ခံစာကို မနက်ဖြန်မတိုင်ခင် တင်ရမည်ဖြစ်သော်လည်း ဒီနေ့ မတင်လည်း ရပါသည်」ဟု ရေးထားသည်။ အစီရင်ခံစာကို ဘယ်တော့ တင်ရမည်နည်း။', '["မနက်ဖြန်မတိုင်ခင်", "ဒီနေ့ မဖြစ်မနေ", "နောက်အပတ်", "မတင်ရပါ"]'::jsonb, 'မနက်ဖြန်မတိုင်ခင်', '「あしたまでに 出さなければ なりません」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('0a3f5f35-dd15-58ce-b6f8-7cdb61be265f', '25169fb2-142e-576c-b466-a3df28054674', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('71cfa197-f71e-5cd7-88d2-676e0cfc87e4', '0a3f5f35-dd15-58ce-b6f8-7cdb61be265f', 1, 'listening', 'listening', 'l17_listening_naide',
  '音声を聞いて、ここで何をしてはいけませんか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဒီမှာ ဘာမလုပ်ရသလဲ ရွေးပါ။', '["ဆေးလိပ်မသောက်ရပါ", "ဓာတ်ပုံမရိုက်ရပါ", "ဖိနပ်မချွတ်ရပါ", "စကားမပြောရပါ"]'::jsonb, 'ဆေးလိပ်မသောက်ရပါ', 'အသံဖိုင်တွင်「ここは 禁煙ですから、タバコを 吸わないで ください」ဟု ပြောထားပါသည်။', 'u17_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e4e4272c-29b4-5104-81aa-b58457c5d080', '0a3f5f35-dd15-58ce-b6f8-7cdb61be265f', 2, 'listening', 'listening', 'l17_listening_nakereba',
  '音声を聞いて、男の人はきょう何をしなければなりませんか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဒီနေ့ ဘာလုပ်ရမလဲ ရွေးပါ။', '["အချိန်ပိုဆင်းရမည်", "ခရီးထွက်ရမည်", "ဆေးရုံသွားရမည်", "ဘဏ်မှာ ငွေပေးချေရမည်"]'::jsonb, 'အချိန်ပိုဆင်းရမည်', 'အသံဖိုင်တွင်「きょうは 残業しなければ なりません」ဟု ပြောထားပါသည်။', 'u17_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('67650bad-afd3-55be-9bb1-73d8f8aef4ef', '0a3f5f35-dd15-58ce-b6f8-7cdb61be265f', 3, 'listening', 'listening', 'l17_listening_nakutemo',
  '音声を聞いて、女の人は土曜日会社へ行かなければなりませんか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး စနေနေ့ ကုမ္ပဏီသို့ သွားရမလား ရွေးပါ။', '["မသွားလည်း ရသည်", "မဖြစ်မနေ သွားရမည်", "အချိန်ပိုဆင်းရမည်", "အစီရင်ခံစာတင်ရမည်"]'::jsonb, 'မသွားလည်း ရသည်', 'အသံဖိုင်တွင်「いいえ、土曜日は 来なくても いいです」ဟု ဖြေထားပါသည်။', 'u17_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('874e3e5a-d746-5796-9c26-609f5d3f1e8b', '0a3f5f35-dd15-58ce-b6f8-7cdb61be265f', 4, 'listening', 'listening', 'l17_listening_madeni',
  '音声を聞いて、本はいつまでに返さなければなりませんか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး စာအုပ်ကို ဘယ်တော့မတိုင်ခင် ပြန်ပေးရမလဲ ရွေးပါ။', '["ကြာသပတေးနေ့မတိုင်ခင်", "တနင်္လာနေ့မတိုင်ခင်", "သောကြာနေ့မတိုင်ခင်", "တနင်္ဂနွေနေ့မတိုင်ခင်"]'::jsonb, 'ကြာသပတေးနေ့မတိုင်ခင်', 'အသံဖိုင်တွင်「木曜日までに 返さなければ なりません」ဟု ပြောထားပါသည်။', 'u17_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2d1c3274-daa6-57c8-bede-2f1c6b3366f6', '0a3f5f35-dd15-58ce-b6f8-7cdb61be265f', 5, 'listening', 'listening', 'l17_listening_doctor',
  '音声を聞いて、患者さんはどこが痛いですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး လူနာ ဘယ်နေရာ နာကျင်နေသလဲ ရွေးပါ။', '["လည်ချောင်းနာပြီး အဖျားရှိသည်", "သွားကိုက်သည်", "ဗိုက်နာသည်", "ခြေထောက်နာသည်"]'::jsonb, 'လည်ချောင်းနာပြီး အဖျားရှိသည်', 'အသံဖိုင်တွင်「のどが 痛くて、熱が あります」ဟု ပြောထားပါသည်။', 'u17_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d42f4941-f952-5e4b-afcb-b4757c7757bb', '0a3f5f35-dd15-58ce-b6f8-7cdb61be265f', 6, 'listening', 'listening', 'l17_listening_object_wa',
  '音声を聞いて、保険証はどうしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အာမခံကတ်ပြားကို ဘာလုပ်ရမလဲ ရွေးပါ။', '["မမေ့ဘဲ ယူလာရမည်", "အိမ်မှာ ထားခဲ့ရမည်", "လွှင့်ပစ်ရမည်", "မယူလာလည်း ရသည်"]'::jsonb, 'မမေ့ဘဲ ယူလာရမည်', 'အသံဖိုင်တွင်「保険証は 忘れないで 持って来てください」ဟု ပြောထားပါသည်။', 'u17_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('3db6a492-a0b5-564f-9aab-9d76e67cfbaf', 'N5', 18, '第18課：辞書形・可能表現と趣味', 'သင်ခန်းစာ ၁၈ - အဘိဓာန်ပုံစံ၊ တတ်နိုင်စွမ်း၊ ဝါသနာနှင့်「〜前に」', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', '3db6a492-a0b5-564f-9aab-9d76e67cfbaf', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u18_c01", "card_type": "grammar", "title_ja": "Verb 辞書形 (အဘိဓာန်ပုံစံ)", "title_my": "ကြိယာ အဘိဓာန်ပုံစံ (辞書形) ပြောင်းလဲနည်း", "grammar_pattern": "Group I (-i→-u) / Group II (-ます→-る) / Group III (来る・する)", "grammar_tag": "verb_dictionary_form_conjugation", "body_my": "အဘိဓာန်ထဲတွင် ရှာဖွေရသော မူရင်းပုံစံဖြစ်သည်။ အုပ်စု ၁ တွင် ます ရှေ့ရှိ -i အသံကို -u အသံသို့ ပြောင်းရသည် (書きます → 書く၊ 買います → 買う)။ အုပ်စု ၂ တွင် ます ကို ဖြုတ်၍ る ထည့်ရသည် (食べます → 食べる)။ အုပ်စု ၃ တွင် 来ます → 来る (くる) နှင့် します → する ဖြစ်သည်။", "examples": [{"ja": "書(か)きます → 書(か)く / 買(か)います → 買(か)う", "my": "ရေးသည် / ဝယ်သည်"}, {"ja": "食(た)べます → 食(た)べる / します → する", "my": "စားသည် / ပြုလုပ်သည်"}]}, {"id": "u18_c02", "card_type": "grammar", "title_ja": "Noun / V辞書形 ことが できます", "title_my": "တတ်နိုင်မှုနှင့် ဖြစ်နိုင်ခြေဖော်ပြခြင်း (〜ことができます)", "grammar_pattern": "Noun が できます / V辞書形 + こと が できます", "grammar_tag": "expressing_ability_koto_ga_dekimasu", "body_my": "တစ်စုံတစ်ခုကို တတ်မြောက်ကြောင်း သို့မဟုတ် လုပ်ဆောင်နိုင်ကြောင်း ပြောလိုလျှင် လုပ်ဆောင်မှုပြနာမ် (日本語、運転) နောက်တွင် が できます ကို သုံးနိုင်သည်။ ကြိယာကို သုံးလိုလျှင် ကြိယာအဘိဓာန်ပုံစံနောက်တွင် こと ထည့်၍ နာမ်ပြောင်းပြီး が できます ကို သုံးရမည်။", "examples": [{"ja": "ミラーさんは 漢字(かんじ)を 読(よ)むことが できます。", "my": "မီလာစံက ခန်ဂျိကို ဖတ်နိုင်ပါသည်။"}, {"ja": "わたしは 車(くるま)の 運転(うんてん)が できます。", "my": "ကျွန်တော် ကားမောင်းတတ်ပါသည်။"}]}, {"id": "u18_c03", "card_type": "grammar", "title_ja": "わたしの 趣味は Noun / V辞書形 こと です", "title_my": "ဝါသနာကို ဖော်ပြခြင်း (趣味は 〜ことです)", "grammar_pattern": "わたしの 趣味は Noun です / V辞書形 + こと です", "grammar_tag": "expressing_hobbies_shumi_wa_koto_desu", "body_my": "မိမိ၏ ဝါသနာကို ပြောလိုလျှင်「わたしの 趣味は (နာမ်) です」ဟု ပြောနိုင်သကဲ့သို့ ကြိယာဖြင့် အသေးစိတ်ပြောလိုလျှင်「V辞書形 + ことです」ပုံစံဖြင့် နာမ်ပြောင်း၍ ပြောနိုင်သည်။", "examples": [{"ja": "わたしの 趣味(しゅみ)は 音楽(おんがく)を 聞(き)くことです。", "my": "ကျွန်တော့်ဝါသနာက သီချင်းနားထောင်ခြင်း ဖြစ်ပါသည်။"}, {"ja": "趣味(しゅみ)は 切手(きって)を 集(あつ)めることです。", "my": "ဝါသနာက တံဆိပ်ခေါင်းစုဆောင်းခြင်း ဖြစ်ပါသည်။"}]}, {"id": "u18_c04", "card_type": "grammar", "title_ja": "V1辞書形 / Noun の / Duration 前に、V2", "title_my": "「〜မတိုင်မီ」အချိန်အစဉ်လိုက် ဖော်ပြခြင်း (〜前に)", "grammar_pattern": "V1辞書形 + 前に / Noun の 前に / Duration 前に", "grammar_tag": "temporal_sequence_mae_ni", "body_my": "「V1 မလုပ်မီ V2 လုပ်သည်」ဟု ပြောလိုလျှင် ဝါကျတစ်ခုလုံးသည် အတိတ်ကာလ ဖြစ်နေစေကာမူ 前に ရှေ့ရှိ ကြိယာကို အမြဲတမ်း အဘိဓာန်ပုံစံ (辞書形) ဖြင့်သာ ထားရမည်။ နာမ်နောက်တွင် の 前に ဟု သုံးပြီး အချိန်ကြာချိန် (၃ နှစ်) နောက်တွင်မူ の မပါဘဲ ３年前に (လွန်ခဲ့သော ၃ နှစ်က) ဟု သုံးရသည်။", "examples": [{"ja": "寝(ね)る前(まえ)に、日記(にっき)を 書(か)きます。", "my": "မအိပ်မီ ဒိုင်ယာရီ ရေးပါသည်။"}, {"ja": "日本(にほん)へ 来(く)る前(まえ)に、日本語(にほんご)を 勉強(べんきょう)しました。", "my": "ဂျပန်သို့ မလာမီ ဂျပန်စာကို လေ့လာခဲ့ပါသည်။"}]}, {"id": "u18_c05", "card_type": "vocab", "title_ja": "なかなか + Negative", "title_my": "「တော်ရုံနှင့် မ〜ဘူး」 (なかなか + အငြင်း)", "grammar_pattern": "なかなか + Vません / ことが できません", "grammar_tag": "adverb_nakanaka_with_negative", "body_my": "「なかなか」ကို အငြင်းကြိယာနှင့် တွဲသုံးလျှင် မျှော်လင့်ထားသလောက် အလွယ်တကူ မဖြစ်မြောက်နိုင်ကြောင်း (တော်ရုံနှင့် မ〜နိုင်ဘူး) ကို ဖော်ပြသည်။", "examples": [{"ja": "日本では なかなか 馬(うま)を 見(み)ることが できません。", "my": "ဂျပန်မှာ တော်ရုံနဲ့ မြင်းကို တွေ့ရခဲပါတယ်။"}]}, {"id": "u18_c06", "card_type": "vocab", "title_ja": "ぜひ (မဖြစ်မနေ・ဆက်ဆက်)", "title_my": "ပြင်းပြသောဆန္ဒနှင့် တိုက်တွန်းမှု (ぜひ)", "grammar_pattern": "ぜひ + Vたいです / Vて ください", "grammar_tag": "adverb_zehi_strong_desire", "body_my": "「ぜひ」သည်「မဖြစ်မနေ / ဆက်ဆက်」ဟု အဓိပ္ပာယ်ရပြီး ဆန္ဒပြ「〜たいです」သို့မဟုတ် ဖိတ်ခေါ်တောင်းဆိုမှု「〜てください」တို့နှင့် တွဲဖက်အသုံးပြုလေ့ရှိသည်။", "examples": [{"ja": "ぜひ 北海道(ほっかいどう)へ 行(い)きたいです。", "my": "ဟော့ကိုင်းဒိုးကို ဆက်ဆက် သွားချင်ပါတယ်။"}, {"ja": "ぜひ うちへ 遊(あそ)びに 来(き)て ください。", "my": "အိမ်ကို မဖြစ်မနေ လာလည်ပါနော်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1a088679-26a7-5176-8825-a09975f8e260', '88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', 1, 'multiple_choice', 'vocab', 'l18_vocab_hikimasu_utaimasu',
  '「弾きます」と「歌います」の意味の組み合わせはどれですか。', '「弾きます（ひきます）」 နှင့် 「歌います（うたいます）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["တီးခတ်သည်・သီချင်းဆိုသည်", "ဆေးကြောသည်・စုဆောင်းသည်", "လွှင့်ပစ်သည်・လဲလှယ်သည်", "ကားမောင်းသည်・ကြိုတင်စာရင်းသွင်းသည်"]'::jsonb, 'တီးခတ်သည်・သီချင်းဆိုသည်', '「弾きます」သည် စန္ဒရား・ဂစ်တာ စသည်「တီးခတ်သည်」ဖြစ်ပြီး「歌います」သည်「သီချင်းဆိုသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('69a8d594-93c2-537f-a2f7-3416a7711c6f', '88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', 2, 'multiple_choice', 'vocab', 'l18_vocab_atsumeru_suteru',
  '「集めます」と「捨てます」の意味の組み合わせはどれですか。', '「集めます（あつめます）」 နှင့် 「捨てます（すてます）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["စုဆောင်းသည်・လွှင့်ပစ်သည်", "ဆေးကြောသည်・လဲလှယ်သည်", "တီးခတ်သည်・သီချင်းဆိုသည်", "လေ့လာရေးထွက်သည်・ကားမောင်းသည်"]'::jsonb, 'စုဆောင်းသည်・လွှင့်ပစ်သည်', '「集めます」သည်「စုဆောင်းသည်」ဖြစ်ပြီး「捨てます」သည်「လွှင့်ပစ်သည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3fce31d7-8a15-5979-bfd9-0cc6367d5fbb', '88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', 3, 'multiple_choice', 'vocab', 'l18_vocab_unten_yoyaku',
  '「運転します」と「予約します」の意味の組み合わせはどれですか。', '「運転します」 နှင့် 「予約します」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ကားမောင်းသည်・ကြိုတင်စာရင်းသွင်းသည်", "လေ့လာရေးထွက်သည်・လဲလှယ်သည်", "ဆေးကြောသည်・စုဆောင်းသည်", "သီချင်းဆိုသည်・ဆုတောင်းသည်"]'::jsonb, 'ကားမောင်းသည်・ကြိုတင်စာရင်းသွင်းသည်', '「運転します」(うんてんします) သည်「ကားမောင်းသည်」ဖြစ်ပြီး「予約します」(よやくします) သည်「ကြိုတင်စာရင်းသွင်းသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('cde94a9e-c9a9-5593-8c22-ac488824b94b', '88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', 4, 'multiple_choice', 'vocab', 'l18_vocab_genkin',
  '「現金」の読み方と意味はどれですか。', '「現金」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["げんきん (ငွေသား)", "しゅみ (ဝါသနာ)", "にっき (ဒိုင်ယာရီ)", "ぼくじょう (မွေးမြူရေးခြံ)"]'::jsonb, 'げんきん (ငွေသား)', '「現金」ကို「げんきん」(လက်ငင်းငွေသား) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e3166561-deb7-57e2-b92d-e3473f55e77a', '88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', 5, 'multiple_choice', 'vocab', 'l18_vocab_shumi_nikki',
  '「趣味」と「日記」の読み方の組み合わせはどれですか。', '「趣味」 နှင့် 「日記」 ၏ အသံထွက်အတွဲမှာ အဘယ်နည်း။', '["しゅみ・にっき", "いのり・げんきん", "かちょう・ぶちょう", "どうぶつ・うま"]'::jsonb, 'しゅみ・にっき', '「趣味」ကို「しゅみ」(ဝါသနာ) နှင့်「日記」ကို「にっき」(နေ့စဉ်မှတ်တမ်း) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6fe2573e-77d1-55eb-9b47-8d167bb586e6', '88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', 6, 'multiple_choice', 'vocab', 'l18_vocab_titles',
  '「課長」「部長」「社長」の正しい組み合わせはどれですか。', '「課長・部長・社長」 ၏ မှန်ကန်သော အဓိပ္ပာယ်အစီအစဉ်ကို ရွေးပါ။', '["ဌာနခွဲမှူး・ဌာနမှူး・ကုမ္ပဏီဥက္ကဋ္ဌ", "ကုမ္ပဏီဥက္ကဋ္ဌ・ဌာနမှူး・ဌာနခွဲမှူး", "ဆရာဝန်・ကျောင်းသား・ဝန်ထမ်း", "အစ်ကို・အစ်မ・မိသားစု"]'::jsonb, 'ဌာနခွဲမှူး・ဌာနမှူး・ကုမ္ပဏီဥက္ကဋ္ဌ', '「課長」(かちょう)＝ဌာနခွဲမှူး・「部長」(ぶちょう)＝ဌာနမှူး・「社長」(しゃちょう)＝ကုမ္ပဏီဥက္ကဋ္ဌ ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('67b1818b-1d96-52f0-9d54-35659514c008', '88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', 7, 'multiple_choice', 'vocab', 'l18_kanji_kengaku',
  '「見学します」の読み方と意味はどれですか。', '「見学します」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["けんがくします (လေ့လာရေးခရီးထွက်သည်)", "うんてんします (ကားမောင်းသည်)", "よやくします (ကြိုတင်စာရင်းသွင်းသည်)", "せんもん (အထူးပြုဘာသာရပ်)"]'::jsonb, 'けんがくします (လေ့လာရေးခရီးထွက်သည်)', '「見学します」ကို「けんがくします」(စက်ရုံ・ပြတိုက် စသည်သို့ လေ့လာရေးထွက်သည်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a371e658-8569-5d7b-8a57-0445c80cef1b', '88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', 8, 'multiple_choice', 'vocab', 'l18_vocab_doubutsu',
  '「動物」と「牧場」の意味の組み合わせはどれですか。', '「動物（どうぶつ）」 နှင့် 「牧場（ぼくじょう）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["တိရစ္ဆာန်・မွေးမြူရေးခြံ", "မြင်း・ပန်းခြံ", "နိုင်ငံတကာ・လေဆိပ်", "ဆုတောင်းခြင်း・ဘုရားကျောင်း"]'::jsonb, 'တိရစ္ဆာန်・မွေးမြူရေးခြံ', '「動物」သည်「တိရစ္ဆာန်」ဖြစ်ပြီး「牧場」သည်「မွေးမြူရေးခြံ」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ff1fb44e-d302-5152-ba67-94f16ff85aa7', '88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', 9, 'kanji_draw', 'vocab', 'l18_kanji_utau',
  '「うた（います）」（သီချင်းဆိုသည်）の漢字「歌」を書いてください。', '「歌」(သီချင်းဆိုသည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '歌', '「歌」သည် 哥 နှင့် 欠 (ပါးစပ်ဟ၍ သီချင်းဆိုဟန်) ပေါင်းစပ်ထားပြီး ၁၄ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b707b670-8cf7-54c8-b5e1-23d700409c44', '88ec1d0e-0bf4-5634-bc4e-9cfa4cd49ca0', 10, 'kanji_draw', 'vocab', 'l18_kanji_uma',
  '「うま」（မြင်း）の漢字「馬」を書いてください。', '「馬」(မြင်း) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '馬', '「馬」သည် မြင်း၏ လည်ဆံမွေးနှင့် ခြေလေးချောင်းပုံစံဖြစ်ပြီး ၁၀ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('212b9063-999a-5794-a71c-771a2f6448e4', '3db6a492-a0b5-564f-9aab-9d76e67cfbaf', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('cc53a944-3a3d-5854-a244-2060fe93a479', '212b9063-999a-5794-a71c-771a2f6448e4', 1, 'multiple_choice', 'grammar', 'l18_dict_form_group1',
  '「書きます」「飲みます」「買います」の　辞書形は　どれですか。', '「書きます」「飲みます」「買います」 တို့၏ အဘိဓာန်ပုံစံ (辞書形) အတွဲကို ရွေးပါ။', '["書く・飲む・買う", "書ける・飲める・買える", "書いた・飲んだ・買った", "書かない・飲まない・買わない"]'::jsonb, '書く・飲む・買う', 'အုပ်စု ၁ ကြိယာများတွင် ます ရှေ့ရှိ -i အသံကို -u အသံသို့ ပြောင်းရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c960c9ea-1a8b-5285-8a35-3ea61eca942b', '212b9063-999a-5794-a71c-771a2f6448e4', 2, 'multiple_choice', 'grammar', 'l18_dict_form_group2_3',
  '「食べます」「来ます」「します」の　辞書形は　どれですか。', '「食べます」「来ます」「します」 တို့၏ အဘိဓာန်ပုံစံ (辞書形) အတွဲကို ရွေးပါ။', '["食べる・来る・する", "食べ・来・し", "食べた・来た・した", "食べない・来ない・しない"]'::jsonb, '食べる・来る・する', 'အုပ်စု ၂ တွင်「〜る」ဖြစ်ပြီး အုပ်စု ၃ တွင်「来る (くる)」「する」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b52ad318-4e28-5e17-b6bc-d12ce59c4f55', '212b9063-999a-5794-a71c-771a2f6448e4', 3, 'multiple_choice', 'grammar', 'l18_koto_ga_dekimasu',
  'ミラーさんは　ピアノを　（　　　）ことが　できます。（弾く）', '「မီလာစံက စန္ဒရား တီးတတ်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["弾く", "弾き", "弾いて", "弾いた"]'::jsonb, '弾く', '「V辞書形 + ことが できます」ပုံစံဖြစ်သောကြောင့်「弾く」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('295d065c-9e9d-5330-84dc-7360826f61f8', '212b9063-999a-5794-a71c-771a2f6448e4', 4, 'multiple_choice', 'grammar', 'l18_noun_dekimasu',
  '正しい文は　どれですか。（運転）', '「ကျွန်တော် ကားမောင်းတတ်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝါကျကို ရွေးပါ။', '["わたしは　運転が　できます", "わたしは　ピアノが　できます", "わたしは　運転ことが　できます", "わたしは　運転する　できます"]'::jsonb, 'わたしは　運転が　できます', '「運転」ကဲ့သို့ ပြုလုပ်မှုပြနာမ်နောက်တွင်「が できます」ကို တိုက်ရိုက်သုံးနိုင်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bba2ead9-a69d-5189-960c-16ff4026a9f3', '212b9063-999a-5794-a71c-771a2f6448e4', 5, 'multiple_choice', 'grammar', 'l18_shumi_koto',
  'わたしの　趣味は　古い　切手を　（　　　）です。（集める）', '「ကျွန်တော့်ဝါသနာက တံဆိပ်ခေါင်းအဟောင်းတွေ စုဆောင်းခြင်း ဖြစ်ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["集めること", "集めますこと", "集めてこと", "集めるの"]'::jsonb, '集めること', '「わたしの 趣味は V辞書形 + こと です」ပုံစံဖြင့်「集めること」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5b637b60-effa-5543-a7e1-7adacf4db655', '212b9063-999a-5794-a71c-771a2f6448e4', 6, 'fill_in_blank', 'grammar', 'l18_mae_ni_verb',
  '日本へ　（　　　）前に、日本語を　勉強しました。（来る）', '「ဂျပန်သို့ မလာမီ ဂျပန်စာ လေ့လာခဲ့ပါသည်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["来る", "来た", "来て", "来ない"]'::jsonb, '来る', '「〜前に」ရှေ့တွင် ဝါကျတစ်ခုလုံး အတိတ်ကာလဖြစ်စေကာမူ အမြဲတမ်း 辞書形「来る」ကိုသာ သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7c6c1a14-6381-5991-b462-b16aadff1714', '212b9063-999a-5794-a71c-771a2f6448e4', 7, 'multiple_choice', 'grammar', 'l18_mae_ni_noun_duration',
  '「食事（　　　）　前に、手を　洗います。」と「３年（　　　）　前に、日本へ　来ました。」の組み合わせはどれですか。', '「ထမင်းမစားမီ လက်ဆေးသည်」နှင့်「လွန်ခဲ့သော ၃ နှစ်က ဂျပန်သို့ လာခဲ့သည်」အတွက် မှန်ကန်သော အတွဲကို ရွေးပါ။', '["の・（何も入れない）", "（何も入れない）・の", "の・の", "を・に"]'::jsonb, 'の・（何も入れない）', 'နာမ် (食事) နောက်တွင်「の 前に」သုံးပြီး အချိန်ကြာချိန် (３年) နောက်တွင်「の」မထည့်ရပါ။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('dc0468d2-df38-5904-b7e5-73c757a06aab', '212b9063-999a-5794-a71c-771a2f6448e4', 8, 'multiple_choice', 'grammar', 'l18_nakanaka',
  '日本では　（　　　）　馬を　見ることが　できません。', '「ဂျပန်မှာ တော်ရုံနဲ့ မြင်းကို မတွေ့နိုင်ပါဘူး」ဟု ဆိုလိုလျှင် မှန်ကန်သော စကားလုံးကို ရွေးပါ။', '["なかなか", "ぜひ", "とても", "もう"]'::jsonb, 'なかなか', '「なかなか + အငြင်းဝါကျ」သည်「တော်ရုံနှင့် မ〜ဘူး」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c1a6d57b-056f-5cea-8445-f69f525d225a', '212b9063-999a-5794-a71c-771a2f6448e4', 9, 'multiple_choice', 'grammar', 'l18_zehi',
  '（　　　）　わたしの　国へ　遊びに　来て　ください。', '「ကျွန်တော့်နိုင်ငံကို မဖြစ်မနေ လာလည်ပါနော်」ဟု တိုက်တွန်းလိုလျှင် မှန်ကန်သော စကားလုံးကို ရွေးပါ။', '["ぜひ", "なかなか", "あまり", "ぜんぜん"]'::jsonb, 'ぜひ', 'တိုက်တွန်းဖိတ်ခေါ်ရာတွင်「ぜひ」(မဖြစ်မနေ・ဆက်ဆက်) ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('70a87afc-a420-524f-b191-2765fadea15c', '212b9063-999a-5794-a71c-771a2f6448e4', 10, 'multiple_choice', 'grammar', 'l18_dekimasu_cash',
  '銀行で　ドルを　円に　（　　　）ことが　できますか。（換える）', '「ဘဏ်မှာ ဒေါ်လာကို ယန်းငွေနဲ့ လဲလှယ်လို့ ရပါသလား」ဟု မေးလိုလျှင် ရွေးပါ။', '["換える", "換え", "換えて", "換えた"]'::jsonb, '換える', '「V辞書形 + ことが できますか」ပုံစံဖြင့်「換える」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('b9f8a8f9-55e4-5777-a7b6-5524a5261a31', '3db6a492-a0b5-564f-9aab-9d76e67cfbaf', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7345774e-e205-5323-9070-1c4a66975b0b', 'b9f8a8f9-55e4-5777-a7b6-5524a5261a31', 1, 'sentence_reorder', 'grammar', 'l18_dekimasu_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော် ဂျပန်စာ ဖတ်နိုင်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "日本語を", "読むことが", "できます"]'::jsonb, 'わたしは 日本語を 読むことが できます', '「わたしは」+「日本語を」+「読むことが」+「できます」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a64051ae-e0f8-5c8a-a3f3-f2665c61e2f1', 'b9f8a8f9-55e4-5777-a7b6-5524a5261a31', 2, 'sentence_reorder', 'grammar', 'l18_shumi_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော့်ဝါသနာက စန္ဒရားတီးခြင်း ဖြစ်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしの", "趣味は", "ピアノを", "弾くことです"]'::jsonb, 'わたしの 趣味は ピアノを 弾くことです', '「わたしの」+「趣味は」+「ピアノを」+「弾くことです」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('69230c36-19c8-5817-8b56-1f4294adffff', 'b9f8a8f9-55e4-5777-a7b6-5524a5261a31', 3, 'sentence_reorder', 'grammar', 'l18_mae_ni_order',
  '次の言葉を正しく並べて文を作ってください。', '「မအိပ်မီ စာအုပ်ဖတ်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["寝る", "前に", "本を", "読みます"]'::jsonb, '寝る 前に 本を 読みます', '「寝る」+「前に」+「本を」+「読みます」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('44e23450-c665-57c6-b432-c74b1dc4ef85', 'b9f8a8f9-55e4-5777-a7b6-5524a5261a31', 4, 'sentence_reorder', 'grammar', 'l18_nakanaka_order',
  '次の言葉を正しく並べて文を作ってください。', '「တော်ရုံနှင့် မတွေ့နိုင်ပါဘူး」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["なかなか", "見ることが", "できません"]'::jsonb, 'なかなか 見ることが できません', '「なかなか」+「見ることが」+「できません」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('15f35db0-9f79-5994-acd7-a85fcfa4ba27', 'b9f8a8f9-55e4-5777-a7b6-5524a5261a31', 5, 'sentence_reorder', 'grammar', 'l18_noun_mae_order',
  '次の言葉を正しく並べて文を作ってください。', '「ထမင်းမစားမီ လက်ဆေးပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["食事の", "前に", "手を", "洗います"]'::jsonb, '食事の 前に 手を 洗います', '「食事の」+「前に」+「手を」+「洗います」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0205c807-6b26-5c9c-88d0-7447fae9d29e', 'b9f8a8f9-55e4-5777-a7b6-5524a5261a31', 6, 'multiple_choice', 'reading', 'l18_reading_hobby',
  '「わたしの　趣味は　写真を　撮ることです。特に　動物や　自然を　撮ることが　好きです。先週　牧場で　馬の　写真を　撮りました。」この人は　先週　どこで　写真を　撮りましたか。', '「ကျွန်တော့်ဝါသနာက ဓာတ်ပုံရိုက်ခြင်းဖြစ်သည်။ အထူးသဖြင့် တိရစ္ဆာန်နှင့် သဘာဝကို ရိုက်ရတာ ကြိုက်သည်။ ပြီးခဲ့သည့်အပတ်က မွေးမြူရေးခြံတွင် မြင်းပုံ ရိုက်ခဲ့သည်」ဟု ရေးထားသည်။ ပြီးခဲ့သည့်အပတ်က ဘယ်မှာ ဓာတ်ပုံရိုက်ခဲ့သနည်း။', '["မွေးမြူရေးခြံ (牧場)", "တက္ကသိုလ်", "ကုမ္ပဏီ", "ဘဏ်"]'::jsonb, 'မွေးမြူရေးခြံ (牧場)', '「先週 牧場で 馬の 写真を 撮りました」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a0794da9-d75e-502e-8b57-80ea7addfbcb', 'b9f8a8f9-55e4-5777-a7b6-5524a5261a31', 7, 'multiple_choice', 'reading', 'l18_reading_before',
  '「３年前に　日本へ　来ました。日本へ　来る前に、国で　１年　日本語を　勉強しました。今は　日本の　新聞を　読むことが　できます。」この人は　いつ　日本語を　勉強しましたか。', '「လွန်ခဲ့သော ၃ နှစ်က ဂျပန်သို့ လာခဲ့သည်။ ဂျပန်သို့ မလာမီ မိမိနိုင်ငံတွင် ၁ နှစ် ဂျပန်စာ လေ့လာခဲ့သည်」ဟု ရေးထားသည်။ ဤသူ ဘယ်တုန်းက ဂျပန်စာ လေ့လာခဲ့သနည်း။', '["ဂျပန်သို့ မလာမီ", "ဂျပန်သို့ လာပြီးနောက်", "မနေ့က", "မလေ့လာခဲ့ပါ"]'::jsonb, 'ဂျပန်သို့ မလာမီ', '「日本へ 来る前に、国で １年 日本語を 勉強しました」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f9f8f716-7731-5b0c-9acb-8336832b03ae', 'b9f8a8f9-55e4-5777-a7b6-5524a5261a31', 8, 'multiple_choice', 'reading', 'l18_reading_reserve',
  '「この　ホテルは　インターネットで　予約することが　できます。現金で　払わなければ　なりませんか。いいえ、カードでも　いいです。」この　ホテルは　現金だけで　払いますか。', '「ဒီဟိုတယ်ကို အင်တာနက်မှ ကြိုတင်စာရင်းသွင်းနိုင်သည်။ ငွေသားဖြင့် မဖြစ်မနေ ပေးချေရမလား။ ဟင့်အင်း ကတ်ဖြင့်လည်း ရပါသည်」ဟု ရေးထားသည်။ ငွေသားတစ်မျိုးတည်းဖြင့်သာ ပေးချေရသလား။', '["မဟုတ်ပါ ကတ်ဖြင့်လည်း ပေးနိုင်သည်", "ဟုတ်ပါသည် ငွေသားတစ်မျိုးတည်း", "အင်တာနက်ဖြင့် ဘွတ်ကင်မရပါ", "အခမဲ့ဖြစ်သည်"]'::jsonb, 'မဟုတ်ပါ ကတ်ဖြင့်လည်း ပေးနိုင်သည်', '「いいえ、カードでも いいです」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('7d0b6dd0-c5b7-5f99-bd95-5b3459742eaa', '3db6a492-a0b5-564f-9aab-9d76e67cfbaf', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('069f52f1-b05d-5603-b4ea-95ba5dad8707', '7d0b6dd0-c5b7-5f99-bd95-5b3459742eaa', 1, 'listening', 'listening', 'l18_listening_dekimasu',
  '音声を聞いて、ミラーさんは何ができますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး မီလာစံ ဘာလုပ်နိုင်သလဲ ရွေးပါ။', '["ကားမောင်းနိုင်သည်", "စန္ဒရားတီးနိုင်သည်", "မြင်းစီးနိုင်သည်", "သီချင်းဆိုနိုင်သည်"]'::jsonb, 'ကားမောင်းနိုင်သည်', 'အသံဖိုင်တွင်「ミラーさんは 車を 運転することが できます」ဟု ပြောထားပါသည်။', 'u18_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5f55f453-6ca7-5f3c-9972-d39b90556e61', '7d0b6dd0-c5b7-5f99-bd95-5b3459742eaa', 2, 'listening', 'listening', 'l18_listening_shumi',
  '音声を聞いて、女の人の趣味は何ですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး၏ ဝါသနာမှာ အဘယ်နည်း ရွေးပါ။', '["တံဆိပ်ခေါင်းဟောင်း စုဆောင်းခြင်း", "ဒိုင်ယာရီရေးခြင်း", "သီချင်းဆိုခြင်း", "ရေကူးခြင်း"]'::jsonb, 'တံဆိပ်ခေါင်းဟောင်း စုဆောင်းခြင်း', 'အသံဖိုင်တွင်「わたしの 趣味は 古い 切手を 集めることです」ဟု ပြောထားပါသည်။', 'u18_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('819f76c7-06bd-570c-8442-c04c1d18de49', '7d0b6dd0-c5b7-5f99-bd95-5b3459742eaa', 3, 'listening', 'listening', 'l18_listening_mae_ni',
  '音声を聞いて、男の人は寝る前に何をしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား မအိပ်မီ ဘာလုပ်သလဲ ရွေးပါ။', '["ဒိုင်ယာရီရေးသည်", "စန္ဒရားတီးသည်", "ကားမောင်းသည်", "လက်ဆေးသည်"]'::jsonb, 'ဒိုင်ယာရီရေးသည်', 'အသံဖိုင်တွင်「毎日 寝る前に、日記を 書きます」ဟု ပြောထားပါသည်။', 'u18_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('75ee22b6-a834-5f09-b8fd-b5a21c4e0f20', '7d0b6dd0-c5b7-5f99-bd95-5b3459742eaa', 4, 'listening', 'listening', 'l18_listening_nakanaka',
  '音声を聞いて、男の人はどう思っていますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဘယ်လိုထင်သလဲ ရွေးပါ။', '["တိုကျိုမှာ မြင်းကို တော်ရုံနဲ့ မတွေ့နိုင်ဘူး", "တိုကျိုမှာ မြင်းတွေ အများကြီးရှိတယ်", "မနက်ဖြန် မွေးမြူရေးခြံ သွားမယ်", "စက်ရုံကို လေ့လာရေးထွက်မယ်"]'::jsonb, 'တိုကျိုမှာ မြင်းကို တော်ရုံနဲ့ မတွေ့နိုင်ဘူး', 'အသံဖိုင်တွင်「東京では なかなか 馬を 見ることが できません」ဟု ပြောထားပါသည်။', 'u18_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('870cb459-abf8-5006-ad4b-cecc6f2ea058', '7d0b6dd0-c5b7-5f99-bd95-5b3459742eaa', 5, 'listening', 'listening', 'l18_listening_kengaku',
  '音声を聞いて、来週どこを見学しますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နောက်အပတ် ဘယ်နေရာကို လေ့လာရေးထွက်မလဲ ရွေးပါ။', '["မော်တော်ကားစက်ရုံ", "မွေးမြူရေးခြံ", "တက္ကသိုလ်", "ဘဏ်"]'::jsonb, 'မော်တော်ကားစက်ရုံ', 'အသံဖိုင်တွင်「来週 自動車の 工場を 見学します」ဟု ပြောထားပါသည်။', 'u18_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6794cd9c-a768-5c0c-b814-c8dabe6ba366', '7d0b6dd0-c5b7-5f99-bd95-5b3459742eaa', 6, 'listening', 'listening', 'l18_listening_zehi',
  '音声を聞いて、女の人は何と言っていますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး ဘာပြောသလဲ ရွေးပါ။', '["မဖြစ်မနေ ဟော့ကိုင်းဒိုးသို့ သွားချင်သည်", "မသွားချင်ပါ", "ပြီးခဲ့သည့်အပတ်က သွားခဲ့သည်", "မအားလပ်ပါ"]'::jsonb, 'မဖြစ်မနေ ဟော့ကိုင်းဒိုးသို့ သွားချင်သည်', 'အသံဖိုင်တွင်「ぜひ 北海道へ 行きたいです」ဟု ပြောထားပါသည်။', 'u18_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;