-- Idempotent seed generated from batch0
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('0b4e99b1-bac8-57e4-8b46-2dfdc0c3e598', 'N5', 0, '第0課：ひらがな・カタカナと発音', 'သင်ခန်းစာ ၀ - ဟိရဂန၊ ခတခနနှင့် အသံထွက်အခြေခံ', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('b9733179-e361-5331-ac3d-b76c474e9e6e', '0b4e99b1-bac8-57e4-8b46-2dfdc0c3e598', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u00_c01", "card_type": "tip", "title_ja": "日本語の文字（ひらがな・カタカナ・漢字）", "title_my": "ဂျပန်စာ အက္ခရာ ၃ မျိုး", "body_my": "ဂျပန်စာတွင် အက္ခရာ ၃ မျိုး တွဲသုံးသည်။ ၁။ ဟိရဂန (ひらがな) — မူရင်းဂျပန်စကားလုံးနှင့် ဝိဘတ်များအတွက် သုံးသည်။ ၂။ ခတခန (カタカナ) — နိုင်ငံခြားစကားလုံးနှင့် နိုင်ငံအမည် (ဥပမာ ミャンマー) အတွက် သုံးသည်။ ၃။ ခန်းဂျီး (漢字) — အဓိပ္ပာယ်ကို ကိုယ်စားပြုသော တရုတ်အခြေခံစာလုံးများ ဖြစ်သည်။", "examples": [{"ja": "わたし (ひらがな) / ミャンマー (カタカナ) / 私 (漢字)", "my": "ဟိရဂန၊ ခတခနနှင့် ခန်းဂျီး ဥပမာများ"}]}, {"id": "u00_c02", "card_type": "vocab_summary", "title_ja": "ひらがな 基本46文字（あ〜ん）", "title_my": "ဟိရဂန အခြေခံ စာလုံး ၄၆ လုံး", "body_my": "အခြေခံသရ ၅ လုံး (あ=a, い=i, う=u, え=e, お=o) ကို အရင်ကျက်မှတ်ပါ။ ကျန်အတန်းများသည် ထိုသရ ၅ လုံးနှင့် ဗျည်းများ (k, s, t, n, h, m, y, r, w) ပေါင်းစပ်ထားခြင်း ဖြစ်သည်။", "items": [{"ja": "あ い う え お", "reading": "a i u e o", "my": "အ၊ အိ၊ အု၊ အဲ၊ အို"}, {"ja": "か き く け こ", "reading": "ka ki ku ke ko", "my": "ခတန်း (k + သရ)"}, {"ja": "さ し す せ そ", "reading": "sa shi su se so", "my": "စတန်း (し = shi ကို သတိပြုပါ)"}, {"ja": "た ち つ て と", "reading": "ta chi tsu te to", "my": "တတန်း (ち = chi, つ = tsu)"}, {"ja": "な に ぬ ね の", "reading": "na ni nu ne no", "my": "နတန်း (n + သရ)"}, {"ja": "は ひ ふ へ ほ", "reading": "ha hi fu he ho", "my": "ဟတန်း (ふ = fu)"}, {"ja": "ま み む め も", "reading": "ma mi mu me mo", "my": "မတန်း (m + သရ)"}, {"ja": "や ゆ よ / ら り る れ ろ / わ を ん", "reading": "ya yu yo / ra..ro / wa o n", "my": "ယ၊ ရ၊ ဝ နှင့် ငသတ် (ん)"}]}, {"id": "u00_c03", "card_type": "grammar", "title_ja": "濁音（゛）・半濁音（゜）・促音（っ）・長音", "title_my": "အသံပြင်း (゛)၊ ပသံ (゜)၊ နှစ်ဆင့်သံ (っ) နှင့် အသံရှည်", "grammar_pattern": "が・ぱ / っ (double consonant) / ああ・おう", "body_my": "၁။ ညာဘက်အပေါ်တွင် အစက်နှစ်စက် (゛) ထည့်လျှင် အသံပြောင်းသည် (か→が ga, さ→ざ za, た→だ da, は→ば ba)။ ၂။ စက်ဝိုင်းလေး (゜) ထည့်လျှင် p အသံ ဖြစ်သည် (は→ぱ pa)။ ၃။ စာလုံးသေး っ သည် နောက်ဗျည်းကို ခဏရပ်၍ နှစ်ဆင့်ထွက်စေသည် (きって = kitte)။ ၄။ おう (ဥပမာ おはよう) ကို ''အို'' အသံရှည် ဆွဲဖတ်ရသည်။", "examples": [{"ja": "きて (လာပါ) ↔ きって (တံဆိပ်ခေါင်း)", "my": "っ ပါလျှင် အသံခဏရပ်ပြီး အဓိပ္ပာယ်လုံးဝပြောင်းသည်"}, {"ja": "おばさん (အဒေါ်) ↔ おばあさん (အဘွား)", "my": "အသံတိုနှင့် အသံရှည် ကွာခြားချက်"}]}, {"id": "u00_c04", "card_type": "vocab_summary", "title_ja": "拗音（きゃ・しゃ・ちゃ）", "title_my": "ပေါင်းစပ်သံများ (Yoon)", "body_my": "い အသံဆုံး စာလုံးများ (き, し, ち, に, ひ, み, り) နောက်တွင် や, ゆ, よ အသေးလေး တွဲလိုက်လျှင် တစ်သံတည်းအဖြစ် ပေါင်းစပ်ဖတ်ရသည်။", "items": [{"ja": "きゃ きゅ きょ", "reading": "kya kyu kyo", "my": "ကျ၊ ကျု၊ ကျို"}, {"ja": "しゃ しゅ しょ", "reading": "sha shu sho", "my": "ရှ၊ ရှု၊ ရှို"}, {"ja": "ちゃ ちゅ ちょ", "reading": "cha chu cho", "my": "ချ၊ ချု၊ ချို"}, {"ja": "じゃ じゅ じょ", "reading": "ja ju jo", "my": "ဂျ၊ ဂျု၊ ဂျို"}]}, {"id": "u00_c05", "card_type": "vocab_summary", "title_ja": "カタカナ 基本と長音記号（ー）", "title_my": "ခတခန အခြေခံနှင့် အသံရှည်သင်္ကေတ (ー)", "body_my": "ခတခနသည် ဟိရဂနနှင့် အသံထွက် ၄၆ လုံး တူညီသော်လည်း စာလုံးပုံစံ ထောင့်ချွန်သည်။ နိုင်ငံခြားစကားလုံးများနှင့် နိုင်ငံအမည်များတွင် သုံးပြီး အသံရှည်ဆွဲရန် မျဉ်းတို (ー) ကို သုံးသည်။", "items": [{"ja": "ア イ ウ エ オ", "reading": "a i u e o", "my": "ခတခန သရ ၅ လုံး"}, {"ja": "カ キ ク ケ コ / サ シ ス セ ソ", "reading": "ka..ko / sa..so", "my": "シ (shi) နှင့် ツ (tsu) ကို မမှားပါစေနှင့်"}, {"ja": "ミャンマー", "reading": "myanmaa", "my": "မြန်မာ (ー ဖြင့် အသံရှည်ဆွဲသည်)"}, {"ja": "コーヒー", "reading": "koohii", "my": "ကော်ဖီ"}]}, {"id": "u00_c06", "card_type": "tip", "title_ja": "助詞の特別な読み方（は・を・へ）", "title_my": "ဝိဘတ်အဖြစ်သုံးလျှင် အသံပြောင်းသော စာလုံး ၃ လုံး", "body_my": "သင်ခန်းစာ ၁ မစမီ မဖြစ်မနေ သိထားရမည့် စည်းမျဉ်းမှာ ဝိဘတ် (Particle) အဖြစ် သုံးသောအခါ は ကို ''wa''၊ を ကို ''o''၊ へ ကို ''e'' ဟု ဖတ်ရခြင်း ဖြစ်သည်။", "examples": [{"ja": "わたしは (wa) / ほんを (o) / にほんへ (e)", "my": "は = wa, を = o, へ = e ဟု ဖတ်သည်"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9eda23ad-eded-5a19-961b-5ace2ea902a5', 'b9733179-e361-5331-ac3d-b76c474e9e6e', 1, 'multiple_choice', 'vocab', 'hiragana_vowels',
  'あ・い・う・え・お', 'အောက်ပါတို့အနက် ''u'' အသံထွက်သော ဟိရဂန စာလုံးကို ရွေးပါ။', '["う", "あ", "え", "お"]'::jsonb, 'う', 'あ=a၊ い=i၊ う=u၊ え=e၊ お=o ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a5a2b6fe-62b4-5785-af7e-619d777ed297', 'b9733179-e361-5331-ac3d-b76c474e9e6e', 2, 'multiple_choice', 'vocab', 'hiragana_s_row',
  'し', 'အောက်ပါ ဟိရဂန စာလုံး၏ အသံထွက်ကို ရွေးပါ။', '["shi", "si", "chi", "tsu"]'::jsonb, 'shi', 'さ(sa) တန်းတွင် し ကို si ဟု မဖတ်ဘဲ shi ဟု ဖတ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7b842f4b-d57b-511b-b874-aa952252f87f', 'b9733179-e361-5331-ac3d-b76c474e9e6e', 3, 'multiple_choice', 'vocab', 'hiragana_t_row',
  'ち', 'အောက်ပါ ဟိရဂန စာလုံး၏ အသံထွက်ကို ရွေးပါ။', '["chi", "ti", "shi", "tsu"]'::jsonb, 'chi', 'た(ta) တန်းတွင် ち ကို ti ဟု မဖတ်ဘဲ chi ဟု ဖတ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2b1b7f60-befb-5761-a58e-cfe9ab2af448', 'b9733179-e361-5331-ac3d-b76c474e9e6e', 4, 'multiple_choice', 'vocab', 'hiragana_t_row',
  'つ', 'အောက်ပါ ဟိရဂန စာလုံး၏ အသံထွက်ကို ရွေးပါ။', '["tsu", "tu", "su", "ku"]'::jsonb, 'tsu', 'た(ta) တန်းတွင် つ ကို tu ဟု မဖတ်ဘဲ tsu ဟု ဖတ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f18097ce-34e9-5824-8938-b894872bb9f5', 'b9733179-e361-5331-ac3d-b76c474e9e6e', 5, 'multiple_choice', 'vocab', 'hiragana_h_row',
  'ふ', 'အောက်ပါ ဟိရဂန စာလုံး၏ အသံထွက်ကို ရွေးပါ။', '["fu", "hu", "bu", "pu"]'::jsonb, 'fu', 'は(ha) တန်းတွင် ふ ကို hu ဟု မဖတ်ဘဲ fu ဟု ဖတ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('11ad0659-543e-5ea0-ab32-7617b8edecf3', 'b9733179-e361-5331-ac3d-b76c474e9e6e', 6, 'multiple_choice', 'vocab', 'hiragana_n_ending',
  'ん', 'အောက်ပါ ဟိရဂန စာလုံး၏ အသံထွက်ကို ရွေးပါ။', '["n", "m", "ra", "wa"]'::jsonb, 'n', 'ん သည် တစ်လုံးတည်း အသတ်သံ (n) ထွက်သော စာလုံး ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b9de0f24-f834-5f8f-af72-daa4215db1d8', 'b9733179-e361-5331-ac3d-b76c474e9e6e', 7, 'multiple_choice', 'vocab', 'hiragana_confusable_wa_ne',
  'わ နှင့် ね', 'အောက်ပါတို့အနက် ''wa'' ဟု ဖတ်သော စာလုံးကို ရွေးပါ။', '["わ", "ね", "れ", "ぬ"]'::jsonb, 'わ', 'わ (wa) သည် အောက်ခြေခွေမထားဘဲ ね (ne) နှင့် れ (re) တို့နှင့် ကွဲပြားသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('935791b6-a0f8-5c41-9ce7-0f8983ef84ef', 'b9733179-e361-5331-ac3d-b76c474e9e6e', 8, 'multiple_choice', 'vocab', 'hiragana_confusable_ha_ho',
  'は နှင့် ほ', 'အောက်ပါတို့အနက် ''ho'' ဟု ဖတ်သော စာလုံးကို ရွေးပါ။', '["ほ", "は", "ま", "よ"]'::jsonb, 'ほ', 'ほ (ho) တွင် အပေါ်၌ အလျားလိုက်မျဉ်း နှစ်ကြောင်း ပါရှိသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('748fd5d5-a6ac-5cfe-a2ac-9ecddd06deea', 'b9733179-e361-5331-ac3d-b76c474e9e6e', 9, 'multiple_choice', 'vocab', 'hiragana_reading_word',
  'つくえ', 'အောက်ပါ ဟိရဂန စကားလုံး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["tsukue", "sukue", "chikuhe", "tukuwe"]'::jsonb, 'tsukue', 'つ(tsu) + く(ku) + え(e) = tsukue (စားပွဲ) ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7a6173d4-909b-50b3-870a-f301ecb672d0', 'b9733179-e361-5331-ac3d-b76c474e9e6e', 10, 'multiple_choice', 'vocab', 'hiragana_reading_word',
  'おなまえ', 'အောက်ပါ ဟိရဂန စကားလုံး၏ မှန်ကန်သော ဖတ်နည်းကို ရွေးပါ။', '["onamae", "onamaye", "ahamae", "oname"]'::jsonb, 'onamae', 'お(o) + な(na) + ま(ma) + え(e) = onamae (နာမည်) ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', '0b4e99b1-bac8-57e4-8b46-2dfdc0c3e598', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d3adb675-57f6-59b1-ad0a-4eb8c0d3704c', '067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', 1, 'multiple_choice', 'grammar', 'hiragana_dakuten',
  'が・ぎ・ぐ・げ・ご', 'か တန်းတွင် အစက်နှစ်စက် (゛) ထည့်လျှင် မည်သည့်အသံ ဖြစ်သွားသနည်း။', '["ga gi gu ge go", "ka ki ku ke ko", "za ji zu ze zo", "ba bi bu be bo"]'::jsonb, 'ga gi gu ge go', 'か(k) တွင် dakuten (゛) ထည့်လျှင် g အသံ (ga gi gu ge go) ဖြစ်သွားသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4dce3e60-20cb-58be-ab66-5f1c0f3a0e1a', '067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', 2, 'multiple_choice', 'grammar', 'hiragana_handakuten',
  'ぱ・ぴ・ぷ・ぺ・ぽ', 'は တန်းတွင် စက်ဝိုင်းလေး (゜) ထည့်လျှင် မည်သည့်အသံ ဖြစ်သွားသနည်း။', '["pa pi pu pe po", "ba bi bu be bo", "ha hi fu he ho", "da di du de do"]'::jsonb, 'pa pi pu pe po', 'は တန်းတွင် handakuten (゜) ထည့်လျှင် p အသံ (pa pi pu pe po) ဖြစ်သွားသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4f1cb033-4266-5d66-ad4f-a5a56b4dc94e', '067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', 3, 'multiple_choice', 'grammar', 'hiragana_sokuon',
  'きって', 'စာလုံးသေး っ (促音) ပါသော きって ကို မည်သို့ ဖတ်မည်နည်း။', '["kitte", "kite", "kitsute", "kitee"]'::jsonb, 'kitte', 'っ သည် နောက်ဗျည်း t ကို နှစ်ဆင့်ထွက်စေသောကြောင့် kitte ဟု ဖတ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c43aad58-e7d4-513e-9228-a134b3fd2d14', '067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', 4, 'multiple_choice', 'grammar', 'hiragana_long_vowel',
  'おはようございます', 'おはようございます တွင် おう ကို မည်သို့ အသံထွက်သနည်း။', '["အို (အသံရှည် o-o)", "အိုအု (o-u)", "အု (u)", "အော (aw)"]'::jsonb, 'အို (အသံရှည် o-o)', 'お တန်းနောက်တွင် う လိုက်လျှင် အို အသံရှည်အဖြစ် ဆွဲဖတ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('cfcec04e-1f3c-529a-bcab-ad6c91b3dc88', '067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', 5, 'multiple_choice', 'grammar', 'hiragana_long_vowel',
  'せんせい', 'せんせい တွင် えい ကို မည်သို့ အသံထွက်သနည်း။', '["အဲ/အေ (အသံရှည် e-e)", "အေအိ (e-i)", "အိ (i)", "အာ (a)"]'::jsonb, 'အဲ/အေ (အသံရှည် e-e)', 'え တန်းနောက်တွင် い လိုက်လျှင် အသံရှည် (sensee) အဖြစ် ဆွဲဖတ်လေ့ရှိသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('51469a09-f260-5805-8865-2bb06e30678b', '067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', 6, 'multiple_choice', 'grammar', 'hiragana_yoon',
  'しゃしん', 'ပေါင်းစပ်သံ しゃ ပါသော しゃしん ၏ ဖတ်နည်းကို ရွေးပါ။', '["shashin", "shiyashin", "sashin", "chashin"]'::jsonb, 'shashin', 'し + や(သေး) = sha ဖြစ်သောကြောင့် shashin (ဓာတ်ပုံ) ဟု ဖတ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9d8ad183-9b27-579e-b631-623bd48228d9', '067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', 7, 'multiple_choice', 'grammar', 'hiragana_yoon',
  'おちゃ', 'ပေါင်းစပ်သံ ちゃ ပါသော おちゃ ၏ ဖတ်နည်းကို ရွေးပါ။', '["ocha", "ochiya", "osha", "ota"]'::jsonb, 'ocha', 'ち + や(သေး) = cha ဖြစ်သောကြောင့် ocha (လက်ဖက်ရည်) ဟု ဖတ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1790ba35-5b66-5545-916e-018562af0107', '067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', 8, 'fill_in_blank', 'grammar', 'particle_pronunciation_wa',
  'わたし ___ がくせい です。', 'ဝိဘတ်အဖြစ် သုံးသောအခါ ''wa'' ဟု အသံထွက်သည့် စာလုံးကို ဖြည့်ပါ။', '["は", "わ", "を", "へ"]'::jsonb, 'は', 'Topic ဝိဘတ်ကို わ ဖြင့် မရေးဘဲ は ဖြင့် ရေးပြီး ''wa'' ဟု ဖတ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('087629dd-2fba-562c-9332-ee023cc237f1', '067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', 9, 'fill_in_blank', 'grammar', 'particle_pronunciation_o',
  'ほん ___ よみます。', 'Object ဝိဘတ်အဖြစ် သုံးသောအခါ ''o'' ဟု အသံထွက်သည့် စာလုံးကို ဖြည့်ပါ။', '["を", "お", "は", "へ"]'::jsonb, 'を', 'Object ဝိဘတ်ကို お ဖြင့် မရေးဘဲ を ဖြင့် ရေးပြီး ''o'' ဟု ဖတ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0c85efc9-8329-5ba6-9123-cd1a2f6c5d83', '067f3bcb-9d16-52d1-8b8f-7d93ab52be6a', 10, 'fill_in_blank', 'grammar', 'particle_pronunciation_e',
  'にほん ___ いきます。', 'ဦးတည်ရာ ဝိဘတ်အဖြစ် သုံးသောအခါ ''e'' ဟု အသံထွက်သည့် စာလုံးကို ဖြည့်ပါ။', '["へ", "え", "は", "を"]'::jsonb, 'へ', 'ဦးတည်ရာ ဝိဘတ်ကို え ဖြင့် မရေးဘဲ へ ဖြင့် ရေးပြီး ''e'' ဟု ဖတ်ရသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('2b1a0312-02a6-5d59-9743-bd90efefd9ff', '0b4e99b1-bac8-57e4-8b46-2dfdc0c3e598', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6162efd8-4e4e-541e-90a5-7c9198522b4d', '2b1a0312-02a6-5d59-9743-bd90efefd9ff', 1, 'multiple_choice', 'vocab', 'katakana_vowels',
  'ア・イ・ウ・エ・オ', 'အောက်ပါတို့အနက် ''e'' ဟု ဖတ်သော ခတခန စာလုံးကို ရွေးပါ။', '["エ", "ア", "イ", "オ"]'::jsonb, 'エ', 'ア=a၊ イ=i၊ ウ=u၊ エ=e၊ オ=o ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('488c94bf-d0d6-5854-ae8d-c003ed89bbf9', '2b1a0312-02a6-5d59-9743-bd90efefd9ff', 2, 'multiple_choice', 'vocab', 'katakana_shi_tsu',
  'シ နှင့် ツ', 'အောက်ပါတို့အနက် ''shi'' ဟု ဖတ်သော ခတခန စာလုံးကို ရွေးပါ။', '["シ", "ツ", "ソ", "ン"]'::jsonb, 'シ', 'シ (shi) သည် အစက်နှစ်စက် ဒေါင်လိုက်စီပြီး အောက်မှအပေါ်သို့ ဆွဲသည်။ ツ (tsu) သည် ဘေးတိုက်စီပြီး အပေါ်မှအောက်သို့ ဆွဲသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0c2c952b-74fb-5e85-aef8-da50e7fa545a', '2b1a0312-02a6-5d59-9743-bd90efefd9ff', 3, 'multiple_choice', 'vocab', 'katakana_so_n',
  'ソ နှင့် ン', 'အောက်ပါတို့အနက် ''n'' ဟု ဖတ်သော ခတခန စာလုံးကို ရွေးပါ။', '["ン", "ソ", "シ", "ツ"]'::jsonb, 'ン', 'ン (n) သည် အောက်မှအပေါ်သို့ ဆွဲပြီး ソ (so) သည် အပေါ်မှအောက်သို့ ဆွဲသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a45f7b48-e53c-5b0b-8e9a-6189270c05b9', '2b1a0312-02a6-5d59-9743-bd90efefd9ff', 4, 'multiple_choice', 'vocab', 'katakana_myanmar',
  'ミャンマー', 'အောက်ပါ ခတခန စကားလုံး၏ ဖတ်နည်းကို ရွေးပါ။', '["myanmaa", "myanma", "miyama", "mayanma"]'::jsonb, 'myanmaa', 'ミャ(mya) + ン(n) + マ(ma) + ー(အသံရှည်) = myanmaa (မြန်မာ) ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('dfd8489d-df5e-5a97-821d-97c174ff41e1', '2b1a0312-02a6-5d59-9743-bd90efefd9ff', 5, 'multiple_choice', 'vocab', 'katakana_coffee',
  'コーヒー', 'အောက်ပါ ခတခန စကားလုံး၏ အဓိပ္ပာယ်ကို ရွေးပါ။', '["ကော်ဖီ", "ချော့ကလက်", "ကင်မရာ", "ကွန်ပျူတာ"]'::jsonb, 'ကော်ဖီ', 'コーヒー (koohii) သည် ကော်ဖီ ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0b415b1c-1698-5a20-ab41-a467a570a33c', '2b1a0312-02a6-5d59-9743-bd90efefd9ff', 6, 'multiple_choice', 'vocab', 'katakana_camera',
  'カメラ', 'အောက်ပါ ခတခန စကားလုံး၏ ဖတ်နည်းကို ရွေးပါ။', '["kamera", "karime", "makera", "kamero"]'::jsonb, 'kamera', 'カ(ka) + メ(me) + ラ(ra) = kamera (ကင်မရာ) ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1fec01d2-0812-5892-b673-41c2f4b43fa2', '2b1a0312-02a6-5d59-9743-bd90efefd9ff', 7, 'multiple_choice', 'vocab', 'katakana_notebook',
  'ノート', 'အောက်ပါ ခတခန စကားလုံး၏ အဓိပ္ပာယ်ကို ရွေးပါ။', '["မှတ်စုစာအုပ်", "ဘောပင်", "ကား", "ရေဒီယို"]'::jsonb, 'မှတ်စုစာအုပ်', 'ノート (nooto) သည် မှတ်စုစာအုပ် ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('189ecd3e-afcf-5955-96c2-639ebb56390f', '2b1a0312-02a6-5d59-9743-bd90efefd9ff', 8, 'multiple_choice', 'vocab', 'katakana_tv',
  'テレビ', 'အောက်ပါ ခတခန စကားလုံး၏ ဖတ်နည်းကို ရွေးပါ။', '["terebi", "teberi", "rebi", "terefu"]'::jsonb, 'terebi', 'テ(te) + レ(re) + ビ(bi) = terebi (တီဗီ) ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8895d156-6566-5916-96c0-6f9f9740eb8a', '2b1a0312-02a6-5d59-9743-bd90efefd9ff', 9, 'multiple_choice', 'vocab', 'katakana_ballpoint',
  'ボールペン', 'ခတခန စကားလုံးတွင် ပါဝင်သော မျဉ်းတို (ー) ၏ လုပ်ဆောင်ချက်မှာ ဘာလဲ။', '["ရှေ့သရကို အသံရှည်ဆွဲပေးသည်", "အသံရပ်ပေးသည်", "အသံပြင်းပြောင်းပေးသည်", "စာကြောင်းအဆုံးသတ်သည်"]'::jsonb, 'ရှေ့သရကို အသံရှည်ဆွဲပေးသည်', 'ခတခနတွင် ー သည် ရှေ့သရကို အသံရှည်ဆွဲရန် သုံးသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d95bd782-5174-5f63-80ed-37c7bf2f8949', '2b1a0312-02a6-5d59-9743-bd90efefd9ff', 10, 'multiple_choice', 'vocab', 'katakana_thailand',
  'タイ', 'အောက်ပါ ခတခန စကားလုံးသည် မည်သည့်နိုင်ငံ ဖြစ်သနည်း။', '["ထိုင်း", "အိန္ဒိယ", "ဂျာမနီ", "အမေရိက"]'::jsonb, 'ထိုင်း', 'タ(ta) + イ(i) = tai (ထိုင်းနိုင်ငံ) ဖြစ်သည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('d6544c97-cfa7-5071-aedc-3e099f1e8aff', '0b4e99b1-bac8-57e4-8b46-2dfdc0c3e598', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d1c65a7f-f40b-5fe6-a9bd-7ce332f39042', 'd6544c97-cfa7-5071-aedc-3e099f1e8aff', 1, 'listening', 'listening', 'hiragana_long_vowel',
  'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော စကားလုံးကို ရွေးပါ။', 'အသံဖိုင်တွင် ပြောသွားသော စကားလုံးမှာ ဘာလဲ။', '["おばあさん (အဘွား)", "おばさん (အဒေါ်)", "おじさん (ဦးလေး)", "おねえさん (အစ်မ)"]'::jsonb, 'おばあさん (အဘွား)', 'အသံရှည် あ ပါသော おばあさん (obaa-san) ဟု ဖတ်သွားသည်။', 'u00_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('136ab6d4-53ae-5def-8f40-fd431daa3d38', 'd6544c97-cfa7-5071-aedc-3e099f1e8aff', 2, 'listening', 'listening', 'hiragana_sokuon',
  'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော စကားလုံးကို ရွေးပါ။', 'အသံဖိုင်တွင် ပြောသွားသော စကားလုံးမှာ ဘာလဲ။', '["きって (တံဆိပ်ခေါင်း)", "きて (လာပါ)", "きいて (နားထောင်ပါ)", "きく (နားထောင်သည်)"]'::jsonb, 'きって (တံဆိပ်ခေါင်း)', 'っ ပါ၍ ခဏရပ်ပြီး kitte ဟု ဖတ်သွားသည်။', 'u00_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('049aeaa4-862e-5ca8-869d-94a60c1f6cde', 'd6544c97-cfa7-5071-aedc-3e099f1e8aff', 3, 'listening', 'listening', 'hiragana_dakuten',
  'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော စကားလုံးကို ရွေးပါ။', 'အသံဖိုင်တွင် ပြောသွားသော စကားလုံးမှာ ဘာလဲ။', '["がくせい", "かくせい", "ざくせい", "ばくせい"]'::jsonb, 'がくせい', 'が (ga) အသံပြင်းဖြင့် がくせい (ကျောင်းသား) ဟု ဖတ်သွားသည်။', 'u00_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8bea75d7-7a17-5044-9bf4-7a28995ee48c', 'd6544c97-cfa7-5071-aedc-3e099f1e8aff', 4, 'listening', 'listening', 'hiragana_yoon',
  'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော စကားလုံးကို ရွေးပါ။', 'အသံဖိုင်တွင် ပြောသွားသော စကားလုံးမှာ ဘာလဲ။', '["びょういん (ဆေးရုံ)", "びよういん (အလှပြင်ဆိုင်)", "きょうし (ဆရာ)", "かいしゃ (ကုမ္ပဏီ)"]'::jsonb, 'びょういん (ဆေးရုံ)', 'ぴょ/びょ ပေါင်းစပ်သံဖြင့် びょういん (byouin = ဆေးရုံ) ဟု ဖတ်သွားသည်။', 'u00_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c5c16eb4-1173-5035-9864-72298ad29b25', 'd6544c97-cfa7-5071-aedc-3e099f1e8aff', 5, 'listening', 'listening', 'katakana_myanmar',
  'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော စကားလုံးကို ရွေးပါ။', 'အသံဖိုင်တွင် ပြောသွားသော နိုင်ငံအမည်မှာ ဘာလဲ။', '["ミャンマー", "インド", "タイ", "ドイツ"]'::jsonb, 'ミャンマー', 'ミャンマー (Myanmaa) ဟု ဖတ်သွားသည်။', 'u00_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e3156810-6685-5cc5-8207-329e8660beca', 'd6544c97-cfa7-5071-aedc-3e099f1e8aff', 6, 'listening', 'listening', 'katakana_coffee',
  'အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော စကားလုံးကို ရွေးပါ။', 'အသံဖိုင်တွင် ပြောသွားသော စကားလုံးမှာ ဘာလဲ။', '["コーヒー", "カメラ", "テレビ", "ノート"]'::jsonb, 'コーヒー', 'コーヒー (koohii) ဟု ဖတ်သွားသည်။', 'u00_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;