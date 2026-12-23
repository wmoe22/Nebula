-- Idempotent seed generated from batch8
begin;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('e4613c9e-18e9-576f-8200-74ae9c4df12f', 'N5', 15, '第15課：許可・禁止と状態', 'သင်ခန်းစာ ၁၅ - ခွင့်ပြုချက်တောင်းခြင်း၊ တားမြစ်ခြင်းနှင့် အခြေအနေ', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('37d8f5fa-aad8-5c66-928c-786c71467b4d', 'e4613c9e-18e9-576f-8200-74ae9c4df12f', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u15_c01", "card_type": "grammar", "title_ja": "Vても いいですか", "title_my": "ခွင့်ပြုချက်တောင်းခံခြင်း (〜ても いいですか)", "grammar_pattern": "Vて-form + も いいですか", "grammar_tag": "asking_permission_te_mo_ii_desuka", "body_my": "တစ်စုံတစ်ခု ပြုလုပ်ရန် ခွင့်တောင်းလိုလျှင် ကြိယာ て-ပုံစံနောက်တွင် も いいですか ကို ထည့်မေးရသည်။ ခွင့်ပြုလျှင်「ええ、いいですよ」သို့မဟုတ်「どうぞ」ဟု ဖြေပြီး ငြင်းဆိုလိုလျှင်「すみません、ちょっと……」ဟု ယဉ်ကျေးစွာ ငြင်းနိုင်သည်။", "examples": [{"ja": "ここで 写真(しゃしん)を 撮(と)っても いいですか。", "my": "ဒီမှာ ဓာတ်ပုံရိုက်လို့ ရပါသလား။"}, {"ja": "ええ、いいですよ。 / すみません、ちょっと……。", "my": "ဟုတ်ကဲ့၊ ရပါတယ်။ / အားနာပါတယ်၊ နည်းနည်းခက်ပါတယ်..."}]}, {"id": "u15_c02", "card_type": "grammar", "title_ja": "Vては いけません", "title_my": "တားမြစ်ခြင်းနှင့် စည်းကမ်း (〜ては いけません)", "grammar_pattern": "Vて-form + は いけません", "grammar_tag": "prohibition_te_wa_ikemasen", "body_my": "「〜မလုပ်ရပါ / တားမြစ်သည်」ဟု စည်းကမ်းချက် သို့မဟုတ် သတိပေးချက် ပြောလိုလျှင် ကြိယာ て-ပုံစံနောက်တွင် は (အသံထွက် wa) いけません ကို ထည့်သုံးရသည်။ မိမိထက် ရာထူးကြီးသူ၊ အထက်လူကြီးများကို တိုက်ရိုက်သုံးရန် မသင့်တော်ပါ။", "examples": [{"ja": "この 部屋(へや)で タバコを 吸(す)っては いけません。", "my": "ဒီအခန်းထဲမှာ ဆေးလိပ်မသောက်ရပါ။"}, {"ja": "図書館(としょかん)で 大(おお)きい 声(こえ)で 話(はな)しては いけません。", "my": "စာကြည့်တိုက်ထဲမှာ အသံကျယ်ကျယ် စကားမပြောရပါ။"}]}, {"id": "u15_c03", "card_type": "grammar", "title_ja": "Vています (အခြေအနေတည်မြဲမှုနှင့် အလုပ်အကိုင်)", "title_my": "ရလဒ်အခြေအနေနှင့် အလုပ်အကိုင် (〜ています)", "grammar_pattern": "Vて-form + います (結婚しています・住んでいます・働いています)", "grammar_tag": "resultant_state_and_habitual_te_imasu", "body_my": "သင်ခန်းစာ ၁၄ တွင် လက်ရှိလုပ်ဆောင်နေဆဲ (食べています) ကို သင်ခဲ့ပြီး ဤသင်ခန်းစာတွင်မူ အတိတ်ကပြောင်းလဲမှုကြောင့် ယခုတိုင် ဆက်လက်တည်မြဲနေသော အခြေအနေ (結婚しています = အိမ်ထောင်ရှိသည်၊ 住んでいます = နေထိုင်သည်၊ 持っています = ပိုင်ဆိုင်သည်) နှင့် အလုပ်အကိုင်/စီးပွားရေး (〜で働いています) တို့ကို ဖော်ပြသည်။", "examples": [{"ja": "わたしは 大阪(おおさか)に 住(す)んでいます。", "my": "ကျွန်တော် အိုဆာကာမှာ နေထိုင်ပါသည်။"}, {"ja": "兄(あに)は 銀行(ぎんこう)で 働(はたら)いています。", "my": "အစ်ကိုက ဘဏ်မှာ အလုပ်လုပ်နေပါသည်။"}]}, {"id": "u15_c04", "card_type": "grammar", "title_ja": "知っています vs 知りません", "title_my": "「သိသည်」နှင့်「မသိပါ」အငြင်းပုံစံ ခြွင်းချက်", "grammar_pattern": "知(し)っています (Affirmative) / 知(し)りません (Negative)", "grammar_tag": "negation_of_shitte_imasu_shirimasen", "body_my": "「သိထားသည်」ဟု အတည်ပြုပြောလျှင် 知っています ကို သုံးရသော်လည်း「မသိပါ」ဟု ငြင်းဆိုလျှင် 知っていません ဟု မသုံးရဘဲ အမြဲတမ်း 知りません ဟုသာ သုံးရမည်။", "examples": [{"ja": "サントスさんを 知(し)っていますか。― いいえ、知(し)りません。", "my": "ဆန်တိုစံကို သိပါသလား။ ― ဟင့်အင်း၊ မသိပါ။"}, {"ja": "はい、知(し)っています。", "my": "ဟုတ်ကဲ့၊ သိပါတယ်။"}]}, {"id": "u15_c05", "card_type": "grammar", "title_ja": "Noun (Place) に V (တည်နေရာ・ကပ်ထားရာနေရာ)", "title_my": "ပစ္စည်းထားရှိရာ/ရပ်နားရာ နေရာပြ ဝိဘတ် に", "grammar_pattern": "Place に Object を 置(お)きます・止(と)めます・書(か)きます", "grammar_tag": "landing_point_particle_ni", "body_my": "ပစ္စည်းတစ်ခုခုကို ထားသည် (置きます)၊ ကားရပ်သည် (止めます)၊ စာရွက်ပေါ်တွင် ရေးသည် (書きます) ကဲ့သို့ အရာဝတ္ထုတစ်ခု ကပ်ရောက်တည်ရှိသွားမည့် နေရာအမှတ်အသားကို ဝိဘတ် に ဖြင့် ပြရသည်။", "examples": [{"ja": "ここに 車(くるま)を 止(と)めては いけません。", "my": "ဒီမှာ ကားမရပ်ရပါ။"}, {"ja": "机(つくえ)の 上(うえ)に 資料(しりょう)を 置(お)いても いいですか。", "my": "စားပွဲပေါ်မှာ စာရွက်စာတမ်းတွေ ထားလို့ ရပါသလား။"}]}, {"id": "u15_c06", "card_type": "vocab", "title_ja": "住んでいます (に) vs 働いています (で)", "title_my": "နေထိုင်ရာ「に」နှင့် အလုပ်လုပ်ရာ「で」ကွာခြားချက်", "grammar_pattern": "Place に 住(す)んでいます / Place で 働(はたら)いています", "grammar_tag": "residence_ni_vs_workplace_de", "body_my": "နေထိုင်ရာမြို့/နေရာကို ပြောလျှင် တည်ရှိမှုဝိဘတ် に (東京に住んでいます) ကို သုံးရပြီး လှုပ်ရှားအလုပ်လုပ်ရာ ကုမ္ပဏီ/နေရာကို ပြောလျှင် လုပ်ဆောင်ရာနေရာပြ ဝိဘတ် で (IMCで働いています) ကို သုံးရသည်။", "examples": [{"ja": "ミラーさんは 横浜(よこはま)に 住(す)んでいます。", "my": "မီလာစံက ယိုကိုဟားမားမှာ နေထိုင်ပါသည်။"}, {"ja": "スーパーで 働(はたら)いています。", "my": "စူပါမားကတ်မှာ အလုပ်လုပ်နေပါသည်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e30dadc0-2971-51e2-963c-ea919f8ad3a8', '37d8f5fa-aad8-5c66-928c-786c71467b4d', 1, 'multiple_choice', 'vocab', 'l15_vocab_suwarimasu',
  '「座ります」の意味はどれですか。', '「座ります（すわります）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ထိုင်သည်", "မတ်တတ်ရပ်သည်", "ထားသည်", "ရောင်းသည်"]'::jsonb, 'ထိုင်သည်', '「座ります」(すわります) သည်「ထိုင်သည်」ဖြစ်ပြီး「立ちます」(たちます) သည်「မတ်တတ်ရပ်သည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9b8b74a2-0567-5281-b1c0-6965ea9e3549', '37d8f5fa-aad8-5c66-928c-786c71467b4d', 2, 'multiple_choice', 'vocab', 'l15_vocab_okimasu',
  '「置きます」の意味はどれですか。', '「置きます（おきます）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["ထားသည်", "သိသည်", "နေထိုင်သည်", "အသုံးပြုသည်"]'::jsonb, 'ထားသည်', '「置きます」(おきます) သည် ပစ္စည်းတစ်ခုခုကို နေရာတစ်ခုတွင်「ထားသည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a1484467-7188-5cbb-a5c4-e35a35d40aac', '37d8f5fa-aad8-5c66-928c-786c71467b4d', 3, 'multiple_choice', 'vocab', 'l15_vocab_tsukurimasu',
  '「作ります」と「売ります」の意味の組み合わせはどれですか。', '「作ります」 နှင့် 「売ります」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ပြုလုပ်သည်・ရောင်းသည်", "အသုံးပြုသည်・ဝယ်သည်", "သုတေသနပြုသည်・သိသည်", "ထိုင်သည်・ရပ်သည်"]'::jsonb, 'ပြုလုပ်သည်・ရောင်းသည်', '「作ります」(つくります) သည်「ပြုလုပ်သည်」ဖြစ်ပြီး「売ります」(うります) သည်「ရောင်းသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('77b52d1e-8183-5d83-8294-a6de92e4b142', '37d8f5fa-aad8-5c66-928c-786c71467b4d', 4, 'multiple_choice', 'vocab', 'l15_vocab_shiryou',
  '「資料」の読み方と意味はどれですか。', '「資料」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["しりょう (စာရွက်စာတမ်း・အချက်အလက်)", "じこくひょう (အချိန်ဇယား)", "せいひん (ထုတ်ကုန်ပစ္စည်း)", "せんもん (အထူးပြုဘာသာရပ်)"]'::jsonb, 'しりょう (စာရွက်စာတမ်း・အချက်အလက်)', '「資料」ကို「しりょう」(စာရွက်စာတမ်း・အချက်အလက်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('498de423-1958-5262-a267-d798129157bb', '37d8f5fa-aad8-5c66-928c-786c71467b4d', 5, 'multiple_choice', 'vocab', 'l15_vocab_haisha',
  '「歯医者」と「床屋」の意味の組み合わせはどれですか。', '「歯医者（はいしゃ）」 နှင့် 「床屋（とこや）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["သွားဆရာဝန်・ဆံပင်ညှပ်ဆိုင်", "ဆရာဝန်・ဆေးရုံ", "အထက်တန်းကျောင်း・တက္ကသိုလ်", "စာတိုက်・ဘဏ်"]'::jsonb, 'သွားဆရာဝန်・ဆံပင်ညှပ်ဆိုင်', '「歯医者」သည်「သွားဆရာဝန်」ဖြစ်ပြီး「床屋」သည်「ဆံပင်ညှပ်ဆိုင်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0f08f65a-13db-5730-9d48-5c8cf91fc5a1', '37d8f5fa-aad8-5c66-928c-786c71467b4d', 6, 'multiple_choice', 'vocab', 'l15_vocab_dokushin',
  '「独身」の意味はどれですか。', '「独身（どくしん）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["တစ်ကိုယ်ရေတစ်ကာယ (အိမ်ထောင်မရှိသူ)", "မိသားစု", "အထူးသဖြင့်", "အထက်တန်းကျောင်း"]'::jsonb, 'တစ်ကိုယ်ရေတစ်ကာယ (အိမ်ထောင်မရှိသူ)', '「独身」(どくしん) သည် အိမ်ထောင်မပြုရသေးသော「တစ်ကိုယ်ရေတစ်ကာယ」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('6b32b4de-424e-5731-9aa9-8bcb8e1dd6a3', '37d8f5fa-aad8-5c66-928c-786c71467b4d', 7, 'multiple_choice', 'vocab', 'l15_kanji_kenkyuu',
  '「研究します」の読み方はどれですか。', '「研究します」 ၏ အသံထွက်မှာ အဘယ်နည်း။', '["けんきゅうします", "おもいだします", "いらっしゃいます", "しっています"]'::jsonb, 'けんきゅうします', '「研究します」ကို「けんきゅうします」(သုတေသနပြုသည်) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('52e35405-2941-580d-89e4-42dea5d05bf8', '37d8f5fa-aad8-5c66-928c-786c71467b4d', 8, 'multiple_choice', 'vocab', 'l15_kanji_jikokuhyou',
  '「時刻表」の読み方と意味はどれですか。', '「時刻表」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["じこくひょう (အချိန်ဇယား)", "ごかぞく (မိသားစု)", "こうこう (အထက်တန်းကျောင်း)", "ふく (အဝတ်အစား)"]'::jsonb, 'じこくひょう (အချိန်ဇယား)', '「時刻表」ကို「じこくひょう」(ရထား・ဘတ်စ်ကား အချိန်ဇယား) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('32adbbe9-ffea-56f2-93f9-76c1fcd2e1f4', '37d8f5fa-aad8-5c66-928c-786c71467b4d', 9, 'kanji_draw', 'vocab', 'l15_kanji_tatsu',
  '「た（ちます）」（မတ်တတ်ရပ်သည်）の漢字「立」を書いてください。', '「立」(မတ်တတ်ရပ်သည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '立', '「立」သည် လူတစ်ယောက် မြေပြင်ပေါ်တွင် မတ်တတ်ရပ်နေပုံဖြစ်ပြီး ၅ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c9e5d9a8-ce42-547e-a934-b3e7e65f485c', '37d8f5fa-aad8-5c66-928c-786c71467b4d', 10, 'kanji_draw', 'vocab', 'l15_kanji_shiru',
  '「し（っています）」（သိသည်）の漢字「知」を書いてください。', '「知」(သိသည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '知', '「知」သည် 矢 (မြား) နှင့် 口 (ပါးစပ်) ပေါင်းစပ်ထားပြီး ၈ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('0837afa4-090c-50ca-a864-19475c906437', 'e4613c9e-18e9-576f-8200-74ae9c4df12f', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('38fe88dc-6037-50cf-8809-fa3b21d7ebfc', '0837afa4-090c-50ca-a864-19475c906437', 1, 'multiple_choice', 'grammar', 'l15_te_mo_ii',
  'ここで　写真を　（　　　）　いいですか。（撮る）', '「ဒီမှာ ဓာတ်ပုံရိုက်လို့ ရပါသလား」ဟု မေးလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["撮っても", "撮るても", "撮っては", "撮ったも"]'::jsonb, '撮っても', '「Vて-form + も いいですか」ပုံစံဖြစ်သောကြောင့်「撮ります」→「撮っても いいですか」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bfc0803b-d21e-5fe6-a789-292a4ba291c9', '0837afa4-090c-50ca-a864-19475c906437', 2, 'multiple_choice', 'grammar', 'l15_te_wa_ikemasen',
  'この　部屋で　タバコを　（　　　）。（吸う・တားမြစ်ခြင်း）', '「ဒီအခန်းထဲမှာ ဆေးလိပ်မသောက်ရပါ」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["吸っては　いけません", "吸っても　いいです", "吸わないで　いいです", "吸って　います"]'::jsonb, '吸っては　いけません', 'တားမြစ်ခြင်းကို「Vて-form + は いけません」ဖြင့် ဖော်ပြရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('07f8b4c5-4f40-5198-8fc4-cc8847a75872', '0837afa4-090c-50ca-a864-19475c906437', 3, 'multiple_choice', 'grammar', 'l15_te_mo_ii_decline',
  '「この　カタログを　もらっても　いいですか。」―「すみません、それは　（　　　）。」', '「ဒီကတ်တလောက်ကို ယူလို့ ရပါသလား」―「အားနာပါတယ်၊ အဲဒါက...」ဟု ယဉ်ကျေးစွာ ငြင်းလိုလျှင် ရွေးပါ။', '["ちょっと……", "どうぞ", "いいですよ", "知っています"]'::jsonb, 'ちょっと……', 'ခွင့်တောင်းခြင်းကို ယဉ်ကျေးစွာ ငြင်းဆိုရာတွင်「すみません、ちょっと……」ကို သုံးလေ့ရှိပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ecc13939-5b6f-5315-8a39-77374564a511', '0837afa4-090c-50ca-a864-19475c906437', 4, 'multiple_choice', 'grammar', 'l15_resultant_state_sumu',
  'ミラーさんは　大阪に　（　　　）。（住む）', '「မီလာစံသည် အိုဆာကာမှာ နေထိုင်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["住んでいます", "住みます", "住んでもいいです", "住んではいけません"]'::jsonb, '住んでいます', 'နေထိုင်လျက်ရှိသော အခြေအနေကို「住んでいます」ဖြင့် ဖော်ပြရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e7d6eedf-92c8-5cb9-8a08-94a452768e9b', '0837afa4-090c-50ca-a864-19475c906437', 5, 'multiple_choice', 'grammar', 'l15_resultant_state_kekkon',
  '姉は　去年　結婚しました。今　東京に　住んで、子どもが　います。姉は　（　　　）。', '「အစ်မသည် အိမ်ထောင်ရှိပါသည်」ဟု လက်ရှိအခြေအနေကို ပြောလိုလျှင် ရွေးပါ။', '["結婚しています", "結婚しました", "結婚します", "結婚してもいいです"]'::jsonb, '結婚しています', 'အိမ်ထောင်ပြုပြီး၍ လက်ရှိအိမ်ထောင်ရှိနေသော အခြေအနေကို「結婚しています」ဟု သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b4db0c29-64c1-508b-bb30-29bb243279eb', '0837afa4-090c-50ca-a864-19475c906437', 6, 'fill_in_blank', 'grammar', 'l15_shirimasen',
  '「田中さんの　電話番号を　知っていますか。」―「いいえ、（　　　）。」', '「တနာကာစံ၏ ဖုန်းနံပါတ်ကို သိပါသလား」―「ဟင့်အင်း၊ မသိပါ」ဟု ဖြေရန် ကွက်လပ်ဖြည့်ပါ။', '["知りません", "知っていません", "知りませんでした", "知っています"]'::jsonb, '知りません', '「知っています」၏ အငြင်းပုံစံမှာ「知っていません」မဟုတ်ဘဲ「知りません」သာ ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c58fca3a-c05a-5300-bd4c-b3e9f5712622', '0837afa4-090c-50ca-a864-19475c906437', 7, 'multiple_choice', 'grammar', 'l15_shitte_imasu',
  '「東京の　有名な　お寺を　（　　　）か。」―「はい、知っています。」', '「တိုကျိုက နာမည်ကြီးဘုရားကျောင်းကို သိပါသလား」ဟု မေးလိုလျှင် ရွေးပါ။', '["知っています", "知ります", "知りません", "知っていました"]'::jsonb, '知っています', '「သိထားသလား」ဟု မေးမြန်းရာတွင်「知っていますか」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('de7865f9-1912-5a1e-acaa-cf3928321c79', '0837afa4-090c-50ca-a864-19475c906437', 8, 'multiple_choice', 'grammar', 'l15_particle_ni_landing',
  'ここに　車を　（　　　）は　いけません。', '「ဒီမှာ ကားမရပ်ရပါ」ဟု ဆိုလိုလျှင်「ここに」နှင့် တွဲသုံးမည့် ကြိယာကို ရွေးပါ။', '["止めて", "置いて", "立って", "座って"]'::jsonb, '止めて', 'ကားရပ်ခြင်းကို「車を 止めます」ဟု သုံးပြီး ရပ်နားရာနေရာကို「ここに」ဖြင့် ပြပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f05f3ea9-7ae7-5f54-babb-ee143d0e1392', '0837afa4-090c-50ca-a864-19475c906437', 9, 'multiple_choice', 'grammar', 'l15_ni_vs_de',
  '「大阪（　　　）　住んでいます。」と「パワー電気（　　　）　働いています。」の正しい組み合わせはどれですか。', '「အိုဆာကာမှာ နေထိုင်ပါသည်」နှင့်「ပါဝါလျှပ်စစ်မှာ အလုပ်လုပ်ပါသည်」အတွက် ဝိဘတ်အတွဲကို ရွေးပါ။', '["に・で", "で・に", "に・に", "で・で"]'::jsonb, 'に・で', '「住んでいます」သည်「に」ကို ယူပြီး「働いています」သည်「で」ကို ယူပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('785b4c27-f525-56d2-b882-ecaa654a51d9', '0837afa4-090c-50ca-a864-19475c906437', 10, 'multiple_choice', 'grammar', 'l15_habitual_work',
  'ワンさんは　コンピューターの　ソフトを　（　　　）。（作る・အလုပ်အကိုင်）', '「ဝမ်စံသည် ကွန်ပျူတာဆော့ဖ်ဝဲ ထုတ်လုပ်(ရေးဆွဲ)နေပါသည်」ဟု အလုပ်အကိုင်ကို ဖော်ပြလိုလျှင် ရွေးပါ။', '["作っています", "作ってもいいです", "作ってはいません", "作りました"]'::jsonb, '作っています', 'အလုပ်အကိုင်နှင့် စီးပွားရေးလုပ်ငန်းများကို ဖော်ပြရာတွင်「〜ています」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('2ec6a78b-87bb-5723-9892-27b2d9629e6d', 'e4613c9e-18e9-576f-8200-74ae9c4df12f', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('83257f0c-05c5-52dc-adc9-5dc0dd5edc4a', '2ec6a78b-87bb-5723-9892-27b2d9629e6d', 1, 'sentence_reorder', 'grammar', 'l15_permission_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဒီမှာ စားလို့ ရပါသလား」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["ここで", "食べても", "いいですか"]'::jsonb, 'ここで 食べても いいですか', '「ここで」+「食べても」+「いいですか」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('685e624b-d4a4-5d4a-b520-0a50d4a1790e', '2ec6a78b-87bb-5723-9892-27b2d9629e6d', 2, 'sentence_reorder', 'grammar', 'l15_prohibition_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဒီအခန်းထဲကို မဝင်ရပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["この部屋に", "入っては", "いけません"]'::jsonb, 'この部屋に 入っては いけません', '「この部屋に」+「入っては」+「いけません」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f62cdefd-6103-54eb-87b9-9cd00491f129', '2ec6a78b-87bb-5723-9892-27b2d9629e6d', 3, 'sentence_reorder', 'grammar', 'l15_residence_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကျွန်တော် မိသားစုနှင့်အတူ ကျိုတိုမှာ နေထိုင်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["わたしは", "家族と", "京都に", "住んでいます"]'::jsonb, 'わたしは 家族と 京都に 住んでいます', '「わたしは」+「家族と」+「京都に」+「住んでいます」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('57bcbb67-e020-5848-b79b-2c976557cd4e', '2ec6a78b-87bb-5723-9892-27b2d9629e6d', 4, 'sentence_reorder', 'grammar', 'l15_landing_order',
  '次の言葉を正しく並べて文を作ってください。', '「စားပွဲပေါ်မှာ စာရွက်စာတမ်းတွေ ထားလို့ ရပါသလား」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["机の上に", "資料を", "置いても", "いいですか"]'::jsonb, '机の上に 資料を 置いても いいですか', '「机の上に」+「資料を」+「置いても」+「いいですか」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('73482e16-7082-58a4-9bf7-45b4db630b38', '2ec6a78b-87bb-5723-9892-27b2d9629e6d', 5, 'sentence_reorder', 'grammar', 'l15_shirimasen_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဟင့်အင်း ကျွန်တော် လိပ်စာကို မသိပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["いいえ", "わたしは", "住所を", "知りません"]'::jsonb, 'いいえ わたしは 住所を 知りません', '「いいえ」+「わたしは」+「住所を」+「知りません」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('8fb375b1-ee5e-5d18-9c80-21bb3d1e056f', '2ec6a78b-87bb-5723-9892-27b2d9629e6d', 6, 'multiple_choice', 'reading', 'l15_reading_library',
  '「ここは　図書館です。本を　読んでも　いいですが、大きい　声で　話しては　いけません。」図書館で　何をしては　いけませんか。', '「ဤနေရာသည် စာကြည့်တိုက်ဖြစ်သည်။ စာအုပ်ဖတ်လို့ ရသော်လည်း အသံကျယ်ကျယ် စကားမပြောရပါ」ဟု ရေးထားသည်။ စာကြည့်တိုက်တွင် ဘာမလုပ်ရသနည်း။', '["အသံကျယ်ကျယ် စကားပြောခြင်း", "စာအုပ်ဖတ်ခြင်း", "ထိုင်ခြင်း", "မှတ်စုရေးခြင်း"]'::jsonb, 'အသံကျယ်ကျယ် စကားပြောခြင်း', '「大きい 声で 話しては いけません」ဟု တားမြစ်ထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f3c8815f-277e-5256-a82a-845a39ab41aa', '2ec6a78b-87bb-5723-9892-27b2d9629e6d', 7, 'multiple_choice', 'reading', 'l15_reading_family',
  '「兄は　結婚しています。大阪に　住んでいて、自動車の　会社で　働いています。」お兄さんは　どこで　働いていますか。', '「အစ်ကိုသည် အိမ်ထောင်ရှိပါသည်။ အိုဆာကာမှာ နေထိုင်ပြီး မော်တော်ကားကုမ္ပဏီမှာ အလုပ်လုပ်နေပါသည်」ဟု ရေးထားသည်။ အစ်ကို ဘယ်မှာ အလုပ်လုပ်နေသလဲ။', '["မော်တော်ကားကုမ္ပဏီ", "သွားဆေးခန်း", "ဆံပင်ညှပ်ဆိုင်", "အထက်တန်းကျောင်း"]'::jsonb, 'မော်တော်ကားကုမ္ပဏီ', '「自動車の 会社で 働いています」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a2f1fbb5-ee9c-5e04-89b9-37b5ca894d9f', '2ec6a78b-87bb-5723-9892-27b2d9629e6d', 8, 'multiple_choice', 'reading', 'l15_reading_museum',
  '「この　美術館では　絵の　前で　写真を　撮っては　いけません。でも、ロビーでは　撮っても　いいです。」どこで　写真を　撮ることが　できますか。', '「ဤအနုပညာပြတိုက်တွင် ပန်းချီကားရှေ့၌ ဓာတ်ပုံမရိုက်ရပါ။ သို့သော် ဧည့်ခန်းမ (Lobby) တွင် ရိုက်လို့ရပါသည်」ဟု ရေးထားသည်။ ဘယ်နေရာတွင် ဓာတ်ပုံရိုက်နိုင်သနည်း။', '["ဧည့်ခန်းမ (ロビー)", "ပန်းချီကားရှေ့", "အပြင်ဘက်", "ဘယ်နေရာမှ မရပါ"]'::jsonb, 'ဧည့်ခန်းမ (ロビー)', '「ロビーでは 撮っても いいです」ဟု ခွင့်ပြုထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('edee5847-3f51-5d0d-ac78-0455468995de', 'e4613c9e-18e9-576f-8200-74ae9c4df12f', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('674a429b-a0a0-5c17-a273-56bec79b7710', 'edee5847-3f51-5d0d-ac78-0455468995de', 1, 'listening', 'listening', 'l15_listening_permission',
  '音声を聞いて、男の人は何をしてもいいですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား ဘာလုပ်လို့ ရသလဲ ရွေးပါ။', '["ကတ်တလောက် ယူသွားလို့ရသည်", "ဓာတ်ပုံရိုက်လို့ရသည်", "ဆေးလိပ်သောက်လို့ရသည်", "ကားရပ်လို့ရသည်"]'::jsonb, 'ကတ်တလောက် ယူသွားလို့ရသည်', 'အသံဖိုင်တွင်「この カタログを もらっても いいですか。ええ、どうぞ」ဟု ပြောထားပါသည်။', 'u15_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('12a1497a-1e38-529e-9213-b091489037a9', 'edee5847-3f51-5d0d-ac78-0455468995de', 2, 'listening', 'listening', 'l15_listening_prohibition',
  '音声を聞いて、この部屋で何をしてはいけませんか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဒီအခန်းထဲမှာ ဘာမလုပ်ရသလဲ ရွေးပါ။', '["အစားအသောက် မစားရပါ", "စာမဖတ်ရပါ", "ထိုင်ခုံမှာ မထိုင်ရပါ", "မတ်တတ်မရပ်ရပါ"]'::jsonb, 'အစားအသောက် မစားရပါ', 'အသံဖိုင်တွင်「この 部屋で 食べ物を 食べては いけません」ဟု တားမြစ်ထားပါသည်။', 'u15_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3466ba97-97e3-5fc1-a2fc-5b1cb7cb6861', 'edee5847-3f51-5d0d-ac78-0455468995de', 3, 'listening', 'listening', 'l15_listening_residence',
  '音声を聞いて、サントスさんは今どこに住んでいますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဆန်တိုစံ အခု ဘယ်မှာ နေထိုင်သလဲ ရွေးပါ။', '["ကိုဘေးမြို့", "တိုကျိုမြို့", "ကျိုတိုမြို့", "နာဂိုယာမြို့"]'::jsonb, 'ကိုဘေးမြို့', 'အသံဖိုင်တွင်「わたしは 神戸に 住んでいます」ဟု ဖြေထားပါသည်။', 'u15_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('c0033b5c-56d4-56bf-a6c6-3a585ba3b8f1', 'edee5847-3f51-5d0d-ac78-0455468995de', 4, 'listening', 'listening', 'l15_listening_shirimasen',
  '音声を聞いて、女の人は田中さんの住所を知っていますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသမီး တနာကာစံ၏ လိပ်စာကို သိပါသလား ရွေးပါ။', '["မသိပါ", "သိပါသည်", "မနေ့က သိခဲ့သည်", "မေ့သွားပြီ"]'::jsonb, 'မသိပါ', 'အသံဖိုင်တွင်「いいえ、知りません」ဟု ဖြေထားပါသည်။', 'u15_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('5d77d707-df0e-5684-9833-2cdd82233105', 'edee5847-3f51-5d0d-ac78-0455468995de', 5, 'listening', 'listening', 'l15_listening_occupation',
  '音声を聞いて、山田さんのお兄さんは何を作っていますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ယာမာဒါစံ၏ အစ်ကို ဘာထုတ်လုပ်နေသလဲ ရွေးပါ။', '["ကွန်ပျူတာ ဆော့ဖ်ဝဲ", "မော်တော်ကား", "အဝတ်အစား", "ပရိဘောဂ"]'::jsonb, 'ကွန်ပျူတာ ဆော့ဖ်ဝဲ', 'အသံဖိုင်တွင်「兄は コンピューターの ソフトを 作っています」ဟု ပြောထားပါသည်။', 'u15_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('b9f09530-e4c0-59ba-8da1-8522394c06bc', 'edee5847-3f51-5d0d-ac78-0455468995de', 6, 'listening', 'listening', 'l15_listening_parking',
  '音声を聞いて、どこに自転車を止めてもいいですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး စက်ဘီးကို ဘယ်မှာ ရပ်လို့ ရသလဲ ရွေးပါ။', '["ဘူတာဘေးက စက်ဘီးရပ်နားရာ", "ဆိုင်ရှေ့", "လမ်းမပေါ်", "ပန်းခြံအဝင်ဝ"]'::jsonb, 'ဘူတာဘေးက စက်ဘီးရပ်နားရာ', 'အသံဖိုင်တွင်「駅の 隣の 自転車置き場に 止めても いいです」ဟု ပြောထားပါသည်။', 'u15_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.units (id, level, sort_order, title_ja, title_my, version, published)
values ('11be7109-a73a-595e-bd4c-6cd60021da03', 'N5', 16, '第16課：て形での接続と描写', 'သင်ခန်းစာ ၁၆ - ဝါကျချိတ်ဆက်ခြင်း၊ အစဉ်လိုက်လုပ်ဆောင်ခြင်းနှင့် ပုံပန်းသဏ္ဌာန်', 1, false)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  sort_order = excluded.sort_order;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('c81c8482-795f-5b3e-b03f-1b8ad66836de', '11be7109-a73a-595e-bd4c-6cd60021da03', 1, '語彙と漢字', 'ဝေါဟာရနှင့် ခန်းဂျီး', '[{"id": "u16_c01", "card_type": "grammar", "title_ja": "V1て、V2て、V3", "title_my": "လုပ်ဆောင်ချက်များကို အစဉ်လိုက် ချိတ်ဆက်ခြင်း (〜て、〜て)", "grammar_pattern": "V1て-form、V2て-form、V3ます / ました", "grammar_tag": "te_form_verb_chaining", "body_my": "အချိန်အစဉ်လိုက် ဆက်တိုက်ပြုလုပ်သော လုပ်ဆောင်ချက်များကို ကြိယာ て-ပုံစံဖြင့် ချိတ်ဆက်ပြောဆိုနိုင်သည်။ ဝါကျတစ်ခုလုံး၏ ကာလ (ပစ္စုပ္ပန်/အတိတ်) ကို နောက်ဆုံးကြိယာကသာ ဆုံးဖြတ်ပေးသည်။", "examples": [{"ja": "朝(あさ) ジョギングをして、シャワーを 浴(あ)びて、会社(かいしゃ)へ 行(い)きます。", "my": "မနက်ပိုင်း ရွရွပြေးပြီး ရေပန်းချိုးကာ ကုမ္ပဏီသို့ သွားပါသည်။"}, {"ja": "きのう 図書館(としょかん)へ 行(い)って、本(ほん)を 借(か)りました。", "my": "မနေ့က စာကြည့်တိုက်သို့ သွားပြီး စာအုပ်ငှားခဲ့ပါသည်။"}]}, {"id": "u16_c02", "card_type": "grammar", "title_ja": "い-Adj くて / な-Adj で / Noun で", "title_my": "နာမဝိသေသနနှင့် နာမ် ဝါကျချိတ်ဆက်ခြင်း (〜くて / 〜で)", "grammar_pattern": "い-Adj(〜い→くて)、〜 / な-Adj で、〜 / Noun で、〜", "grammar_tag": "adjective_and_noun_clause_linking", "body_my": "ဂုဏ်သတ္တိ ၂ ခုနှင့်အထက်ကို တွဲဖက်ဖော်ပြလိုလျှင် い-နာမဝိသေသနကို 〜い ဖြုတ်၍ 〜くて (大きくて) ဟုပြောင်းပြီး な-နာမဝိသေသနနှင့် နာမ်ကို 〜で (静かで, 独身で) ဟု ချိတ်ဆက်ရသည်။ အဓိပ္ပာယ်ဆန့်ကျင်ဘက် (ဈေးပေါသော်လည်း အရသာမကောင်း) ဖြစ်လျှင်「が」ကို သုံးရသည်။", "examples": [{"ja": "この 町(まち)は 静(しず)かで、きれいです。", "my": "ဒီမြို့က တိတ်ဆိတ်ပြီး သန့်ရှင်းလှပပါသည်။"}, {"ja": "あの レストランは 安(やす)くて、おいしいです。", "my": "ဟိုစားသောက်ဆိုင်က ဈေးပေါပြီး အရသာရှိပါသည်။"}]}, {"id": "u16_c03", "card_type": "grammar", "title_ja": "V1てから、V2", "title_my": "「〜ပြီးနောက်」အစဉ်လိုက်လုပ်ဆောင်မှု (〜てから)", "grammar_pattern": "V1て-form + から、V2", "grammar_tag": "sequential_precondition_te_kara", "body_my": "V1 ပြီးဆုံးသွားပြီးနောက်မှ V2 ကို ပြုလုပ်ကြောင်း အလေးပေးပြောလိုလျှင်「V1てから、V2」ကို သုံးသည်။ ဝါကျတစ်ကြောင်းတွင် 〜てから ကို တစ်ကြိမ်သာ သုံးလေ့ရှိပြီး အတိတ်ကာလဖြစ်စေကာမူ V1 သည် て-ပုံစံအတိုင်းသာ နေရသည်။", "examples": [{"ja": "仕事(しごと)が 終(お)わってから、飲(の)みに 行(い)きます。", "my": "အလုပ်ပြီးပြီးနောက် သောက်ဖို့ သွားပါမည်။"}, {"ja": "昼(ひる)ごはんを 食(た)べてから、勉強(べんきょう)しました。", "my": "နေ့လယ်စာစားပြီးနောက် စာလေ့လာခဲ့ပါသည်။"}]}, {"id": "u16_c04", "card_type": "grammar", "title_ja": "N1 は N2 が Adjective", "title_my": "ကိုယ်အင်္ဂါနှင့် လက္ခဏာဖော်ပြပုံစံ (N1 は N2 が Adj)", "grammar_pattern": "Topic は Attribute が Adjective です", "grammar_tag": "topic_wa_attribute_ga_adjective", "body_my": "လူ၊ နေရာ သို့မဟုတ် အရာဝတ္ထု (N1 は) ၏ သီးခြားအစိတ်အပိုင်း သို့မဟုတ် လက္ခဏာ (N2 が) ကို ဖော်ပြလိုလျှင်「N1 は N2 が Adjective です」ပုံစံကို သုံးရသည်။ ဥပမာ - ဆံပင်ရှည်သည် (髪が長いです)၊ အရပ်မြင့်သည် (背が高いです)။", "examples": [{"ja": "マリアさんは 髪(かみ)が 長(なが)くて、きれいです。", "my": "မာရီယာစံက ဆံပင်ရှည်ပြီး လှပပါသည်။"}, {"ja": "大阪(おおさか)は 食べ物(たべもの)が おいしいです。", "my": "အိုဆာကာက အစားအသောက် ကောင်းမွန်ပါသည်။"}]}, {"id": "u16_c05", "card_type": "grammar", "title_ja": "どうやって・どの Noun", "title_my": "နည်းလမ်းမေးခြင်း「どうやって」နှင့်「どの Noun」", "grammar_pattern": "どうやって + V ますか / どの + Noun", "grammar_tag": "interrogative_method_douyatte", "body_my": "「どうやって」သည် လုပ်နည်းလုပ်ဟန် သို့မဟုတ် သွားလာမှုလမ်းကြောင်း (ဘယ်လိုလုပ်ပြီး / ဘယ်လိုသွားရမလဲ) ကို မေးမြန်းရာတွင် သုံးသည်။「どの Noun」သည် ၃ ခုနှင့်အထက်ထဲမှ「ဘယ်〜လဲ」ဟု နာမ်နှင့်တွဲ၍ မေးခြင်းဖြစ်သည်။", "examples": [{"ja": "大学(だいがく)まで どうやって 行(い)きますか。", "my": "တက္ကသိုလ်အထိ ဘယ်လိုသွားပါသလဲ။"}, {"ja": "サントスさんは どの 人(ひと)ですか。", "my": "ဆန်တိုစံက ဘယ်သူ(ဘယ်တစ်ယောက်)လဲ။"}]}, {"id": "u16_c06", "card_type": "vocab", "title_ja": "乗ります(に)・降ります(を)・入ります(に)・出ます(を)", "title_my": "စီးခြင်း・ဝင်ခြင်း「に」နှင့် ဆင်းခြင်း・ထွက်ခြင်း「を」", "grammar_pattern": "電車に乗る・大学に入る (に) / 電車を降りる・大学を出る (を)", "grammar_tag": "boarding_ni_vs_alighting_wo", "body_my": "ယာဉ်စီးလျှင် 電車に乗ります (に)၊ တက္ကသိုလ်ဝင်လျှင် 大学に入ります (に) ကို သုံးရပြီး ယာဉ်ပေါ်မှဆင်းလျှင် 電車を降ります (を)၊ ဘွဲ့ရ/ထွက်လျှင် 大学を出ます (を)၊ ကုမ္ပဏီမှထွက်လျှင် 会社をやめます (を) ဟု ဝိဘတ် を ကို သုံးရသည်။", "examples": [{"ja": "京都駅(きょうとえき)で 地下鉄(ちかてつ)に 乗(の)り換(か)えます。", "my": "ကျိုတိုဘူတာမှာ မြေအောက်ရထား ပြောင်းစီးပါသည်။"}, {"ja": "来年(らいねん) 大学(だいがく)を 出(で)ます。", "my": "နောက်နှစ် တက္ကသိုလ်က ဘွဲ့ရ(ထွက်)ပါမည်။"}]}]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a5669ab7-aeca-5491-b430-c64fe7220921', 'c81c8482-795f-5b3e-b03f-1b8ad66836de', 1, 'multiple_choice', 'vocab', 'l16_vocab_norimasu_orimasu',
  '「乗ります」と「降ります」の意味の組み合わせはどれですか。', '「乗ります（のります）」 နှင့် 「降ります（おります）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["စီးသည်・ဆင်းသည်", "ဝင်သည်・ထွက်သည်", "ထည့်သည်・ထုတ်သည်", "တွန်းသည်・ဆွဲသည်"]'::jsonb, 'စီးသည်・ဆင်းသည်', '「乗ります」(のります) သည်「စီးသည်」ဖြစ်ပြီး「降ります」(おります) သည်「ဆင်းသည်」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('09c33594-241e-5df0-95df-8dee15011a24', 'c81c8482-795f-5b3e-b03f-1b8ad66836de', 2, 'multiple_choice', 'vocab', 'l16_vocab_norikaemasu',
  '「乗り換えます」の意味はどれですか。', '「乗り換えます（のりかえます）」 ၏ အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["(ယာဉ်) ပြောင်းစီးသည်", "ရေပန်းချိုးသည်", "အလုပ်ထွက်သည်", "ခလုတ်နှိပ်သည်"]'::jsonb, '(ယာဉ်) ပြောင်းစီးသည်', '「乗り換えます」(のりかえます) သည် ရထား・ဘတ်စ်ကား စသည်ကို「ပြောင်းစီးသည်」ဟု အဓိပ္ပာယ်ရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('3c230544-a5e3-54f3-8d91-a29cf62e03ee', 'c81c8482-795f-5b3e-b03f-1b8ad66836de', 3, 'multiple_choice', 'vocab', 'l16_vocab_wakai_nagai',
  '「若い」と「短い」の意味の組み合わせはどれですか。', '「若い（わかい）」 နှင့် 「短い（みじかい）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ငယ်ရွယ်သော・တိုတောင်းသော", "အသက်ကြီးသော・ရှည်လျားသော", "လင်းထိန်သော・မှောင်မိုက်သော", "အရပ်မြင့်သော・ဉာဏ်ကောင်းသော"]'::jsonb, 'ငယ်ရွယ်သော・တိုတောင်းသော', '「若い」သည်「ငယ်ရွယ်သော」ဖြစ်ပြီး「短い」သည်「တိုတောင်းသော」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('11741cfc-b01e-5fdc-8b50-a6e85e2f023c', 'c81c8482-795f-5b3e-b03f-1b8ad66836de', 4, 'multiple_choice', 'vocab', 'l16_vocab_body_parts',
  '「顔」「目」「耳」「口」の正しい組み合わせはどれですか。', '「顔・目・耳・口」 ၏ မှန်ကန်သော အဓိပ္ပာယ်အစီအစဉ်ကို ရွေးပါ။', '["မျက်နှာ・မျက်လုံး・နားရွက်・ပါးစပ်", "ဦးခေါင်း・ဆံပင်・သွား・ခြေထောက်", "ခန္ဓာကိုယ်・ဗိုက်・မျက်လုံး・နားရွက်", "မျက်နှာ・သွား・ပါးစပ်・ဆံပင်"]'::jsonb, 'မျက်နှာ・မျက်လုံး・နားရွက်・ပါးစပ်', '「顔」(かお)＝မျက်နှာ・「目」(め)＝မျက်လုံး・「耳」(みみ)＝နားရွက်・「口」(くち)＝ပါးစပ် ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('d9c1f275-4d1a-5c01-bd92-b48445358191', 'c81c8482-795f-5b3e-b03f-1b8ad66836de', 5, 'multiple_choice', 'vocab', 'l16_vocab_jinja_otera',
  '「お寺」と「神社」の意味の組み合わせはどれですか。', '「お寺（おてら）」 နှင့် 「神社（じんじゃ）」 ၏ အဓိပ္ပာယ်အတွဲမှာ အဘယ်နည်း။', '["ဗုဒ္ဓဘာသာဘုရားကျောင်း・ရှင်တိုနတ်ကွန်း", "တက္ကသိုလ်・အထက်တန်းကျောင်း", "ဘဏ်・စာတိုက်", "ပန်းခြံ・ပြတိုက်"]'::jsonb, 'ဗုဒ္ဓဘာသာဘုရားကျောင်း・ရှင်တိုနတ်ကွန်း', '「お寺」သည်「ဗုဒ္ဓဘာသာဘုရားကျောင်း」ဖြစ်ပြီး「神社」သည်「ရှင်တိုနတ်ကွန်း」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1ed44ee0-244f-5f00-8419-50b8b1db8e29', 'c81c8482-795f-5b3e-b03f-1b8ad66836de', 6, 'multiple_choice', 'vocab', 'l16_vocab_atm',
  '「暗証番号」と「確認」の読み方はどれですか。', '「暗証番号」 နှင့် 「確認」 ၏ အသံထွက်အတွဲမှာ အဘယ်နည်း။', '["あんしょうばんごう・かくにん", "きんがく・りゅうがくせい", "からだ・あたま", "みどり・あかるい"]'::jsonb, 'あんしょうばんごう・かくにん', '「暗証番号」ကို「あんしょうばんごう」(PIN နံပါတ်) နှင့်「確認」ကို「かくにん」(အတည်ပြုစစ်ဆေးခြင်း) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1321f372-63e3-54c8-9705-400f7bac2cf6', 'c81c8482-795f-5b3e-b03f-1b8ad66836de', 7, 'multiple_choice', 'vocab', 'l16_kanji_ryuugakusei',
  '「留学生」の読み方と意味はどれですか。', '「留学生」 ၏ အသံထွက်နှင့် အဓိပ္ပာယ်မှာ အဘယ်နည်း။', '["りゅうがくせい (နိုင်ငံခြားပညာတော်သင်ကျောင်းသား)", "がくせい (ကျောင်းသား)", "せんせい (ဆရာ)", "かいしゃいん (ကုမ္ပဏီဝန်ထမ်း)"]'::jsonb, 'りゅうがくせい (နိုင်ငံခြားပညာတော်သင်ကျောင်းသား)', '「留学生」ကို「りゅうがくせい」(နိုင်ငံခြားပညာတော်သင်ကျောင်းသား) ဟု ဖတ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('9d3fd30e-ade7-52bc-9e84-582dd78886a7', 'c81c8482-795f-5b3e-b03f-1b8ad66836de', 8, 'multiple_choice', 'vocab', 'l16_vocab_madamada',
  '「日本語が 上手ですね。」とほめられたときの謙遜の返事はどれですか。', '「ဂျပန်စကား တော်လိုက်တာ」ဟု ချီးကျူးခံရလျှင် နှိမ့်ချဖြေကြားရမည့် စကားကို ရွေးပါ။', '["いいえ、まだまだです", "はい、とても上手です", "お引き出しですか", "まず、ボタンを押します"]'::jsonb, 'いいえ、まだまだです', 'ချီးကျူးခံရသည့်အခါ「いいえ、まだまだです」(ဟင့်အင်း အများကြီးလိုပါသေးတယ်) ဟု နှိမ့်ချဖြေလေ့ရှိပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('1bfb72fc-f366-59a9-8794-9b4937c27399', 'c81c8482-795f-5b3e-b03f-1b8ad66836de', 9, 'kanji_draw', 'vocab', 'l16_kanji_noru',
  '「の（ります）」（စီးသည်）の漢字「乗」を書いてください。', '「乗」(စီးသည်) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '乗', '「乗」သည် ယာဉ်ပေါ်သို့ တက်စီးနေပုံကို ကိုယ်စားပြုပြီး ၉ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0f399a35-adc4-53ee-b623-bdde9e125f79', 'c81c8482-795f-5b3e-b03f-1b8ad66836de', 10, 'kanji_draw', 'vocab', 'l16_kanji_nagai',
  '「なが（い）」（ရှည်လျားသော）の漢字「長」を書いてください。', '「長」(ရှည်လျားသော) ခန်ဂျိကို ရေးဆွဲပါ။', '[]'::jsonb, '長', '「長」သည် ဆံပင်ရှည်သော လူကြီးပုံစံမှ ဆင်းသက်လာပြီး ၈ ချက်ဖြင့် ရေးသားရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', '11be7109-a73a-595e-bd4c-6cd60021da03', 2, '文法と助詞', 'သဒ္ဒါနှင့် ဝိဘတ်များ', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('45276e16-af9a-537d-96d0-ca0d648eb155', 'e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', 1, 'multiple_choice', 'grammar', 'l16_te_chaining',
  'きのう　京都へ　（　　　）、お寺を　見ました。（行く）', '「မနေ့က ကျိုတိုသို့ သွားပြီး ဘုရားကျောင်းကို ကြည့်ခဲ့ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["行って", "行て", "行った", "行きて"]'::jsonb, '行って', '「行きます」၏ て-ပုံစံ ခြွင်းချက်မှာ「行って」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('45f26e75-d776-5af7-9000-8623eb4b4742', 'e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', 2, 'multiple_choice', 'grammar', 'l16_te_chaining_tense',
  '毎朝　シャワーを　浴びて、朝ごはんを　食べて、学校へ　（　　　）。', '「မနက်တိုင်း ရေပန်းချိုးပြီး မနက်စာစားကာ ကျောင်းသို့ သွားပါသည်」ဟု ဆိုလိုလျှင် နောက်ဆုံးကြိယာကို ရွေးပါ။', '["行きます", "行く", "行って", "行きました"]'::jsonb, '行きます', '「毎朝」(မနက်တိုင်း) ဖြစ်သောကြောင့် နောက်ဆုံးကြိယာကို ပစ္စုပ္ပန်ပုံစံ「行きます」ထားရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('97f15381-bdc5-541a-9d73-625489657d91', 'e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', 3, 'multiple_choice', 'grammar', 'l16_i_adj_kute',
  'この　部屋は　（　　　）、明るいです。（広い）', '「ဒီအခန်းက ကျယ်ဝန်းပြီး လင်းထိန်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["広くて", "広いで", "広いし", "広くで"]'::jsonb, '広くて', 'い-နာမဝိသေသန (広い) ကို ချိတ်ဆက်ရာတွင် 〜い ဖြုတ်၍「〜くて」(広くて) ဟု ပြောင်းရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('ba5518f0-7855-544f-98d0-ea806fef6bbb', 'e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', 4, 'multiple_choice', 'grammar', 'l16_na_adj_de',
  'マリアさんは　（　　　）、親切です。（きれいだ）', '「မာရီယာစံက လှပပြီး ကြင်နာတတ်ပါသည်」ဟု ဆိုလိုလျှင် မှန်ကန်သော ပုံစံကို ရွေးပါ။', '["きれいで", "きれいくて", "きれいなで", "きれい"]'::jsonb, 'きれいで', '「きれいだ」သည် な-နာမဝိသေသန ဖြစ်သောကြောင့် ချိတ်ဆက်ရာတွင်「きれいで」ဖြစ်ပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('0d7acabe-5ea0-50c4-844e-2f2c4f301e3a', 'e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', 5, 'multiple_choice', 'grammar', 'l16_te_kara',
  '昼ごはんを　（　　　）、友達と　映画を　見に　行きました。（食べる）', '「နေ့လယ်စာစားပြီးနောက် သူငယ်ချင်းနှင့် ရုပ်ရှင်သွားကြည့်ခဲ့ပါသည်」ဟု ဆိုလိုလျှင် ရွေးပါ။', '["食べてから", "食べってから", "食べたから", "食べますから"]'::jsonb, '食べてから', '「Vて-form + から」သည် အတိတ်ကာလဝါကျတွင်လည်း「食べてから」ပုံစံအတိုင်းသာ နေရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bb905ad1-cc7c-5620-9ad8-faaed085f770', 'e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', 6, 'fill_in_blank', 'grammar', 'l16_wa_ga_adj',
  'ミラーさんは　背（　　　）　高いです。', '「မီလာစံက အရပ်မြင့်ပါသည်」ဟု ဖြစ်စေရန် ကွက်လပ်ဖြည့်ပါ။', '["が", "を", "に", "で"]'::jsonb, 'が', '「N1 は N2 が Adjective」ပုံစံဖြင့် ကိုယ်အင်္ဂါ/လက္ခဏာနောက်တွင်「が」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('149c448c-aa1a-5280-996a-091e6dcf9c12', 'e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', 7, 'multiple_choice', 'grammar', 'l16_douyatte',
  '「駅まで　（　　　）　行きますか。」―「バスに　乗って、行きます。」', '「ဘူတာရုံအထိ ဘယ်လိုသွားပါသလဲ」ဟု မေးလိုလျှင် မှန်ကန်သော မေးခွန်းစကားလုံးကို ရွေးပါ။', '["どうやって", "どれ", "どの", "だれ"]'::jsonb, 'どうやって', 'နည်းလမ်း・လမ်းကြောင်း မေးမြန်းရာတွင်「どうやって」ကို သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('886b481a-46c9-54a2-863c-ef835270d354', 'e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', 8, 'multiple_choice', 'grammar', 'l16_dono_noun',
  '「カリナさんは　（　　　）　人ですか。」―「あの　髪が　長い　人です。」', '「ကာရီနာစံက ဘယ်သူ(ဘယ်တစ်ယောက်)လဲ」ဟု နာမ်「人」နှင့်တွဲမေးလိုလျှင် ရွေးပါ။', '["どの", "どれ", "どこ", "どう"]'::jsonb, 'どの', 'နာမ်「人」ရှေ့တွင် ၃ ခုနှင့်အထက်ထဲမှ ရွေးမေးရာ၌「どの 人」ဟု သုံးရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('e7c7b8b1-c19a-5feb-b6e3-3680f2b1ada2', 'e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', 9, 'multiple_choice', 'grammar', 'l16_boarding_alighting',
  '大阪駅で　電車（　　　）　乗って、京都駅で　（　　　）　降ります。', '「အိုဆာကာဘူတာမှာ ရထားစီးပြီး ကျိုတိုဘူတာမှာ ဆင်းပါသည်」ဟု ဆိုလိုလျှင် ဝိဘတ်အတွဲကို ရွေးပါ။', '["に・電車を", "を・電車に", "で・電車に", "へ・電車を"]'::jsonb, 'に・電車を', '「乗ります」သည်「に」ကို ယူပြီး「降ります」သည်「を」ကို ယူပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('fcd11371-61d6-5996-bd35-eef1f7e77330', 'e6b4f4ba-0cef-5f4f-8b1b-efaa0c2a777a', 10, 'multiple_choice', 'grammar', 'l16_contrast_ga',
  'この　店は　安い（　　　）、あまり　おいしくないです。', '「ဒီဆိုင်က ဈေးပေါပေမဲ့ သိပ်အရသာမကောင်းပါဘူး」ဟု ဆန့်ကျင်ဘက် ချိတ်ဆက်လိုလျှင် ရွေးပါ။', '["ですが", "くて", "で", "から"]'::jsonb, 'ですが', 'အကောင်းနှင့် အဆိုး ဆန့်ကျင်ဘက်အဓိပ္ပာယ်ကို「〜くて」ဖြင့် မတွဲရဘဲ「〜ですが」ဖြင့် တွဲရပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('dcb24410-9879-579a-916e-2ca81a0be39b', '11be7109-a73a-595e-bd4c-6cd60021da03', 3, '文の組み立て・読解', 'ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('15c74554-0ade-5be4-92a8-72f77671d23e', 'dcb24410-9879-579a-916e-2ca81a0be39b', 1, 'sentence_reorder', 'grammar', 'l16_te_chain_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဘူတာမှာ ရထားစီးပြီး ကုမ္ပဏီသို့ သွားပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["駅で", "電車に", "乗って", "会社へ", "行きます"]'::jsonb, '駅で 電車に 乗って 会社へ 行きます', '「駅で」+「電車に」+「乗って」+「会社へ」+「行きます」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('12726ac8-c1bf-5df8-8e5f-ba1a7899e8da', 'dcb24410-9879-579a-916e-2ca81a0be39b', 2, 'sentence_reorder', 'grammar', 'l16_te_kara_order',
  '次の言葉を正しく並べて文を作ってください。', '「အလုပ်ပြီးပြီးနောက် စားသောက်ဆိုင်သို့ သွားပါမည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["仕事が", "終わってから", "レストランへ", "行きます"]'::jsonb, '仕事が 終わってから レストランへ 行きます', '「仕事が」+「終わってから」+「レストランへ」+「行きます」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('276f349c-4f83-5283-94f2-b78b5b2b12af', 'dcb24410-9879-579a-916e-2ca81a0be39b', 3, 'sentence_reorder', 'grammar', 'l16_adj_link_order',
  '次の言葉を正しく並べて文を作ってください。', '「ဒီပန်းခြံက စိမ်းလန်းပြီး တိတ်ဆိတ်ပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["この公園は", "緑が", "多くて", "静かです"]'::jsonb, 'この公園は 緑が 多くて 静かです', '「この公園は」+「緑が」+「多くて」+「静かです」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('21116063-e062-5922-9415-397a3423a184', 'dcb24410-9879-579a-916e-2ca81a0be39b', 4, 'sentence_reorder', 'grammar', 'l16_wa_ga_adj_order',
  '次の言葉を正しく並べて文を作ってください。', '「မာရီယာစံက ဆံပင်ရှည်ပြီး လှပပါသည်」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["マリアさんは", "髪が", "長くて", "きれいです"]'::jsonb, 'マリアさんは 髪が 長くて きれいです', '「マリアさんは」+「髪が」+「長くて」+「きれいです」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('31ebe965-e1be-57fb-84a6-02721b85958e', 'dcb24410-9879-579a-916e-2ca81a0be39b', 5, 'sentence_reorder', 'grammar', 'l16_douyatte_order',
  '次の言葉を正しく並べて文を作ってください。', '「ကတ်ထည့်ပြီး ခလုတ်ကို နှိပ်ပါ」ဟု ဖြစ်စေရန် စကားလုံးများကို စီပါ။', '["カードを", "入れて", "ボタンを", "押してください"]'::jsonb, 'カードを 入れて ボタンを 押してください', '「カードを」+「入れて」+「ボタンを」+「押してください」ဟု စီရပါမည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('7e4ddcb0-8f51-5d96-9d37-b94e75528c6f', 'dcb24410-9879-579a-916e-2ca81a0be39b', 6, 'multiple_choice', 'reading', 'l16_reading_commute',
  '「毎朝　家から　バスに　乗って、駅で　地下鉄に　乗り換えます。それから　会社へ　行きます。」この人は　駅で　何を　しますか。', '「မနက်တိုင်း အိမ်ကနေ ဘတ်စ်ကားစီးပြီး ဘူတာမှာ မြေအောက်ရထား ပြောင်းစီးပါတယ်။ ပြီးတော့ ကုမ္ပဏီသို့ သွားပါတယ်」ဟု ရေးထားသည်။ ဤသူ ဘူတာမှာ ဘာလုပ်သနည်း။', '["မြေအောက်ရထား ပြောင်းစီးသည်", "ဘတ်စ်ကား စီးသည်", "ကုမ္ပဏီမှ ထွက်သည်", "ရေပန်းချိုးသည်"]'::jsonb, 'မြေအောက်ရထား ပြောင်းစီးသည်', '「駅で 地下鉄に 乗り換えます」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f370fd52-5f47-5199-93ad-06480fa374f9', 'dcb24410-9879-579a-916e-2ca81a0be39b', 7, 'multiple_choice', 'reading', 'l16_reading_atm',
  '「まず　キャッシュカードを　入れます。次に　暗証番号を　押してから、金額を　確認します。」暗証番号を　押した後で　何を　しますか。', '「ပထမဦးဆုံး ငွေထုတ်ကတ် ထည့်ပါမည်။ နောက်တစ်ဆင့် PIN နံပါတ်နှိပ်ပြီးနောက် ငွေပမာဏကို စစ်ဆေးပါမည်」ဟု ရေးထားသည်။ PIN နံပါတ်နှိပ်ပြီးနောက် ဘာလုပ်သနည်း။', '["ငွေပမာဏကို စစ်ဆေးသည်", "ငွေထုတ်ကတ် ထည့်သည်", "အလုပ်ထွက်သည်", "တက္ကသိုလ်ဝင်သည်"]'::jsonb, 'ငွေပမာဏကို စစ်ဆေးသည်', '「暗証番号を 押してから、金額を 確認します」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('42d896d4-f653-51b8-ab3e-62903045d779', 'dcb24410-9879-579a-916e-2ca81a0be39b', 8, 'multiple_choice', 'reading', 'l16_reading_kyoto',
  '「京都は　古い　お寺や　神社が　多くて、とても　きれいな　町です。春は　特に　桜が　きれいです。」京都は　どんな　町ですか。', '「ကျိုတိုသည် ရှေးဟောင်းဘုရားကျောင်းနှင့် နတ်ကွန်းများ ပေါများပြီး အလွန်လှပသော မြို့ဖြစ်သည်။ နွေဦးတွင် အထူးသဖြင့် ချယ်ရီပန်းများ လှပပါသည်」ဟု ရေးထားသည်။ ကျိုတိုသည် ဘယ်လိုမြို့နည်း။', '["ရှေးဟောင်းဘုရားကျောင်း・နတ်ကွန်းများ ပေါများပြီး လှပသောမြို့", "အသစ်ဖြစ်ပြီး ဆူညံသောမြို့", "မှောင်မိုက်ပြီး ကျဉ်းမြောင်းသောမြို့", "စက်ရုံများ ပေါများသောမြို့"]'::jsonb, 'ရှေးဟောင်းဘုရားကျောင်း・နတ်ကွန်းများ ပေါများပြီး လှပသောမြို့', '「古い お寺や 神社が 多くて、とても きれいな 町です」ဟု ဖော်ပြထားပါသည်။', null, 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)
values ('c77a0c00-95b7-5726-91a5-a899d804565f', '11be7109-a73a-595e-bd4c-6cd60021da03', 4, '聴解', 'နားထောင်မှုစွမ်းရည်', '[]'::jsonb)
on conflict (id) do update set
  title_ja = excluded.title_ja,
  title_my = excluded.title_my,
  study_cards = excluded.study_cards;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('f0bfca3f-ec04-5bbc-9b95-aa9df45adf86', 'c77a0c00-95b7-5726-91a5-a899d804565f', 1, 'listening', 'listening', 'l16_listening_morning',
  '音声を聞いて、男の人は朝ごはんを食べてから何をしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး အမျိုးသား မနက်စာစားပြီးနောက် ဘာလုပ်သလဲ ရွေးပါ။', '["ကုမ္ပဏီသို့ သွားသည်", "ရွရွပြေးသည်", "ရေပန်းချိုးသည်", "စာအုပ်ဖတ်သည်"]'::jsonb, 'ကုမ္ပဏီသို့ သွားသည်', 'အသံဖိုင်တွင်「朝ごはんを 食べてから、会社へ 行きます」ဟု ပြောထားပါသည်။', 'u16_l04_q01.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('eb6a3717-2d15-5a27-aeda-86b5c6dc772d', 'c77a0c00-95b7-5726-91a5-a899d804565f', 2, 'listening', 'listening', 'l16_listening_route',
  '音声を聞いて、大学までどうやって行きますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး တက္ကသိုလ်အထိ ဘယ်လိုသွားသလဲ ရွေးပါ။', '["ရထားစီးပြီး ဘတ်စ်ကားပြောင်းစီးသည်", "စက်ဘီးစီးသွားသည်", "လမ်းလျှောက်သွားသည်", "တက္ကစီစီးသွားသည်"]'::jsonb, 'ရထားစီးပြီး ဘတ်စ်ကားပြောင်းစီးသည်', 'အသံဖိုင်တွင်「電車に 乗って、駅前で バスに 乗り換えます」ဟု ပြောထားပါသည်။', 'u16_l04_q02.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('70c19a25-8682-5824-bb9d-f8aafdc156c0', 'c77a0c00-95b7-5726-91a5-a899d804565f', 3, 'listening', 'listening', 'l16_listening_appearance',
  '音声を聞いて、カリナさんはどの人ですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ကာရီနာစံက ဘယ်သူလဲ ရွေးပါ။', '["အရပ်မြင့်ပြီး ဆံပင်တိုသောသူ", "အရပ်ပုပြီး ဆံပင်ရှည်သောသူ", "မျက်မှန်တပ်ထားသောသူ", "အင်္ကျီအနီဝတ်ထားသောသူ"]'::jsonb, 'အရပ်မြင့်ပြီး ဆံပင်တိုသောသူ', 'အသံဖိုင်တွင်「背が 高くて、髪が 短い 人です」ဟု ဖော်ပြထားပါသည်။', 'u16_l04_q03.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('96645f21-0817-5cfa-832c-58afdcf355be', 'c77a0c00-95b7-5726-91a5-a899d804565f', 4, 'listening', 'listening', 'l16_listening_atm',
  '音声を聞いて、銀行の機械で最初に何をしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး ဘဏ်စက်မှာ ပထမဦးဆုံး ဘာလုပ်ရသလဲ ရွေးပါ။', '["ကတ်ထည့်သည်", "PIN နံပါတ်နှိပ်သည်", "ငွေပမာဏစစ်ဆေးသည်", "ခလုတ်နှိပ်သည်"]'::jsonb, 'ကတ်ထည့်သည်', 'အသံဖိုင်တွင်「まず カードを 入れて、次に 暗証番号を 押します」ဟု ပြောထားပါသည်။', 'u16_l04_q04.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('a12ab356-12bc-50ba-8737-4edcd5291ba0', 'c77a0c00-95b7-5726-91a5-a899d804565f', 5, 'listening', 'listening', 'l16_listening_town',
  '音声を聞いて、奈良はどんな町ですか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နာရာမြို့က ဘယ်လိုမြို့လဲ ရွေးပါ။', '["တိတ်ဆိတ်ပြီး စိမ်းလန်းစိုပြည်သောမြို့", "ဆူညံပြီး လူများသောမြို့", "မှောင်မိုက်သောမြို့", "ဈေးကြီးသောမြို့"]'::jsonb, 'တိတ်ဆိတ်ပြီး စိမ်းလန်းစိုပြည်သောမြို့', 'အသံဖိုင်တွင်「奈良は 静かで、緑が 多い 町です」ဟု ပြောထားပါသည်။', 'u16_l04_q05.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

insert into public.questions (
  id, lesson_id, sort_order, type, skill, grammar_tag,
  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status
)
values ('bef91848-71fb-59b3-b1e9-bdc85afa7d4f', 'c77a0c00-95b7-5726-91a5-a899d804565f', 6, 'listening', 'listening', 'l16_listening_graduate',
  '音声を聞いて、留学生は来年何をしますか選んでください。', 'အသံဖိုင်ကို နားထောင်ပြီး နိုင်ငံခြားကျောင်းသား နောက်နှစ် ဘာလုပ်မလဲ ရွေးပါ။', '["တက္ကသိုလ်မှ ဘွဲ့ရပြီး ဂျပန်ကုမ္ပဏီမှာ အလုပ်လုပ်မည်", "နိုင်ငံရင်းသို့ ပြန်မည်", "တက္ကသိုလ်အသစ် ဝင်မည်", "ရွရွပြေးမည်"]'::jsonb, 'တက္ကသိုလ်မှ ဘွဲ့ရပြီး ဂျပန်ကုမ္ပဏီမှာ အလုပ်လုပ်မည်', 'အသံဖိုင်တွင်「来年 大学を 出てから、日本の 会社で 働きます」ဟု ပြောထားပါသည်။', 'u16_l04_q06.mp3', 'draft')
on conflict (id) do update set
  prompt_ja = excluded.prompt_ja,
  prompt_my = excluded.prompt_my,
  options = excluded.options,
  correct_answer = excluded.correct_answer,
  explanation_my = excluded.explanation_my,
  audio_path = excluded.audio_path;

commit;