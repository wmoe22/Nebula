import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';

class StudyGuideEntry {
  const StudyGuideEntry({
    required this.id,
    required this.slug,
    required this.category,
    required this.titleEn,
    required this.titleMy,
    required this.summaryEn,
    required this.summaryMy,
    required this.bodyMdEn,
    required this.bodyMdMy,
    required this.sortOrder,
  });

  factory StudyGuideEntry.fromRow(Map<String, dynamic> row) {
    return StudyGuideEntry(
      id: (row['id'] ?? '').toString(),
      slug: (row['slug'] ?? '').toString(),
      category: (row['category'] ?? 'section_tips').toString(),
      titleEn: (row['title_en'] ?? '').toString(),
      titleMy: (row['title_my'] ?? '').toString(),
      summaryEn: (row['summary_en'] ?? '').toString(),
      summaryMy: (row['summary_my'] ?? '').toString(),
      bodyMdEn: (row['body_md_en'] ?? '').toString(),
      bodyMdMy: (row['body_md_my'] ?? '').toString(),
      sortOrder: (row['sort_order'] as num?)?.toInt() ?? 0,
    );
  }

  final String id;
  final String slug;
  final String category;
  final String titleEn;
  final String titleMy;
  final String summaryEn;
  final String summaryMy;
  final String bodyMdEn;
  final String bodyMdMy;
  final int sortOrder;

  String titleFor({required bool isBurmese}) =>
      isBurmese && titleMy.isNotEmpty ? titleMy : titleEn;

  String summaryFor({required bool isBurmese}) =>
      isBurmese && summaryMy.isNotEmpty ? summaryMy : summaryEn;

  String bodyFor({required bool isBurmese}) =>
      isBurmese && bodyMdMy.isNotEmpty ? bodyMdMy : bodyMdEn;

  String get categoryLabel => switch (category) {
    'elimination' => 'Elimination',
    'distractor_patterns' => 'Traps',
    'time_management' => 'Time',
    'guessing' => 'Guessing',
    'skip_strategy' => 'Skip & Guess',
    _ => 'Strategy',
  };
}

const List<StudyGuideEntry> _defaultGuides = [
  StudyGuideEntry(
    id: 'local-1',
    slug: 'eliminate-wrong-options',
    category: 'elimination',
    titleEn: 'Eliminate first',
    titleMy: 'ဦးစွာ ဖယ်ရှားပါ',
    summaryEn: 'Cross out options you can rule out.',
    summaryMy: 'ဖယ်ရှားနိုင်သည်များကို ဖျက်ပါ။',
    bodyMdEn:
        'Never read 4 options looking for the single right one in isolation. Long-press or tap the strikethrough icon to cross out choices with the wrong part of speech, wrong tense, or mismatched particle. Narrowing 4 options down to 2 raises your odds from 25% to 50% immediately.',
    bodyMdMy: 'ရွေးချယ်မှု ၄ ခုထဲမှ မဖြစ်နိုင်သော အဖြေများကို ဦးစွာ ဖယ်ရှားပါ။',
    sortOrder: 1,
  ),
  StudyGuideEntry(
    id: 'local-2',
    slug: 'spot-distractor-patterns',
    category: 'distractor_patterns',
    titleEn: 'Spot traps',
    titleMy: 'ထောင်ချောက်များကို သိပါ',
    summaryEn: 'Look-alike kanji and particle swaps.',
    summaryMy: 'ဆင်တူခန်းဂျိနှင့် ဝိဘတ်ထောင်ချောက်။',
    bodyMdEn:
        'JLPT N5 distractors follow repeatable patterns: (1) Kanji Reading swaps long vs. short vowels, (2) Sentential Grammar pairs に (destination/time) vs で (action location), and (3) Listening scripts mention two times or prices before correcting one with でも or やっぱり.',
    bodyMdMy:
        'JLPT N5 တွင် အသံရှည်/တို မှားယွင်းမှုနှင့် に/で ဝိဘတ်လဲလှယ်မှုများ အမေးများသည်။',
    sortOrder: 2,
  ),
  StudyGuideEntry(
    id: 'local-3',
    slug: 'time-management-n5',
    category: 'time_management',
    titleEn: 'Manage time',
    titleMy: 'အချိန်စီမံပါ',
    summaryEn: 'Vocab 25s · grammar 35s · reading 60s.',
    summaryMy: 'ဝေါဟာရ ၂၅စ · သဒ္ဒါ ၃၅စ · စာဖတ် ၆၀စ။',
    bodyMdEn:
        'Do not burn 3 minutes on a single grammar puzzle. Keep Vocab questions under 25 seconds, Grammar under 35 seconds, and save at least 15 minutes for Reading passages.',
    bodyMdMy: 'မေးခွန်းတစ်ခုတည်းတွင် အချိန်အကြာကြီး မပေးဘဲ ကျော်ဖြတ်ပါ။',
    sortOrder: 3,
  ),
  StudyGuideEntry(
    id: 'local-4',
    slug: 'when-to-guess-and-skip',
    category: 'skip_strategy',
    titleEn: 'Skip & guess',
    titleMy: 'ကျော်ရန် / ခန့်မှန်းရန်',
    summaryEn: 'No penalty for a wrong guess. Always answer.',
    summaryMy: 'မမှားပါက အမှတ်နှုတ်ခြင်း မရှိပါ။ အမြဲ ဖြေပါ။',
    bodyMdEn:
        'If you cannot eliminate any option after 40 seconds, flag the item, pick your best remaining choice, and move on. JLPT N5 has zero penalty for wrong guesses.',
    bodyMdMy:
        'စက္ကန့် ၄၀ ကျော်ပါက Flag မှတ်ပြီး အကောင်းဆုံးအဖြေတစ်ခု ရွေးချယ်၍ ရှေ့ဆက်ပါ။',
    sortOrder: 4,
  ),
];

final studyGuidesProvider = FutureProvider<List<StudyGuideEntry>>((ref) async {
  if (AppConfig.hasSupabase) {
    final client = Supabase.instance.client;
    if (client.auth.currentSession != null) {
      try {
        final rows = await client
            .from('study_guides')
            .select(
              'id,slug,category,title_en,title_my,summary_en,summary_my,'
              'body_md_en,body_md_my,sort_order',
            )
            .eq('is_published', true)
            .order('sort_order', ascending: true);
        final parsed = [
          for (final r
              in (rows as List<dynamic>).whereType<Map<String, dynamic>>())
            StudyGuideEntry.fromRow(r),
        ];
        if (parsed.isNotEmpty) return parsed;
      } catch (_) {}
    }
  }
  return _defaultGuides;
});
