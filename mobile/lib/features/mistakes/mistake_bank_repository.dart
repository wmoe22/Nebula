import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app_database.dart';
import '../content/content_models.dart';

class MistakeEntry {
  const MistakeEntry({
    required this.question,
    required this.nextReviewAt,
    required this.stage,
  });

  final QuestionItem question;
  final DateTime nextReviewAt;
  final int stage;
}

class MistakeBankState {
  const MistakeBankState({required this.dueItems, required this.upcomingItems});

  final List<MistakeEntry> dueItems;
  final List<MistakeEntry> upcomingItems;

  int get totalTracked => dueItems.length + upcomingItems.length;

  Map<SkillType, int> get dueCountBySkill {
    final counts = <SkillType, int>{for (final s in SkillType.values) s: 0};
    for (final entry in dueItems) {
      counts[entry.question.skill] = (counts[entry.question.skill] ?? 0) + 1;
    }
    return counts;
  }

  List<MistakeEntry> dueForSkill(SkillType? skill) {
    if (skill == null) return dueItems;
    return dueItems.where((e) => e.question.skill == skill).toList();
  }
}

class MistakeTimeOffsetNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void addDays(int days) => state = state + days;

  void reset() => state = 0;
}

final mistakeTimeOffsetDaysProvider =
    NotifierProvider<MistakeTimeOffsetNotifier, int>(
      MistakeTimeOffsetNotifier.new,
    );

class MistakeBankController extends AsyncNotifier<MistakeBankState> {
  @override
  Future<MistakeBankState> build() async {
    return _load();
  }

  Future<void> refresh() async {
    state = AsyncData(await _load());
  }

  Future<MistakeBankState> _load() async {
    final db = ref.read(appDatabaseProvider);
    final offsetDays = ref.watch(mistakeTimeOffsetDaysProvider);
    final now = DateTime.now().toUtc().add(Duration(days: offsetDays));
    final tracked = await db.getTrackedMistakes();

    final due = <MistakeEntry>[];
    final upcoming = <MistakeEntry>[];

    for (final item in tracked) {
      final entry = MistakeEntry(
        question: item.question,
        nextReviewAt: item.nextReviewAt,
        stage: item.stage,
      );
      if (!item.nextReviewAt.isAfter(now)) {
        due.add(entry);
      } else {
        upcoming.add(entry);
      }
    }

    return MistakeBankState(dueItems: due, upcomingItems: upcoming);
  }
}

final mistakeBankProvider =
    AsyncNotifierProvider<MistakeBankController, MistakeBankState>(
      MistakeBankController.new,
    );
