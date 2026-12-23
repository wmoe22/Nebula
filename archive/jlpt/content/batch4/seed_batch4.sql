-- Idempotent seed generated from batch4
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('214d6fb3-f7e6-5cae-9cfb-4dac2d5646a9', 'N5', 7, '第7課：道具と授受表現', 'သင်ခန်းစာ ၇ - ကိရိယာများ၊ ဘာသာစကားနှင့် ပေးခြင်း/ရယူခြင်း', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('f5670514-3f66-5561-ac01-353a985aa23f', '214d6fb3-f7e6-5cae-9cfb-4dac2d5646a9', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u07_c01", "card_type": "grammar", "title_ja": "Tool / Language で V", "title_my": "ကိရိယာ၊ နည်းလမ်းနှင့် ဘာသာစကားပြ ဝိဘတ် で", "grammar_pattern": "Tool / Language で Verb", "grammar_tag": "means_tool_language_particle_de", "body_my": "တစ်စုံတစ်ခုကို ပြုလုပ်ရာတွင် အသုံးပြုသည့် ကိရိယာ (ဥပမာ はし, はさみ)၊ နည်းလမ်း (パソコン, ファクス) သို့မဟုတ် ဘာသာစကား (日本語) နောက်တွင် で (ဖြင့်) ကို ထည့်ရသည်။", "examples": [{"ja": "はしで ごはんを 食(た)べます。", "my": "တူဖြင့် ထမင်းစားပါသည်။"}, {"ja": "日本語(にほんご)で レポートを 書(か)きます。", "my": "ဂျပန်ဘာသာဖြင့် အစီရင်ခံစာ ရေးပါသည်။"}]}, {"id": "u07_c02", "card_type": "grammar", "title_ja": "「Word」は 〜語で 何ですか", "title_my": "အခြားဘာသာစကားဖြင့် မည်သို့ခေါ်ကြောင်း မေးခြင်း", "grammar_pattern": "「Word」は 〜語(ご)で 何(なん)ですか", "grammar_tag": "asking_word_in_another_language", "body_my": "စကားလုံးတစ်ခုကို အခြားဘာသာစကားဖြင့် ဘယ်လိုပြောသလဲဟု မေးလိုလျှင် 「〜」は 英語/日本語で 何ですか ဟု မေးရသည်။", "examples": [{"ja": "「ありがとう」は 英語(えいご)で 何(なん)ですか。— 「Thank you」です。", "my": "''ありがとう'' ကို အင်္ဂလိပ်လို ဘယ်လိုခေါ်ပါသလဲ။ — ''Thank you'' ပါ။"}]}, {"id": "u07_c03", "card_type": "grammar", "title_ja": "Person に あげます / 貸します / 教えます", "title_my": "ပေးခြင်းကြိယာများနှင့် လက်ခံသူပြ に", "grammar_pattern": "Recipient に あげます / 貸(か)します / 教(おし)えます", "grammar_tag": "giving_verbs_recipient_particle_ni", "body_my": "ပေးသည် (あげます)၊ ငှားသည် (貸します)၊ သင်ပေးသည် (教えます)၊ ဖုန်းဆက်သည် (かけます) တို့တွင် လက်ခံမည့်သူနောက်၌ に (အား/ကို) ထည့်ရသည်။ အရေးကြီးသော စည်းမျဉ်းမှာ သူတစ်ပါးက မိမိ (私) အား ပေးလျှင် あげます ကို မသုံးရဘဲ もらいます ကိုသာ သုံးရသည်။", "examples": [{"ja": "友達(ともだち)に 花(はな)を あげました。", "my": "သူငယ်ချင်းကို ပန်းပေးခဲ့ပါသည်။"}, {"ja": "佐藤(さとう)さんに 漢字(かんじ)を 教(おし)えます。", "my": "ဆာတိုးကို ခန်းဂျီး သင်ပေးပါသည်။"}]}, {"id": "u07_c04", "card_type": "grammar", "title_ja": "Person / Org に（から）もらいます / 借ります / 習います", "title_my": "လက်ခံရယူခြင်းကြိယာများနှင့် に / から", "grammar_pattern": "Source に（から）もらいます / 借(か)ります / 習(なら)います", "grammar_tag": "receiving_verbs_source_particle_ni_kara", "body_my": "ရရှိသည် (もらいます)၊ ငှားယူသည် (借ります)၊ သင်ယူသည် (習います) တို့တွင် ပေးသူနောက်၌ に သို့မဟုတ် から ထည့်နိုင်သည်။ သို့သော် ပေးသူမှာ ဘဏ်၊ ကုမ္ပဏီ၊ ကျောင်း ကဲ့သို့ အဖွဲ့အစည်း ဖြစ်လျှင် から ကိုသာ သုံးရသည်။", "examples": [{"ja": "母(はは)に シャツを もらいました。", "my": "အမေ့ဆီက ရှပ်အင်္ကျီ ရရှိခဲ့ပါသည်။"}, {"ja": "銀行(ぎんこう)から お金(かね)を 借(か)りました。", "my": "ဘဏ်ကနေ ပိုက်ဆံ ချေးခဲ့ပါသည်။"}]}, {"id": "u07_c05", "card_type": "grammar", "title_ja": "もう Vました / まだです & 家族の呼び方", "title_my": "ပြီးစီးမှု (もう / まだです) နှင့် မိသားစုအခေါ်အဝေါ်", "grammar_pattern": "もう Vましたか — はい、もう Vました / いいえ、まだです", "grammar_tag": "completive_adverb_mou_mashita", "body_my": "もう (ပြီးပြီလား) မေးခွန်းကို ''မပြီးသေးဘူး'' ဟု ငြင်းလိုလျှင် いいえ、まだです ဟုသာ ဖြေရသည် (もう〜ませんでした ဟု မသုံးရပါ)။ မိမိမိဘအကြောင်း သူတစ်ပါးကို ပြောလျှင် 父・母 ဟု သုံးပြီး သူတစ်ပါးမိဘကို お父さん・お母さん ဟု ခေါ်သည်။", "examples": [{"ja": "もう 昼(ひる)ごはんを 食(た)べましたか。— いいえ、まだです。", "my": "နေ့လယ်စာ စားပြီးပြီလား။ — ဟင့်အင်း၊ မစားရသေးပါဘူး။"}]}, {"id": "u07_c06", "card_type": "vocab_summary", "title_ja": "第7課の動詞・道具・家族", "title_my": "သင်ခန်းစာ ၇ အခြေခံ ကြိယာနှင့် ဝေါဟာရများ", "body_my": "ပေး/ယူ ကြိယာအတွဲများနှင့် ရုံးသုံး/စားသောက်ကိရိယာများကို မှတ်သားပါ။", "items": [{"ja": "あげます ↔ もらいます", "reading": "あげます / もらいます", "my": "ပေးသည် ↔ ရရှိသည်"}, {"ja": "貸します ↔ 借ります", "reading": "かします / かります", "my": "ငှားပေးသည် ↔ ငှားယူသည်"}, {"ja": "教えます ↔ 習います", "reading": "おしえます / ならいます", "my": "သင်ပေးသည် ↔ သင်ယူသည်"}, {"ja": "切ります / 送ります", "reading": "きります / おくります", "my": "ဖြတ်သည် / ပို့သည်"}, {"ja": "はし / はさみ / 切符", "reading": "はし / はさみ / きっぷ", "my": "တူ / ကတ်ကြေး / လက်မှတ်"}, {"ja": "父・母 / お父さん・お母さん", "reading": "ちち・はは / おとうさん・おかあさん", "my": "မိမိမိဘ / သူတစ်ပါးမိဘ"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0adff11e-0372-547c-97c2-166d78f96036', 'f5670514-3f66-5561-ac01-353a985aa23f', 1, 'multiple_choice', 'vocab', 'vocab_chopsticks',
  'はし', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["တူ", "ဇွန်း", "ဓား", "ခက်ရင်း"]'::jsonb, 'တူ', 'はし သည် တူ ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ba285ea8-6be9-50b2-af7b-5d06e7f93224', 'f5670514-3f66-5561-ac01-353a985aa23f', 2, 'multiple_choice', 'vocab', 'vocab_scissors',
  'はさみ', 'အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ကတ်ကြေး", "ခဲဖျက်", "စက္ကူ", "တိပ်ပြား"]'::jsonb, 'ကတ်ကြေး', 'はさみ သည် ကတ်ကြေး ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e51b7182-7041-5dda-9de6-28279baeb072', 'f5670514-3f66-5561-ac01-353a985aa23f', 3, 'multiple_choice', 'vocab', 'vocab_kanji_lend',
  '貸(か)します', 'အောက်ပါ ခန်းဂျီး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["ငှားပေးသည်", "ငှားယူသည်", "ပို့သည်", "ဖြတ်သည်"]'::jsonb, 'ငှားပေးသည်', '貸します (かします) သည် သူတစ်ပါးအား ငှားပေးသည် ဖြစ်သည်။ 借ります သည် ငှားယူသည် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('944a3201-6a71-56c7-80bb-76499a744d4b', 'f5670514-3f66-5561-ac01-353a985aa23f', 4, 'multiple_choice', 'vocab', 'vocab_kanji_learn',
  '習(なら)います', 'အောက်ပါ ခန်းဂျီး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။', '["သင်ယူသည်", "သင်ပေးသည်", "ပေးသည်", "ရရှိသည်"]'::jsonb, 'သင်ယူသည်', '習います (ならいます) သည် သင်ယူသည် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('41022b1f-4bdd-5aea-8662-9eb5cb67aaf2', 'f5670514-3f66-5561-ac01-353a985aa23f', 5, 'multiple_choice', 'vocab', 'vocab_kanji_baggage',
  '荷物', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["にもつ", "きっぷ", "おかね", "てがみ"]'::jsonb, 'にもつ', '荷物 ကို にもつ (အထုပ်အပိုး) ဟု ဖတ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3cc93f51-ba00-57d4-817b-4fd6381beea8', 'f5670514-3f66-5561-ac01-353a985aa23f', 6, 'multiple_choice', 'vocab', 'vocab_kanji_ticket',
  '切符', 'အောက်ပါ ခန်းဂျီး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["きっぷ", "きって", "おかね", "はさみ"]'::jsonb, 'きっぷ', '切符 ကို きっぷ (လက်မှတ်) ဟု ဖတ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a2db232f-70e0-5689-a34f-f9cc04d11eb9', 'f5670514-3f66-5561-ac01-353a985aa23f', 7, 'multiple_choice', 'vocab', 'vocab_my_father',
  '父(ちち)', 'မိမိ၏ အဖေအကြောင်း သူတစ်ပါးကို ပြောရာတွင် သုံးသော စကားလုံးကို ရွေးပါ။', '["父(ちち)", "お父(とう)さん", "母(はは)", "お母(かあ)さん"]'::jsonb, '父(ちち)', 'မိမိ၏ အဖေအကြောင်း ပြင်ပလူကို ပြောလျှင် 父 (ちち) ဟု သုံးရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8c73055a-afa0-5e4c-8bb0-dc5f5e7e3c8b', 'f5670514-3f66-5561-ac01-353a985aa23f', 8, 'multiple_choice', 'vocab', 'vocab_not_yet',
  '「もう 宿題(しゅくだい)を しましたか。」—「いいえ、___です。」', 'မပြီးသေးဘူး ဟု ဖြေရန် စကားလုံးကို ရွေးပါ။', '["まだ", "もう", "これから", "すてき"]'::jsonb, 'まだ', 'いいえ、まだです သည် ဟင့်အင်း မပြီးသေးပါဘူး ဟု အဓိပ္ပာယ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('23034675-07ad-544d-a3bd-0c62568abe44', 'f5670514-3f66-5561-ac01-353a985aa23f', 9, 'kanji_draw', 'vocab', 'kanji_draw_chichi',
  'ちち — အဖေ', 'မိမိအဖေ (父) ခန်းဂျီးကို လက် သို့မဟုတ် stylus ဖြင့် ရေးဆွဲပါ။', '[]'::jsonb, '父', '父 (ちち) သည် အဖေ ဟု အဓိပ္ပာယ်ရသော ခန်းဂျီးဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5b5afad7-8814-51eb-b2cb-6a06b01dbecd', 'f5670514-3f66-5561-ac01-353a985aa23f', 10, 'kanji_draw', 'vocab', 'kanji_draw_haha',
  'はは — အမေ', 'မိမိအမေ (母) ခန်းဂျီးကို လက် သို့မဟုတ် stylus ဖြင့် ရေးဆွဲပါ။', '[]'::jsonb, '母', '母 (はは) သည် အမေ ဟု အဓိပ္ပာယ်ရသော ခန်းဂျီးဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('73efa1f6-8420-50c4-beaf-0d3addc45351', '214d6fb3-f7e6-5cae-9cfb-4dac2d5646a9', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('27f59d82-a7b2-559c-8806-77255f88c268', '73efa1f6-8420-50c4-beaf-0d3addc45351', 1, 'fill_in_blank', 'grammar', 'means_tool_language_particle_de',
  'はさみ___ 紙(かみ)を 切(き)ります。', 'ကတ်ကြေးဖြင့် စက္ကူကို ဖြတ်သည် ဟု ပြောရန် ဝိဘတ်ဖြည့်ပါ။', '["で", "を", "に", "へ"]'::jsonb, 'で', 'အသုံးပြုသည့် ကိရိယာနောက်တွင် で (ဖြင့်) ကို ထည့်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('be39b296-42ce-5543-8d6b-3c85dae2cde5', '73efa1f6-8420-50c4-beaf-0d3addc45351', 2, 'fill_in_blank', 'grammar', 'asking_word_in_another_language',
  '「ありがとう」は ミャンマー語(ご)___ 何(なん)ですか。', 'မြန်မာဘာသာဖြင့် ဘယ်လိုခေါ်သလဲ ဟု မေးရန် ဝိဘတ်ဖြည့်ပါ။', '["で", "は", "を", "に"]'::jsonb, 'で', 'ဘာသာစကားနောက်တွင် で (ဖြင့်) ကို ထည့်၍ မေးရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('56a4a49e-8459-5df3-a229-fe4df1ee92e4', '73efa1f6-8420-50c4-beaf-0d3addc45351', 3, 'multiple_choice', 'grammar', 'giving_verbs_recipient_particle_ni',
  '「သူငယ်ချင်းက ကျွန်တော့်ကို ပန်းပေးခဲ့ပါသည်」ဟု ပြောလိုလျှင် မှန်ကန်သော ဝါကျကို ရွေးပါ။', 'あげます နှင့် もらいます အသုံးမှန်သော ဝါကျကို ရွေးပါ။', '["私(わたし)は 友達(ともだち)に 花(はな)を もらいました。", "友達(ともだち)は 私(わたし)に 花(はな)を あげました。", "私(わたし)は 友達(ともだち)を 花(はな)に あげました。", "友達(ともだち)は 私(わたし)から 花(はな)を もらいました。"]'::jsonb, '私(わたし)は 友達(ともだち)に 花(はな)を もらいました。', 'သူတစ်ပါးက မိမိ (私) အား ပေးလျှင် あげます ကို မသုံးရဘဲ 私は 〜に もらいました ဟုသာ သုံးရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e6e130be-e1f1-5e03-9e68-3ba41ca3333c', '73efa1f6-8420-50c4-beaf-0d3addc45351', 4, 'fill_in_blank', 'grammar', 'receiving_verbs_source_particle_ni_kara',
  'さくら銀行(ぎんこう)___ お金(かね)を 借(か)りました。', 'ဘဏ် (အဖွဲ့အစည်း) ထံမှ ပိုက်ဆံချေးခဲ့သည် ဟု ဖြည့်ပါ။', '["から", "を", "へ", "で"]'::jsonb, 'から', 'ပေးသူမှာ ဘဏ်・ကုမ္ပဏီ・ကျောင်း ကဲ့သို့ အဖွဲ့အစည်း ဖြစ်လျှင် から ကို သုံးရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('29f96158-ba82-5078-8c81-9984c66a5c64', '73efa1f6-8420-50c4-beaf-0d3addc45351', 5, 'fill_in_blank', 'grammar', 'giving_verbs_recipient_particle_ni',
  '弟(おとうと)___ 英語(えいご)を 教(おし)えます。', 'ညီလေးကို အင်္ဂလိပ်စာ သင်ပေးသည် ဟု ဖြည့်ပါ။', '["に", "から", "で", "を"]'::jsonb, 'に', 'သင်ပေးသည် (教えます) ၏ လက်ခံသူနောက်တွင် に ကို ထည့်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('89861088-cc4f-5b6a-83fb-049c26f915a0', '73efa1f6-8420-50c4-beaf-0d3addc45351', 6, 'fill_in_blank', 'grammar', 'giving_verbs_recipient_particle_ni',
  '母(はは)に 電話(でんわ)を ___。', 'အမေ့ဆီ ဖုန်းဆက်သည် ဟု ဖြည့်ပါ။', '["かけます", "あげます", "もらいます", "おくります"]'::jsonb, 'かけます', 'ဖုန်းဆက်သည် ကို 電話をかけます ဟု သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4a0efc2e-9519-53ab-bfe9-f443aa1a37c2', '73efa1f6-8420-50c4-beaf-0d3addc45351', 7, 'multiple_choice', 'grammar', 'completive_adverb_mou_mashita',
  'A: 「もう 荷物(にもつ)を 送(おく)りましたか。」B: ဟင့်အင်း မပို့ရသေးပါဘူး ဟု ဖြေရန် မှန်ကန်သော အဖြေကို ရွေးပါ။', 'もう မေးခွန်းအတွက် မှန်ကန်သော အငြင်းအဖြေကို ရွေးပါ။', '["いいえ、まだです。", "いいえ、もう 送(おく)りませんでした。", "いいえ、違(ちが)います。", "いいえ、送(おく)りません。"]'::jsonb, 'いいえ、まだです。', 'もう〜ましたか မေးခွန်းကို ငြင်းဆိုလျှင် いいえ、まだです ဟုသာ ဖြေရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b5fe979e-44e5-5cfa-ad7d-8196e098f674', '73efa1f6-8420-50c4-beaf-0d3addc45351', 8, 'fill_in_blank', 'grammar', 'means_tool_language_particle_de',
  'パソコン___ 手紙(てがみ)を 書(か)きました。', 'PC ဖြင့် စာရေးခဲ့သည် ဟု ဖြည့်ပါ။', '["で", "を", "に", "から"]'::jsonb, 'で', 'パソコン သည် နည်းလမ်း/ကိရိယာ ဖြစ်သောကြောင့် で ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9dafc338-65cf-527a-83ba-8452994e0289', '73efa1f6-8420-50c4-beaf-0d3addc45351', 9, 'multiple_choice', 'grammar', 'receiving_verbs_source_particle_ni_kara',
  'သူငယ်ချင်းထံမှ စာအုပ် ငှားယူခဲ့သည် ဟု ပြောလိုလျှင် မှန်ကန်သော ကြိယာကို ရွေးပါ။', 'မှန်ကန်သော ဝါကျကို ရွေးပါ။', '["友達(ともだち)に 本(ほん)を 借(か)りました。", "友達(ともだち)に 本(ほん)を 貸(か)しました。", "友達(ともだち)を 本(ほん)に 借(か)りました。", "友達(ともだち)で 本(ほん)を 貸(か)しました。"]'::jsonb, '友達(ともだち)に 本(ほん)を 借(か)りました。', '借ります သည် သူတစ်ပါးထံမှ ငှားယူသည် ဖြစ်ပြီး 貸します သည် ငှားပေးသည် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('88dec35c-2484-58fd-81a4-e1b2e1eaab76', '73efa1f6-8420-50c4-beaf-0d3addc45351', 10, 'fill_in_blank', 'grammar', 'giving_verbs_recipient_particle_ni',
  '先生(せんせい)に 日本語(にほんご)を ___。', 'ဆရာ့ထံမှ ဂျပန်စာ သင်ယူသည် ဟု ဖြည့်ပါ။', '["習(なら)います", "教(おし)えます", "貸(か)します", "あげます"]'::jsonb, '習(なら)います', 'ဆရာ့ထံမှ သင်ယူခြင်း ဖြစ်သောကြောင့် 習います ကို သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('9190f5f8-6bd5-5aae-9541-250c12e7e665', '214d6fb3-f7e6-5cae-9cfb-4dac2d5646a9', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a186cab5-287b-5aca-9d0a-842b9625b903', '9190f5f8-6bd5-5aae-9541-250c12e7e665', 1, 'sentence_reorder', 'grammar', 'means_tool_language_particle_de',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ဇွန်းဖြင့် ထမင်းစားပါသည်)', '["食(た)べます", "ごはんを", "で", "スプーン"]'::jsonb, 'スプーン で ごはんを 食(た)べます', 'スプーン + で + ごはんを + 食べます ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1117dd06-396e-5f3c-8d0d-9593e26989c5', '9190f5f8-6bd5-5aae-9541-250c12e7e665', 2, 'sentence_reorder', 'grammar', 'giving_verbs_recipient_particle_ni',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ကျွန်တော်သည် စုစုကို လက်ဆောင် ပေးခဲ့ပါသည်)', '["プレゼントを", "あげました", "スースーさんに", "私(わたし)は"]'::jsonb, '私(わたし)は スースーさんに プレゼントを あげました', '私(わたし)は + スースーさんに + プレゼントを + あげました ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1269f148-eb20-5ab9-bb00-5d1785191729', '9190f5f8-6bd5-5aae-9541-250c12e7e665', 3, 'sentence_reorder', 'grammar', 'receiving_verbs_source_particle_ni_kara',
  '___ ___ ___ ___。', 'စကားလုံးများကို စီပါ။ (ကျွန်မသည် အဖေ့ဆီက နာရီ ရရှိခဲ့ပါသည်)', '["もらいました", "私(わたし)は", "時計(とけい)を", "父(ちち)に"]'::jsonb, '私(わたし)は 父(ちち)に 時計(とけい)を もらいました', 'မိမိအဖေကို 父 ဟု သုံးပြီး 私は + 父に + 時計を + もらいました ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('de533bbc-2453-5c2f-b05a-d644f4afb251', '9190f5f8-6bd5-5aae-9541-250c12e7e665', 4, 'sentence_reorder', 'grammar', 'asking_word_in_another_language',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (''ありがとう'' ကို အင်္ဂလိပ်လို ဘယ်လိုခေါ်ပါသလဲ)', '["「ありがとう」は", "何(なん)ですか", "で", "英語(えいご)"]'::jsonb, '「ありがとう」は 英語(えいご) で 何(なん)ですか', '「ありがとう」は + 英語 + で + 何ですか ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('41ecde74-6ad1-5bb0-8d8b-cf80da6a66e6', '9190f5f8-6bd5-5aae-9541-250c12e7e665', 5, 'sentence_reorder', 'grammar', 'completive_adverb_mou_mashita',
  '___ ___ ___ ___?', 'စကားလုံးများကို စီပါ။ (အိမ်စာ လုပ်ပြီးပြီလား)', '["宿題(しゅくだい)を", "もう", "しましたか", "あなた"]'::jsonb, 'あなた もう 宿題(しゅくだい)を しましたか', 'あなた + もう + 宿題を + しましたか ဟု စီရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3fb756ad-24aa-535c-842b-9c8692217dae', '9190f5f8-6bd5-5aae-9541-250c12e7e665', 6, 'multiple_choice', 'reading', 'receiving_verbs_source_particle_ni_kara',
  '私(わたし)は きのう 誕生日(たんじょうび)でした。父(ちち)に パソコンを もらいました。母(はは)に シャツを もらいました。友達(ともだち)に 花(はな)を もらいました。', 'စာပိုဒ်ကို ဖတ်ပြီး ဖြေပါ။ စာရေးသူသည် အမေ့ဆီက ဘာရရှိခဲ့သနည်း။', '["ရှပ်အင်္ကျီ", "PC", "ပန်း", "နာရီ"]'::jsonb, 'ရှပ်အင်္ကျီ', '母に シャツを もらいました ဟု ဖော်ပြထားသောကြောင့် ရှပ်အင်္ကျီ ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('43d321ad-6065-551d-a97d-745ea2a149af', '9190f5f8-6bd5-5aae-9541-250c12e7e665', 7, 'multiple_choice', 'reading', 'completive_adverb_mou_mashita',
  'A: リンさん、もう 昼(ひる)ごはんを 食(た)べましたか。B: いいえ、まだです。これから 食(た)べます。一緒(いっしょ)に 食(た)べませんか。A: ええ、いいですね。', 'လင်းသည် နေ့လယ်စာ စားပြီးပြီလား။', '["မစားရသေးပါ (အခုမှ စားမည်)", "စားပြီးပါပြီ", "မစားတော့ပါ", "အိမ်မှာ စားခဲ့ပြီးပါပြီ"]'::jsonb, 'မစားရသေးပါ (အခုမှ စားမည်)', 'いいえ、まだです。これから 食べます ဟု လင်းက ဖြေထားသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2373e61d-e67c-5321-bf7e-e8366f9624d1', '9190f5f8-6bd5-5aae-9541-250c12e7e665', 8, 'multiple_choice', 'reading', 'giving_verbs_recipient_particle_ni',
  'サトウさんは 会社(かいしゃ)の 人(ひと)に 日本語(にほんご)を 教(おし)えます。私(わたし)も 先週(せんしゅう) サトウさんに 漢字(かんじ)を 習(なら)いました。', 'စာပိုဒ်အရ ခန်းဂျီးကို ဘယ်သူက သင်ပေးခဲ့သနည်း။', '["ဆာတိုး", "စာရေးသူ", "ကုမ္ပဏီဝန်ထမ်း", "မင်းသူ"]'::jsonb, 'ဆာတိုး', 'サトウさんに 漢字を 習いました ဟု ရေးထားသောကြောင့် ဆာတိုးထံမှ သင်ယူခဲ့ခြင်းဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('f0b112f3-e110-5249-99e0-10a540d855a6', '214d6fb3-f7e6-5cae-9cfb-4dac2d5646a9', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('757ebae9-30cb-5c5a-b6ed-5759efedbfb0', 'f0b112f3-e110-5249-99e0-10a540d855a6', 1, 'listening', 'listening', 'means_tool_language_particle_de',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'အမျိုးသမီးသည် ဘာဖြင့် စာရေးသနည်း။', '["PC (パソコン)", "ဘောပင်", "ခဲတံ", "စာစီစက်"]'::jsonb, 'PC (パソコン)', 'パソコンで 手紙を 書きます ဟု ပြောသွားသောကြောင့် PC ဖြစ်သည်။', 'u07_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e3bdabc6-ea4e-5966-959e-5a4ea7fbd0de', 'f0b112f3-e110-5249-99e0-10a540d855a6', 2, 'listening', 'listening', 'receiving_verbs_source_particle_ni_kara',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'မင်းသူသည် ခရစ္စမတ်လက်ဆောင်ကို ဘယ်သူ့ဆီက ရရှိခဲ့သနည်း။', '["မိခင်", "ဖခင်", "သူငယ်ချင်း", "ဆရာ"]'::jsonb, 'မိခင်', '母に もらいました ဟု ဖြေသွားသောကြောင့် မိခင် ဖြစ်သည်။', 'u07_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('112a429e-fed1-51c1-8076-e2ef0c28a320', 'f0b112f3-e110-5249-99e0-10a540d855a6', 3, 'listening', 'listening', 'completive_adverb_mou_mashita',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'အမျိုးသားသည် ရထားလက်မှတ် ဝယ်ပြီးပြီလား။', '["မဝယ်ရသေးပါ", "ဝယ်ပြီးပါပြီ", "မနက်ဖြန် ဝယ်မည်", "သူငယ်ချင်းဆီက ရပြီးပြီ"]'::jsonb, 'မဝယ်ရသေးပါ', 'いいえ、まだです ဟု ဖြေသွားသောကြောင့် မဝယ်ရသေးပါ။', 'u07_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0bbb2ab0-cadf-515f-80e6-18a603595f32', 'f0b112f3-e110-5249-99e0-10a540d855a6', 4, 'listening', 'listening', 'receiving_verbs_source_particle_ni_kara',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'စုစုသည် မည်သည့်နေရာမှ စာအုပ် ငှားယူခဲ့သနည်း။', '["စာကြည့်တိုက်", "သူငယ်ချင်း", "တက္ကသိုလ်", "ဘဏ်"]'::jsonb, 'စာကြည့်တိုက်', '図書館から 借りました ဟု ပြောသွားသောကြောင့် စာကြည့်တိုက် ဖြစ်သည်။', 'u07_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ba82bcac-5524-5006-ab3f-09a12046fa25', 'f0b112f3-e110-5249-99e0-10a540d855a6', 5, 'listening', 'listening', 'giving_verbs_recipient_particle_ni',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', 'တာနာကာသည် အခု ဘာလုပ်နေ/လုပ်မည်နည်း။', '["ရုံးသို့ ဖုန်းဆက်မည်", "အထုပ်ပို့မည်", "ပိုက်ဆံချေးမည်", "စက္ကူဖြတ်မည်"]'::jsonb, 'ရုံးသို့ ဖုန်းဆက်မည်', '事務所に 電話を かけます ဟု ပြောသွားသည်။', 'u07_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2649bd72-d3ed-5244-9784-570732e72ec2', 'f0b112f3-e110-5249-99e0-10a540d855a6', 6, 'listening', 'listening', 'asking_word_in_another_language',
  'အသံဖိုင်ကို နားထောင်ပြီး ဖြေပါ။', '「さようなら」ကို အင်္ဂလိပ်လို ဘယ်လိုခေါ်သနည်း။', '["Goodbye", "Thank you", "Hello", "Excuse me"]'::jsonb, 'Goodbye', 'Goodbye です ဟု ဖြေသွားသောကြောင့် Goodbye ဖြစ်သည်။', 'u07_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('bd02d8c1-5aac-5af4-a657-b81745a0e468', 'N5', 8, '第8課：形容詞と表現', 'သင်ခန်းစာ ၈ - နာမဝိသေသနများ (い / な) နှင့် ဖော်ပြချက်များ', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('2a3b2dc2-6fa5-531e-859a-443a7eb55449', 'bd02d8c1-5aac-5af4-a657-b81745a0e468', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u08_c01", "card_type": "grammar", "title_ja": "い-形容詞 と な-形容詞", "title_my": "い-နာမဝိသေသန နှင့် な-နာမဝိသေသန အငြင်းပုံစံ", "grammar_pattern": "い-Adj → 〜くないです / な-Adj → 〜じゃありません", "grammar_tag": "adjective_predicates_i_and_na", "body_my": "な-နာမဝိသေသန (ဥပမာ 静か, きれい, 便利) သည် です ရှေ့တွင် な ဖြုတ်ပြီး じゃありません ဖြင့် ငြင်းသည်။ い-နာမဝိသေသန (ဥပမာ 大きい, 高い) သည် အဆုံး い ကို ဖြုတ်၍ くないです ဖြင့် ငြင်းသည်။ いい သည် အငြင်းတွင် よくないです ဖြစ်ပြီး きれい သည် い ဖြင့် ဆုံးသော်လည်း な-နာမဝိသေသန ဖြစ်သည်။", "examples": [{"ja": "この 町(まち)は 静(しず)かじゃありません。", "my": "ဒီမြို့က မတိတ်ဆိတ်ပါဘူး။"}, {"ja": "きょうは あまり 寒(さむ)くないです。", "my": "ဒီနေ့ သိပ်မအေးပါဘူး။"}]}, {"id": "u08_c02", "card_type": "grammar", "title_ja": "い-Adj + Noun / な-Adj な + Noun", "title_my": "နာမ်ရှေ့တွင် နာမဝိသေသန တွဲသုံးခြင်း", "grammar_pattern": "い-Adj + Noun / な-Adj な + Noun", "grammar_tag": "attributive_adjective_noun_modification", "body_my": "နာမ်ကို အထူးပြုလိုလျှင် い-နာမဝိသေသနကို နာမ်ရှေ့တွင် တိုက်ရိုက်ထားပြီး な-နာမဝိသေသနတွင်မူ နာမ်နှင့်ကြား၌ な ကို မဖြစ်မနေ ထည့်ပေးရသည်။", "examples": [{"ja": "富士山(ふじさん)は 高(たか)い 山(やま)です。", "my": "ဖူဂျီတောင်သည် မြင့်သော တောင်ဖြစ်ပါသည်။"}, {"ja": "ワットさんは 親切(しんせつ)な 先生(せんせい)です。", "my": "ဝပ်သည် ကြင်နာတတ်သော ဆရာဖြစ်ပါသည်။"}]}, {"id": "u08_c03", "card_type": "grammar", "title_ja": "とても / あまり", "title_my": "အတိုင်းအတာပြ とても (အလွန်) နှင့် あまり (သိပ်မ〜)", "grammar_pattern": "とても + Affirmative / あまり + Negative", "grammar_tag": "degree_adverbs_totemo_amari", "body_my": "とても (အလွန်) ကို အဟုတ်ဝါကျနှင့်သာ တွဲသုံးပြီး あまり (သိပ်ပြီး) ကိုမူ အငြင်းဝါကျ (〜くないです / 〜じゃありません) နှင့်သာ မဖြစ်မနေ တွဲသုံးရသည်။", "examples": [{"ja": "この 映画(えいが)は とても おもしろいです。", "my": "ဒီရုပ်ရှင်က အလွန် စိတ်ဝင်စားဖို့ကောင်းပါသည်။"}, {"ja": "この 本(ほん)は あまり 難(むずか)しくないです。", "my": "ဒီစာအုပ်က သိပ်မခက်ပါဘူး။"}]}, {"id": "u08_c04", "card_type": "grammar", "title_ja": "どうですか / どんな Noun ですか", "title_my": "ထင်မြင်ချက်မေးခြင်း (どう) နှင့် အရည်အသွေးမေးခြင်း (どんな)", "grammar_pattern": "N は どうですか / N1 は どんな N2 ですか", "grammar_tag": "asking_characteristics_donna_noun", "body_my": "အခြေအနေ/ထင်မြင်ချက်ကို မေးလျှင် どうですか (ဘယ်လိုလဲ) ဟု မေးသည်။ ဘယ်လို 〜မျိုးလဲ ဟု နာမ်နှင့်တွဲမေးလျှင် どんな + Noun ですか ကို သုံးသည်။", "examples": [{"ja": "日本(にほん)の 生活(せいかつ)は どうですか。— 楽(たの)しいです。", "my": "ဂျပန်လူနေမှုဘဝ ဘယ်လိုလဲ။ — ပျော်စရာကောင်းပါတယ်။"}, {"ja": "ヤンゴンは どんな 町(まち)ですか。— にぎやかな 町(まち)です。", "my": "ရန်ကုန်က ဘယ်လိုမြို့မျိုးလဲ။ — စည်ကားတဲ့ မြို့ပါ။"}]}, {"id": "u08_c05", "card_type": "grammar", "title_ja": "Sentence1 が、Sentence2 / どれ", "title_my": "ဆန့်ကျင်ဘက် が (ပေမယ့်) နှင့် どれ (ဘယ်တစ်ခု)", "grammar_pattern": "S1 が、S2 / どれ", "grammar_tag": "contrastive_conjunction_ga", "body_my": "ဆန့်ကျင်ဘက်အချက်နှစ်ခုကို ဆက်လိုလျှင် が (〜ပေမယ့်) ကို သုံးသည်။ ပစ္စည်း ၃ ခုနှင့်အထက်ထဲမှ ''ဘယ်တစ်ခုလဲ'' ဟု မေးလိုလျှင် どれ ကို သုံးသည်။", "examples": [{"ja": "日本(にほん)の 食べ物(たべもの)は おいしいですが、高(たか)いです。", "my": "ဂျပန်အစားအစာက အရသာရှိပေမယ့် ဈေးကြီးပါတယ်။"}, {"ja": "ミンスーさんの 傘(かさ)は どれですか。— あの 青(あお)い 傘(かさ)です。", "my": "မင်းသူ့ထီးက ဘယ်တစ်ခုလဲ။ — ဟို အပြာရောင် ထီးပါ။"}]}, {"id": "u08_c06", "card_type": "vocab_summary", "title_ja": "第8課の形容詞と色", "title_my": "သင်ခန်းစာ ၈ အခြေခံ နာမဝိသေသနနှင့် အရောင်များ", "body_my": "ဆန့်ကျင်ဘက် နာမဝိသေသနအတွဲများနှင့် အရောင် ၄ မျိုးကို မှတ်သားပါ။", "items": [{"ja": "大きい ↔ 小さい", "reading": "おおきい / ちいさい", "my": "ကြီးသော ↔ သေးသော"}, {"ja": "新しい ↔ 古い", "reading": "あたらしい / ふるい", "my": "အသစ် ↔ အဟောင်း"}, {"ja": "高い ↔ 安い", "reading": "たかい / やすい", "my": "ဈေးကြီး/မြင့် ↔ ဈေးပေါ"}, {"ja": "暑い・熱い ↔ 寒い・冷たい", "reading": "あつい / さむい・つめたい", "my": "ပူသော ↔ အေးသော"}, {"ja": "静か［な］↔ にぎやか［な］", "reading": "しずか / にぎやか", "my": "တိတ်ဆိတ် ↔ စည်ကား"}, {"ja": "白・黒・赤・青", "reading": "しろい・くろい・あかい・あおい", "my": "အဖြူ・အနက်・အနီ・အပြာ"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('df1111d9-e68e-596b-a840-0052238e953c', '2a3b2dc2-6fa5-531e-859a-443a7eb55449', 1, 'multiple_choice', 'vocab', 'l8_vocab_adj_i',
  '「あたらしい」の意味はどれですか。', '「あたらしい」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["အသစ်ဖြစ်သော", "အဟောင်းဖြစ်သော", "ကောင်းသော", "ဆိုးသော"]'::jsonb, 'အသစ်ဖြစ်သော', '「あたらしい」(新しい) သည်「အသစ်ဖြစ်သော」ဟု အဓိပ္ပာယ်ရသော い-နာမဝိသေသန ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ea032fba-8ee8-5af9-a35d-29a0c455498a', '2a3b2dc2-6fa5-531e-859a-443a7eb55449', 2, 'multiple_choice', 'vocab', 'l8_vocab_adj_na',
  '「しずか」の意味はどれですか。', '「しずか」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["တိတ်ဆိတ်သော", "ဆူညံသော", "ကျော်ကြားသော", "အဆင်ပြေသော"]'::jsonb, 'တိတ်ဆိတ်သော', '「しずか [な]」(静か) သည်「တိတ်ဆိတ်သော」ဟု အဓိပ္ပာယ်ရသော な-နာမဝိသေသန ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('dd1d2f72-74b0-500f-ad93-b8854791ed0c', '2a3b2dc2-6fa5-531e-859a-443a7eb55449', 3, 'multiple_choice', 'vocab', 'l8_vocab_adj_na',
  '「きれいです」の正しい分類と意味はどれですか。', '「きれいです」 ၏ မှန်ကန်သော အမျိုးအစားနှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["な-နာမဝိသေသန (လှပသော・သန့်ရှင်းသော)", "い-နာမဝိသေသန (လှပသော)", "な-နာမဝိသေသန (ကျော်ကြားသော)", "い-နာမဝိသေသန (တိတ်ဆိတ်သော)"]'::jsonb, 'な-နာမဝိသေသန (လှပသော・သန့်ရှင်းသော)', '「きれい」သည် い နှင့် ဆုံးသော်လည်း ခြွင်းချက် な-နာမဝိသေသန ဖြစ်ပြီး「လှပသော・သန့်ရှင်းသော」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('98fa2395-eead-5338-b866-ede0c5d630ea', '2a3b2dc2-6fa5-531e-859a-443a7eb55449', 4, 'multiple_choice', 'vocab', 'l8_vocab_noun',
  '「たべもの」の意味はどれですか。', '「たべもの」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["အစားအစာ", "သောက်စရာ", "နေရာ", "မြို့"]'::jsonb, 'အစားအစာ', '「たべもの」(食べ物) သည်「အစားအစာ」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('df5d2ccb-ecd1-53db-a0b9-5ce241b559e0', '2a3b2dc2-6fa5-531e-859a-443a7eb55449', 5, 'multiple_choice', 'vocab', 'l8_vocab_noun',
  '「さくら」の意味はどれですか。', '「さくら」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ချယ်ရီပန်း", "တောင်", "မြို့", "အဆောင်"]'::jsonb, 'ချယ်ရီပန်း', '「さくら」(桜) သည် ဂျပန်နိုင်ငံ၏ နာမည်ကျော်「ချယ်ရီပန်း」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('67008080-fdb3-53c0-beb8-9a725bdd05d8', '2a3b2dc2-6fa5-531e-859a-443a7eb55449', 6, 'multiple_choice', 'vocab', 'l8_vocab_adj_i',
  '「むずかしい」の反対の言葉はどれですか。', '「むずかしい」 ၏ ဆန့်ကျင်ဘက်စကားလုံးမှာ အဘယ်နည်း။', '["やさしい", "おもしろい", "いそがしい", "たのしい"]'::jsonb, 'やさしい', '「むずかしい」(ခက်ခဲသော) ၏ ဆန့်ကျင်ဘက်မှာ「やさしい」(လွယ်ကူသော・ကြင်နာသော) ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1b565242-e42b-54ac-90d2-3400aae9a643', '2a3b2dc2-6fa5-531e-859a-443a7eb55449', 7, 'multiple_choice', 'vocab', 'l8_kanji_mountain',
  '「山」の読み方はどれですか。', '「山」 ၏ အသံထွက်မှာ အဘယ်နည်း။', '["やま", "かわ", "まち", "ひと"]'::jsonb, 'やま', '「山」ကို「やま」(တောင်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8ea87688-deed-5fc3-b0f0-078128d0ee6f', '2a3b2dc2-6fa5-531e-859a-443a7eb55449', 8, 'multiple_choice', 'vocab', 'l8_kanji_big',
  '「大きい」の読み方はどれですか。', '「大きい」 ၏ အသံထွက်မှာ အဘယ်နည်း။', '["おおきい", "ちいさい", "たかい", "やすい"]'::jsonb, 'おおきい', '「大きい」ကို「おおきい」(ကြီးမားသော) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3783a8d9-4dfd-5ee6-a9a1-0c1e60577424', '2a3b2dc2-6fa5-531e-859a-443a7eb55449', 9, 'kanji_draw', 'vocab', 'l8_kanji_mountain',
  '「やま」（တောင်）を漢字で書いてください。', '「やま」(တောင်) ကို ခန်ဂျိဖြင့် ရေးဆွဲပါ။', '[]'::jsonb, '山', '「山」သည် တောင်ထွတ်သုံးခုပုံသဏ္ဌာန်ကို အခြေခံထားပြီး အလယ်ဒေါင်လိုက်မျဉ်းကို ဦးစွာဆွဲ၍ ၃ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('abb2c647-fb06-581d-aa11-9da68eea780f', '2a3b2dc2-6fa5-531e-859a-443a7eb55449', 10, 'kanji_draw', 'vocab', 'l8_kanji_big',
  '「おお（きい）」（ကြီးမားသော）の漢字を書いてください。', '「おお(きい)」(ကြီးမားသော) ၏ ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '大', '「大」သည် လူတစ်ဦး လက်နှစ်ဖက်ဆန့်ထားပုံဖြစ်ပြီး ရေပြင်ညီမျဉ်းကို ဦးစွာဆွဲ၍ ၃ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('13ea44d1-282e-5411-ae19-c46f539ef9d8', 'bd02d8c1-5aac-5af4-a657-b81745a0e468', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a1c25e6c-157d-580b-8fca-dfd662c907af', '13ea44d1-282e-5411-ae19-c46f539ef9d8', 1, 'multiple_choice', 'grammar', 'l8_na_adj_neg',
  'ここは　にぎやか（　　　）。（အငြင်းပုံစံ）', '「ဤနေရာသည် မစည်ကားပါ」ဟု ဆိုလိုလျှင် မှန်ကန်သော အငြင်းပုံစံကို ရွေးပါ။', '["じゃ　ありません", "く　ないです", "では　くないです", "な　ありません"]'::jsonb, 'じゃ　ありません', '「にぎやか」သည် な-နာမဝိသေသန ဖြစ်သောကြောင့် အငြင်းပုံစံတွင်「じゃ ありません」(သို့မဟုတ် では ありません) ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('493117aa-a44a-5edc-aef3-0515a2d94805', '13ea44d1-282e-5411-ae19-c46f539ef9d8', 2, 'multiple_choice', 'grammar', 'l8_i_adj_neg',
  'きょうは　あつく（　　　）。', '「ယနေ့ မပူပါ」ဟု ဆိုလိုလျှင် မှန်ကန်သော အငြင်းပုံစံကို ရွေးပါ။', '["ないです", "じゃ　ありません", "く　じゃ　ありません", "で　ないです"]'::jsonb, 'ないです', 'い-နာမဝိသေသန ၏ အငြင်းပုံစံမှာ い ကို ဖြုတ်၍「くないです」သို့ ပြောင်းရပါသည်။「あつい」→「あつくないです」။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('acba1141-7b74-55fa-81f3-7fba70cd193c', '13ea44d1-282e-5411-ae19-c46f539ef9d8', 3, 'multiple_choice', 'grammar', 'l8_kirei_trap',
  'わたしの　へやは　きれい（　　　）。（အငြင်းပုံစံ）', '「ကျွန်တော့်အခန်းသည် မသန့်ရှင်းပါ (မလှပါ)」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["じゃ　ありません", "くないです", "く　ありません", "じゃ　ないくないです"]'::jsonb, 'じゃ　ありません', '「きれい」သည် い နှင့် ဆုံးသော်လည်း な-နာမဝိသေသန ဖြစ်သောကြောင့် အငြင်းတွင်「きれいじゃ ありません」ဟု သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0d419756-a118-56a2-97e3-b932bd66c4d2', '13ea44d1-282e-5411-ae19-c46f539ef9d8', 4, 'multiple_choice', 'grammar', 'l8_ii_neg',
  'この　じしょは　（　　　）。（いい ၏ အငြင်း）', '「ဤအဘိဓာန်သည် မကောင်းပါ」ဟု ဆိုလိုလျှင်「いい」၏ မှန်ကန်သော အငြင်းပုံစံကို ရွေးပါ။', '["よくないです", "いくないです", "いいじゃ　ありません", "よいくないです"]'::jsonb, 'よくないです', '「いい」သည် ခြွင်းချက်ဖြစ်ပြီး အငြင်းပုံစံတွင်「よい」မှ ပြောင်းလဲကာ「よくないです」ဖြစ်လာပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c4d79231-31f6-59d5-b373-1f6a66b21597', '13ea44d1-282e-5411-ae19-c46f539ef9d8', 5, 'multiple_choice', 'grammar', 'l8_adj_noun',
  'さくらは　（　　　）　はなです。', '「ချယ်ရီပန်းသည် လှပသော ပန်းဖြစ်ပါသည်」ဟု ဆိုလိုလျှင် ကွက်လပ်ဖြည့်ပါ။', '["きれいな", "きれい", "きれいく", "きれいの"]'::jsonb, 'きれいな', 'な-နာမဝိသေသန သည် နာမ် (はな) ကို အထူးပြုသောအခါ「な」ကို ချန်ထား၍「きれいな はな」ဟု သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('df20c183-c257-58a0-bd56-48736b826eda', '13ea44d1-282e-5411-ae19-c46f539ef9d8', 6, 'fill_in_blank', 'grammar', 'l8_amari_neg',
  'この　えいがは　あまり　おもしろく（　　　）です。', '「ဤရုပ်ရှင်သည် သိပ်စိတ်ဝင်စားစရာ မကောင်းပါ」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["ない", "あり", "じゃ", "よく"]'::jsonb, 'ない', '「あまり」သည် အငြင်းကြိယာ・နာမဝိသေသန နှင့် တွဲသုံးရပါသည်။「おもしろくないです」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a78ebb47-eb18-57e5-b246-ad5ef2d0ebe3', '13ea44d1-282e-5411-ae19-c46f539ef9d8', 7, 'multiple_choice', 'grammar', 'l8_donna',
  'ミラ－さんは　（　　　）　ひとですか。', '「မီလာစံသည် ဘယ်လိုလူမျိုးလဲ」ဟု မေးလိုလျှင် မှန်ကန်သော မေးခွန်းစကားလုံးကို ရွေးပါ။', '["どんな", "どう", "どれ", "どの"]'::jsonb, 'どんな', 'နာမ် (ひと) ၏ ရှေ့မှ ဂုဏ်သတ္တိကို မေးသောအခါ「どんな + နာမ်」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2aa29912-c417-5400-9a3e-618bd82ee592', '13ea44d1-282e-5411-ae19-c46f539ef9d8', 8, 'multiple_choice', 'grammar', 'l8_doudesuka',
  'にほんの　せいかつは　（　　　）。', '「ဂျပန်နိုင်ငံ၏ နေထိုင်မှုဘဝက ဘယ်လိုနေလဲ」ဟု မေးလိုလျှင် ရွေးပါ။', '["どうですか", "どんなですか", "どれですか", "なんですか"]'::jsonb, 'どうですか', 'အခြေအနေ သို့မဟုတ် ထင်မြင်ချက်ကို မေးသောအခါ「どうですか」ကို သုံးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2b2a2b7f-6c61-52b4-9307-df096f39dccd', '13ea44d1-282e-5411-ae19-c46f539ef9d8', 9, 'multiple_choice', 'grammar', 'l8_ga_contrast',
  'にほんの　たべものは　おいしいです（　　　）、たかいです。', '「ဂျပန်အစားအစာသည် အရသာရှိသော်လည်း ဈေးကြီးပါသည်」ဟု ဆက်စပ်ပြောလိုလျှင် ရွေးပါ။', '["が", "から", "で", "と"]'::jsonb, 'が', 'ဆန့်ကျင်ဘက် အဓိပ္ပာယ်ရှိသော ဝါကျနှစ်ခုကို「〜が、〜」(သော်လည်း) ဖြင့် ဆက်ပေးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9dd8bf93-30bf-534b-a3ef-2684e917e951', '13ea44d1-282e-5411-ae19-c46f539ef9d8', 10, 'multiple_choice', 'grammar', 'l8_dore',
  'カリナさんの　かさは　（　　　）ですか。―　あの　あおい　かさです。', '「ခါရီနာစံ၏ ထီးက ဘယ်တစ်ခုလဲ။ ဟိုအပြာရောင် ထီးပါ」ဟူသော စကားပြောတွင် ရွေးပါ။', '["どれ", "どの", "どんな", "どう"]'::jsonb, 'どれ', 'ပစ္စည်း ၃ ခုနှင့်အထက်ထဲမှ「ဘယ်တစ်ခုလဲ」ဟု တစ်ခုတည်း ရွေးမေးသောအခါ「どれ」ကို သုံးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('3add3745-f035-55da-9f27-d26090a881c9', 'bd02d8c1-5aac-5af4-a657-b81745a0e468', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b970b391-2735-5735-9084-9be695537c6d', '3add3745-f035-55da-9f27-d26090a881c9', 1, 'sentence_reorder', 'grammar', 'l8_totemo',
  '次の言葉を正しく並べて文を作ってください。', '「တိုကျိုသည် အလွန်စည်ကားသော မြို့ဖြစ်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို မှန်ကန်စွာ စီပါ။', '["とうきょうは", "とても", "にぎやかな", "まちです"]'::jsonb, 'とうきょうは とても にぎやかな まちです', '「とうきょうは」(တိုကျိုသည်) +「とても」(အလွန်) +「にぎやかな まちです」(စည်ကားသော မြို့ဖြစ်သည်) ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('117f0496-4c1d-5f95-801c-c9c84db58bae', '3add3745-f035-55da-9f27-d26090a881c9', 2, 'sentence_reorder', 'grammar', 'l8_amari_neg',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော့်အခန်းသည် သိပ်မကျယ်ပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို မှန်ကန်စွာ စီပါ။', '["わたしの　へやは", "あまり", "ひろくないです"]'::jsonb, 'わたしの　へやは あまり ひろくないです', '「あまり」နှင့် အငြင်းပုံစံ「ひろくないです」ကို တွဲသုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('462d665f-4114-5f0a-8911-9fc5bc891b67', '3add3745-f035-55da-9f27-d26090a881c9', 3, 'sentence_reorder', 'grammar', 'l8_donna',
  '次の言葉を正しく並べて文を作ってください。', '「မီလာစံသည် ဘယ်လိုလူမျိုးလဲ」ဟု ဖြစ်စေရန် စကားလုံးများကို မှန်ကန်စွာ စီပါ။', '["ミラ－さんは", "どんな", "ひと", "ですか"]'::jsonb, 'ミラ－さんは どんな ひと ですか', '「どんな ひと」(ဘယ်လိုလူမျိုး) ဟု နာမ်ရှေ့တွင် どんな ကို ထားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4f033bf1-0e2c-5be1-9918-2f6067123255', '3add3745-f035-55da-9f27-d26090a881c9', 4, 'sentence_reorder', 'grammar', 'l8_ga_contrast',
  '次の言葉を正しく並べて文を作ってください。', '「ဒီလက်ဖက်ရည်သည် မပူသော်လည်း အရသာရှိပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို မှန်ကန်စွာ စီပါ။', '["この　おちゃは", "あつくないですが", "おいしいです"]'::jsonb, 'この　おちゃは あつくないですが おいしいです', '「あつくないですが」(မပူသော်လည်း) ဖြင့် ဆန့်ကျင်ဘက် ဝါကျနှစ်ခုကို ဆက်ထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('907be29e-d4d2-50a5-85d3-d9f43fc7c7fd', '3add3745-f035-55da-9f27-d26090a881c9', 5, 'sentence_reorder', 'grammar', 'l8_dore',
  '次の言葉を正しく並べて文を作ってください。', '「ဆန်တိုစံ၏ ကားက ဘယ်တစ်ခုလဲ」ဟု ဖြစ်စေရန် စကားလုံးများကို မှန်ကန်စွာ စီပါ။', '["サントスさんの", "くるまは", "どれ", "ですか"]'::jsonb, 'サントスさんの くるまは どれ ですか', '「〜は どれ ですか」သည်「〜က ဘယ်တစ်ခုလဲ」ဟု မေးခြင်းဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5d40cf9b-5a5f-5873-bf12-887ff905eb82', '3add3745-f035-55da-9f27-d26090a881c9', 6, 'multiple_choice', 'reading', 'l8_reading_life',
  '「ワンさんの　しごとは　いそがしいですが、おもしろいです。」とあります。ワンさんの　しごとは　どうですか。', '「ဝမ်စံ၏ အလုပ်သည် အလုပ်များသော်လည်း စိတ်ဝင်စားစရာ ကောင်းပါသည်」ဟု ရေးထားသည်။ ဝမ်စံ၏ အလုပ်က ဘယ်လိုနေလဲ။', '["အလုပ်များသော်လည်း စိတ်ဝင်စားစရာကောင်းသည်", "အလုပ်မများဘဲ စိတ်ဝင်စားစရာကောင်းသည်", "အလုပ်များပြီး ပျင်းစရာကောင်းသည်", "အလုပ်မများသလို ပျင်းစရာလည်းကောင်းသည်"]'::jsonb, 'အလုပ်များသော်လည်း စိတ်ဝင်စားစရာကောင်းသည်', '「いそがしいですが、おもしろいです」ဟု ဖော်ပြထားသဖြင့် အလုပ်များသော်လည်း စိတ်ဝင်စားစရာကောင်းပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2f3bbcbc-ce9a-5237-8ca5-6050b2dd2db7', '3add3745-f035-55da-9f27-d26090a881c9', 7, 'multiple_choice', 'reading', 'l8_reading_town',
  '「ならは　しずかな　まちです。そして、ふるい　おてらが　たくさん　あります。」とあります。ならは　どんな　まちですか。', '「နာရာသည် တိတ်ဆိတ်သော မြို့ဖြစ်သည်။ ထို့ပြင် ရှေးဟောင်းဘုရားကျောင်းများစွာ ရှိသည်」ဟု ရေးထားသည်။ နာရာသည် ဘယ်လိုမြို့လဲ။', '["တိတ်ဆိတ်ပြီး ရှေးဟောင်းဘုရားကျောင်းများရှိသော မြို့", "စည်ကားပြီး အသစ်ဖြစ်သော မြို့", "ကျဉ်းမြောင်းပြီး ဆူညံသော မြို့", "ဘုရားကျောင်း မရှိသော မြို့"]'::jsonb, 'တိတ်ဆိတ်ပြီး ရှေးဟောင်းဘုရားကျောင်းများရှိသော မြို့', '「しずかな まち」နှင့်「ふるい おてらが たくさん あります」ဟု စာပိုဒ်တွင် ပါရှိပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('14a37f5c-083d-5444-8e74-ee91239a9823', '3add3745-f035-55da-9f27-d26090a881c9', 8, 'multiple_choice', 'reading', 'l8_reading_dorm',
  '「わたしの　りょうの　へやは　あまり　おおきくないですが、きれいです。」この　人の　へやは　どうですか。', '「ကျွန်တော့်အဆောင်အခန်းသည် သိပ်မကျယ်သော်လည်း သန့်ရှင်းပါသည်」ဟု ရေးထားသည်။ ဤသူ၏ အခန်းက ဘယ်လိုနေလဲ။', '["သိပ်မကြီးသော်လည်း သန့်ရှင်းသည်", "အလွန်ကြီးပြီး သန့်ရှင်းသည်", "သိပ်မကြီးသလို မသန့်ရှင်းပါ", "အလွန်ကြီးသော်လည်း ညစ်ပတ်သည်"]'::jsonb, 'သိပ်မကြီးသော်လည်း သန့်ရှင်းသည်', '「あまり おおきくないですが、きれいです」ကို ကြည့်ခြင်းဖြင့် သိပ်မကြီးသော်လည်း သန့်ရှင်းကြောင်း သိနိုင်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('ec56e546-29b5-5ccf-8960-69ed792db7e9', 'bd02d8c1-5aac-5af4-a657-b81745a0e468', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3b32278d-0237-5c53-b0ab-5edc4808acf0', 'ec56e546-29b5-5ccf-8960-69ed792db7e9', 1, 'listening', 'listening', 'l8_listening_life',
  '音声を聞いて、正しい答えを選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော အဖြေကို ရွေးချယ်ပါ။', '["အလုပ်များသော်လည်း ပျော်စရာကောင်းသည်", "အလုပ်မများဘဲ ပျင်းစရာကောင်းသည်", "အလုပ်များပြီး မပျော်ပါ", "အလုပ်မရှိပါ"]'::jsonb, 'အလုပ်များသော်လည်း ပျော်စရာကောင်းသည်', 'အသံဖိုင်တွင်「にほんの せいかつは いそがしいですが、たのしいです」ဟု ပြောထားပါသည်။', 'u08_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b09a0c9a-ad60-5f88-9a12-e57ae2806475', 'ec56e546-29b5-5ccf-8960-69ed792db7e9', 2, 'listening', 'listening', 'l8_listening_movie',
  '音声を聞いて、正しい答えを選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော အဖြေကို ရွေးချယ်ပါ။', '["သိပ်စိတ်ဝင်စားစရာ မကောင်းပါ", "အလွန်စိတ်ဝင်စားစရာ ကောင်းသည်", "အလွန်တိုတောင်းသည်", "မကြည့်ရသေးပါ"]'::jsonb, 'သိပ်စိတ်ဝင်စားစရာ မကောင်းပါ', 'အသံဖိုင်တွင်「あまり おもしろくなかったです」သို့မဟုတ်「あまり おもしろくないです」ဟု ငြင်းဆိုထားပါသည်။', 'u08_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ed720579-d6d0-5e3d-b0ea-96d4a09a7d26', 'ec56e546-29b5-5ccf-8960-69ed792db7e9', 3, 'listening', 'listening', 'l8_listening_person',
  '音声を聞いて、ワット先生はどんな人か選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဝပ်တ်ဆရာသည် ဘယ်လိုလူမျိုးဖြစ်ကြောင်း ရွေးပါ။', '["ကြင်နာပြီး ရယ်စရာကောင်းသော ဆရာ", "တင်းကျပ်ပြီး ကြောက်စရာကောင်းသော ဆရာ", "တိတ်ဆိတ်ပြီး စကားနည်းသော ဆရာ", "နာမည်ကြီးသော်လည်း မကြင်နာသော ဆရာ"]'::jsonb, 'ကြင်နာပြီး ရယ်စရာကောင်းသော ဆရာ', 'အသံဖိုင်တွင်「しんせつで、おもしろい せんせいです」ဟု ဖော်ပြထားပါသည်။', 'u08_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('de4214c7-cb7d-58c0-b427-605ab275ecb1', 'ec56e546-29b5-5ccf-8960-69ed792db7e9', 4, 'listening', 'listening', 'l8_listening_mount',
  '音声を聞いて、正しい答えを選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော အဖြေကို ရွေးချယ်ပါ။', '["ဖူဂျီတောင်သည် မြင့်ပြီး လှပသော တောင်ဖြစ်သည်", "ဖူဂျီတောင်သည် နိမ့်သော တောင်ဖြစ်သည်", "ဖူဂျီတောင်သည် မလှပါ", "ဖူဂျီတောင်သို့ မသွားချင်ပါ"]'::jsonb, 'ဖူဂျီတောင်သည် မြင့်ပြီး လှပသော တောင်ဖြစ်သည်', 'အသံဖိုင်တွင်「ふじさんは たかくて、きれいな やまです」ဟု ပြောထားပါသည်။', 'u08_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2be7464d-cd6a-5249-8653-a8159c0f8899', 'ec56e546-29b5-5ccf-8960-69ed792db7e9', 5, 'listening', 'listening', 'l8_listening_umbrella',
  '音声を聞いて、カリナさんの傘はどれか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ခါရီနာစံ၏ ထီးက ဘယ်တစ်ခုလဲ ရွေးပါ။', '["အနီရောင် ထီး", "အပြာရောင် ထီး", "အဖြူရောင် ထီး", "အနက်ရောင် ထီး"]'::jsonb, 'အနီရောင် ထီး', 'အသံဖိုင်တွင်「あの あかい かさです」ဟု ဖြေကြားထားပါသည်။', 'u08_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('add8acfc-208f-5fe4-b684-78dfe7156b76', 'ec56e546-29b5-5ccf-8960-69ed792db7e9', 6, 'listening', 'listening', 'l8_listening_coffee',
  '音声を聞いて、このコーヒーはどうですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဤကော်ဖီက ဘယ်လိုနေလဲ ရွေးပါ။', '["ဈေးကြီးသော်လည်း အရသာရှိသည်", "ဈေးပေါသော်လည်း အရသာမရှိပါ", "ဈေးကြီးပြီး အရသာမရှိပါ", "ဈေးပေါပြီး အရသာရှိသည်"]'::jsonb, 'ဈေးကြီးသော်လည်း အရသာရှိသည်', 'အသံဖိုင်တွင်「この コーヒーは たかいですが、おいしいです」ဟု ပြောထားပါသည်။', 'u08_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;