-- Idempotent seed generated from batch11
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('6219096d-13cc-583c-8df8-148538498bad', 'N5', 21, '第21課：意見・引用と確認', 'သင်ခန်းစာ ၂၁ - ထင်မြင်ချက်၊ ကိုးကားပြောဆိုခြင်းနှင့် အတည်ပြုမေးမြန်းခြင်း', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('a996a5e6-7583-5cee-8fb6-7880ae2af654', '6219096d-13cc-583c-8df8-148538498bad', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u21_c01", "card_type": "grammar", "title_ja": "Plain Form と 思います", "title_my": "ထင်မြင်ချက်နှင့် ခန့်မှန်းချက် (〜と思います)", "grammar_pattern": "普通形 (な-Adj・Noun + だ) + と 思(おも)います", "grammar_tag": "expressing_opinion_to_omoimasu", "body_my": "မိမိ၏ ထင်မြင်ချက် သို့မဟုတ် ခန့်မှန်းချက်ကို「〜ဟု ထင်ပါသည်」ဟု ပြောလိုလျှင် 普通形 နောက်တွင် と 思います ကို ထည့်သုံးရသည်။ な-နာမဝိသေသနနှင့် နာမ်နောက်တွင် だ ကို မဖြစ်မနေ ထည့်ရသည် (便利だと思います)။ အငြင်းထင်မြင်ချက် ပြောလိုလျှင် 思いません ဟု မသုံးဘဲ と ရှေ့ရှိ ဝါကျကိုသာ အငြင်းပြောင်းရသည် (雨が降らないと思います)။", "examples": [{"ja": "あしたは 雨(あめ)が 降(ふ)らないと 思(おも)います。", "my": "မနက်ဖြန် မိုးမရွာဘူးလို့ ထင်ပါတယ်။"}, {"ja": "日本(にほん)の 交通(こうつう)は 便利(べんり)だと 思(おも)います。", "my": "ဂျပန်ရဲ့ လမ်းပန်းဆက်သွယ်ရေးက အဆင်ပြေတယ်လို့ ထင်ပါတယ်။"}]}, {"id": "u21_c02", "card_type": "grammar", "title_ja": "「Direct Quote」/ Plain Form と 言いました", "title_my": "တိုက်ရိုက်နှင့် သွယ်ဝိုက် ကိုးကားခြင်း (〜と言いました)", "grammar_pattern": "「〜」と 言(い)いました / 普通形 (な-Adj・Noun + だ) + と 言(い)いました", "grammar_tag": "direct_and_indirect_quotation_to_iimashita", "body_my": "တစ်စုံတစ်ယောက် ပြောခဲ့သော စကားကို ပြန်ပြောလိုလျှင် တိုက်ရိုက်ကိုးကားမှု「〜」と言いました သို့မဟုတ် 普通形 + と言いました ကို သုံးရသည်။ သွယ်ဝိုက်ကိုးကားမှုတွင် な-နာမဝိသေသနနှင့် နာမ်နောက်၌ だ ကို ထည့်ရသည်။", "examples": [{"ja": "ミラーさんは「来週(らいしゅう) 東京(とうきょう)へ 行(い)きます」と 言(い)いました。", "my": "မီလာစံက「နောက်အပတ် တိုကျိုကို သွားမယ်」လို့ ပြောခဲ့ပါတယ်။"}, {"ja": "ミラーさんは 来週(らいしゅう) 東京(とうきょう)へ 行(い)くと 言(い)いました。", "my": "မီလာစံက နောက်အပတ် တိုကျိုကို သွားမယ်လို့ ပြောခဲ့ပါတယ်။"}]}, {"id": "u21_c03", "card_type": "grammar", "title_ja": "Plain Form でしょう？", "title_my": "သဘောတူညီမှု တောင်းခံခြင်း (〜でしょう？)", "grammar_pattern": "V / い-Adj (普通形) ・ な-Adj ・ Noun (だ ဖြုတ်) + でしょう？", "grammar_tag": "seeking_confirmation_deshou", "body_my": "တစ်ဖက်လူ၏ သဘောတူညီမှု သို့မဟုတ် အတည်ပြုချက်ကို「〜မဟုတ်လား / 〜တယ်မလား」ဟု မေးလိုလျှင်「〜でしょう？」ကို သုံးသည်။ と 思います နှင့် မတူဘဲ な-နာမဝိသေသနနှင့် နာမ်နောက်ရှိ だ ကို ဖြုတ်ရသည် (便利でしょう？・雨でしょう？)။", "examples": [{"ja": "あした パーティーに 行(い)くでしょう？", "my": "မနက်ဖြန် ပါတီသွားမှာ မဟုတ်လား။"}, {"ja": "北海道(ほっかいどう)は 寒(さむ)かったでしょう？", "my": "ဟော့ကိုင်းဒိုးက အေးခဲ့တယ် မဟုတ်လား။"}]}, {"id": "u21_c04", "card_type": "grammar", "title_ja": "Place で Event が あります", "title_my": "ဖြစ်ရပ်・ပွဲကျင်းပရာ နေရာပြ ဝိဘတ် で", "grammar_pattern": "Place で Event が あります", "grammar_tag": "event_location_particle_de", "body_my": "ပွဲတော် (お祭り)၊ ပြိုင်ပွဲ (試合)၊ ရှိုးပွဲ (コンサート) စသည့် ဖြစ်ရပ်များ ကျင်းပရာနေရာကို ပြလိုလျှင် に မဟုတ်ဘဲ ဝိဘတ် で ကို သုံးရသည် (東京でオリンピックがあります)။", "examples": [{"ja": "あした 公園(こうえん)で お祭(まつ)りが あります。", "my": "မနက်ဖြန် ပန်းခြံမှာ ပွဲတော်ရှိပါတယ်။"}]}, {"id": "u21_c05", "card_type": "grammar", "title_ja": "Noun でも V / Vない と……", "title_my": "အကြံပြုနမူနာ「〜でも」နှင့် စကားပြောဝတ္တရား「〜ないと……」", "grammar_pattern": "Noun でも 飲(の)みませんか / Vない-form + と……", "grammar_tag": "representative_suggestion_demo", "body_my": "「〜でも」သည်「〜လောက် (ဥပမာတစ်ခုခု)」ဟု ပေါ့ပေါ့ပါးပါး အကြံပြုဖိတ်ခေါ်ရာတွင် သုံးသည်။「Vないと……」သည်「〜なければなりません」ကို နေ့စဉ်စကားပြောတွင် အတိုချုံး၍「〜မလုပ်လို့ မဖြစ်တော့ဘူး」ဟု ပြောခြင်း ဖြစ်သည်။", "examples": [{"ja": "ちょっと お茶(ちゃ)でも 飲(の)みませんか。", "my": "ခဏလောက် လက်ဖက်ရည်ကြမ်းလေး ဘာလေး သောက်ကြမလား။"}, {"ja": "もう 帰(かえ)らないと……。", "my": "ပြန်မှဖြစ်တော့မယ်..."}]}, {"id": "u21_c06", "card_type": "vocab", "title_ja": "きっと・たぶん・そんなに", "title_my": "သေချာမှုအဆင့်ပြ ကြိယာဝိသေသနများ (きっと・たぶん・そんなに)", "grammar_pattern": "きっと 〜でしょう / たぶん 〜と思います / そんなに 〜ない", "grammar_tag": "adverbs_kitto_tabun_sonnani", "body_my": "「きっと」သည်「သေချာပေါက်」(ဖြစ်နိုင်ခြေမြင့်)、「たぶん」သည်「ဖြစ်နိုင်ခြေရှိသည် / 〜လောက်」(ခန့်မှန်း) ဟု အဓိပ္ပာယ်ရပြီး「〜と思います / 〜でしょう」တို့နှင့် တွဲသုံးလေ့ရှိသည်။「そんなに」သည်「အဲဒီလောက်ကြီး」ဖြစ်ပြီး အငြင်းဝါကျနှင့်သာ တွဲသုံးရသည်။", "examples": [{"ja": "あしたは きっと 晴(は)れると 思(おも)います。", "my": "မနက်ဖြန် သေချာပေါက် နေသာမယ်လို့ ထင်ပါတယ်။"}, {"ja": "この アニメは そんなに おもしろくないです。", "my": "ဒီကာတွန်းကားက အဲဒီလောက်ကြီး စိတ်ဝင်စားစရာ မကောင်းပါဘူး။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b0c937aa-261c-5798-a354-724a294dfb72', 'a996a5e6-7583-5cee-8fb6-7880ae2af654', 1, 'multiple_choice', 'vocab', 'l21_vocab_kachimasu_makemasu',
  '「勝ちます」と「負けます」の意味の組み合わせはどれですか。', '「勝ちます（かちます）」 နှင့် 「負けます（まけます）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["အနိုင်ရသည်・ရှုံးနိမ့်သည်", "ထင်သည်・ပြောသည်", "လှုပ်ရှားသည်・အသုံးဝင်သည်", "သတိထားသည်・ပညာတော်သင်သွားသည်"]'::jsonb, 'အနိုင်ရသည်・ရှုံးနိမ့်သည်', '「勝ちます」(かちます) သည်「အနိုင်ရသည်」ဖြစ်ပြီး「負けます」(まけます) သည်「ရှုံးနိမ့်သည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8dcd314a-fe18-5a3c-b9e3-76caeaee5385', 'a996a5e6-7583-5cee-8fb6-7880ae2af654', 2, 'multiple_choice', 'vocab', 'l21_vocab_yakunitatsu_ugoku',
  '「役に立ちます」と「動きます」の意味の組み合わせはどれですか。', '「役に立ちます」 နှင့် 「動きます」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["အသုံးဝင်သည်・လှုပ်ရှားအလုပ်လုပ်သည်", "အနိုင်ရသည်・ရှုံးနိမ့်သည်", "ထင်သည်・ပြောသည်", "အလဟဿဖြစ်သည်・အဆင်မပြေသည်"]'::jsonb, 'အသုံးဝင်သည်・လှုပ်ရှားအလုပ်လုပ်သည်', '「役に立ちます」(やくにたちます) သည်「အသုံးဝင်သည်」ဖြစ်ပြီး「動きます」(うごきます) သည် စက်ပစ္စည်းစသည်「လှုပ်ရှားအလုပ်လုပ်သည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d3792ce6-2738-5a38-96df-cab3d091d426', 'a996a5e6-7583-5cee-8fb6-7880ae2af654', 3, 'multiple_choice', 'vocab', 'l21_vocab_muda_fuben',
  '「無駄［な］」と「不便［な］」の意味の組み合わせはどれですか。', '「無駄（むだ）」 နှင့် 「不便（ふべん）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["အလဟဿဖြစ်သော・အဆင်မပြေသော", "အံ့ဩဖွယ်ကောင်းသော・တကယ်ဖြစ်သော", "သေချာပေါက်・ဖြစ်နိုင်ခြေရှိသော", "မကြာသေးမီက・အခုတလော"]'::jsonb, 'အလဟဿဖြစ်သော・အဆင်မပြေသော', '「無駄」သည်「အလဟဿဖြစ်သော・ဖြုန်းတီးသော」ဖြစ်ပြီး「不便」သည်「အဆင်မပြေသော」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1f4499cd-0733-5466-afee-b2eced01de23', 'a996a5e6-7583-5cee-8fb6-7880ae2af654', 4, 'multiple_choice', 'vocab', 'l21_vocab_koutsuu_housou',
  '「交通」と「放送」の読み方はどれですか。', '「交通」 နှင့် 「放送」 ၏ အသံထွက်အတွဲမှာ အဘယ်နည်း။', '["こうつう・ほうそう", "ぶっか・じどうしゃ", "てんさい・しあい", "いけん・さいきん"]'::jsonb, 'こうつう・ほうそう', '「交通」ကို「こうつう」(လမ်းပန်းဆက်သွယ်ရေး) နှင့်「放送」ကို「ほうそう」(ရုပ်သံထုတ်လွှင့်ခြင်း) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ce25d8c3-8a4e-5148-9a3c-6bb30be9cb71', 'a996a5e6-7583-5cee-8fb6-7880ae2af654', 5, 'multiple_choice', 'vocab', 'l21_vocab_iken_shiai',
  '「意見」と「試合」の意味の組み合わせはどれですか。', '「意見（いけん）」 နှင့် 「試合（しあい）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ထင်မြင်ချက်・ပြိုင်ပွဲ", "အိပ်မက်・ပါရမီရှင်", "သတင်း・ကာတွန်း", "ကမ္ဘာမြေကြီး・လ"]'::jsonb, 'ထင်မြင်ချက်・ပြိုင်ပွဲ', '「意見」သည်「ထင်မြင်ချက်・သဘောထား」ဖြစ်ပြီး「試合」သည် အားကစား「ပြိုင်ပွဲ」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d9535ba8-5a28-5690-b47d-57733a4b10c3', 'a996a5e6-7583-5cee-8fb6-7880ae2af654', 6, 'multiple_choice', 'vocab', 'l21_vocab_chikyuu_tsuki',
  '「地球」と「月」の読み方と意味はどれですか。', '「地球」 နှင့် 「月」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ちきゅう (ကမ္ဘာမြေကြီး)・つき (လ)", "さいきん (မကြာသေးမီက)・ゆめ (အိပ်မက်)", "うそ (မုသား)・ほんとう (အမှန်)", "くるま (ကား)・みち (လမ်း)"]'::jsonb, 'ちきゅう (ကမ္ဘာမြေကြီး)・つき (လ)', '「地球」ကို「ちきゅう」(ကမ္ဘာမြေကြီး) နှင့်「月」ကို「つき」(လ) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('192bbef1-877d-5d70-9850-de0367327d6b', 'a996a5e6-7583-5cee-8fb6-7880ae2af654', 7, 'multiple_choice', 'vocab', 'l21_kanji_saikin',
  '「最近」の読み方と意味はどれですか。', '「最近」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["さいきん (မကြာသေးမီက・အခုတလော)", "てんさい (ပါရမီရှင်)", "りゅうがく (နိုင်ငံခြားပညာသင်)", "ほうそう (ထုတ်လွှင့်ခြင်း)"]'::jsonb, 'さいきん (မကြာသေးမီက・အခုတလော)', '「最近」ကို「さいきん」(မကြာသေးမီက・အခုတလော) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('257b0202-8aa0-51d3-842a-22b69b8fdc63', 'a996a5e6-7583-5cee-8fb6-7880ae2af654', 8, 'multiple_choice', 'vocab', 'l21_vocab_shibaraku',
  '久しぶりで　会った　人に　言う　あいさつは　どれですか。', 'မတွေ့တာကြာပြီဖြစ်သော လူတစ်ယောက်ကို နှုတ်ဆက်သည့် စကားမှာ အဘယ်နည်း။', '["しばらくですね", "しかたがありません", "もちろん", "〜について"]'::jsonb, 'しばらくですね', 'မတွေ့တာကြာပြီဖြစ်သော လူကို「しばらくですね」(မတွေ့တာကြာပြီနော်) ဟု နှုတ်ဆက်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('aa7d2f81-d76a-59b6-a6a4-2d49ea447b7d', 'a996a5e6-7583-5cee-8fb6-7880ae2af654', 9, 'kanji_draw', 'vocab', 'l21_kanji_omou',
  '「おも（います）」（ထင်သည်）の漢字「思」を書いてください。', '「思」(ထင်သည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '思', '「思」သည် 田 (ဦးနှောက်/ခေါင်း) နှင့် 心 (စိတ်) ပေါင်းစပ်ထားပြီး ၉ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('46bbb35d-ba57-5dfa-bd9b-742f6143a375', 'a996a5e6-7583-5cee-8fb6-7880ae2af654', 10, 'kanji_draw', 'vocab', 'l21_kanji_yume',
  '「ゆめ」（အိပ်မက်）の漢字「夢」を書いてください。', '「夢」(အိပ်မက်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '夢', '「夢」သည် ၁၃ ချက်ဖြင့် ရေးသားရပြီး「အိပ်မက်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('5ebb553d-0ed3-54fd-8f3e-59689860c908', '6219096d-13cc-583c-8df8-148538498bad', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4890c436-9303-5655-bbd4-7f29ab8534ce', '5ebb553d-0ed3-54fd-8f3e-59689860c908', 1, 'multiple_choice', 'grammar', 'l21_to_omoimasu_na_noun',
  '「日本の　生活は　（　　　）と　思います。」（便利だ）', '「ဂျပန်က နေထိုင်မှု အဆင်ပြေတယ်လို့ ထင်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["便利だ", "便利", "便利な", "便利で"]'::jsonb, '便利だ', 'な-နာမဝိသေသနနှင့် နာမ်နောက်တွင်「と 思います」သုံးလျှင်「だ」ကို မဖြစ်မနေ ထည့်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8e3e2b7b-1137-5719-96b4-194bf61c686c', '5ebb553d-0ed3-54fd-8f3e-59689860c908', 2, 'multiple_choice', 'grammar', 'l21_to_omoimasu_neg',
  '「あしたは　雨が　（　　　）。」（မရွာဘူးလို့ ထင်တယ်）', '「မနက်ဖြန် မိုးမရွာဘူးလို့ ထင်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝါကျကို ရွေးပါ။', '["降らないと　思います", "降ると　思いません", "降りないと　思います", "降らないと　思いません"]'::jsonb, '降らないと　思います', '「〜မထင်ဘူး」ဟု ပြောလိုလျှင်「思いません」ဟု မပြောင်းဘဲ「と」ရှေ့ရှိ ကြိယာကိုသာ「降らない」ဟု အငြင်းပြောင်းရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('46bc0dd8-6bf9-5caf-9dc2-d7a83fd2fb95', '5ebb553d-0ed3-54fd-8f3e-59689860c908', 3, 'multiple_choice', 'grammar', 'l21_to_iimashita_indirect',
  'ミラーさんは　あした　休み（　　　）と　言いました。', '「မီလာစံက မနက်ဖြန် ပိတ်ရက်ဖြစ်တယ်လို့ ပြောခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["だ", "です", "な", "の"]'::jsonb, 'だ', 'သွယ်ဝိုက်ကိုးကားမှု「〜と言いました」တွင် နာမ် (休み) နောက်၌「だ」ကို ထည့်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ca6e73ef-6379-58bd-8270-2871a74adbc1', '5ebb553d-0ed3-54fd-8f3e-59689860c908', 4, 'multiple_choice', 'grammar', 'l21_deshou_confirmation',
  '「北海道は　（　　　）でしょう？」―「ええ、とても　寒かったです。」', '「ဟော့ကိုင်းဒိုးက အေးခဲ့တယ် မဟုတ်လား」ဟု အတည်ပြုမေးလိုလျှင် ရွေးပါ။', '["寒かった", "寒いだ", "寒かっただ", "寒く"]'::jsonb, '寒かった', '「〜でしょう？」ရှေ့တွင် 普通形 ကို သုံးရပြီး い-နာမဝိသေသန အတိတ်မှာ「寒かった」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6e80e1ca-fef3-5e3d-9d46-2076a81cb0e3', '5ebb553d-0ed3-54fd-8f3e-59689860c908', 5, 'multiple_choice', 'grammar', 'l21_deshou_noun_drop_da',
  '「あの　映画は　（　　　）でしょう？」（有名だ）', '「ဟိုရုပ်ရှင်က နာမည်ကြီးတယ် မဟုတ်လား」ဟု မေးလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["有名", "有名だ", "有名な", "有名で"]'::jsonb, '有名', '「〜でしょう？」ရှေ့တွင် နာမ်နှင့် な-နာမဝိသေသန၏「だ」ကို ဖြုတ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('43aeaad2-c314-5cb0-b83c-1affb43c7e24', '5ebb553d-0ed3-54fd-8f3e-59689860c908', 6, 'fill_in_blank', 'grammar', 'l21_event_de',
  '来月　東京（　　　）　国際会議が　あります。', '「နောက်လ တိုကျိုမှာ နိုင်ငံတကာအစည်းအဝေး ရှိပါသည်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["で", "に", "へ", "を"]'::jsonb, 'で', 'ပွဲတော်・အစည်းအဝေး・ပြိုင်ပွဲ စသည့် ဖြစ်ရပ်များ ကျင်းပရာနေရာကို ဝိဘတ်「で」ဖြင့် ပြရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('659fb848-d1b7-5567-86ba-b57c2379691c', '5ebb553d-0ed3-54fd-8f3e-59689860c908', 7, 'multiple_choice', 'grammar', 'l21_demo_suggestion',
  '仕事が　終わってから、ビール（　　　）　飲みませんか。', '「အလုပ်ပြီးပြီးနောက် ဘီယာလေးဘာလေး သောက်ကြမလား」ဟု ဖိတ်ခေါ်လိုလျှင် ရွေးပါ။', '["でも", "を", "しか", "ばかり"]'::jsonb, 'でも', 'ပေါ့ပေါ့ပါးပါး နမူနာအကြံပြု ဖိတ်ခေါ်ရာတွင်「Noun + でも」ကို သုံးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7e7b2d28-bf3c-58a4-8c07-7d19ef4e6a06', '5ebb553d-0ed3-54fd-8f3e-59689860c908', 8, 'multiple_choice', 'grammar', 'l21_naito',
  'もう　１１時ですから、そろそろ　（　　　）……。', '(အိမ်ပြန်မှဖြစ်တော့မယ်) ဟု စကားပြောတွင် ပြောလိုလျှင် ရွေးပါ။', '["帰らないと", "帰ると", "帰ったと", "帰ってと"]'::jsonb, '帰らないと', '「Vない-form + と……」သည်「〜なければなりません」၏ စကားပြောအတိုကောက်ပုံစံ ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('70b48555-d726-593d-957f-c0c2c5061625', '5ebb553d-0ed3-54fd-8f3e-59689860c908', 9, 'multiple_choice', 'grammar', 'l21_sonnani_negative',
  'この　辞書は　（　　　）　役に　立ちません。', '「ဒီအဘိဓာန်က အဲဒီလောက်ကြီး အသုံးမဝင်ပါဘူး」ဟု ဆိုလိုလျှင် မှန်ကန်သော စကားလုံးကို ရွေးပါ။', '["そんなに", "きっと", "たぶん", "もちろん"]'::jsonb, 'そんなに', '「そんなに」သည်「အဲဒီလောက်ကြီး (မ〜ဘူး)」ဟု အငြင်းဝါကျနှင့် တွဲသုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bb9c878a-6cfb-5552-ae0d-0f17b6613530', '5ebb553d-0ed3-54fd-8f3e-59689860c908', 10, 'multiple_choice', 'grammar', 'l21_ni_tsuite',
  '日本の　アニメ（　　　）　どう　思いますか。', '「ဂျပန်ကာတွန်းရုပ်ရှင်နှင့်ပတ်သက်၍ ဘယ်လိုထင်ပါသလဲ」ဟု မေးလိုလျှင် ရွေးပါ။', '["について", "にとって", "によって", "として"]'::jsonb, 'について', '「〜について」သည်「〜နှင့်ပတ်သက်၍」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('bbe55e0b-3b8c-50e5-9883-5b4874dcc92e', '6219096d-13cc-583c-8df8-148538498bad', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('256d8d9b-c847-5d3c-915f-1ba9a3d7a4b0', 'bbe55e0b-3b8c-50e5-9883-5b4874dcc92e', 1, 'sentence_reorder', 'grammar', 'l21_opinion_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော် ဂျပန်စာက ခက်တယ်လို့ ထင်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "日本語は", "難しいと", "思います"]'::jsonb, 'わたしは 日本語は 難しいと 思います', '「わたしは」+「日本語は」+「難しいと」+「思います」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ae5e9f11-60eb-5ee2-9bac-888329a9b6af', 'bbe55e0b-3b8c-50e5-9883-5b4874dcc92e', 2, 'sentence_reorder', 'grammar', 'l21_quote_order',
  '次の言葉を正しく並べて文を作ってください。', '「မီလာစံက မနေ့က ဖျားခဲ့တယ်လို့ ပြောခဲ့ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["ミラーさんは", "きのう", "病気だったと", "言いました"]'::jsonb, 'ミラーさんは きのう 病気だったと 言いました', '「ミラーさんは」+「きのう」+「病気だったと」+「言いました」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b9eccb1e-913a-57c5-961c-67114933163a', 'bbe55e0b-3b8c-50e5-9883-5b4874dcc92e', 3, 'sentence_reorder', 'grammar', 'l21_deshou_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဒီသီချင်းက နာမည်ကြီးတယ် မဟုတ်လား」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["この歌は", "有名", "でしょう？"]'::jsonb, 'この歌は 有名 でしょう？', '「この歌は」+「有名」+「でしょう？」(だ ဖြုတ်၍) ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('db9b119c-f0db-5903-b3e4-a7281030a35d', 'bbe55e0b-3b8c-50e5-9883-5b4874dcc92e', 4, 'sentence_reorder', 'grammar', 'l21_event_de_order',
  '次の言葉を正しく並べて文を作ってください。', '「တိုကျိုမှာ ဘောလုံးပြိုင်ပွဲ ရှိပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["東京で", "サッカーの", "試合が", "あります"]'::jsonb, '東京で サッカーの 試合が あります', '「東京で」+「サッカーの」+「試合が」+「あります」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7b097eed-23c2-53e3-a398-776ff7a91d4e', 'bbe55e0b-3b8c-50e5-9883-5b4874dcc92e', 5, 'sentence_reorder', 'grammar', 'l21_demo_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကော်ဖီလေးဘာလေး သောက်ကြမလား」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["コーヒーでも", "飲みませんか"]'::jsonb, 'コーヒーでも 飲みませんか', '「コーヒーでも」+「飲みませんか」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b50ebfb6-cba9-5901-b84b-9352d8de0c6c', 'bbe55e0b-3b8c-50e5-9883-5b4874dcc92e', 6, 'multiple_choice', 'reading', 'l21_reading_opinion',
  '「日本の　自動車は　デザインが　いいし、なかなか　こわれません。ですから、とても　役に　立つと　思います。」この人は　日本の　自動車に　ついて　どう　思って　いますか。', '「ဂျပန်ကားများသည် ဒီဇိုင်းကောင်းပြီး တော်ရုံနှင့် မပျက်စီးပါ။ ထို့ကြောင့် အလွန်အသုံးဝင်သည်ဟု ထင်ပါသည်」ဟု ရေးထားသည်။ ဤသူ ဂျပန်ကားနှင့်ပတ်သက်၍ ဘယ်လိုထင်သနည်း။', '["အလွန်အသုံးဝင်သည်ဟု ထင်သည်", "အဆင်မပြေဟု ထင်သည်", "အလဟဿဖြစ်သည်ဟု ထင်သည်", "ဈေးကြီးလွန်းသည်ဟု ထင်သည်"]'::jsonb, 'အလွန်အသုံးဝင်သည်ဟု ထင်သည်', '「とても 役に 立つと 思います」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('554e6004-fc13-5128-a85f-ee686bc557eb', 'bbe55e0b-3b8c-50e5-9883-5b4874dcc92e', 7, 'multiple_choice', 'reading', 'l21_reading_news',
  '「今朝の　ニュースで『あしたは　強い　風が　吹くでしょう』と　言いました。出かける　ときは　気をつけて　ください。」今朝の　ニュースは　あしたの　天気に　ついて　何と　言いましたか。', '「ယနေ့မနက် သတင်းတွင် မနက်ဖြန် လေပြင်းတိုက်လိမ့်မည်ဟု ပြောခဲ့သည်။ အပြင်ထွက်သည့်အခါ သတိထားပါ」ဟု ရေးထားသည်။ မနက်ဖြန် ရာသီဥတုနှင့်ပတ်သက်၍ ဘာပြောခဲ့သနည်း။', '["လေပြင်းတိုက်မည်", "နှင်းကျမည်", "အလွန်ပူမည်", "နေသာမည်"]'::jsonb, 'လေပြင်းတိုက်မည်', '「あしたは 強い 風が 吹くでしょう」ဟု သတင်းတွင် ပြောခဲ့ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2c8cb6a3-b730-5021-a0a7-e1ca71cf31c9', 'bbe55e0b-3b8c-50e5-9883-5b4874dcc92e', 8, 'multiple_choice', 'reading', 'l21_reading_match',
  '「来週の　土曜日、大阪で　大きな　お祭りが　あります。わたしは　友達と　見に　行きます。きっと　人が　多いでしょう。」お祭りは　どこで　ありますか。', '「နောက်အပတ် စနေနေ့ အိုဆာကာမှာ ပွဲတော်ကြီး ရှိပါသည်။ သူငယ်ချင်းနှင့် သွားကြည့်ပါမည်။ သေချာပေါက် လူများလိမ့်မယ်」ဟု ရေးထားသည်။ ပွဲတော် ဘယ်မှာ ရှိသနည်း။', '["အိုဆာကာ", "တိုကျို", "ကျိုတို", "ကိုဘေး"]'::jsonb, 'အိုဆာကာ', '「大阪で 大きな お祭りが あります」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('75418f8a-ac3e-5312-a506-179809c7798e', '6219096d-13cc-583c-8df8-148538498bad', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1182d60f-a161-55fe-a9dd-c44206213b6d', '75418f8a-ac3e-5312-a506-179809c7798e', 1, 'listening', 'listening', 'l21_listening_opinion',
  '音声を聞いて、女の人は日本の物価についてどう思っていますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး ဂျပန်ကုန်ဈေးနှုန်းနှင့်ပတ်သက်၍ ဘယ်လိုထင်သလဲ ရွေးပါ။', '["ဈေးကြီးသည်ဟု ထင်သည်", "ဈေးပေါသည်ဟု ထင်သည်", "အဆင်ပြေသည်ဟု ထင်သည်", "မသိပါ"]'::jsonb, 'ဈေးကြီးသည်ဟု ထင်သည်', 'အသံဖိုင်တွင်「日本の 物価は 高いと 思います」ဟု ပြောထားပါသည်။', 'u21_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8dd2bc8f-943a-502d-bef9-189c5ac3cb13', '75418f8a-ac3e-5312-a506-179809c7798e', 2, 'listening', 'listening', 'l21_listening_quote',
  '音声を聞いて、課長は何と言いましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဌာနခွဲမှူး ဘာပြောခဲ့သလဲ ရွေးပါ။', '["နောက်လ နိုင်ငံခြားခရီးထွက်မည်ဟု ပြောခဲ့သည်", "ကုမ္ပဏီထွက်မည်ဟု ပြောခဲ့သည်", "အိမ်ပြန်မည်ဟု ပြောခဲ့သည်", "ပြိုင်ပွဲနိုင်မည်ဟု ပြောခဲ့သည်"]'::jsonb, 'နောက်လ နိုင်ငံခြားခရီးထွက်မည်ဟု ပြောခဲ့သည်', 'အသံဖိုင်တွင်「課長は 来月 外国へ 出張すると 言いました」ဟု ပြောထားပါသည်။', 'u21_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5087a40b-86f6-5bda-a3df-00b014a2a52a', '75418f8a-ac3e-5312-a506-179809c7798e', 3, 'listening', 'listening', 'l21_listening_deshou',
  '音声を聞いて、パーティーはどうでしたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ပါတီ ဘယ်လိုနေခဲ့သလဲ ရွေးပါ။', '["ပျော်စရာကောင်းခဲ့သည်", "ပျင်းစရာကောင်းခဲ့သည်", "လူမရှိခဲ့ပါ", "မိုးရွာခဲ့သည်"]'::jsonb, 'ပျော်စရာကောင်းခဲ့သည်', 'အသံဖိုင်တွင်「パーティーは 楽しかったでしょう？ ええ、とても 楽しかったです」ဟု ပြောထားပါသည်။', 'u21_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('87cb1bdf-8b04-54f2-9462-eeef48ce89cf', '75418f8a-ac3e-5312-a506-179809c7798e', 4, 'listening', 'listening', 'l21_listening_event',
  '音声を聞いて、日曜日どこでコンサートがありますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး တနင်္ဂနွေနေ့ ဘယ်မှာ ရှိုးပွဲရှိသလဲ ရွေးပါ။', '["မြို့တော်ခန်းမ", "ပန်းခြံ", "တက္ကသိုလ်", "ဘူတာရုံ"]'::jsonb, 'မြို့တော်ခန်းမ', 'အသံဖိုင်တွင်「日曜日 市役所で コンサートが あります」ဟု ပြောထားပါသည်။', 'u21_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c2633fb5-a475-5086-9dfc-9e14bea02b67', '75418f8a-ac3e-5312-a506-179809c7798e', 5, 'listening', 'listening', 'l21_listening_demo',
  '音声を聞いて、二人はこれから何をしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နှစ်ဦးသား အခု ဘာလုပ်ကြမလဲ ရွေးပါ။', '["လက်ဖက်ရည်ကြမ်း သောက်ကြမည်", "ကားမောင်းကြမည်", "ရုပ်ရှင်ကြည့်ကြမည်", "အိမ်ပြန်ကြမည်"]'::jsonb, 'လက်ဖက်ရည်ကြမ်း သောက်ကြမည်', 'အသံဖိုင်တွင်「お茶でも 飲みませんか。ええ、いいですね」ဟု ပြောထားပါသည်။', 'u21_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('540e51a7-7934-5e5c-adde-0850623fc9fe', '75418f8a-ac3e-5312-a506-179809c7798e', 6, 'listening', 'listening', 'l21_listening_naito',
  '音声を聞いて、男の人はどうして急いでいますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဘာကြောင့် အလျင်လိုနေသလဲ ရွေးပါ။', '["သတင်းကြည့်ရဦးမည် ဖြစ်သောကြောင့်", "အစားစားရဦးမည် ဖြစ်သောကြောင့်", "အိပ်ရဦးမည် ဖြစ်သောကြောင့်", "စာမေးပွဲရှိသောကြောင့်"]'::jsonb, 'သတင်းကြည့်ရဦးမည် ဖြစ်သောကြောင့်', 'အသံဖိုင်တွင်「８時の ニュースを 見ないと……」ဟု ပြောထားပါသည်။', 'u21_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('c50e56e9-0133-5a6b-a73b-eb596d154e17', 'N5', 22, '第22課：連体修飾と着衣の動詞', 'သင်ခန်းစာ ၂၂ - ဝါကျဖြင့် နာမ်ကိုအထူးပြုခြင်းနှင့် အဝတ်အစားဝတ်ဆင်ခြင်း ကြိယာများ', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('9d3a5161-b3e7-586a-a79c-81f480b8f33e', 'c50e56e9-0133-5a6b-a73b-eb596d154e17', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u22_c01", "card_type": "grammar", "title_ja": "連体修飾 (Clause + Noun)", "title_my": "ဝါကျဖြင့် နာမ်ကို အထူးပြုခြင်း (Noun Modification)", "grammar_pattern": "Plain Form Clause (Subject が) + Noun", "grammar_tag": "noun_modification_by_plain_clauses", "body_my": "ဂျပန်စာတွင် who / which / that ကဲ့သို့ စကားလုံးမရှိဘဲ အထူးပြုလိုသော ဝါကျတစ်ခုလုံးကို 普通形 (ရင်းနှီးသောပုံစံ) ဖြင့် နာမ်၏ ရှေ့တိုက်ရိုက်တွင် ထားရသည်။ အထူးပြုဝါကျအတွင်းရှိ ကတ္တားကို は ဖြင့် မပြဘဲ が ဖြင့်သာ ပြရသည် (ミラーさんが 作った ケーキ)။", "examples": [{"ja": "これは ミラーさんが 作(つく)った ケーキです。", "my": "ဒါက မီလာစံ လုပ်ထားတဲ့ ကိတ်မုန့်ပါ။"}, {"ja": "あそこで 本(ほん)を 読(よ)んでいる 人(ひと)は だれですか。", "my": "ဟိုမှာ စာအုပ်ဖတ်နေတဲ့သူက ဘယ်သူလဲ။"}]}, {"id": "u22_c02", "card_type": "grammar", "title_ja": "Modified Noun は / が / を 〜", "title_my": "အထူးပြုထားသော နာမ်ကို ဝါကျကြီးထဲတွင် သုံးခြင်း", "grammar_pattern": "[Clause + Noun] + は / が / を 〜", "grammar_tag": "embedding_modified_nouns_in_sentences", "body_my": "ဝါကျဖြင့် အထူးပြုထားသော [Clause + Noun] တစ်တွဲလုံးကို နာမ်တစ်ခုတည်းကဲ့သို့ သဘောထား၍ ဝါကျကြီးထဲတွင် は、が、を、に、で စသည့် ဝိဘတ်များနှင့် တွဲဖက်အသုံးပြုနိုင်သည်။", "examples": [{"ja": "きのう 買(か)った 本(ほん)を なくしました。", "my": "မနေ့က ဝယ်ခဲ့တဲ့ စာအုပ်ကို ပျောက်သွားပါပြီ။"}, {"ja": "わたしは 庭(にわ)が ある 家(いえ)が ほしいです。", "my": "ကျွန်တော် ခြံဝင်းရှိတဲ့ အိမ်တစ်လုံး လိုချင်ပါတယ်။"}]}, {"id": "u22_c03", "card_type": "grammar", "title_ja": "V辞書形 時間 / 用事 / 約束 が あります", "title_my": "「〜ဖို့ အချိန် / ကိစ္စ / ချိန်းဆိုမှု ရှိသည်」", "grammar_pattern": "V辞書形 + 時間(じかん) / 用事(ようじ) / 約束(やくそく) が あります", "grammar_tag": "modified_time_errand_promise_nouns", "body_my": "အချိန် (時間)၊ ကိစ္စ (用事)၊ ချိန်းဆိုမှု (約束) စသည့် နာမ်များရှေ့တွင် ကြိယာအဘိဓာန်ပုံစံ (V辞書形) ထည့်၍「〜ဖို့ အချိန်/ကိစ္စ/ချိန်းဆိုမှု ရှိသည်/မရှိဘူး」ဟု ဖော်ပြနိုင်သည်။", "examples": [{"ja": "わたしは 朝(あさ)ごはんを 食(た)べる 時間(じかん)が ありません。", "my": "ကျွန်တော့်မှာ မနက်စာစားဖို့ အချိန်မရှိပါဘူး။"}, {"ja": "きょうは 友達(ともだち)と 会(あ)う 約束(やくそく)が あります。", "my": "ဒီနေ့ သူငယ်ချင်းနဲ့ တွေ့ဖို့ ချိန်းဆိုထားတာ ရှိပါတယ်။"}]}, {"id": "u22_c04", "card_type": "vocab", "title_ja": "着ます・はきます・かぶります・かけます・します", "title_my": "အဝတ်အစားနှင့် အသုံးအဆောင် ဝတ်ဆင်ခြင်း ကြိယာများ", "grammar_pattern": "シャツを着る / 靴をはく / 帽子をかぶる / 眼鏡をかける / ネクタイをする", "grammar_tag": "clothing_verbs_by_body_part", "body_my": "ခန္ဓာကိုယ်အပိုင်းအလိုက် ဝတ်ဆင်ကြိယာ ကွဲပြားသည်။ အပေါ်ပိုင်း/တစ်ကိုယ်လုံး (シャツ・コート) အတွက် 着ます၊ အောက်ပိုင်း/ခြေထောက် (ズボン・靴) အတွက် はきます၊ ဦးခေါင်း (帽子) အတွက် かぶります၊ မျက်မှန် (眼鏡) အတွက် かけます၊ လည်စည်း・နာရီ (ネクタイ・時計) အတွက် します ကို သုံးရသည်။", "examples": [{"ja": "白い シャツを 着(き)て、黒(くろ)い ズボンを はきます。", "my": "အင်္ကျီအဖြူ ဝတ်ပြီး ဘောင်းဘီအနက် ဝတ်ပါတယ်။"}, {"ja": "眼鏡(めがね)を かけています。", "my": "မျက်မှန်တပ်ထားပါတယ်။"}]}, {"id": "u22_c05", "card_type": "grammar", "title_ja": "な-Adj / Noun + Noun inside Modifying Clause", "title_my": "အထူးပြုဝါကျထဲရှိ な-နာမဝိသေသနနှင့် နာမ်", "grammar_pattern": "親切な 人 / 病気の 人 (だ မသုံးရ)", "grammar_tag": "na_adj_noun_modifiers_in_clause", "body_my": "နာမ်တစ်ခုကို တိုက်ရိုက်အထူးပြုရာတွင် な-နာမဝိသေသနနောက်၌ だ မသုံးဘဲ な (親切な人) ကို သုံးပြီး နာမ်နောက်၌ の (病気の人) ကို သုံးရသည်။", "examples": [{"ja": "ワットさんは とても 親切(しんせつ)な 先生(せんせい)です。", "my": "ဝပ်တ်စံက အလွန်ကြင်နာတတ်တဲ့ ဆရာတစ်ဦးပါ။"}]}, {"id": "u22_c06", "card_type": "culture", "title_ja": "和室・押し入れ・布団・家賃", "title_my": "ဂျပန်ရိုးရာအိမ်ခန်းနှင့် တိုက်ခန်းငှားရမ်းခြင်း ဝေါဟာရများ", "grammar_pattern": "家賃(やちん) / 和室(わしつ) / 押(お)し入(い)れ / 布団(ふとん)", "grammar_tag": "japanese_apartment_vocabulary", "body_my": "ဂျပန်တွင် အငှားတိုက်ခန်း (アパート) ရှာဖွေရာ၌ အိမ်လခ (家賃)၊ ထမင်းစားခန်းနှင့် မီးဖိုချောင်တွဲလျက် (ダイニングキッチン)၊ တာတာမီဖျာခင်းထားသော ဂျပန်ရိုးရာအခန်း (和室)၊ ဂွမ်းစောင်/အိပ်ရာ (布団) သိမ်းဆည်းသည့် နံရံကပ်ဗီရို (押し入れ) တို့ကို တွေ့ရလေ့ရှိသည်။", "examples": [{"ja": "和室(わしつ)と 押(お)し入(い)れが ある アパートを 探(さが)しています。", "my": "ဂျပန်ရိုးရာအခန်းနဲ့ နံရံကပ်ဗီရိုပါတဲ့ တိုက်ခန်းကို ရှာနေပါတယ်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('fd5dfbb6-e47b-5d32-a4e4-eb81edb9039e', '9d3a5161-b3e7-586a-a79c-81f480b8f33e', 1, 'multiple_choice', 'vocab', 'l22_vocab_clothing_verbs',
  '「着ます」「はきます」「かぶります」「かけます」の正しい組み合わせはどれですか。', '「着ます・はきます・かぶります・かけます」 တို့နှင့် တွဲသုံးရမည့် ပစ္စည်းအစီအစဉ်ကို ရွေးပါ။', '["シャツ・靴・帽子・眼鏡", "眼鏡・帽子・靴・シャツ", "帽子・シャツ・眼鏡・靴", "靴・眼鏡・シャツ・帽子"]'::jsonb, 'シャツ・靴・帽子・眼鏡', 'シャツ(အပေါ်ပိုင်း)→着ます・靴(ခြေထောက်)→はきます・帽子(ဦးခေါင်း)→かぶります・眼鏡(မျက်မှန်)→かけます ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c85e6ec3-4a86-5e95-b64e-c4d11db6c5a4', '9d3a5161-b3e7-586a-a79c-81f480b8f33e', 2, 'multiple_choice', 'vocab', 'l22_vocab_umaremasu',
  '「生まれます」の意味はどれですか。', '「生まれます（うまれます）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["မွေးဖွားသည်", "ဝတ်ဆင်သည်", "တပ်သည်", "ဆောင်းသည်"]'::jsonb, 'မွေးဖွားသည်', '「生まれます」(うまれます) သည်「မွေးဖွားသည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8dae3dda-d776-5673-816d-8d0f5545897a', '9d3a5161-b3e7-586a-a79c-81f480b8f33e', 3, 'multiple_choice', 'vocab', 'l22_vocab_boushi_megane',
  '「帽子」と「眼鏡」の読み方はどれですか。', '「帽子」 နှင့် 「眼鏡」 ၏ အသံထွက်အတွဲမှာ အဘယ်နည်း။', '["ぼうし・めがね", "やちん・ふとん", "わしつ・おしいれ", "コート・スーツ"]'::jsonb, 'ぼうし・めがね', '「帽子」ကို「ぼうし」(ဦးထုပ်) နှင့်「眼鏡」ကို「めがね」(မျက်မှန်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a3af5e4d-3066-581e-bd9d-68e704394546', '9d3a5161-b3e7-586a-a79c-81f480b8f33e', 4, 'multiple_choice', 'vocab', 'l22_vocab_yachin',
  '「家賃」の読み方と意味はどれですか。', '「家賃」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["やちん (အိမ်လခ)", "わしつ (ဂျပန်ရိုးရာအခန်း)", "おしいれ (နံရံကပ်ဗီရို)", "ふとん (အိပ်ရာခင်းနှင့်စောင်)"]'::jsonb, 'やちん (အိမ်လခ)', '「家賃」ကို「やちん」(အိမ်လခ) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('59d8b26e-b72f-5e9a-a085-c6dea1a6eb58', '9d3a5161-b3e7-586a-a79c-81f480b8f33e', 5, 'multiple_choice', 'vocab', 'l22_vocab_washitsu_futon',
  '「和室」「押し入れ」「布団」の正しい組み合わせはどれですか。', '「和室・押し入れ・布団」 ၏ မှန်ကန်သော အဓိပ္ပာယ်အစီအစဉ်ကို ရွေးပါ။', '["ဂျပန်ရိုးရာအခန်း・နံရံကပ်ဗီရို・အိပ်ရာခင်းနှင့်စောင်", "အိမ်လခ・တိုက်ခန်း・မီးဖိုချောင်", "ဦးထုပ်・မျက်မှန်・ကုတ်အင်္ကျီ", "ဆွယ်တာ・ဝတ်စုံ・ရှပ်အင်္ကျီ"]'::jsonb, 'ဂျပန်ရိုးရာအခန်း・နံရံကပ်ဗီရို・အိပ်ရာခင်းနှင့်စောင်', '「和室」＝ဂျပန်ရိုးရာအခန်း・「押し入れ」＝နံရံကပ်ဗီရို・「布団」＝အိပ်ရာခင်းနှင့်စောင် ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c3d5ca8a-cf4d-5d55-8845-2dab6b3c01ec', '9d3a5161-b3e7-586a-a79c-81f480b8f33e', 6, 'multiple_choice', 'vocab', 'l22_vocab_omedetou',
  '誕生日や　結婚などの　お祝いの　ときに　言う　言葉は　どれですか。', 'မွေးနေ့ သို့မဟုတ် မင်္ဂလာဆောင် စသည့် ဂုဏ်ပြုပွဲများတွင် ပြောသော စကားမှာ အဘယ်နည်း။', '["おめでとうございます", "お大事に", "しばらくですね", "しかたがありません"]'::jsonb, 'おめでとうございます', 'ဂုဏ်ပြုဆုမွန်ကောင်းတောင်းသည့်အခါ「おめでとうございます」ဟု ပြောပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9694068a-deea-5005-9626-e8d07e375e78', '9d3a5161-b3e7-586a-a79c-81f480b8f33e', 7, 'multiple_choice', 'vocab', 'l22_vocab_yoku',
  '「よく」の意味はどれですか。（頻度）', '「よく」 ၏ ကြိမ်နှုန်းပြ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["မကြာခဏ", "တစ်ကြိမ်မျှ", "နောက်ဆုံး", "ချက်ချင်း"]'::jsonb, 'မကြာခဏ', '「よく」(頻度) သည်「မကြာခဏ」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('74c98899-17bd-518f-aa11-9b17e1544d00', '9d3a5161-b3e7-586a-a79c-81f480b8f33e', 8, 'multiple_choice', 'vocab', 'l22_vocab_kochira_polite',
  '「これ」の　丁寧な　言い方は　どれですか。', '「これ」 ၏ ယဉ်ကျေးသော အသုံးအနှုန်းမှာ အဘယ်နည်း။', '["こちら", "こっち", "あちら", "そちら"]'::jsonb, 'こちら', '「こちら」သည် နေရာသာမက ပစ္စည်းကို ယဉ်ကျေးစွာ ညွှန်ပြရာ၌「これ」အစား သုံးနိုင်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9023fe7b-2ed9-5f81-9c82-388b16e3c3a4', '9d3a5161-b3e7-586a-a79c-81f480b8f33e', 9, 'kanji_draw', 'vocab', 'l22_kanji_umareru',
  '「う（まれます）」（မွေးဖွားသည်）の漢字「生」を書いてください。', '「生」(မွေးဖွားသည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '生', '「生」သည် အပင်မြေပေါ်သို့ ပေါက်ရောက်လာပုံဖြစ်ပြီး ၅ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('68d72270-07a0-5d1d-9a30-a3c47d9cb661', '9d3a5161-b3e7-586a-a79c-81f480b8f33e', 10, 'kanji_draw', 'vocab', 'l22_kanji_shitsu',
  '「（わ）しつ」（အခန်း）の漢字「室」を書いてください。', '「室」(အခန်း) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '室', '「室」သည် 宀 (အမိုး) နှင့် 至 ပေါင်းစပ်ထားပြီး ၉ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 'c50e56e9-0133-5a6b-a73b-eb596d154e17', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('90af354e-280c-51be-94e7-d6d728c869e2', '4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 1, 'multiple_choice', 'grammar', 'l22_clause_noun_verb',
  'これは　ミラーさんが　（　　　）　ケーキです。（作る・အတိတ်）', '「ဒါက မီလာစံ လုပ်ခဲ့တဲ့ ကိတ်မုန့်ပါ」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["作った", "作りました", "作る", "作って"]'::jsonb, '作った', 'နာမ် (ケーキ) ကို အထူးပြုသော ဝါကျသည် 普通形 (作った) ဖြစ်ရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('712795da-da0a-5869-ae48-c6007dad31cb', '4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 2, 'multiple_choice', 'grammar', 'l22_clause_subject_ga',
  'あそこで　本を　読んでいる　人は　（　　　）　友達です。（わたし）', '「ဟိုမှာ စာအုပ်ဖတ်နေတဲ့သူက ကျွန်တော့်သူငယ်ချင်းပါ」ဟု ဆိုလိုလျှင် အထူးပြုဝါကျထဲက ကတ္တားဝိဘတ်ကို ရွေးပါ။', '["わたしの", "わたしは", "わたしを", "わたしで"]'::jsonb, 'わたしの', '「わたしの 友達」ဖြစ်ပြီး အကယ်၍ အထူးပြုဝါကျထဲတွင် ကတ္တားပြလျှင်「が」သို့မဟုတ်「の」သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('903cbf1b-2797-53a5-b9cd-44dc5c0f604a', '4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 3, 'multiple_choice', 'grammar', 'l22_clause_subject_ga_rule',
  '「カリナさんが　描いた　絵」で、「が」を　使う　理由は　どれですか。', '「カリナさんが 描いた 絵」 တွင် 「は」 မသုံးဘဲ 「が」 သုံးရသည့် အကြောင်းရင်းမှာ အဘယ်နည်း။', '["နာမ်ကို အထူးပြုသော ဝါကျအတွင်း၌「は」မသုံးရဘဲ「が」သုံးရသောကြောင့်", "「描いた」သည် နာမဝိသေသန ဖြစ်သောကြောင့်", "「絵」သည် လူဖြစ်သောကြောင့်", "အတိတ်ကာလ ဖြစ်သောကြောင့်"]'::jsonb, 'နာမ်ကို အထူးပြုသော ဝါကျအတွင်း၌「は」မသုံးရဘဲ「が」သုံးရသောကြောင့်', 'နာမ်ကို အထူးပြုသော ဝါကျ (連体修飾) အတွင်းရှိ ကတ္တားကို「が」ဖြင့်သာ ပြရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('25ccb668-630b-5371-84a4-e7cdc4416176', '4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 4, 'multiple_choice', 'grammar', 'l22_jikan_ga_arimasen',
  'わたしは　朝ごはんを　（　　　）　時間が　ありません。（食べる）', '「ကျွန်တော့်မှာ မနက်စာစားဖို့ အချိန်မရှိပါဘူး」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["食べる", "食べて", "食べた", "食べます"]'::jsonb, '食べる', '「V辞書形 + 時間 / 用事 / 約束 が あります」ပုံစံဖြင့်「食べる」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2fe79b72-3eef-5189-8bdd-c635c6ad5548', '4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 5, 'multiple_choice', 'grammar', 'l22_clothing_megane',
  '山田さんは　眼鏡を　（　　　）。', '「ယာမာဒါစံက မျက်မှန်တပ်ထားပါသည်」ဟု လက်ရှိဝတ်ဆင်ထားပုံကို ပြောလိုလျှင် ရွေးပါ။', '["かけています", "かぶっています", "はいています", "着ています"]'::jsonb, 'かけています', 'မျက်မှန် (眼鏡) အတွက်「かけます」ကို သုံးပြီး လက်ရှိတပ်ထားဆဲကို「かけています」ဖြင့် ပြပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d100f13a-7954-5cdc-9e21-24ba6420ac73', '4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 6, 'fill_in_blank', 'grammar', 'l22_clothing_kutsu',
  'マリアさんは　白い　靴を　（　　　）。（はく・လက်ရှိဝတ်ဆင်ထားဆဲ）', '「မာရီယာစံက ဖိနပ်အဖြူ စီးထားပါသည်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["はいています", "きています", "かぶっています", "かけています"]'::jsonb, 'はいています', 'ဖိနပ်・ဘောင်းဘီ စသည်အတွက်「はきます」→ လက်ရှိဝတ်ဆင်ထားဆဲ「はいています」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e3c5facb-15b1-56d9-99f0-bcde8ed3b8b5', '4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 7, 'multiple_choice', 'grammar', 'l22_clothing_boushi',
  'あの　赤い　帽子を　（　　　）　人は　だれですか。', '「ဟိုဦးထုပ်အနီ ဆောင်းထားတဲ့သူက ဘယ်သူလဲ」ဟု မေးလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["かぶっている", "かぶっています", "着ている", "はいている"]'::jsonb, 'かぶっている', 'ဦးထုပ် (帽子) အတွက်「かぶります」သုံးပြီး နာမ်「人」ရှေ့တွင် 普通形「かぶっている」ထားရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('70be5bcb-9787-5af1-a765-56647978f2d2', '4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 8, 'multiple_choice', 'grammar', 'l22_embedded_object',
  'きのう　（　　　）　傘を　電車に　忘れました。（買う）', '「မနေ့က ဝယ်ခဲ့တဲ့ ထီးကို ရထားပေါ်မှာ မေ့ကျန်ခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["買った", "買う", "買いました", "買います"]'::jsonb, '買った', 'အတိတ်က ဝယ်ခဲ့သော ထီးဖြစ်၍ 普通形 アတိတ်「買った 傘」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('eb48c3e9-6daa-50a1-b547-263993ebb5c0', '4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 9, 'multiple_choice', 'grammar', 'l22_yakusoku',
  'きょうは　友達と　映画を　（　　　）　約束が　あります。（見る）', '「ဒီနေ့ သူငယ်ချင်းနှင့် ရုပ်ရှင်ကြည့်ဖို့ ချိန်းဆိုထားတာ ရှိပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["見る", "見て", "見た", "見ます"]'::jsonb, '見る', '「約束が あります」ရှေ့တွင် အဘိဓာန်ပုံစံ「見る」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('dfedfaf1-2bdf-5ce1-8acd-1fd01737cf16', '4a8be3e2-8693-5876-bd1f-3d8b2421d7cc', 10, 'multiple_choice', 'grammar', 'l22_na_adj_modifier',
  'ワットさんは　とても　（　　　）　先生です。（親切だ）', '「ဝပ်တ်စံက အလွန်ကြင်နာတတ်တဲ့ ဆရာတစ်ဦးပါ」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["親切な", "親切だ", "親切の", "親切で"]'::jsonb, '親切な', 'な-နာမဝိသေသနက နာမ် (先生) ကို တိုက်ရိုက်အထူးပြုလျှင်「親切な」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('4833b0a0-fe6b-530e-9402-07e55263b042', 'c50e56e9-0133-5a6b-a73b-eb596d154e17', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ecc92b44-0b8a-5d3d-bc48-79e7b54e5efe', '4833b0a0-fe6b-530e-9402-07e55263b042', 1, 'sentence_reorder', 'grammar', 'l22_clause_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဒါက ကျွန်တော် မနေ့က ရိုက်ခဲ့တဲ့ ဓာတ်ပုံပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["これは", "わたしが", "きのう撮った", "写真です"]'::jsonb, 'これは わたしが きのう撮った 写真です', '「これは」+「わたしが」+「きのう撮った」+「写真です」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6c7118f5-0cdc-5464-8d46-d50d98e56ac6', '4833b0a0-fe6b-530e-9402-07e55263b042', 2, 'sentence_reorder', 'grammar', 'l22_person_clause_order',
  '次の言葉を正しく並べて文を作ってください。', '「မျက်မှန်တပ်ထားတဲ့သူက မီလာစံပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["眼鏡を", "かけている", "人は", "ミラーさんです"]'::jsonb, '眼鏡を かけている 人は ミラーさんです', '「眼鏡を」+「かけている」+「人は」+「ミラーさんです」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('636b4b62-a397-5c39-8d40-6c0e0c31d1e2', '4833b0a0-fe6b-530e-9402-07e55263b042', 3, 'sentence_reorder', 'grammar', 'l22_time_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော့်မှာ စာဖတ်ဖို့ အချိန်မရှိပါဘူး」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "本を読む", "時間が", "ありません"]'::jsonb, 'わたしは 本を読む 時間が ありません', '「わたしは」+「本を読む」+「時間が」+「ありません」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('121d91a6-6fad-516b-8581-531fb6d18d94', '4833b0a0-fe6b-530e-9402-07e55263b042', 4, 'sentence_reorder', 'grammar', 'l22_want_house_order',
  '次の言葉を正しく並べて文を作ってください。', '「ခြံဝင်းရှိတဲ့ အိမ်တစ်လုံး လိုချင်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["庭が", "ある", "家が", "ほしいです"]'::jsonb, '庭が ある 家が ほしいです', '「庭が」+「ある」+「家が」+「ほしいです」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b0111813-95c2-5fac-9cf8-5233d8665c68', '4833b0a0-fe6b-530e-9402-07e55263b042', 5, 'sentence_reorder', 'grammar', 'l22_errand_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဒီနေ့ စာတိုက်ကို သွားစရာ ကိစ္စရှိပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["きょうは", "郵便局へ", "行く", "用事があります"]'::jsonb, 'きょうは 郵便局へ 行く 用事があります', '「きょうは」+「郵便局へ」+「行く」+「用事があります」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d54d4a1b-3ad1-5c77-96c4-08f22044da6f', '4833b0a0-fe6b-530e-9402-07e55263b042', 6, 'multiple_choice', 'reading', 'l22_reading_photo',
  '「これは　去年　わたしが　京都で　撮った　写真です。右に　立っている　人は　母で、左に　座っている　人は　姉です。」左に　座っている　人は　だれですか。', '「ဒါက မနှစ်က ကျွန်တော် ကျိုတိုမှာ ရိုက်ခဲ့တဲ့ ဓာတ်ပုံပါ။ ညာဘက်မှာ မတ်တတ်ရပ်နေတဲ့သူက အမေဖြစ်ပြီး ဘယ်ဘက်မှာ ထိုင်နေတဲ့သူက အစ်မပါ」ဟု ရေးထားသည်။ ဘယ်ဘက်မှာ ထိုင်နေတဲ့သူက ဘယ်သူလဲ။', '["အစ်မ", "အမေ", "ညီမ", "သူငယ်ချင်း"]'::jsonb, 'အစ်မ', '「左に 座っている 人は 姉です」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e103f934-72ad-5fd3-8baf-19644d0f9766', '4833b0a0-fe6b-530e-9402-07e55263b042', 7, 'multiple_choice', 'reading', 'l22_reading_apartment',
  '「今　新しい　アパートを　探しています。駅から　近くて、和室が　ある　部屋が　いいです。家賃は　６万円ぐらいまでが　いいです。」この人は　どんな　部屋を　探していますか。', '「အခု တိုက်ခန်းအသစ် ရှာနေပါတယ်။ ဘူတာနဲ့နီးပြီး ဂျပန်ရိုးရာအခန်း ပါတဲ့အခန်းဆို ကောင်းမယ်။ အိမ်လခက ၆ သောင်းယန်းလောက်အထိ ကောင်းမယ်」ဟု ရေးထားသည်။ ဘယ်လိုအခန်း ရှာနေသနည်း။', '["ဘူတာနဲ့နီးပြီး ဂျပန်ရိုးရာအခန်း ပါသောအခန်း", "ဘူတာနဲ့ဝေးပြီး ဈေးကြီးသောအခန်း", "နံရံကပ်ဗီရို မပါသောအခန်း", "အိမ်လခ ၁၀ သောင်းယန်းအထက် အခန်း"]'::jsonb, 'ဘူတာနဲ့နီးပြီး ဂျပန်ရိုးရာအခန်း ပါသောအခန်း', '「駅から 近くて、和室が ある 部屋が いいです」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('61019462-737c-5d22-8048-c1ac534fcd25', '4833b0a0-fe6b-530e-9402-07e55263b042', 8, 'multiple_choice', 'reading', 'l22_reading_busy',
  '「今週は　毎日　残業が　ありますから、テレビを　見る　時間が　ありません。日曜日は　友達と　食事する　約束が　あります。」この人は　今週　テレビを　見ますか。', '「ဒီအပတ် နေ့တိုင်း အချိန်ပိုရှိသောကြောင့် တီဗီကြည့်ဖို့ အချိန်မရှိပါ။ တနင်္ဂနွေနေ့မှာ သူငယ်ချင်းနဲ့ ထမင်းစားဖို့ ချိန်းထားတာ ရှိပါတယ်」ဟု ရေးထားသည်။ ဒီအပတ် တီဗီကြည့်ဖြစ်သလား။', '["မကြည့်ဖြစ်ပါ အချိန်မရှိပါ", "နေ့တိုင်း ကြည့်သည်", "တနင်္ဂနွေနေ့မှာ ကြည့်မည်", "အချိန်ပို မရှိပါ"]'::jsonb, 'မကြည့်ဖြစ်ပါ အချိန်မရှိပါ', '「テレビを 見る 時間が ありません」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('87564488-2f32-50d6-9bd5-82fe6d9ad8e5', 'c50e56e9-0133-5a6b-a73b-eb596d154e17', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0ce1820e-1127-57c5-9bf6-cc1c5d996461', '87564488-2f32-50d6-9bd5-82fe6d9ad8e5', 1, 'listening', 'listening', 'l22_listening_cake',
  '音声を聞いて、このケーキはだれが作りましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဒီကိတ်မုန့်ကို ဘယ်သူလုပ်ခဲ့သလဲ ရွေးပါ။', '["မာရီယာစံ", "မီလာစံ", "တနာကာစံ", "ဆန်တိုစံ"]'::jsonb, 'မာရီယာစံ', 'အသံဖိုင်တွင်「これは マリアさんが 作った ケーキです」ဟု ပြောထားပါသည်။', 'u22_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1d4d23db-7487-5f6b-9949-29006e25fd54', '87564488-2f32-50d6-9bd5-82fe6d9ad8e5', 2, 'listening', 'listening', 'l22_listening_person',
  '音声を聞いて、ワットさんはどの人ですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဝပ်တ်စံက ဘယ်သူလဲ ရွေးပါ။', '["အနက်ရောင် ဝတ်စုံ (Suit) ဝတ်ထားသောသူ", "ဦးထုပ်အနီ ဆောင်းထားသောသူ", "ဆွယ်တာအဖြူ ဝတ်ထားသောသူ", "ဖိနပ်အပြာ စီးထားသောသူ"]'::jsonb, 'အနက်ရောင် ဝတ်စုံ (Suit) ဝတ်ထားသောသူ', 'အသံဖိုင်တွင်「あの 黒い スーツを 着ている 人です」ဟု ဖော်ပြထားပါသည်။', 'u22_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8f70ad85-5b4e-5523-aa1f-00a7844676a2', '87564488-2f32-50d6-9bd5-82fe6d9ad8e5', 3, 'listening', 'listening', 'l22_listening_time',
  '音声を聞いて、男の人はきょう昼ごはんを食べましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဒီနေ့ နေ့လယ်စာ စားခဲ့သလား ရွေးပါ။', '["မစားခဲ့ပါ အချိန်မရှိခဲ့ပါ", "စားခဲ့သည်", "ကိတ်မုန့်စားခဲ့သည်", "အိမ်မှာ စားခဲ့သည်"]'::jsonb, 'မစားခဲ့ပါ အချိန်မရှိခဲ့ပါ', 'အသံဖိုင်တွင်「きょうは 忙しくて、昼ごはんを 食べる 時間が ありませんでした」ဟု ပြောထားပါသည်။', 'u22_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b5c7033d-0b7a-5184-bf72-efff4acac73e', '87564488-2f32-50d6-9bd5-82fe6d9ad8e5', 4, 'listening', 'listening', 'l22_listening_promise',
  '音声を聞いて、女の人はあした何をしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး မနက်ဖြန် ဘာလုပ်မလဲ ရွေးပါ။', '["သူငယ်ချင်းနှင့် တွေ့ရန် ချိန်းထားသည်", "အချိန်ပိုဆင်းမည်", "တိုက်ခန်းရှာမည်", "စာအုပ်ဝယ်မည်"]'::jsonb, 'သူငယ်ချင်းနှင့် တွေ့ရန် ချိန်းထားသည်', 'အသံဖိုင်တွင်「あした 友達と 会う 約束が あります」ဟု ပြောထားပါသည်။', 'u22_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5a179e95-e125-50a3-afb0-58ac12e3991e', '87564488-2f32-50d6-9bd5-82fe6d9ad8e5', 5, 'listening', 'listening', 'l22_listening_born',
  '音声を聞いて、カリナさんはどこで生まれましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ကာရီနာစံ ဘယ်မှာ မွေးဖွားခဲ့သလဲ ရွေးပါ။', '["အင်ဒိုနီးရှား", "ဂျပန်", "အမေရိကန်", "ထိုင်း"]'::jsonb, 'အင်ဒိုနီးရှား', 'အသံဖိုင်တွင်「わたしは インドネシアで 生まれました」ဟု ပြောထားပါသည်။', 'u22_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('102a34f2-eb48-5fd0-9ec9-26322a17c4d0', '87564488-2f32-50d6-9bd5-82fe6d9ad8e5', 6, 'listening', 'listening', 'l22_listening_hat',
  '音声を聞いて、男の人はどんな帽子をかぶっていますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဘယ်လိုဦးထုပ် ဆောင်းထားသလဲ ရွေးပါ။', '["အဖြူရောင် ဦးထုပ်", "အနက်ရောင် ဦးထုပ်", "အနီရောင် ဦးထုပ်", "ဦးထုပ် မဆောင်းထားပါ"]'::jsonb, 'အဖြူရောင် ဦးထုပ်', 'အသံဖိုင်တွင်「白い 帽子を かぶっている 男の 人です」ဟု ပြောထားပါသည်။', 'u22_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;