-- Idempotent seed generated from batch10
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('0df6144c-20c3-5faf-80e3-0535fe5ad698', 'N5', 19, '第19課：た形・経験と変化', 'သင်ခန်းစာ ၁၉ - た-ပုံစံ၊ အတွေ့အကြုံ၊ နမူနာလုပ်ဆောင်ချက်နှင့် ပြောင်းလဲမှု', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('eb9b08a0-034b-52c1-a117-a620b6b35357', '0df6144c-20c3-5faf-80e3-0535fe5ad698', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u19_c01", "card_type": "grammar", "title_ja": "Verb た-Form (အတိတ်ပုံစံ)", "title_my": "ကြိယာ た-ပုံစံ ပြောင်းလဲနည်း (အုပ်စု ၁၊ ၂၊ ၃)", "grammar_pattern": "て → た / で → だ (書いて→書いた・飲んで→飲んだ・行って→行った)", "grammar_tag": "verb_ta_form_conjugation", "body_my": "သင်ခန်းစာ ၁၄ တွင် သင်ယူခဲ့သော て-ပုံစံ စည်းမျဉ်းအတိုင်း て နေရာတွင် た၊ で နေရာတွင် だ ကို အစားထိုးရုံဖြင့် た-ပုံစံ (ရိုးရိုးအတိတ်ပုံစံ) ကို ရရှိသည်။ ဥပမာ - 書きます → 書いて → 書いた၊ 飲みます → 飲んで → 飲んだ၊ 食べます → 食べて → 食べた၊ 来ます → 来た၊ します → した။", "examples": [{"ja": "書(か)いて → 書(か)いた / 飲(の)んで → 飲(の)んだ", "my": "ရေးခဲ့သည် / သောက်ခဲ့သည်"}, {"ja": "行(い)って → 行(い)った / 来(き)て → 来(き)た", "my": "သွားခဲ့သည် / လာခဲ့သည်"}]}, {"id": "u19_c02", "card_type": "grammar", "title_ja": "Vた ことが あります", "title_my": "အတွေ့အကြုံဖော်ပြခြင်း (〜たことが あります)", "grammar_pattern": "Vた-form + ことが あります / ありません", "grammar_tag": "past_experience_ta_koto_ga_arimasu", "body_my": "ဘဝတစ်လျှောက်တွင် တစ်ကြိမ်တစ်ခါ ပြုလုပ်ဖူးသော အတွေ့အကြုံရှိကြောင်း ပြောလိုလျှင်「Vた ことが あります」ကို သုံးရသည်။ မလုပ်ဖူးကြောင်း ငြင်းဆိုလျှင်「Vた ことが ありません」ဟု သုံးပြီး「တစ်ကြိမ်မျှ မ〜ဖူးပါ」ဟု အလေးပေးလိုလျှင်「一度も 〜たことが ありません」ဟု ပြောရသည်။", "examples": [{"ja": "わたしは 富士山(ふじさん)に 登(のぼ)ったことが あります。", "my": "ကျွန်တော် ဖူဂျီတောင်ကို တက်ဖူးပါသည်။"}, {"ja": "一度(いちど)も 相撲(すもう)を 見(み)たことが ありません。", "my": "တစ်ကြိမ်မျှ ဆူမိုနပန်းပွဲကို မကြည့်ဖူးပါ။"}]}, {"id": "u19_c03", "card_type": "grammar", "title_ja": "V1たり、V2たり します", "title_my": "လုပ်ဆောင်ချက်နမူနာပြ (〜たり〜たり します)", "grammar_pattern": "V1た-form + り、V2た-form + り します / しました", "grammar_tag": "representative_actions_tari_tari_shimasu", "body_my": "လုပ်ဆောင်ချက်များစွာထဲမှ ဥပမာ ၂ ခု သို့မဟုတ် ၃ ခုကို ကောက်နုတ်ဖော်ပြလိုလျှင်「V1たり、V2たり します」ကို သုံးသည်။「〜て、〜て」ကဲ့သို့ အချိန်အစဉ်လိုက် ဖြစ်ရန် မလိုဘဲ ဝါကျ၏ ကာလကို နောက်ဆုံး します (しました / したいです) ကသာ ဆုံးဖြတ်ပေးသည်။", "examples": [{"ja": "日曜日(にちようび)は 本(ほん)を 読(よ)んだり、映画(えいが)を 見(み)たり します。", "my": "တနင်္ဂနွေနေ့မှာ စာအုပ်ဖတ်တာတို့ ရုပ်ရှင်ကြည့်တာတို့ လုပ်ပါတယ်။"}, {"ja": "きのうは 掃除(そうじ)したり、洗濯(せんたく)したり しました。", "my": "မနေ့က သန့်ရှင်းရေးလုပ်တာတို့ အဝတ်လျှော်တာတို့ လုပ်ခဲ့ပါတယ်။"}]}, {"id": "u19_c04", "card_type": "grammar", "title_ja": "い-Adj く / な-Adj に / Noun に なります", "title_my": "အခြေအနေပြောင်းလဲလာခြင်း (〜なります)", "grammar_pattern": "い-Adj(〜い→〜く) / な-Adj に / Noun に なります", "grammar_tag": "change_of_state_narimasu", "body_my": "အခြေအနေ သို့မဟုတ် အရည်အသွေးတစ်ခု ပြောင်းလဲလာကြောင်း「〜ဖြစ်လာသည်」ဟု ပြောလိုလျှင် い-နာမဝိသေသနကို 〜く (寒くなります)၊ な-နာမဝိသေသနနှင့် နာမ်ကို 〜に (元気になります, 25歳になります) ဟု ပြောင်းပြီး なります နှင့် တွဲရသည်။", "examples": [{"ja": "だんだん 寒(さむ)く なりました。", "my": "တဖြည်းဖြည်းချင်း အေးလာပါပြီ။"}, {"ja": "もうすぐ 春(はる)に なります。", "my": "မကြာခင် နွေဦးရာသီ ဖြစ်လာတော့မယ်။"}]}, {"id": "u19_c05", "card_type": "vocab", "title_ja": "山に 登ります・ホテルに 泊まります", "title_my": "တောင်တက်ခြင်းနှင့် ဟိုတယ်တည်းခိုခြင်း ဝိဘတ် に", "grammar_pattern": "山(やま)に 登(のぼ)ります / ホテルに 泊(と)まります", "grammar_tag": "particle_ni_climb_stay", "body_my": "တောင်တက်သည် (登ります) နှင့် ဟိုတယ်/အိမ်တွင် တည်းခိုသည် (泊まります) တို့သည် ရောက်ရှိတည်နေရာကို ဝိဘတ် に ဖြင့် တွဲသုံးရသည်။", "examples": [{"ja": "京都(きょうと)の ホテルに 泊(と)まりました。", "my": "ကျိုတိုက ဟိုတယ်မှာ တည်းခိုခဲ့ပါသည်။"}]}, {"id": "u19_c06", "card_type": "culture", "title_ja": "そうですね・おかげさまで", "title_my": "သဘောတူညီမှု「そうですね」နှင့်「おかげさまで」", "grammar_pattern": "そうですね / おかげさまで 元気(げんき)に なりました", "grammar_tag": "interjection_sou_desu_ne_agreement", "body_my": "တစ်ဖက်လူပြောသော စကားကို ထောက်ခံသဘောတူလျှင်「そうですね」(ဟုတ်ပါတယ်နော်) ဟု ဖြေနိုင်သည်။ နေမကောင်းဖြစ်ရာမှ သက်သာလာသလားဟု အမေးခံရလျှင် ကျေးဇူးတင်စွာဖြင့်「おかげさまで」(ကျေးဇူးတော်ကြောင့်ပါ / နေကောင်းလာပါပြီ) ဟု ပြန်ဖြေလေ့ရှိသည်။", "examples": [{"ja": "だんだん 暖(あたた)かく なりましたね。― ええ、そうですね。", "my": "တဖြည်းဖြည်း နွေးလာပြီနော်။ ― ဟုတ်ပါတယ်နော်။"}, {"ja": "おかげさまで、調子(ちょうし)が よく なりました。", "my": "ကျေးဇူးတော်ကြောင့် အခြေအနေကောင်းလာပါပြီ။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4a7b18d3-6abc-5d48-86c6-56c26de306e6', 'eb9b08a0-034b-52c1-a117-a620b6b35357', 1, 'multiple_choice', 'vocab', 'l19_vocab_noboru_tomaru',
  '「登ります」と「泊まります」の意味の組み合わせはどれですか。', '「登ります（のぼります）」 နှင့် 「泊まります（とまります）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["တောင်တက်သည်・တည်းခိုသည်", "သန့်ရှင်းရေးလုပ်သည်・အဝတ်လျှော်သည်", "လေ့ကျင့်သည်・ဖြစ်လာသည်", "သန်မာသည်・အားနည်းသည်"]'::jsonb, 'တောင်တက်သည်・တည်းခိုသည်', '「登ります」(のぼります) သည်「တောင်တက်သည်」ဖြစ်ပြီး「泊まります」(とまります) သည် ဟိုတယ်စသည်၌「တည်းခိုသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('51c9d7f7-904a-506b-8e5a-c5d37bedd92f', 'eb9b08a0-034b-52c1-a117-a620b6b35357', 2, 'multiple_choice', 'vocab', 'l19_vocab_souji_sentaku',
  '「掃除します」と「洗濯します」の意味の組み合わせはどれですか。', '「掃除します」 နှင့် 「洗濯します」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["သန့်ရှင်းရေးလုပ်သည်・အဝတ်လျှော်သည်", "လေ့ကျင့်သည်・တည်းခိုသည်", "တောင်တက်သည်・ဖြစ်လာသည်", "ကိတ်မုန့်・ဝိတ်လျှော့ခြင်း"]'::jsonb, 'သန့်ရှင်းရေးလုပ်သည်・အဝတ်လျှော်သည်', '「掃除します」(そうじします) သည်「သန့်ရှင်းရေးလုပ်သည်」ဖြစ်ပြီး「洗濯します」(せんたくします) သည်「အဝတ်လျှော်သည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('670f8685-addf-53c2-9541-f05f6afbd47a', 'eb9b08a0-034b-52c1-a117-a620b6b35357', 3, 'multiple_choice', 'vocab', 'l19_vocab_tsuyoi_yowai',
  '「強い」と「弱い」の意味の組み合わせはどれですか。', '「強い（つよい）」 နှင့် 「弱い（よわい）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["သန်မာသော・အားနည်းသော", "အိပ်ချင်သော・မဖြစ်နိုင်သော", "တဖြည်းဖြည်း・မကြာခင်", "အခြေအနေကောင်းသော・ဆိုးသော"]'::jsonb, 'သန်မာသော・အားနည်းသော', '「強い」သည်「သန်မာသော・အားကောင်းသော」ဖြစ်ပြီး「弱い」သည်「အားနည်းသော」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f126314b-c660-5c8d-b73a-7b6b8a117149', 'eb9b08a0-034b-52c1-a117-a620b6b35357', 4, 'multiple_choice', 'vocab', 'l19_vocab_choushi',
  '「調子がいい」の意味はどれですか。', '「調子がいい（ちょうしがいい）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["အခြေအနေကောင်းသော・ကျန်းမာရေးကောင်းသော", "အိပ်ချင်သော", "အလွန်အကျွံဖြစ်သော", "အားနည်းသော"]'::jsonb, 'အခြေအနေကောင်းသော・ကျန်းမာရေးကောင်းသော', '「調子がいい」သည် ခန္ဓာကိုယ် သို့မဟုတ် စက်ပစ္စည်း「အခြေအနေကောင်းသော」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f4db667c-d482-5d7c-8745-c35be664a04a', 'eb9b08a0-034b-52c1-a117-a620b6b35357', 5, 'multiple_choice', 'vocab', 'l19_vocab_ichido_nankaimo',
  '「一度」と「何回も」の意味の組み合わせはどれですか。', '「一度（いちど）」 နှင့် 「何回も（なんかいも）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["တစ်ကြိမ်・အကြိမ်ပေါင်းများစွာ", "တဖြည်းဖြည်း・မကြာခင်", "အမှန်တော့・သို့သော်လည်း", "ကျေးဇူးတော်ကြောင့်・ချီးယားစ်"]'::jsonb, 'တစ်ကြိမ်・အကြိမ်ပေါင်းများစွာ', '「一度」သည်「တစ်ကြိမ်」ဖြစ်ပြီး「何回も」သည်「အကြိမ်ပေါင်းများစွာ」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ee4b88a1-e8c8-5691-8802-e9bbde2ce54b', 'eb9b08a0-034b-52c1-a117-a620b6b35357', 6, 'multiple_choice', 'vocab', 'l19_vocab_dandan_mousugu',
  '「だんだん」と「もうすぐ」の意味の組み合わせはどれですか。', '「だんだん」 နှင့် 「もうすぐ」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["တဖြည်းဖြည်းချင်း・မကြာခင်", "အမှန်တော့・သို့သော်လည်း", "တစ်ကြိမ်・အကြိမ်ပေါင်းများစွာ", "အိပ်ချင်သော・သန်မာသော"]'::jsonb, 'တဖြည်းဖြည်းချင်း・မကြာခင်', '「だんだん」သည်「တဖြည်းဖြည်းချင်း」ဖြစ်ပြီး「もうすぐ」သည်「မကြာခင်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('59919ebf-1d05-57af-b33b-d544fa300f05', 'eb9b08a0-034b-52c1-a117-a620b6b35357', 7, 'multiple_choice', 'vocab', 'l19_kanji_renshuu',
  '「練習します」の読み方と意味はどれですか。', '「練習します」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["れんしゅうします (လေ့ကျင့်သည်)", "せんたくします (အဝတ်လျှော်သည်)", "そうじします (သန့်ရှင်းရေးလုပ်သည်)", "けんがくします (လေ့လာရေးထွက်သည်)"]'::jsonb, 'れんしゅうします (လေ့ကျင့်သည်)', '「練習します」ကို「れんしゅうします」(လေ့ကျင့်သည်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('629a0c5c-1dea-57cf-96c5-05b80e949555', 'eb9b08a0-034b-52c1-a117-a620b6b35357', 8, 'multiple_choice', 'vocab', 'l19_vocab_kanpai_okagesama',
  '「おかげさまで」を使う場面はどれですか。', '「おかげさまで」 ကို မည်သည့်အခါတွင် သုံးသနည်း။', '["နေကောင်းလာကြောင်း・အဆင်ပြေကြောင်း ကျေးဇူးတင်ပြန်ဖြေသည့်အခါ", "အရက်・အချိုရည် သောက်ရင်း ဆုတောင်းသည့်အခါ", "တောင်တက်သည့်အခါ", "ဝိတ်လျှော့သည့်အခါ"]'::jsonb, 'နေကောင်းလာကြောင်း・အဆင်ပြေကြောင်း ကျေးဇူးတင်ပြန်ဖြေသည့်အခါ', '「おかげさまで」သည် တစ်ဖက်လူ၏ ဂရုစိုက်မေးမြန်းမှုကို「ကျေးဇူးတော်ကြောင့်ပါ (ကောင်းပါတယ်)」ဟု ပြန်ဖြေသည့်စကား ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('022d2dbb-335a-55f0-a37a-4267e570753e', 'eb9b08a0-034b-52c1-a117-a620b6b35357', 9, 'kanji_draw', 'vocab', 'l19_kanji_tsuyoi',
  '「つよ（い）」（သန်မာသော）の漢字「強」を書いてください。', '「強」(သန်မာသော) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '強', '「強」သည် 弓 (လေး) နှင့် 虫 တို့ပေါင်းစပ်ထားပြီး ၁၁ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3cf19f9a-5374-5940-a790-3b25ac63e16a', 'eb9b08a0-034b-52c1-a117-a620b6b35357', 10, 'kanji_draw', 'vocab', 'l19_kanji_yowai',
  '「よわ（い）」（အားနည်းသော）の漢字「弱」を書いてください。', '「弱」(အားနည်းသော) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '弱', '「弱」သည် 弓 နှစ်ခုယှဉ်တွဲပုံစံဖြစ်ပြီး ၁၀ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('ae998343-6ea7-5434-953d-c61a870805ee', '0df6144c-20c3-5faf-80e3-0535fe5ad698', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('98c8f8c4-9119-542d-b695-60615d406f28', 'ae998343-6ea7-5434-953d-c61a870805ee', 1, 'multiple_choice', 'grammar', 'l19_ta_form',
  '「書きます」「飲みます」「行きます」の　た形は　どれですか。', '「書きます」「飲みます」「行きます」 တို့၏ た-ပုံစံ မှန်ကန်သော အတွဲကို ရွေးပါ။', '["書いた・飲んだ・行った", "書きた・飲みた・行きた", "書いだ・飲いた・行だ", "書いて・飲んで・行って"]'::jsonb, '書いた・飲んだ・行った', 'て-ပုံစံရှိ「て」ကို「た」သို့လည်းကောင်း「で」ကို「だ」သို့လည်းကောင်း ပြောင်းရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ebda4a23-c887-5480-961f-c672c3c68557', 'ae998343-6ea7-5434-953d-c61a870805ee', 2, 'multiple_choice', 'grammar', 'l19_ta_koto_ga_arimasu',
  'わたしは　日本へ　（　　　）ことが　あります。（行く）', '「ကျွန်တော် ဂျပန်သို့ သွားဖူးပါသည်」ဟု အတွေ့အကြုံကို ပြောလိုလျှင် ရွေးပါ။', '["行った", "行く", "行って", "行きます"]'::jsonb, '行った', 'အတွေ့အကြုံပြောရာတွင်「Vた-form + ことが あります」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2a52efd7-83dc-5f3f-b16a-4910f1fb1d25', 'ae998343-6ea7-5434-953d-c61a870805ee', 3, 'multiple_choice', 'grammar', 'l19_ichido_mo',
  '「相撲を　見たことが　ありますか。」―「いいえ、一度も　（　　　）。」', '「ဆူမိုနပန်း ကြည့်ဖူးပါသလား」―「ဟင့်အင်း တစ်ကြိမ်မျှ မကြည့်ဖူးပါ」ဟု ဖြေလိုလျှင် ရွေးပါ။', '["見たことが　ありません", "見ることが　ありません", "見ないことが　あります", "見ませんでした"]'::jsonb, '見たことが　ありません', '「一度も + Vた ことが ありません」သည်「တစ်ကြိမ်မျှ မ〜ဖူးပါ」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d9111151-febe-5880-b03f-07f5cf8d5478', 'ae998343-6ea7-5434-953d-c61a870805ee', 4, 'multiple_choice', 'grammar', 'l19_tari_tari',
  '日曜日は　掃除（　　　）、テレビを　（　　　）　します。', '「တနင်္ဂနွေနေ့မှာ သန့်ရှင်းရေးလုပ်တာတို့ တီဗီကြည့်တာတို့ လုပ်ပါတယ်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["したり・見たり", "して・見て", "した・見た", "する・見る"]'::jsonb, 'したり・見たり', 'နမူနာလုပ်ဆောင်ချက်များကို「V1たり、V2たり します」ဖြင့် ဖော်ပြရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('23547f90-262f-5db5-9c7d-dfbcad3127eb', 'ae998343-6ea7-5434-953d-c61a870805ee', 5, 'multiple_choice', 'grammar', 'l19_tari_tense',
  'きのうは　友達と　買い物を　したり、映画を　見たり　（　　　）。', '「မနေ့က သူငယ်ချင်းနှင့် ဈေးဝယ်တာတို့ ရုပ်ရှင်ကြည့်တာတို့ လုပ်ခဲ့ပါသည်」ဟု အတိတ်ကာလကို ပြောလိုလျှင် ရွေးပါ။', '["しました", "します", "した", "して"]'::jsonb, 'しました', '「〜たり〜たり」နောက်ရှိ「します」ကို ဝါကျကာလအလိုက်「しました」ဟု ပြောင်းရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('61561bc8-4dc9-5963-88cc-baf6121d7265', 'ae998343-6ea7-5434-953d-c61a870805ee', 6, 'fill_in_blank', 'grammar', 'l19_i_adj_narimasu',
  '１１月に　なって、だんだん　（　　　）　なりました。（寒い）', '「နိုဝင်ဘာလရောက်ပြီး တဖြည်းဖြည်း အေးလာပါပြီ」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["寒く", "寒いに", "寒い", "寒くて"]'::jsonb, '寒く', 'い-နာမဝိသေသန (寒い) ကို「なります」နှင့် တွဲလျှင်「〜く なります」(寒く) ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3e7d204e-ae54-54bb-bf57-ec04e28ddd6b', 'ae998343-6ea7-5434-953d-c61a870805ee', 7, 'multiple_choice', 'grammar', 'l19_na_adj_narimasu',
  '薬を　飲みましたから、もう　（　　　）　なりました。（元気だ）', '「ဆေးသောက်ခဲ့သောကြောင့် အခု နေကောင်း(ကျန်းမာ)လာပါပြီ」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["元気に", "元気く", "元気で", "元気だ"]'::jsonb, '元気に', 'な-နာမဝိသေသန (元気だ) ကို「なります」နှင့် တွဲလျှင်「元気に なります」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('33fb415f-620e-5cfc-b6b1-a1722b1df73e', 'ae998343-6ea7-5434-953d-c61a870805ee', 8, 'multiple_choice', 'grammar', 'l19_noun_narimasu',
  '息子は　来月　１０歳（　　　）　なります。', '「သားလေးက နောက်လဆို ၁၀ နှစ် ဖြစ်လာ(ပြည့်)တော့မယ်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["に", "く", "で", "を"]'::jsonb, 'に', 'နာမ် (１０歳) နောက်တွင်「に なります」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c6add727-8653-5ca8-b63e-342b0f0defa1', 'ae998343-6ea7-5434-953d-c61a870805ee', 9, 'multiple_choice', 'grammar', 'l19_particle_ni_climb_stay',
  '「富士山（　　　）　登ります。」と「ホテル（　　　）　泊まります。」の正しい組み合わせはどれですか。', '「ဖူဂျီတောင် တက်သည်」နှင့်「ဟိုတယ်မှာ တည်းခိုသည်」အတွက် မှန်ကန်သော ဝိဘတ်အတွဲကို ရွေးပါ။', '["に・に", "を・で", "へ・を", "で・に"]'::jsonb, 'に・に', '「登ります」နှင့်「泊まります」နှစ်ခုလုံးသည် ဝိဘတ်「に」ကို ယူပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('59ee4fea-0ff5-517f-9df5-2863b9d40d1f', 'ae998343-6ea7-5434-953d-c61a870805ee', 10, 'multiple_choice', 'grammar', 'l19_experience_vs_past',
  '「去年　京都へ　行ったことが　あります。」が　不自然な　理由は　どれですか。', '「去年 京都へ 行ったことが あります」ဟု ပြောလျှင် သဘာဝမကျရသည့် အကြောင်းရင်းမှာ အဘယ်နည်း။', '["တိကျသော အတိတ်အချိန် (去年) ပါလျှင်「行きました」ဟုသာ သုံးရသောကြောင့်", "「京都」နောက်တွင်「へ」မသုံးရသောကြောင့်", "「あります」အစား「います」သုံးရသောကြောင့်", "「行った」အစား「行く」သုံးရသောကြောင့်"]'::jsonb, 'တိကျသော အတိတ်အချိန် (去年) ပါလျှင်「行きました」ဟုသာ သုံးရသောကြောင့်', 'တိကျသော အတိတ်အချိန် (去年・きのう) ပါလျှင်「〜たことが あります」မသုံးဘဲ ရိုးရိုးအတိတ်「〜ました」ကိုသာ သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('5225c40e-e7b4-5da0-bbd7-6589bf1b83b0', '0df6144c-20c3-5faf-80e3-0535fe5ad698', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c2019df3-81ed-59c4-bf03-ef1c9af94644', '5225c40e-e7b4-5da0-bbd7-6589bf1b83b0', 1, 'sentence_reorder', 'grammar', 'l19_ta_koto_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော် မြင်းစီးဖူးပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "馬に", "乗ったことが", "あります"]'::jsonb, 'わたしは 馬に 乗ったことが あります', '「わたしは」+「馬に」+「乗ったことが」+「あります」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c90b32d5-7fbe-504e-86b0-31b4b542dd22', '5225c40e-e7b4-5da0-bbd7-6589bf1b83b0', 2, 'sentence_reorder', 'grammar', 'l19_tari_order',
  '次の言葉を正しく並べて文を作ってください。', '「တနင်္ဂနွေနေ့မှာ တင်းနစ်ကစားတာတို့ ရုပ်ရှင်ကြည့်တာတို့ လုပ်ပါတယ်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["日曜日は", "テニスをしたり", "映画を見たり", "します"]'::jsonb, '日曜日は テニスをしたり 映画を見たり します', '「日曜日は」+「テニスをしたり」+「映画を見たり」+「します」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('84ecba4e-eeab-50c5-aa87-603786c2aa8c', '5225c40e-e7b4-5da0-bbd7-6589bf1b83b0', 3, 'sentence_reorder', 'grammar', 'l19_narimasu_adj_order',
  '次の言葉を正しく並べて文を作ってください。', '「တဖြည်းဖြည်းချင်း နွေးလာပါပြီ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["だんだん", "暖かく", "なりました"]'::jsonb, 'だんだん 暖かく なりました', '「だんだん」+「暖かく」+「なりました」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f2588103-7dff-556f-a109-b6ff71a71bcc', '5225c40e-e7b4-5da0-bbd7-6589bf1b83b0', 4, 'sentence_reorder', 'grammar', 'l19_narimasu_noun_order',
  '次の言葉を正しく並べて文を作ってください。', '「မကြာခင် နွေရာသီ ဖြစ်လာတော့မယ်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["もうすぐ", "夏に", "なります"]'::jsonb, 'もうすぐ 夏に なります', '「もうすぐ」+「夏に」+「なります」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('be364532-8842-576f-b851-c1fca8c205ae', '5225c40e-e7b4-5da0-bbd7-6589bf1b83b0', 5, 'sentence_reorder', 'grammar', 'l19_ichido_mo_order',
  '次の言葉を正しく並べて文を作ってください。', '「တစ်ကြိမ်မျှ ဆူမိုနပန်း မကြည့်ဖူးပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["一度も", "相撲を", "見たことが", "ありません"]'::jsonb, '一度も 相撲を 見たことが ありません', '「一度も」+「相撲を」+「見たことが」+「ありません」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f1d0b402-e07e-54ce-be41-1245b02a917e', '5225c40e-e7b4-5da0-bbd7-6589bf1b83b0', 6, 'multiple_choice', 'reading', 'l19_reading_weekend',
  '「先週の　日曜日、友達と　山に　登りました。頂上は　少し　寒かったですが、景色が　とても　きれいでした。そのあと、温泉の　ホテルに　泊まりました。」この人は　山に　登ったあと　何を　しましたか。', '「ပြီးခဲ့သည့် တနင်္ဂနွေနေ့က သူငယ်ချင်းနှင့် တောင်တက်ခဲ့သည်။ ထိပ်ဖျားက နည်းနည်းအေးသော်လည်း ရှုခင်းအလွန်လှသည်။ ထို့နောက် ရေပူစမ်းဟိုတယ်မှာ တည်းခိုခဲ့သည်」ဟု ရေးထားသည်။ တောင်တက်ပြီးနောက် ဘာလုပ်ခဲ့သနည်း။', '["ရေပူစမ်းဟိုတယ်မှာ တည်းခိုခဲ့သည်", "အိမ်ပြန်ခဲ့သည်", "အဝတ်လျှော်ခဲ့သည်", "ဂေါက်သီးရိုက်ခဲ့သည်"]'::jsonb, 'ရေပူစမ်းဟိုတယ်မှာ တည်းခိုခဲ့သည်', '「そのあと、温泉の ホテルに 泊まりました」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1a398203-531b-50c0-8187-35b7bb7aa939', '5225c40e-e7b4-5da0-bbd7-6589bf1b83b0', 7, 'multiple_choice', 'reading', 'l19_reading_diet',
  '「実は　先月から　ダイエットを　しています。毎日　散歩したり、甘い　物を　食べなかったり　していますが、なかなか　やせません。」この人は　ダイエットが　うまく　いっていますか。', '「အမှန်တော့ ပြီးခဲ့သည့်လမှစ၍ ဝိတ်လျှော့နေပါသည်။ နေ့တိုင်း လမ်းလျှောက်တာတို့ အချိုမစားတာတို့ လုပ်နေသော်လည်း တော်ရုံနှင့် မပိန်လာပါ」ဟု ရေးထားသည်။ ဝိတ်လျှော့ခြင်း အဆင်ပြေနေပါသလား။', '["တော်ရုံနှင့် မပိန်လာသေးပါ", "အလွန်ပိန်သွားပြီ", "မနေ့ကမှ စလုပ်သည်", "ကိတ်မုန့်များစွာ စားနေသည်"]'::jsonb, 'တော်ရုံနှင့် မပိန်လာသေးပါ', '「なかなか やせません」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('92af74a3-7495-54e3-9717-f6cbc989f762', '5225c40e-e7b4-5da0-bbd7-6589bf1b83b0', 8, 'multiple_choice', 'reading', 'l19_reading_tea',
  '「わたしは　日本へ　来てから、日本の　文化に　興味を　持ちました。お茶を　習ったり、着物を　着たり　したいです。」この人は　日本で　何を　したいですか。', '「ကျွန်တော် ဂျပန်သို့ ရောက်ပြီးနောက် ဂျပန်ယဉ်ကျေးမှုကို စိတ်ဝင်စားလာသည်။ လက်ဖက်ရည်ကြမ်းဖျော်နည်း သင်တာတို့ ကီမိုနို ဝတ်တာတို့ လုပ်ချင်သည်」ဟု ရေးထားသည်။ ဤသူ ဂျပန်မှာ ဘာလုပ်ချင်သနည်း။', '["လက်ဖက်ရည်ကြမ်းဖျော်နည်း သင်တာတို့ ကီမိုနို ဝတ်တာတို့ လုပ်ချင်သည်", "ပါချင်ကို ကစားချင်သည်", "တောင်တက်ချင်သည်", "အချိန်ပိုဆင်းချင်သည်"]'::jsonb, 'လက်ဖက်ရည်ကြမ်းဖျော်နည်း သင်တာတို့ ကီမိုနို ဝတ်တာတို့ လုပ်ချင်သည်', '「お茶を 習ったり、着物を 着たり したいです」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('be8ce3ea-95d0-5456-8aef-bb0e1a9de3c0', '0df6144c-20c3-5faf-80e3-0535fe5ad698', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e7e45582-7f44-5d0e-8eba-9ec115c7c00e', 'be8ce3ea-95d0-5456-8aef-bb0e1a9de3c0', 1, 'listening', 'listening', 'l19_listening_experience',
  '音声を聞いて、女の人は歌舞伎を見たことがありますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး ကာဘူကီပြဇာတ် ကြည့်ဖူးသလား ရွေးပါ။', '["တစ်ကြိမ်မျှ မကြည့်ဖူးပါ", "နှစ်ကြိမ် ကြည့်ဖူးသည်", "မနေ့က ကြည့်ခဲ့သည်", "နောက်အပတ် ကြည့်မည်"]'::jsonb, 'တစ်ကြိမ်မျှ မကြည့်ဖူးပါ', 'အသံဖိုင်တွင်「いいえ、一度も 見たことが ありません」ဟု ဖြေထားပါသည်။', 'u19_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1a74960d-5b19-5ff6-934f-d41bbdcd1ab8', 'be8ce3ea-95d0-5456-8aef-bb0e1a9de3c0', 2, 'listening', 'listening', 'l19_listening_tari',
  '音声を聞いて、男の人は休みの日に何をしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား အားလပ်ရက်မှာ ဘာလုပ်သလဲ ရွေးပါ။', '["သန့်ရှင်းရေးလုပ်တာတို့ အဝတ်လျှော်တာတို့ လုပ်သည်", "တောင်တက်သည်", "ဂေါက်သီးရိုက်သည်", "ဟိုတယ်မှာ တည်းခိုသည်"]'::jsonb, 'သန့်ရှင်းရေးလုပ်တာတို့ အဝတ်လျှော်တာတို့ လုပ်သည်', 'အသံဖိုင်တွင်「掃除したり、洗濯したり します」ဟု ပြောထားပါသည်။', 'u19_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e623e578-ba9e-5139-a70e-a68bcedbf903', 'be8ce3ea-95d0-5456-8aef-bb0e1a9de3c0', 3, 'listening', 'listening', 'l19_listening_narimasu',
  '音声を聞いて、田中さんの病気はどうなりましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး တနာကာစံ၏ နေမကောင်းမှု ဘယ်လိုဖြစ်သွားသလဲ ရွေးပါ။', '["ကျေးဇူးတော်ကြောင့် နေကောင်းလာပြီ", "ပိုဆိုးလာသည်", "မပြောင်းလဲသေးပါ", "ဆေးရုံတက်နေရသည်"]'::jsonb, 'ကျေးဇူးတော်ကြောင့် နေကောင်းလာပြီ', 'အသံဖိုင်တွင်「おかげさまで、元気に なりました」ဟု ဖြေထားပါသည်။', 'u19_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('25b02565-4fec-578e-9045-e067da569187', 'be8ce3ea-95d0-5456-8aef-bb0e1a9de3c0', 4, 'listening', 'listening', 'l19_listening_fuji',
  '音声を聞いて、二人は去年何をしましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နှစ်ဦးသား မနေ့နှစ်(မနှစ်)က ဘာလုပ်ခဲ့သလဲ ရွေးပါ။', '["ဖူဂျီတောင် တက်ခဲ့သည်", "ဆူမိုနပန်း ကြည့်ခဲ့သည်", "လက်ဖက်ရည်ကြမ်း သောက်ခဲ့သည်", "လေ့ကျင့်ခဲ့သည်"]'::jsonb, 'ဖူဂျီတောင် တက်ခဲ့သည်', 'အသံဖိုင်တွင်「去年の 夏、富士山に 登りました」ဟု ပြောထားပါသည်။', 'u19_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1af16969-2c94-52d1-b362-1d60032df37d', 'be8ce3ea-95d0-5456-8aef-bb0e1a9de3c0', 5, 'listening', 'listening', 'l19_listening_weather',
  '音声を聞いて、これから天気はどうなりますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နောက်ပိုင်း ရာသီဥတု ဘယ်လိုဖြစ်လာမလဲ ရွေးပါ။', '["တဖြည်းဖြည်း အေးလာမည်", "တဖြည်းဖြည်း ပူလာမည်", "မိုးရွာလာမည်", "နှင်းကျလာမည်"]'::jsonb, 'တဖြည်းဖြည်း အေးလာမည်', 'အသံဖိုင်တွင်「来月から だんだん 寒く なります」ဟု ပြောထားပါသည်။', 'u19_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d3a8879d-7b64-5d76-98d7-c5d4e74e756c', 'be8ce3ea-95d0-5456-8aef-bb0e1a9de3c0', 6, 'listening', 'listening', 'l19_listening_dream',
  '音声を聞いて、女の人は将来何になりたいですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး အနာဂတ်မှာ ဘာဖြစ်ချင်သလဲ ရွေးပါ။', '["ဆရာဝန် ဖြစ်ချင်သည်", "အင်ဂျင်နီယာ ဖြစ်ချင်သည်", "ဆရာမ ဖြစ်ချင်သည်", "စာရေးဆရာ ဖြစ်ချင်သည်"]'::jsonb, 'ဆရာဝန် ဖြစ်ချင်သည်', 'အသံဖိုင်တွင်「将来、医者に なりたいです」ဟု ပြောထားပါသည်။', 'u19_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('359f872e-741a-5cb4-ad0b-755c84854abb', 'N5', 20, '第20課：普通体と丁寧体', 'သင်ခန်းစာ ၂၀ - ရင်းနှီးသောပုံစံ (普通体) နှင့် ယဉ်ကျေးသောပုံစံ (丁寧体)', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('9d283591-85f4-5e39-bc85-aafa73bb5926', '359f872e-741a-5cb4-ad0b-755c84854abb', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u20_c01", "card_type": "grammar", "title_ja": "丁寧形 vs 普通形 (ကြိယာနှင့် い-နာမဝိသေသန)", "title_my": "ကြိယာနှင့် い-နာမဝိသေသန ရင်းနှီးသောပုံစံ (普通形)", "grammar_pattern": "書く・書かない・書いた・書かなかった / 暑い・暑くない・暑かった・暑くなかった", "grammar_tag": "polite_vs_plain_form_paradigm", "body_my": "ကြိယာများ၏ ရင်းနှီးသောပုံစံ (普通形) ၄ မျိုးမှာ အဘိဓာန်ပုံစံ (書く)၊ ない-ပုံစံ (書かない)၊ た-ပုံစံ (書いた) နှင့် ない-အတိတ် (書かなかった) တို့ ဖြစ်သည်။ い-နာမဝိသေသနတွင်မူ です ကို ဖြုတ်လိုက်ရုံသာ ဖြစ်သည် (暑い・暑くない・暑かった・暑くなかった)။", "examples": [{"ja": "書きます → 書く / 書きません → 書かない / 書きました → 書いた / 書きませんでした → 書かなかった", "my": "ရေးသည် / မရေးဘူး / ရေးခဲ့သည် / မရေးခဲ့ဘူး"}, {"ja": "暑いです → 暑い / 暑くないです → 暑くない", "my": "ပူတယ် / မပူဘူး"}]}, {"id": "u20_c02", "card_type": "grammar", "title_ja": "普通形 (な-နာမဝိသေသနနှင့် နာမ်)", "title_my": "な-နာမဝိသေသနနှင့် နာမ် ရင်းနှီးသောပုံစံ (だ・じゃない・だった)", "grammar_pattern": "です→だ / じゃありません→じゃない / でした→だった / じゃありませんでした→じゃなかった", "grammar_tag": "plain_form_na_adj_noun", "body_my": "な-နာမဝိသေသနနှင့် နာမ်များတွင် です ကို だ (静かだ・雨だ)၊ じゃありません ကို じゃない (静かじゃない・雨じゃない)၊ でした ကို だった (静かだった・雨だった)၊ じゃありませんでした ကို じゃなかった ဟု ပြောင်းရသည်။", "examples": [{"ja": "あしたは 雨(あめ)だ。 / きのうは 暇(ひま)だった。", "my": "မနက်ဖြန် မိုးရွာမယ်။ / မနေ့က အားခဲ့တယ်။"}, {"ja": "この 部屋(へや)は 静(しず)かじゃない。", "my": "ဒီအခန်းက မတိတ်ဆိတ်ဘူး။"}]}, {"id": "u20_c03", "card_type": "grammar", "title_ja": "普通体の質問 (မေးခွန်းမေးနည်း)", "title_my": "ရင်းနှီးသောစကားပြောတွင် မေးခွန်းမေးခြင်း (か ဖြုတ်ခြင်း)", "grammar_pattern": "V普通形？ / い-Adj？ / な-Adj・Noun (だ ဖြုတ်)？", "grammar_tag": "plain_style_questions_intonation", "body_my": "ရင်းနှီးသော စကားပြောတွင် မေးခွန်းဝိဘတ် か ကို ဖြုတ်ပြီး ဝါကျအဆုံးကို အသံမြှင့်၍ မေးရသည်။ နာမ်နှင့် な-နာမဝိသေသန မေးခွန်းများတွင် だ ကိုပါ ဖြုတ်ရသည် (あした暇？・いい天気？)။", "examples": [{"ja": "コーヒー 飲(の)む？ ― うん、飲(の)む。", "my": "ကော်ဖီသောက်မလား။ ― အင်း၊ သောက်မယ်။"}, {"ja": "あした 暇(ひま)？ ― ううん、暇(ひま)じゃない。", "my": "မနက်ဖြန် အားလား။ ― ဟင့်အင်း၊ မအားဘူး။"}]}, {"id": "u20_c04", "card_type": "grammar", "title_ja": "うん / ううん & だ ဖြုတ်ခြင်း", "title_my": "ရင်းနှီးသော အဖြေစကား (うん / ううん)", "grammar_pattern": "うん (はい) / ううん (いいえ) + Plain Form", "grammar_tag": "plain_style_responses_un_uun", "body_my": "သူငယ်ချင်းနှင့် မိသားစုကြားတွင် はい အစား うん (အင်း)၊ いいえ အစား ううん (ဟင့်အင်း) ကို သုံးသည်။ နာမ်နှင့် な-နာမဝိသေသနဖြင့် ဖြေလျှင် だ ကို ဖြုတ်လေ့ရှိပြီး နူးညံ့စေရန် よ ထည့်၍「暇だよ」ဟုလည်း ပြောနိုင်သည်။", "examples": [{"ja": "きょう 仕事(しごと)？ ― ううん、休(やす)み。", "my": "ဒီနေ့ အလုပ်ရှိလား။ ― ဟင့်အင်း၊ ပိတ်ရက်။"}]}, {"id": "u20_c05", "card_type": "grammar", "title_ja": "助詞の省略 (は・を・へ・が)", "title_my": "ရင်းနှီးသောစကားပြောတွင် ဝိဘတ်ဖြုတ်ချခြင်း", "grammar_pattern": "ごはん［を］食(た)べる？ / 東京［へ］行(い)く", "grammar_tag": "casual_particle_dropping", "body_my": "အကြောင်းအရာ ရှင်းလင်းနေပါက ရင်းနှီးသောစကားပြောတွင် は、を、へ (တစ်ခါတစ်ရံ が) တို့ကို ဖြုတ်ပြောလေ့ရှိသည်။ သို့သော် で、に、から、まで、と တို့ကိုမူ မဖြုတ်ရပါ။", "examples": [{"ja": "もう 昼(ひる)ごはん 食(た)べた？", "my": "နေ့လယ်စာ စားပြီးပြီလား။"}, {"ja": "日本(にほん)の 生活(せいかつ) どう？", "my": "ဂျပန်က နေထိုင်မှု ဘယ်လိုလဲ။"}]}, {"id": "u20_c06", "card_type": "grammar", "title_ja": "〜けど (〜が ၏ ရင်းနှီးသောပုံစံ)", "title_my": "ရင်းနှီးသော ဆက်စပ်စကား「〜けど」နှင့်「要ります」", "grammar_pattern": "Plain Form + けど / Noun が 要(い)ります", "grammar_tag": "casual_conjunction_kedo", "body_my": "「〜が」(〜ပေမယ့်) အစား ရင်းနှီးသော စကားပြောတွင်「〜けど」ကို သုံးသည်။ ထို့အပြင်「လိုအပ်သည်」ဟု အဓိပ္ပာယ်ရသော「要ります」(いります) သည် အုပ်စု ၁ ကြိယာဖြစ်ပြီး (要らない) လိုအပ်သည့်အရာကို ဝိဘတ် が ဖြင့် ပြရသည် (ビザが 要ります)။", "examples": [{"ja": "楽(たの)しいけど、ちょっと 忙(いそが)しい。", "my": "ပျော်စရာကောင်းပေမယ့် နည်းနည်း အလုပ်များတယ်။"}, {"ja": "日本(にほん)へ 行(い)くとき、ビザが 要(い)る？", "my": "ဂျပန်သွားတဲ့အခါ ဗီဇာလိုသလား။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('87bbc302-8120-59a4-b332-d041984a171d', '9d283591-85f4-5e39-bc85-aafa73bb5926', 1, 'multiple_choice', 'vocab', 'l20_vocab_naosu_shuuri',
  '「直します」と「修理します」の意味の組み合わせはどれですか。', '「直します（なおします）」 နှင့် 「修理します（しゅうりします）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ပြင်ဆင်သည် (အမှား)・စက်ပစ္စည်းပြုပြင်သည်", "စုံစမ်းစစ်ဆေးသည်・ဖုန်းဆက်သည်", "လိုအပ်သည်・ပေးချေသည်", "စုဆောင်းသည်・လွှင့်ပစ်သည်"]'::jsonb, 'ပြင်ဆင်သည် (အမှား)・စက်ပစ္စည်းပြုပြင်သည်', '「直します」သည် အမှား・ပျက်စီးမှုကို「ပြင်ဆင်သည်」ဖြစ်ပြီး「修理します」သည် စက်ပစ္စည်း「ပြုပြင်သည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4424a557-ef96-5b1f-8bef-f86c93ba9297', '9d283591-85f4-5e39-bc85-aafa73bb5926', 2, 'multiple_choice', 'vocab', 'l20_vocab_shirabemasu_irimasu',
  '「調べます」と「要ります」の意味の組み合わせはどれですか。', '「調べます（しらべます）」 နှင့် 「要ります（いります）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["စုံစမ်းရှာဖွေသည်・လိုအပ်သည်", "ဖုန်းဆက်သည်・ပြင်ဆင်သည်", "ပြုပြင်သည်・မေ့လျော့သည်", "တည်းခိုသည်・တောင်တက်သည်"]'::jsonb, 'စုံစမ်းရှာဖွေသည်・လိုအပ်သည်', '「調べます」(しらべます) သည်「စုံစမ်းစစ်ဆေးသည်・ရှာဖွေသည်」ဖြစ်ပြီး「要ります」(いります) သည်「လိုအပ်သည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5ca5258a-62d2-5c24-a3e2-1e887bb163e8', '9d283591-85f4-5e39-bc85-aafa73bb5926', 3, 'multiple_choice', 'vocab', 'l20_vocab_boku_kimi',
  '「僕」と「君」の読み方と使い方はどれですか。', '「僕」 နှင့် 「君」 ၏ အသံထွက်နှင့် အသုံးပြုပုံမှာ အဘယ်နည်း။', '["ぼく (ယောက်ျားလေးသုံး ကျွန်တော်)・きみ (မင်း・နင်)", "わたし (ကျွန်တော်)・あなた (ခင်ဗျား)", "うん (အင်း)・ううん (ဟင့်အင်း)", "こっち (ဒီဘက်)・そっち (အဲဒီဘက်)"]'::jsonb, 'ぼく (ယောက်ျားလေးသုံး ကျွန်တော်)・きみ (မင်း・နင်)', '「僕」(ぼく) သည် ယောက်ျားလေးသုံး ရင်းနှီးသောနာမ်စားဖြစ်ပြီး「君」(きみ) သည် ရင်းနှီးသူ/ငယ်သူကိုခေါ်သော「မင်း・နင်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d691f73f-621e-528e-8761-44416dd8cb5f', '9d283591-85f4-5e39-bc85-aafa73bb5926', 4, 'multiple_choice', 'vocab', 'l20_vocab_un_uun',
  '「うん」と「ううん」の意味の組み合わせはどれですか。', '「うん」 နှင့် 「ううん」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["အင်း (はい)・ဟင့်အင်း (いいえ)", "ဒီဘက်・ဟိုဘက်", "အစ・အဆုံး", "ဟိုတလောက・အားလုံးအတူတကွ"]'::jsonb, 'အင်း (はい)・ဟင့်အင်း (いいえ)', 'ရင်းနှီးသော စကားပြောတွင်「うん」သည်「はい」ဖြစ်ပြီး「ううん」သည်「いいえ」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5101990f-44bc-5011-8bda-8558e797f63b', '9d283591-85f4-5e39-bc85-aafa73bb5926', 5, 'multiple_choice', 'vocab', 'l20_vocab_bukka_kimono',
  '「物価」と「着物」の読み方はどれですか。', '「物価」 နှင့် 「着物」 ၏ အသံထွက်အတွဲမှာ အဘယ်နည်း။', '["ぶっか・きもの", "ことば・ビザ", "はじめ・おわり", "でんわ・しゅうり"]'::jsonb, 'ぶっか・きもの', '「物価」ကို「ぶっか」(ကုန်ဈေးနှုန်း) နှင့်「着物」ကို「きもの」(ကီမိုနို) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('92a8d6ba-049e-523d-8b72-15cbc0b8a3a1', '9d283591-85f4-5e39-bc85-aafa73bb5926', 6, 'multiple_choice', 'vocab', 'l20_vocab_kocchi_socchi',
  '「こちら」「そちら」「あちら」「どちら」の普通体（ရင်းနှီးသောပုံစံ）はどれですか。', '「こちら・そちら・あちら・どちら」 ၏ ရင်းနှီးသောစကားလုံးအတွဲမှာ အဘယ်နည်း။', '["こっち・そっち・あっち・どっち", "これ・それ・あれ・どれ", "ここ・そこ・あそこ・どこ", "この・その・あの・どの"]'::jsonb, 'こっち・そっち・あっち・どっち', 'ရင်းနှီးသော စကားပြောတွင် こちら→こっち・そちら→そっち・あちら→あっち・どちら→どっち ဟု ပြောင်းလဲသုံးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('09fd9f7c-6f8d-58aa-9579-d20fce5e18fd', '9d283591-85f4-5e39-bc85-aafa73bb5926', 7, 'multiple_choice', 'vocab', 'l20_kanji_hajime_owari',
  '「初め」と「終わり」の読み方と意味はどれですか。', '「初め」 နှင့် 「終わり」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["はじめ (အစ)・おわり (အဆုံး)", "このあいだ (ဟိုတလောက)・いろいろ (အမျိုးမျိုး)", "ぼく (ကျွန်တော်)・きみ (မင်း)", "でんわ (ဖုန်း)・ぶっか (ကုန်ဈေးနှုန်း)"]'::jsonb, 'はじめ (အစ)・おわり (အဆုံး)', '「初め」ကို「はじめ」(အစ) နှင့်「終わり」ကို「おわり」(အဆုံး) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f29819f8-dd24-5ccb-a2bf-cc4c2d3d2d3a', '9d283591-85f4-5e39-bc85-aafa73bb5926', 8, 'multiple_choice', 'vocab', 'l20_vocab_konoaida_minnade',
  '「この間」と「みんなで」の意味の組み合わせはどれですか。', '「この間（このあいだ）」 နှင့် 「みんなで」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ဟိုတလောက・အားလုံးအတူတကွ", "အစ・အဆုံး", "အမျိုးမျိုး・အဆင်ပြေမယ်ဆိုရင်", "ကုန်ဈေးနှုန်း・ဝန်ထမ်း"]'::jsonb, 'ဟိုတလောက・အားလုံးအတူတကွ', '「この間」သည်「ဟိုတလောက」ဖြစ်ပြီး「みんなで」သည်「အားလုံးအတူတကွ」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d7defb84-3d84-5044-90b0-da1868bf83e4', '9d283591-85f4-5e39-bc85-aafa73bb5926', 9, 'kanji_draw', 'vocab', 'l20_kanji_naosu',
  '「なお（します）」（ပြင်ဆင်သည်）の漢字「直」を書いてください。', '「直」(ပြင်ဆင်သည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '直', '「直」သည် ဖြောင့်မတ်ခြင်း・ပြင်ဆင်ခြင်းဟု အဓိပ္ပာယ်ရပြီး ၈ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('23b2f55f-6ccc-5c2f-b783-076e56c1fc8c', '9d283591-85f4-5e39-bc85-aafa73bb5926', 10, 'kanji_draw', 'vocab', 'l20_kanji_hanasu',
  '「（でん）わ」（စကား・ဖုန်း）の漢字「話」を書いてください。', '「話」(စကား・ဖုန်း) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '話', '「話」သည် 言 (စကား) နှင့် 舌 (လျှာ) ပေါင်းစပ်ထားပြီး ၁၃ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('d6d83c15-7989-5110-8af2-a57669de4efa', '359f872e-741a-5cb4-ad0b-755c84854abb', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4306eb16-5b86-511b-8cdd-ad2cb67ba303', 'd6d83c15-7989-5110-8af2-a57669de4efa', 1, 'multiple_choice', 'grammar', 'l20_plain_verb_4forms',
  '「行きます」「行きません」「行きました」「行きませんでした」の　普通形は　どれですか。', '「行きます・行きません・行きました・行きませんでした」 ၏ 普通形 (ရင်းနှီးသောပုံစံ) အတွဲကို ရွေးပါ။', '["行く・行かない・行った・行かなかった", "行く・行ない・行った・行なかった", "行き・行かない・行きった・行かなかった", "行った・行かない・行く・行かなかった"]'::jsonb, '行く・行かない・行った・行かなかった', '「行きます」၏ 普通形 ၄ မျိုးမှာ 行く・行かない・行った・行かなかった ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d430c76b-d9aa-5f99-b227-e44158c62590', 'd6d83c15-7989-5110-8af2-a57669de4efa', 2, 'multiple_choice', 'grammar', 'l20_plain_i_adj',
  '「忙しかったです」と「忙しくなかったです」の　普通形は　どれですか。', '「忙しかったです」 နှင့် 「忙しくなかったです」 ၏ 普通形 မှာ အဘယ်နည်း။', '["忙しかった・忙しくなかった", "忙しいだった・忙しくなかっただ", "忙しかっただ・忙しくなかっただ", "忙しい・忙しくない"]'::jsonb, '忙しかった・忙しくなかった', 'い-နာမဝိသေသန၏ 普通形 တွင်「です」ကို ဖြုတ်လိုက်ရုံသာ ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('77e3cc01-e268-5718-b5aa-7e5052d8cf99', 'd6d83c15-7989-5110-8af2-a57669de4efa', 3, 'multiple_choice', 'grammar', 'l20_plain_na_adj_noun',
  '「雨です」「雨じゃありません」「雨でした」「雨じゃありませんでした」の　普通形は　どれですか。', '「雨です・雨じゃありません・雨でした・雨じゃありませんでした」 ၏ 普通形 ကို ရွေးပါ။', '["雨だ・雨じゃない・雨だった・雨じゃなかった", "雨・雨なくない・雨だ・雨なくなかった", "雨だ・雨じゃありません・雨だった・雨じゃないだった", "雨く・雨くない・雨かった・雨くなかった"]'::jsonb, '雨だ・雨じゃない・雨だった・雨じゃなかった', 'နာမ်နှင့် な-နာမဝိသေသနတွင် です→だ・じゃありません→じゃない・でした→だった・じゃありませんでした→じゃなかった ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2de1242c-47da-5eb5-b12f-0994f19a5620', 'd6d83c15-7989-5110-8af2-a57669de4efa', 4, 'multiple_choice', 'grammar', 'l20_plain_question_noun',
  '友達に「あした　暇ですか」を　普通体で　聞くとき、正しいのは　どれですか。', 'သူငယ်ချင်းကို「မနက်ဖြန် အားလား」ဟု ရင်းနှီးသောပုံစံဖြင့် မေးလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["あした　暇？", "あした　暇だ？", "あした　暇か？", "あした　暇だか？"]'::jsonb, 'あした　暇？', 'နာမ်နှင့် な-နာမဝိသေသနကို ရင်းနှီးသောမေးခွန်းမေးလျှင်「だ」နှင့်「か」နှစ်ခုလုံးကို ဖြုတ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('abb0c953-58b0-531a-a6b6-c2940ed0b118', 'd6d83c15-7989-5110-8af2-a57669de4efa', 5, 'multiple_choice', 'grammar', 'l20_plain_reply_un',
  '「きのう　パーティーへ　行った？」―「（　　　）、行かなかった。」', '「မနေ့က ပါတီသွားခဲ့လား」―「ဟင့်အင်း မသွားခဲ့ဘူး」ဟု ရင်းနှီးစွာ ဖြေလိုလျှင် ရွေးပါ။', '["ううん", "うん", "はい", "いいえ"]'::jsonb, 'ううん', 'ရင်းနှီးသော စကားပြောတွင် ငြင်းဆိုသည့်အခါ「ううん」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9e0b0f30-419f-54c1-a490-1bed979301cb', 'd6d83c15-7989-5110-8af2-a57669de4efa', 6, 'fill_in_blank', 'grammar', 'l20_casual_kedo',
  '「日本の　生活は　どう？」―「楽しい（　　　）、物価が　高いよ。」', '「ဂျပန်က နေထိုင်မှု ဘယ်လိုလဲ」―「ပျော်စရာကောင်းပေမယ့် ကုန်ဈေးနှုန်း ကြီးတယ်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["けど", "から", "ので", "と"]'::jsonb, 'けど', 'ရင်းနှီးသော စကားပြောတွင်「〜が」အစား「〜けど」ကို သုံးပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('73380b7f-cb32-5ac4-a34e-d9f580644bae', 'd6d83c15-7989-5110-8af2-a57669de4efa', 7, 'multiple_choice', 'grammar', 'l20_particle_drop',
  '普通体の　会話で　よく　省略される　助詞の　組み合わせは　どれですか。', 'ရင်းနှီးသော စကားပြောတွင် မကြာခဏ ဖြုတ်ချလေ့ရှိသော ဝိဘတ်အတွဲမှာ အဘယ်နည်း။', '["は・を・へ", "で・から・まで", "に・と・より", "だけ・しか・ほど"]'::jsonb, 'は・を・へ', 'は・を・へ (တစ်ခါတစ်ရံ が) တို့ကို ဖြုတ်ပြောလေ့ရှိသော်လည်း で・に・から・まで・と တို့ကို မဖြုတ်ရပါ။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0ee21b02-3dcc-51e6-8e97-3e996ff64b87', 'd6d83c15-7989-5110-8af2-a57669de4efa', 8, 'multiple_choice', 'grammar', 'l20_iru_particle',
  '「日本へ　行くとき、ビザ（　　　）　要る？」―「うん、要るよ。」', '「ဂျပန်သွားတဲ့အခါ ဗီဇာ လိုသလား」ဟု မေးလိုလျှင် မှန်ကန်သော ဝိဘတ်ကို ရွေးပါ။', '["が", "を", "に", "で"]'::jsonb, 'が', '「要ります」(လိုအပ်သည်) သည် လိုအပ်သောအရာကို ဝိဘတ်「が」ဖြင့် ပြပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('2f6dd018-b3ea-55e1-9065-e6af3d190c71', 'd6d83c15-7989-5110-8af2-a57669de4efa', 9, 'multiple_choice', 'grammar', 'l20_irimasu_nai',
  '「要ります（いります）」の　ない形は　どれですか。', '「要ります（いります）」 ၏ ない-ပုံစံ မှာ အဘယ်နည်း။', '["要らない（いらない）", "要ない（いない）", "要わらない（いわらない）", "要しない（いしない）"]'::jsonb, '要らない（いらない）', '「要ります」သည် အုပ်စု ၁ ကြိယာဖြစ်သောကြောင့် ない-ပုံစံမှာ「要らない」(いらない) ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b1ea6bfa-609b-514b-abe3-8bad8fd1c16f', 'd6d83c15-7989-5110-8af2-a57669de4efa', 10, 'multiple_choice', 'grammar', 'l20_plain_register',
  '次のうち、普通体を　使って　よい　相手は　だれですか。', 'အောက်ပါတို့အနက် ရင်းနှီးသောပုံစံ (普通体) ကို သုံး၍ရသောသူမှာ မည်သူနည်း။', '["仲のいい　友達や　家族", "初めて　会った　人", "会社の　社長や　部長", "大学の　先生"]'::jsonb, '仲のいい　友達や　家族', '普通体 ကို ရင်းနှီးသော သူငယ်ချင်းများနှင့် မိသားစုဝင်များကြားတွင်သာ သုံးရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('927f306b-36f6-5e28-894c-1cdf21bb1e48', '359f872e-741a-5cb4-ad0b-755c84854abb', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b8255679-61cb-5239-933b-95048d24598a', '927f306b-36f6-5e28-894c-1cdf21bb1e48', 1, 'sentence_reorder', 'grammar', 'l20_plain_q_order',
  '次の言葉を正しく並べて文を作ってください。', '「မနက်ဖြန် ကျိုတိုကို သွားမှာလား」ဟု ရင်းနှီးသောပုံစံဖြင့် စီပါ။', '["あした", "京都", "行く？"]'::jsonb, 'あした 京都 行く？', '「あした」+「京都」+「行く？」(へ ဖြုတ်၍) ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('941a4f89-798f-5770-977a-f9146f41806c', '927f306b-36f6-5e28-894c-1cdf21bb1e48', 2, 'sentence_reorder', 'grammar', 'l20_plain_neg_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဟင့်အင်း ဘာမှ မစားခဲ့ဘူး」ဟု စီပါ။', '["ううん", "何も", "食べなかった"]'::jsonb, 'ううん 何も 食べなかった', '「ううん」+「何も」+「食べなかった」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3a4ec0bc-5c25-5140-87da-00622ee974ad', '927f306b-36f6-5e28-894c-1cdf21bb1e48', 3, 'sentence_reorder', 'grammar', 'l20_plain_kedo_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဂျပန်စာက ခက်ပေမယ့် စိတ်ဝင်စားစရာကောင်းတယ်」ဟု စီပါ။', '["日本語は", "難しいけど", "おもしろいよ"]'::jsonb, '日本語は 難しいけど おもしろいよ', '「日本語は」+「難しいけど」+「おもしろいよ」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3c2d2403-5d96-5fdf-8f2a-f93bd5ff1c73', '927f306b-36f6-5e28-894c-1cdf21bb1e48', 4, 'sentence_reorder', 'grammar', 'l20_plain_irimasu_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဗီဇာ လိုသေးလား」ဟု စီပါ။', '["まだ", "ビザが", "要る？"]'::jsonb, 'まだ ビザが 要る？', '「まだ」+「ビザが」+「要る？」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9f2b741e-3ebd-5d53-b3a6-f2ba8ec562fc', '927f306b-36f6-5e28-894c-1cdf21bb1e48', 5, 'sentence_reorder', 'grammar', 'l20_plain_minna_order',
  '次の言葉を正しく並べて文を作ってください。', '「အဆင်ပြေမယ်ဆိုရင် အားလုံးအတူတကွ သွားကြမယ်လေ」ဟု စီပါ။', '["よかったら", "みんなで", "行こうよ"]'::jsonb, 'よかったら みんなで 行こうよ', '「よかったら」+「みんなで」+「行こうよ」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1d734fec-15e7-5f57-ab30-8de2a0fa9a3f', '927f306b-36f6-5e28-894c-1cdf21bb1e48', 6, 'multiple_choice', 'reading', 'l20_reading_chat',
  '「A：夏休み、国へ　帰るの？　B：ううん、帰らない。ことしは　日本の　友達と　北海道へ　行くんだ。A：いいね。」Bさんは　夏休みに　何を　しますか。', '「A - နွေရာသီကျောင်းပိတ်ရက် နိုင်ငံပြန်မှာလား။ B - ဟင့်အင်း မပြန်ဘူး။ ဒီနှစ် ဂျပန်သူငယ်ချင်းနဲ့ ဟော့ကိုင်းဒိုး သွားမလို့။ A - ကောင်းလိုက်တာ」ဟု ပြောထားသည်။ B သည် နွေရာသီပိတ်ရက်တွင် ဘာလုပ်မည်နည်း။', '["ဂျပန်သူငယ်ချင်းနှင့် ဟော့ကိုင်းဒိုးသို့ သွားမည်", "မိမိနိုင်ငံသို့ ပြန်မည်", "အချိန်ပိုဆင်းမည်", "စာမေးပွဲဖြေမည်"]'::jsonb, 'ဂျပန်သူငယ်ချင်းနှင့် ဟော့ကိုင်းဒိုးသို့ သွားမည်', '「日本の 友達と 北海道へ 行くんだ」ဟု ဖြေထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('aec6524c-d5fb-58fd-97cd-f264771a5b13', '927f306b-36f6-5e28-894c-1cdf21bb1e48', 7, 'multiple_choice', 'reading', 'l20_reading_diary',
  '「きょうは　日曜日。朝から　雨が　降って、ちょっと　寒かった。午後から　みんなで　映画を　見た。とても　おもしろかったけど、映画館は　人が　多かった。」午後の　映画は　どうでしたか。', '「ဒီနေ့ တနင်္ဂနွေ။ မနက်ကတည်းက မိုးရွာပြီး နည်းနည်းအေးခဲ့တယ်။ နေ့လယ်ပိုင်းကစပြီး အားလုံးအတူ ရုပ်ရှင်ကြည့်ခဲ့တယ်။ အရမ်းစိတ်ဝင်စားစရာကောင်းပေမယ့် ရုပ်ရှင်ရုံမှာ လူများခဲ့တယ်」ဟု ရေးထားသည်။ နေ့လယ်ပိုင်း ရုပ်ရှင် ဘယ်လိုနေခဲ့သနည်း။', '["စိတ်ဝင်စားစရာကောင်းသော်လည်း လူများခဲ့သည်", "ပျင်းစရာကောင်းပြီး လူနည်းခဲ့သည်", "မိုးရွာ၍ မကြည့်ဖြစ်ခဲ့ပါ", "မနက်ပိုင်းက ကြည့်ခဲ့သည်"]'::jsonb, 'စိတ်ဝင်စားစရာကောင်းသော်လည်း လူများခဲ့သည်', '「とても おもしろかったけど、映画館は 人が 多かった」ဟု ရေးထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('014dd00d-4cb9-5936-ba0a-d8e71dd2936f', '927f306b-36f6-5e28-894c-1cdf21bb1e48', 8, 'multiple_choice', 'reading', 'l20_reading_repair',
  '「A：あれ、パソコンの　調子が　悪いね。　B：本当だ。店へ　持って行って、修理して　もらう？　A：うん、そうだね。」二人は　パソコンを　どうしますか。', '「A - ဟယ် ကွန်ပျူတာ အခြေအနေမကောင်းဘူးနော်။ B - ဟုတ်သားပဲ။ ဆိုင်ကို ယူသွားပြီး ပြုပြင်ခိုင်းမလား။ A - အင်း ဟုတ်တယ်နော်」ဟု ပြောထားသည်။ နှစ်ဦးသား ကွန်ပျူတာကို ဘာလုပ်ကြမည်နည်း။', '["ဆိုင်သို့ ယူသွားပြီး ပြုပြင်ခိုင်းမည်", "လွှင့်ပစ်မည်", "အသစ်ဝယ်မည်", "ကိုယ်တိုင်ပြင်မည်"]'::jsonb, 'ဆိုင်သို့ ယူသွားပြီး ပြုပြင်ခိုင်းမည်', '「店へ 持って行って、修理して もらう？ うん、そうだね」ဟု ဆုံးဖြတ်ထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('7422be7d-4e90-5e30-8087-ddd7b925a005', '359f872e-741a-5cb4-ad0b-755c84854abb', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('4a73e7ff-6cb1-5b70-aaf3-75e7b5688508', '7422be7d-4e90-5e30-8087-ddd7b925a005', 1, 'listening', 'listening', 'l20_listening_coffee',
  '音声を聞いて、男の人はコーヒーを飲みますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ကော်ဖီသောက်မလား ရွေးပါ။', '["သောက်မည်", "မသောက်ပါ", "လက်ဖက်ရည် သောက်မည်", "အိမ်ပြန်မည်"]'::jsonb, 'သောက်မည်', 'အသံဖိုင်တွင်「うん、飲む」ဟု ဖြေထားပါသည်။', 'u20_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c8ac0566-373f-5652-ab37-fa27c5c696ed', '7422be7d-4e90-5e30-8087-ddd7b925a005', 2, 'listening', 'listening', 'l20_listening_weekend',
  '音声を聞いて、女の人はきのう暇でしたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး မနေ့က အားခဲ့သလား ရွေးပါ။', '["မအားခဲ့ပါ အလုပ်များခဲ့သည်", "အားခဲ့သည်", "ခရီးထွက်ခဲ့သည်", "အိပ်ခဲ့သည်"]'::jsonb, 'မအားခဲ့ပါ အလုပ်များခဲ့သည်', 'အသံဖိုင်တွင်「ううん、忙しかった」ဟု ဖြေထားပါသည်။', 'u20_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('58710948-ef28-527e-a885-54b2dc313d3b', '7422be7d-4e90-5e30-8087-ddd7b925a005', 3, 'listening', 'listening', 'l20_listening_life',
  '音声を聞いて、日本の生活はどうですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဂျပန်က နေထိုင်မှု ဘယ်လိုလဲ ရွေးပါ။', '["ပျော်စရာကောင်းပေမယ့် ကုန်ဈေးနှုန်းကြီးသည်", "ပျင်းစရာကောင်းပြီး ကုန်ဈေးနှုန်းပေါသည်", "အလွန်အေးသည်", "အလုပ်မရှိပါ"]'::jsonb, 'ပျော်စရာကောင်းပေမယ့် ကုန်ဈေးနှုန်းကြီးသည်', 'အသံဖိုင်တွင်「楽しいけど、物価が 高いよ」ဟု ပြောထားပါသည်။', 'u20_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ed02e49a-eef7-5f3b-b393-91f3f37b999d', '7422be7d-4e90-5e30-8087-ddd7b925a005', 4, 'listening', 'listening', 'l20_listening_visa',
  '音声を聞いて、日本へ行くときビザが要りますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဂျပန်သွားတဲ့အခါ ဗီဇာလိုသလား ရွေးပါ။', '["လိုအပ်သည်", "မလိုအပ်ပါ", "မသိပါ", "ပတ်စ်ပို့ မလိုပါ"]'::jsonb, 'လိုအပ်သည်', 'အသံဖိုင်တွင်「うん、要るよ」ဟု ဖြေထားပါသည်။', 'u20_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('423e7df7-7043-585d-a608-4c066e5f3aca', '7422be7d-4e90-5e30-8087-ddd7b925a005', 5, 'listening', 'listening', 'l20_listening_repair',
  '音声を聞いて、二人はカメラをどうしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နှစ်ဦးသား ကင်မရာကို ဘာလုပ်မလဲ ရွေးပါ။', '["ဆိုင်မှာ ပြုပြင်မည်", "အသစ်ဝယ်မည်", "သူငယ်ချင်းကို ပေးမည်", "လွှင့်ပစ်မည်"]'::jsonb, 'ဆိုင်မှာ ပြုပြင်မည်', 'အသံဖိုင်တွင်「店へ 持って行って、修理しよう」ဟု ပြောထားပါသည်။', 'u20_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ef7870d3-8f42-5d08-941c-d19a73d44967', '7422be7d-4e90-5e30-8087-ddd7b925a005', 6, 'listening', 'listening', 'l20_listening_kimono',
  '音声を聞いて、女の人はいつ着物を着ましたか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး ဘယ်တုန်းက ကီမိုနို ဝတ်ခဲ့သလဲ ရွေးပါ။', '["ဟိုတလောက", "မနက်ဖြန်", "နောက်လ", "တစ်ခါမှ မဝတ်ဖူးပါ"]'::jsonb, 'ဟိုတလောက', 'အသံဖိုင်တွင်「この間、友達と 着物を 着たんだ」ဟု ပြောထားပါသည်။', 'u20_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;