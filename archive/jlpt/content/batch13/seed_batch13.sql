-- Idempotent seed generated from batch13
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('1f21a25d-95a9-5da7-9f43-808ca9b678d1', 'N5', 25, '第25課：仮定・条件（〜たら）と逆接（〜ても）', 'သင်ခန်းစာ ၂၅ - အခြေအနေပြ「〜たら」နှင့် ဆန့်ကျင်ဘက်အခြေအနေပြ「〜ても」', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('76bd539c-7d82-5b95-8306-84da4ecae1e2', '1f21a25d-95a9-5da7-9f43-808ca9b678d1', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u25_c01", "card_type": "grammar", "title_ja": "Plain Past + ら、〜 (〜たら)", "title_my": "အခြေအနေပြဝါကျ「〜たら」 (အကယ်၍ 〜မယ်ဆိုရင်)", "grammar_pattern": "Vた・なかった / い-Adj かった / な-Adj・Noun だった + ら、〜", "grammar_tag": "conditional_tara_hypothetical_and_temporal", "body_my": "「〜မယ်ဆိုရင် / 〜တဲ့အခါ」ဟု ဖြစ်နိုင်ခြေ သို့မဟုတ် အနာဂတ်အခြေအနေကို ပြောလိုလျှင် 普通形 အတိတ်ပုံစံ (〜た・〜かった・〜だった) နောက်တွင် ら ထည့်ရသည် (行ったら・安かったら・暇だったら・雨だったら)။ ရှေ့ဝါကျတွင် 〜た ပုံစံသုံးသော်လည်း အနာဂတ်အခြေအနေဖြစ်လျှင် နောက်ဝါကျကို ပစ္စုပ္ပန်ပုံစံ ထားရသည်။", "examples": [{"ja": "お金(かね)が あったら、旅行(りょこう)したいです。", "my": "ပိုက်ဆံရှိမယ်ဆိုရင် ခရီးသွားချင်ပါတယ်။"}, {"ja": "あした 雨(あめ)だったら、出(で)かけません。", "my": "မနက်ဖြန် မိုးရွာမယ်ဆိုရင် အပြင်မထွက်ပါဘူး။"}]}, {"id": "u25_c02", "card_type": "grammar", "title_ja": "Vたら、〜 (〜ပြီးနောက် / 〜တဲ့အခါ)", "title_my": "အနာဂတ် အစဉ်လိုက်လုပ်ဆောင်ချက်「Vたら、〜」", "grammar_pattern": "Vた-form + ら、〜 (駅に着いたら、電話してください)", "grammar_tag": "temporal_tara_after_completion", "body_my": "အနာဂတ်တွင် လုပ်ဆောင်ချက်တစ်ခု ပြီးဆုံးသွားသည့်အခါ နောက်တစ်ခု ပြုလုပ်မည်/ပြုလုပ်ပါဟု ပြောလိုလျှင်「Vたら、〜」ကို သုံးသည်။ သင်ခန်းစာ ၂၃ ၏「〜と」နှင့် မတူဘဲ「〜たら」နောက်တွင် တောင်းဆိုမှု (〜てください)၊ ဖိတ်ခေါ်မှု (〜ませんか)၊ ဆန္ဒ (〜たいです) တို့ကို လွတ်လပ်စွာ သုံးနိုင်သည်။", "examples": [{"ja": "駅(えき)に 着(つ)いたら、電話(でんわ)して ください。", "my": "ဘူတာရောက်တဲ့အခါ ဖုန်းဆက်ပါနော်။"}, {"ja": "うちへ 帰(かえ)ったら、すぐ シャワーを 浴(あ)びます。", "my": "အိမ်ပြန်ရောက်ရင် ချက်ချင်း ရေပန်းချိုးပါမယ်။"}]}, {"id": "u25_c03", "card_type": "grammar", "title_ja": "Vても / い-Adj くても / な-Adj・Noun でも", "title_my": "ဆန့်ကျင်ဘက်အခြေအနေပြ「〜ても」 (〜ပေမယ့်လည်း)", "grammar_pattern": "Vて も / い-Adj(〜い→〜くて) も / な-Adj・Noun で も", "grammar_tag": "concessive_temo_even_if", "body_my": "「〜သော်လည်း / 〜ပေမယ့်လည်း」ဟု အခြေအနေတစ်ခုရှိနေသော်လည်း ရလဒ်မပြောင်းလဲကြောင်း ပြောလိုလျှင် ကြိယာ て-ပုံစံနောက်၌ も (考えても)၊ い-နာမဝိသေသနကို くて も (高くても)၊ な-နာမဝိသေသနနှင့် နာမ်ကို でも (便利でも・日曜日でも) ဟု သုံးရသည်။", "examples": [{"ja": "雨(あめ)が 降(ふ)っても、洗濯(せんたく)します。", "my": "မိုးရွာပေမယ့်လည်း အဝတ်လျှော်ပါမယ်။"}, {"ja": "高(たか)くても、この パソコンを 買(か)いたいです。", "my": "ဈေးကြီးပေမယ့်လည်း ဒီကွန်ပျူတာကို ဝယ်ချင်ပါတယ်။"}]}, {"id": "u25_c04", "card_type": "grammar", "title_ja": "もし［〜たら］・いくら［〜ても］", "title_my": "အားဖြည့်ကြိယာဝိသေသန「もし」နှင့်「いくら」", "grammar_pattern": "もし 〜たら / いくら 〜ても", "grammar_tag": "reinforcing_adverbs_moshi_ikura", "body_my": "「もし」(အကယ်၍) ကို「〜たら」နှင့် တွဲသုံး၍ ဖြစ်နိုင်ခြေစိတ်ကူးကို အလေးပေးနိုင်သည်။「いくら」(ဘယ်လောက်ပဲ 〜ပါစေ) ကို「〜ても」နှင့် တွဲသုံး၍ အတိုင်းအတာ သို့မဟုတ် ကြိုးစားမှုကို အလေးပေးနိုင်သည်။", "examples": [{"ja": "もし １億円(いちおくえん) あったら、家(いえ)を 買(か)いたいです。", "my": "အကယ်၍ ယန်းသန်းတစ်ရာသာ ရှိမယ်ဆိုရင် အိမ်ဝယ်ချင်ပါတယ်။"}, {"ja": "いくら 考(かんが)えても、わかりません。", "my": "ဘယ်လောက်ပဲ စဉ်းစားစဉ်းစား နားမလည်ပါဘူး။"}]}, {"id": "u25_c05", "card_type": "grammar", "title_ja": "Subordinate Subject が in 〜たら / 〜ても", "title_my": "「〜たら」「〜ても」ဝါကျငယ်အတွင်းရှိ ကတ္တားပြ「が」", "grammar_pattern": "友達(ともだち)が 来(き)たら / 雨(あめ)が 降(ふ)っても", "grammar_tag": "subordinate_subject_ga_in_tara_temo", "body_my": "「〜たら」နှင့်「〜ても」ဝါကျငယ်အတွင်းရှိ ကတ္တားကို は ဖြင့် မပြဘဲ ဝိဘတ် が ဖြင့် ပြရသည်။ ထို့အပြင်「着きます」(ရောက်ရှိသည်) သည် ရောက်ရှိရာနေရာကို ဝိဘတ် に ဖြင့် တွဲသုံးရသည် (駅に着きます)။", "examples": [{"ja": "友達(ともだち)が 来(き)たら、一緒(いっしょ)に 食事(しょくじ)します。", "my": "သူငယ်ချင်းရောက်လာရင် အတူတူ ထမင်းစားပါမယ်။"}]}, {"id": "u25_c06", "card_type": "culture", "title_ja": "いろいろお世話になりました・どうぞお元気で", "title_my": "ခွဲခွာနှုတ်ဆက်စကားများ (お世話になりました・お元気で)", "grammar_pattern": "いろいろ お世話(せわ)に なりました / どうぞ お元気(げんき)で", "grammar_tag": "farewell_gratitude_expressions", "body_my": "အလုပ်ပြောင်းရွှေ့ခြင်း (転勤) သို့မဟုတ် နိုင်ငံပြန်ခြင်းစသဖြင့် ခွဲခွာရသည့်အခါ ကျေးဇူးတင်ကြောင်း「いろいろ お世話になりました」(အမျိုးမျိုး ကူညီစောင့်ရှောက်ပေးခဲ့တဲ့အတွက် ကျေးဇူးတင်ပါတယ်) နှင့် ဆုမွန်ကောင်းတောင်း「どうぞ お元気で」(ကျန်းကျန်းမာမာရှိပါစေနော်) ဟု နှုတ်ဆက်လေ့ရှိသည်။", "examples": [{"ja": "いろいろ お世話(せわ)に なりました。どうぞ お元気(げんき)で。", "my": "အမျိုးမျိုး ကူညီစောင့်ရှောက်ပေးခဲ့တဲ့အတွက် ကျေးဇူးတင်ပါတယ်။ ကျန်းကျန်းမာမာ ရှိပါစေနော်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a94e2439-c25a-5a79-b5d0-5097b753d809', '76bd539c-7d82-5b95-8306-84da4ecae1e2', 1, 'multiple_choice', 'vocab', 'l25_vocab_kangaeru_tsuku',
  '「考えます」と「着きます」の意味の組み合わせはどれですか。', '「考えます（かんがえます）」 နှင့် 「着きます（つきます）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["စဉ်းစားသည်・ရောက်ရှိသည်", "ပညာသင်သွားသည်・အသက်ကြီးသည်", "ကြိုးစားသည်・သောက်သည်", "အလုပ်ပြောင်းသည်・ကူညီသည်"]'::jsonb, 'စဉ်းစားသည်・ရောက်ရှိသည်', '「考えます」သည်「စဉ်းစားသည်」ဖြစ်ပြီး「着きます」သည် နေရာတစ်ခုသို့「ရောက်ရှိသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('811521d6-35d9-522d-bf7a-4cf35920f7a5', '76bd539c-7d82-5b95-8306-84da4ecae1e2', 2, 'multiple_choice', 'vocab', 'l25_vocab_inaka_taishikan',
  '「田舎」と「大使館」の読み方と意味はどれですか。', '「田舎」 နှင့် 「大使館」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["いなか (ကျေးလက်ဒေသ)・たいしかん (သံရုံး)", "てんきん (အလုပ်ပြောင်းခြင်း)・おく (သန်းတစ်ရာ)", "こと (ကိစ္စ)・グループ (အဖွဲ့)", "チャンス (အခွင့်အရေး)・りゅうがく (ပညာသင်)"]'::jsonb, 'いなか (ကျေးလက်ဒေသ)・たいしかん (သံရုံး)', '「田舎」ကို「いなか」(ကျေးလက်ဒေသ) နှင့်「大使館」ကို「たいしかん」(သံရုံး) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ec17c7d0-74b6-5b3f-8111-6b5c5f5c7970', '76bd539c-7d82-5b95-8306-84da4ecae1e2', 3, 'multiple_choice', 'vocab', 'l25_vocab_tenkin_oku',
  '「転勤」と「億」の読み方と意味はどれですか。', '「転勤」 နှင့် 「億」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["てんきん (အလုပ်နေရာပြောင်းခြင်း)・おく (သန်းတစ်ရာ)", "いなか (ကျေးလက်)・たいしかん (သံရုံး)", "とし (အသက်)・こと (ကိစ္စ)", "おせわ (ကူညီစောင့်ရှောက်မှု)・げんき (ကျန်းမာခြင်း)"]'::jsonb, 'てんきん (အလုပ်နေရာပြောင်းခြင်း)・おく (သန်းတစ်ရာ)', '「転勤」ကို「てんきん」(အလုပ်နေရာပြောင်းရွှေ့ခြင်း) နှင့်「億」ကို「おく」(သန်းတစ်ရာ) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('87ba0aae-78cc-54ea-8be6-c09368ae6dde', '76bd539c-7d82-5b95-8306-84da4ecae1e2', 4, 'multiple_choice', 'vocab', 'l25_vocab_toshi_toru',
  '「年を　取ります」の意味はどれですか。', '「年を 取ります（としを とります）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["အသက်ကြီးလာသည်", "အလုပ်ပြောင်းသည်", "စဉ်းစားသည်", "ရောက်ရှိသည်"]'::jsonb, 'အသက်ကြီးလာသည်', '「年を 取ります」သည်「အသက်ကြီးလာသည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c69f9918-a764-5d92-b995-d82827ef84e6', '76bd539c-7d82-5b95-8306-84da4ecae1e2', 5, 'multiple_choice', 'vocab', 'l25_vocab_moshi_ikura',
  '「もし」と「いくら」の意味の組み合わせはどれですか。', '「もし」 နှင့် 「いくら」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["အကယ်၍・ဘယ်လောက်ပဲ〜ပါစေ", "သေချာပေါက်・ဖြစ်နိုင်ခြေရှိသည်", "တဖြည်းဖြည်း・မကြာခင်", "အမှန်တော့・သို့သော်လည်း"]'::jsonb, 'အကယ်၍・ဘယ်လောက်ပဲ〜ပါစေ', '「もし」သည်「〜たら」နှင့်တွဲ၍「အကယ်၍」ဖြစ်ပြီး「いくら」သည်「〜ても」နှင့်တွဲ၍「ဘယ်လောက်ပဲ〜ပါစေ」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('101205cd-29f7-5762-900d-98a21c72840a', '76bd539c-7d82-5b95-8306-84da4ecae1e2', 6, 'multiple_choice', 'vocab', 'l25_vocab_ganbarimasu',
  '「頑張ります」の読み方と意味はどれですか。', '「頑張ります」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["がんばります (ကြိုးစားပါမယ်)", "かんがえます (စဉ်းစားသည်)", "つきます (ရောက်ရှိသည်)", "とります (ယူသည်)"]'::jsonb, 'がんばります (ကြိုးစားပါမယ်)', '「頑張ります」ကို「がんばります」(ကြိုးစားပါမယ်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('18f42b7f-7785-58ca-bcb8-ed1e37966514', '76bd539c-7d82-5b95-8306-84da4ecae1e2', 7, 'multiple_choice', 'vocab', 'l25_vocab_osewa',
  '別れる　ときに　感謝を　伝える　言葉は　どれですか。', 'ခွဲခွာသည့်အခါ ကျေးဇူးတင်ကြောင်း ပြောသည့် စကားမှာ အဘယ်နည်း။', '["いろいろ　お世話に　なりました", "ごちそうさまでした", "おめでとうございます", "お大事に"]'::jsonb, 'いろいろ　お世話に　なりました', 'ခွဲခွာနှုတ်ဆက်ရာတွင်「いろいろ お世話に なりました」ဟု ကျေးဇူးတင်စကား ပြောပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9de1712a-3dca-50ce-b107-f45aea85c2c8', '76bd539c-7d82-5b95-8306-84da4ecae1e2', 8, 'multiple_choice', 'vocab', 'l25_vocab_ogenkide',
  '遠くへ　行く　人に「健康で　いて　ください」と　言う　あいさつは　どれですか。', 'ဝေးရာသို့ သွားမည့်သူကို ကျန်းမာစေရန် ဆုတောင်းနှုတ်ဆက်သည့် စကားမှာ အဘယ်နည်း။', '["どうぞ　お元気で", "いっぱい　飲みましょう", "しばらくですね", "しかたがありません"]'::jsonb, 'どうぞ　お元気で', 'ခွဲခွာနှုတ်ဆက်ရာတွင်「どうぞ お元気で」(ကျန်းကျန်းမာမာ ရှိပါစေနော်) ဟု ပြောပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2f9c0980-6976-5cd9-bc36-e8d563edb63a', '76bd539c-7d82-5b95-8306-84da4ecae1e2', 9, 'kanji_draw', 'vocab', 'l25_kanji_kangaeru',
  '「かんが（えます）」（စဉ်းစားသည်）の漢字「考」を書いてください。', '「考」(စဉ်းစားသည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '考', '「考」သည် ၆ ချက်ဖြင့် ရေးသားရပြီး「စဉ်းစားသည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5e77b724-bf4e-5215-b696-db9573412666', '76bd539c-7d82-5b95-8306-84da4ecae1e2', 10, 'kanji_draw', 'vocab', 'l25_kanji_tsuku',
  '「つ（きます）」（ရောက်ရှိသည်）の漢字「着」を書いてください。', '「着」(ရောက်ရှိသည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '着', '「着」သည် ၁၂ ချက်ဖြင့် ရေးသားရပြီး「ရောက်ရှိသည်・ဝတ်ဆင်သည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('dcd27b16-b121-5551-badd-8af7feb8aa25', '1f21a25d-95a9-5da7-9f43-808ca9b678d1', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('73f6b815-5dca-50b5-af3b-8fea7cffd08a', 'dcd27b16-b121-5551-badd-8af7feb8aa25', 1, 'multiple_choice', 'grammar', 'l25_tara_verb',
  '時間（じかん）が　（　　　）、旅行に　行きます。（ある）', '「အချိန်ရှိမယ်ဆိုရင် ခရီးသွားပါမယ်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["あったら", "あるら", "ありたら", "あったら、行きました"]'::jsonb, 'あったら', '「あります」၏ 普通形 အတိတ်မှာ「あった」ဖြစ်သောကြောင့်「あったら」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3b0bd2bd-5cae-5afd-a72d-4048b91d4901', 'dcd27b16-b121-5551-badd-8af7feb8aa25', 2, 'multiple_choice', 'grammar', 'l25_tara_i_adj',
  'この　カメラは　（　　　）、買います。（安い）', '「ဒီကင်မရာ ဈေးပေါမယ်ဆိုရင် ဝယ်ပါမယ်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["安かったら", "安いったら", "安くたら", "安いだら"]'::jsonb, '安かったら', 'い-နာမဝိသေသန (安い) ၏ 普通形 အတိတ်「安かった」တွင်「ら」ထည့်၍「安かったら」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('747f0fa8-8975-5616-8b9e-88034fc36f69', 'dcd27b16-b121-5551-badd-8af7feb8aa25', 3, 'multiple_choice', 'grammar', 'l25_tara_na_noun',
  'あした　（　　　）、サッカーを　しません。（雨）', '「မနက်ဖြန် မိုးရွာမယ်ဆိုရင် ဘောလုံးမကစားပါဘူး」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["雨だったら", "雨たら", "雨ならだ", "雨かったら"]'::jsonb, '雨だったら', 'နာမ်နှင့် な-နာမဝိသေသန၏ 普通形 အတိတ်「雨だった」တွင်「ら」ထည့်၍「雨だったら」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('aaadd674-5b66-558f-b151-468f0b2fa3a1', 'dcd27b16-b121-5551-badd-8af7feb8aa25', 4, 'multiple_choice', 'grammar', 'l25_tara_trigger',
  '駅に　（　　　）、電話して　ください。（着く）', '「ဘူတာရောက်တဲ့အခါ ဖုန်းဆက်ပါနော်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["着いたら", "着くと", "着くたら", "着いても"]'::jsonb, '着いたら', 'နောက်ဝါကျတွင် တောင်းဆိုမှု「電話して ください」ပါဝင်သောကြောင့်「〜と」မသုံးရဘဲ「着いたら」ကိုသာ သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('49b6d2b2-1ab0-5c7d-9553-e526ee36a0ae', 'dcd27b16-b121-5551-badd-8af7feb8aa25', 5, 'multiple_choice', 'grammar', 'l25_temo_verb',
  'いくら　（　　　）、わかりません。（考える）', '「ဘယ်လောက်ပဲ စဉ်းစားစဉ်းစား နားမလည်ပါဘူး」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["考えても", "考えたら", "考えとも", "考えたても"]'::jsonb, '考えても', '「いくら + Vて も」ပုံစံဖြင့်「考えても」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('734b3b9b-2c72-5ff6-a2c6-2062e8d3530c', 'dcd27b16-b121-5551-badd-8af7feb8aa25', 6, 'fill_in_blank', 'grammar', 'l25_temo_i_adj',
  'この　辞書は　（　　　）も、買いたいです。（高い）', '「ဒီအဘိဓာန် ဈေးကြီးပေမယ့်လည်း ဝယ်ချင်ပါတယ်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["高くて", "高いで", "高かった", "高くては"]'::jsonb, '高くて', 'い-နာမဝိသေသန (高い) ကို「〜ても」နှင့် တွဲလျှင်「高くて も」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('61fb5e44-0903-5d78-b744-7a4d44494bcc', 'dcd27b16-b121-5551-badd-8af7feb8aa25', 7, 'multiple_choice', 'grammar', 'l25_temo_na_noun',
  '「日曜日（　　　）、働きます。」と「便利（　　　）、使いません。」の組み合わせはどれですか。', '「တနင်္ဂနွေနေ့ဖြစ်ပေမယ့် အလုပ်လုပ်သည်」နှင့်「အဆင်ပြေပေမယ့် မသုံးပါ」အတွက် မှန်ကန်သော အတွဲကို ရွေးပါ။', '["でも・でも", "ても・ても", "くても・でも", "だったら・でも"]'::jsonb, 'でも・でも', 'နာမ် (日曜日) နှင့် な-နာမဝိသေသန (便利) နှစ်ခုလုံးတွင်「でも」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('946e58d2-ab26-5ee7-9316-a633ea9c04f6', 'dcd27b16-b121-5551-badd-8af7feb8aa25', 8, 'multiple_choice', 'grammar', 'l25_moshi',
  '（　　　）　１億円　あったら、世界を　旅行したいです。', '「အကယ်၍ ယန်းသန်းတစ်ရာသာ ရှိမယ်ဆိုရင် ကမ္ဘာပတ်ခရီးသွားချင်ပါတယ်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["もし", "いくら", "もちろん", "たぶん"]'::jsonb, 'もし', '「〜たら」နှင့် တွဲဖက်၍ စိတ်ကူးယဉ်အခြေအနေကို ပြောရာတွင်「もし」ကို သုံးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5d70b766-1a06-5364-a3e0-cf466bd0b8da', 'dcd27b16-b121-5551-badd-8af7feb8aa25', 9, 'multiple_choice', 'grammar', 'l25_subordinate_ga',
  '友達（　　　）　来たら、すぐ　出かけましょう。', '「သူငယ်ချင်းရောက်လာရင် ချက်ချင်း အပြင်ထွက်ကြစို့」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["が", "は", "を", "で"]'::jsonb, 'が', '「〜たら」ဝါကျငယ်အတွင်းရှိ ကတ္တားကို「が」ဖြင့် ပြရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ebcae97b-12aa-5dd4-852f-57f169d357fa', 'dcd27b16-b121-5551-badd-8af7feb8aa25', 10, 'multiple_choice', 'grammar', 'l25_tsuku_ni',
  '大阪駅（　　　）　着いたら、連絡してください。', '「အိုဆာကာဘူတာရုံသို့ ရောက်တဲ့အခါ ဆက်သွယ်ပါ」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["に", "を", "で", "が"]'::jsonb, 'に', '「着きます」(ရောက်ရှိသည်) သည် ရောက်ရှိရာနေရာကို ဝိဘတ်「に」ဖြင့် ပြပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('18e9465f-9a71-5700-8b0b-f36cd3142aa5', '1f21a25d-95a9-5da7-9f43-808ca9b678d1', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9e836740-0a3d-534c-b20e-190a5c8351bf', '18e9465f-9a71-5700-8b0b-f36cd3142aa5', 1, 'sentence_reorder', 'grammar', 'l25_tara_order',
  '次の言葉を正しく並べて文を作ってください。', '「မနက်ဖြန် အားမယ်ဆိုရင် ရုပ်ရှင်သွားကြည့်မလား」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["あした", "暇だったら", "映画を", "見ませんか"]'::jsonb, 'あした 暇だったら 映画を 見ませんか', '「あした」+「暇だったら」+「映画を」+「見ませんか」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6cbab8ab-cd1d-5f23-b352-91f524bda6a0', '18e9465f-9a71-5700-8b0b-f36cd3142aa5', 2, 'sentence_reorder', 'grammar', 'l25_trigger_order',
  '次の言葉を正しく並べて文を作ってください。', '「အိမ်ပြန်ရောက်ရင် ချက်ချင်း ထမင်းစားပါမယ်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["うちへ", "帰ったら", "すぐ", "ごはんを食べます"]'::jsonb, 'うちへ 帰ったら すぐ ごはんを食べます', '「うちへ」+「帰ったら」+「すぐ」+「ごはんを食べます」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('738be86e-b882-5f3e-83c4-ea8f856e1114', '18e9465f-9a71-5700-8b0b-f36cd3142aa5', 3, 'sentence_reorder', 'grammar', 'l25_temo_order',
  '次の言葉を正しく並べて文を作ってください。', '「မိုးရွာပေမယ့်လည်း ခရီးသွားပါမယ်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["雨が", "降っても", "旅行に", "行きます"]'::jsonb, '雨が 降っても 旅行に 行きます', '「雨が」+「降っても」+「旅行に」+「行きます」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3733bf7f-2d6e-5943-8e90-0cde9fd8dd02', '18e9465f-9a71-5700-8b0b-f36cd3142aa5', 4, 'sentence_reorder', 'grammar', 'l25_ikura_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဘယ်လောက်ပဲ စဉ်းစားစဉ်းစား မသိပါဘူး」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["いくら", "考えても", "わかりません"]'::jsonb, 'いくら 考えても わかりません', '「いくら」+「考えても」+「わかりません」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0a616fd3-a814-54b5-83f3-a61017816f4f', '18e9465f-9a71-5700-8b0b-f36cd3142aa5', 5, 'sentence_reorder', 'grammar', 'l25_moshi_order',
  '次の言葉を正しく並べて文を作ってください。', '「အကယ်၍ ပိုက်ဆံရှိမယ်ဆိုရင် ကားဝယ်ချင်ပါတယ်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["もし", "お金があったら", "車が", "ほしいです"]'::jsonb, 'もし お金があったら 車が ほしいです', '「もし」+「お金があったら」+「車が」+「ほしいです」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7d7532a3-7bf1-5370-8c4e-167be832b515', '18e9465f-9a71-5700-8b0b-f36cd3142aa5', 6, 'multiple_choice', 'reading', 'l25_reading_moshi',
  '「もし　１か月　休みが　あったら、田舎へ　帰って、家族と　ゆっくり　したいです。でも、仕事が　忙しいですから、なかなか　休めません。」この人は　休みが　あったら　何を　したいですか。', '「အကယ်၍ ၁ လ ခွင့်ရက်ရှိမယ်ဆိုရင် ကျေးလက်ဒေသကို ပြန်ပြီး မိသားစုနဲ့ အေးအေးဆေးဆေး နေချင်ပါတယ်။ ဒါပေမယ့် အလုပ်များလို့ တော်ရုံနဲ့ မနားနိုင်ပါဘူး」ဟု ရေးထားသည်။ ခွင့်ရက်ရှိလျှင် ဘာလုပ်ချင်သနည်း။', '["ကျေးလက်ဒေသသို့ ပြန်ပြီး မိသားစုနှင့် အေးအေးဆေးဆေး နေချင်သည်", "နိုင်ငံခြား ပညာသင်သွားချင်သည်", "သံရုံးတွင် အလုပ်လုပ်ချင်သည်", "ကားအသစ် ဝယ်ချင်သည်"]'::jsonb, 'ကျေးလက်ဒေသသို့ ပြန်ပြီး မိသားစုနှင့် အေးအေးဆေးဆေး နေချင်သည်', '「田舎へ 帰って、家族と ゆっくり したいです」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bb79c1b0-d1fe-5ac2-98d2-5d5d4aafdf0f', '18e9465f-9a71-5700-8b0b-f36cd3142aa5', 7, 'multiple_choice', 'reading', 'l25_reading_temo',
  '「日本の　生活は　ちょっと　不便でも、とても　おもしろいです。年を　取っても、ずっと　日本に　住みたいです。」この人は　日本に　ついて　どう　思って　いますか。', '「ဂျပန်က နေထိုင်မှု နည်းနည်းအဆင်မပြေပေမယ့် အလွန်စိတ်ဝင်စားစရာကောင်းပါတယ်။ အသက်ကြီးလာရင်တောင် ဂျပန်မှာပဲ ဆက်နေချင်ပါတယ်」ဟု ရေးထားသည်။ ဤသူ ဂျပန်နှင့်ပတ်သက်၍ ဘယ်လိုထင်သနည်း။', '["စိတ်ဝင်စားစရာကောင်း၍ အသက်ကြီးလာလျှင်ပင် ဆက်နေချင်သည်", "ချက်ချင်း ပြန်ချင်သည်", "အလွန်ပျင်းစရာကောင်းသည်ဟု ထင်သည်", "အဆင်ပြေသော်လည်း မနေချင်ပါ"]'::jsonb, 'စိတ်ဝင်စားစရာကောင်း၍ အသက်ကြီးလာလျှင်ပင် ဆက်နေချင်သည်', '「とても おもしろいです。年を 取っても、ずっと 日本に 住みたいです」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0b0327db-4102-5f76-8af5-98757c8c630c', '18e9465f-9a71-5700-8b0b-f36cd3142aa5', 8, 'multiple_choice', 'reading', 'l25_reading_farewell',
  '「来月　東京の　本社へ　転勤します。大阪の　みなさんには　いろいろ　お世話に　なりました。東京へ　来たら、ぜひ　電話して　ください。」この人は　来月　どうしますか。', '「နောက်လ တိုကျိုရုံးချုပ်သို့ အလုပ်ပြောင်းရွှေ့ပါမယ်။ အိုဆာကာက လူအားလုံးကို ကျေးဇူးတင်ပါတယ်။ တိုကျိုလာရင် ဆက်ဆက် ဖုန်းဆက်ပါနော်」ဟု ရေးထားသည်။ ဤသူ နောက်လ ဘာလုပ်မည်နည်း။', '["တိုကျိုရုံးချုပ်သို့ အလုပ်ပြောင်းရွှေ့မည်", "အိုဆာကာတွင် ဆက်နေမည်", "အလုပ်ထွက်မည်", "ကျေးလက်သို့ ပြန်မည်"]'::jsonb, 'တိုကျိုရုံးချုပ်သို့ အလုပ်ပြောင်းရွှေ့မည်', '「来月 東京の 本社へ 転勤します」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('a6e5ada4-641c-5642-938c-9aa05c3f28a4', '1f21a25d-95a9-5da7-9f43-808ca9b678d1', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c226efec-8f1b-55e4-a0cb-16ecfc19e99a', 'a6e5ada4-641c-5642-938c-9aa05c3f28a4', 1, 'listening', 'listening', 'l25_listening_tara_plan',
  '音声を聞いて、女の人はあした雨が降ったらどうしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး မနက်ဖြန် မိုးရွာရင် ဘာလုပ်မလဲ ရွေးပါ။', '["အိမ်မှာ နေမည်", "တောင်တက်မည်", "ဈေးဝယ်ထွက်မည်", "ရေကူးမည်"]'::jsonb, 'အိမ်မှာ နေမည်', 'အသံဖိုင်တွင်「あした 雨だったら、出かけません。うちに います」ဟု ပြောထားပါသည်။', 'u25_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4a277d98-5b12-5542-be3a-88dcd4e457fd', 'a6e5ada4-641c-5642-938c-9aa05c3f28a4', 2, 'listening', 'listening', 'l25_listening_trigger',
  '音声を聞いて、男の人は駅に着いたら何をしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဘူတာရောက်ရင် ဘာလုပ်မလဲ ရွေးပါ။', '["ဖုန်းဆက်မည်", "ကော်ဖီသောက်မည်", "စာအုပ်ဝယ်မည်", "အိပ်မည်"]'::jsonb, 'ဖုန်းဆက်မည်', 'အသံဖိုင်တွင်「駅に 着いたら、すぐ 電話します」ဟု ပြောထားပါသည်။', 'u25_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e7aebc7b-c193-51a9-b11d-c5890ddb5256', 'a6e5ada4-641c-5642-938c-9aa05c3f28a4', 3, 'listening', 'listening', 'l25_listening_temo',
  '音声を聞いて、男の人はそのかばんを買いますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား အဲဒီအိတ်ကို ဝယ်မလား ရွေးပါ။', '["ဈေးကြီးပေမယ့် ဝယ်မည်", "ဈေးကြီးလို့ မဝယ်ပါ", "ဈေးပေါလို့ ဝယ်မည်", "သူငယ်ချင်းကို ပေးမည်"]'::jsonb, 'ဈေးကြီးပေမယ့် ဝယ်မည်', 'အသံဖိုင်တွင်「高くても、デザインが いいですから、買います」ဟု ပြောထားပါသည်။', 'u25_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7f05a30c-aa8f-5db8-b272-23549bbc13d4', 'a6e5ada4-641c-5642-938c-9aa05c3f28a4', 4, 'listening', 'listening', 'l25_listening_ikura',
  '音声を聞いて、女の人は漢字がわかりますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး ခန်ဂျိကို နားလည်သလား ရွေးပါ။', '["ဘယ်လောက်ပဲ လေ့ကျင့်လေ့ကျင့် မမှတ်မိနိုင်ပါ", "အားလုံး မှတ်မိသည်", "နည်းနည်း မှတ်မိသည်", "မလေ့ကျင့်ပါ"]'::jsonb, 'ဘယ်လောက်ပဲ လေ့ကျင့်လေ့ကျင့် မမှတ်မိနိုင်ပါ', 'အသံဖိုင်တွင်「いくら 練習しても、なかなか 覚えられません」ဟု ပြောထားပါသည်။', 'u25_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('20dbc2a2-e66e-5b23-a6f9-feefabb838e6', 'a6e5ada4-641c-5642-938c-9aa05c3f28a4', 5, 'listening', 'listening', 'l25_listening_moshi',
  '音声を聞いて、男の人はもしチャンスがあったら何をしたいですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား အကယ်၍ အခွင့်အရေးရှိရင် ဘာလုပ်ချင်သလဲ ရွေးပါ။', '["ဂျပန်သို့ ပညာတော်သင်သွားချင်သည်", "အလုပ်ပြောင်းချင်သည်", "ကျေးလက်မှာ နေချင်သည်", "စာအုပ်ရေးချင်သည်"]'::jsonb, 'ဂျပန်သို့ ပညာတော်သင်သွားချင်သည်', 'အသံဖိုင်တွင်「もし チャンスが あったら、日本へ 留学したいです」ဟု ပြောထားပါသည်။', 'u25_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c230693f-c26e-510e-a8ba-eb32231970bc', 'a6e5ada4-641c-5642-938c-9aa05c3f28a4', 6, 'listening', 'listening', 'l25_listening_farewell',
  '音声を聞いて、山田さんは来月どうしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ယာမာဒါစံ နောက်လ ဘာလုပ်မလဲ ရွေးပါ။', '["အိုဆာကာသို့ အလုပ်ပြောင်းရွှေ့မည်", "တိုကျိုမှာ ဆက်နေမည်", "အလုပ်ထွက်မည်", "နိုင်ငံခြား ခရီးထွက်မည်"]'::jsonb, 'အိုဆာကာသို့ အလုပ်ပြောင်းရွှေ့မည်', 'အသံဖိုင်တွင်「来月 大阪へ 転勤します。いろいろ お世話に なりました」ဟု ပြောထားပါသည်။', 'u25_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;