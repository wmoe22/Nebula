import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/auth_controller.dart';
import '../../features/content/content_models.dart';

part 'app_database.g.dart';

class CachedUnits extends Table {
  TextColumn get id => text()();
  TextColumn get level => text()();
  IntColumn get sortOrder => integer()();
  TextColumn get titleJa => text()();
  TextColumn get titleMy => text()();
  IntColumn get version => integer()();
  DateTimeColumn get downloadedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class CachedLessons extends Table {
  TextColumn get id => text()();
  TextColumn get unitId => text()();
  IntColumn get sortOrder => integer()();
  TextColumn get titleJa => text()();
  TextColumn get titleMy => text()();
  TextColumn get studyCardsJson => text().withDefault(const Constant('[]'))();

  @override
  Set<Column> get primaryKey => {id};
}

class CachedQuestions extends Table {
  TextColumn get id => text()();
  TextColumn get lessonId => text()();
  IntColumn get sortOrder => integer()();
  TextColumn get type => text()();
  TextColumn get skill => text()();
  TextColumn get grammarTag => text()();
  TextColumn get conceptId => text().nullable()();
  TextColumn get promptJa => text()();
  TextColumn get promptMy => text()();
  TextColumn get optionsJson => text()();
  TextColumn get correctAnswer => text()();
  TextColumn get explanationMy => text()();
  TextColumn get explanationEn => text().nullable()();
  TextColumn get audioUrl => text().nullable()();
  TextColumn get localAudioPath => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalLessonResults extends Table {
  TextColumn get id => text()();
  TextColumn get lessonId => text()();
  IntColumn get xp => integer()();
  RealColumn get accuracy => real()();
  DateTimeColumn get completedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalDailyActivity extends Table {
  TextColumn get activityDate => text()(); // YYYY-MM-DD in local time
  IntColumn get xp => integer().withDefault(const Constant(0))();
  IntColumn get minutes => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {activityDate};
}

class LocalQuestionAttempts extends Table {
  TextColumn get id => text()();
  TextColumn get questionId => text()();
  TextColumn get skill => text()();
  BoolColumn get correct => boolean()();
  DateTimeColumn get attemptedAt => dateTime()();
  DateTimeColumn get nextReviewAt => dateTime().nullable()();
  IntColumn get reviewStage => integer().withDefault(const Constant(0))();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    CachedUnits,
    CachedLessons,
    CachedQuestions,
    LocalLessonResults,
    LocalDailyActivity,
    LocalQuestionAttempts,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor, String? accountId])
    : super(
        executor ??
            driftDatabase(
              name: accountId == null
                  ? 'jlpt_n5_cache'
                  : 'jlpt_n5_cache_$accountId',
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(localLessonResults);
        await m.createTable(localDailyActivity);
      }
      if (from < 3) {
        await m.createTable(localQuestionAttempts);
      }
      if (from < 4) {
        await m.addColumn(cachedLessons, cachedLessons.studyCardsJson);
      }
      if (from < 5) {
        await m.addColumn(cachedQuestions, cachedQuestions.conceptId);
        await m.addColumn(cachedQuestions, cachedQuestions.explanationEn);
      }
    },
  );

  Future<void> saveUnitPack(
    UnitPack pack, {
    Map<String, String> localAudioByQuestionId = const {},
  }) async {
    await transaction(() async {
      final existingLessons = await (select(
        cachedLessons,
      )..where((t) => t.unitId.equals(pack.unit.id))).get();
      final existingLessonIds = existingLessons.map((l) => l.id).toList();
      final previousAudio = <String, ({String? url, String path})>{};
      if (existingLessonIds.isNotEmpty) {
        final existingQuestions =
            await (select(cachedQuestions)..where(
                  (t) =>
                      t.lessonId.isIn(existingLessonIds) &
                      t.localAudioPath.isNotNull(),
                ))
                .get();
        for (final question in existingQuestions) {
          if (question.localAudioPath case final path?) {
            previousAudio[question.id] = (url: question.audioUrl, path: path);
          }
        }
        await (delete(
          cachedQuestions,
        )..where((t) => t.lessonId.isIn(existingLessonIds))).go();
      }
      await (delete(
        cachedLessons,
      )..where((t) => t.unitId.equals(pack.unit.id))).go();

      await into(cachedUnits).insertOnConflictUpdate(
        CachedUnitsCompanion.insert(
          id: pack.unit.id,
          level: pack.unit.level,
          sortOrder: pack.unit.sortOrder,
          titleJa: pack.unit.titleJa,
          titleMy: pack.unit.titleMy,
          version: pack.unit.version,
          downloadedAt: DateTime.now().toUtc(),
        ),
      );

      for (final lesson in pack.lessons) {
        await into(cachedLessons).insertOnConflictUpdate(
          CachedLessonsCompanion.insert(
            id: lesson.id,
            unitId: lesson.unitId,
            sortOrder: lesson.sortOrder,
            titleJa: lesson.titleJa,
            titleMy: lesson.titleMy,
            studyCardsJson: Value(
              jsonEncode(lesson.studyCards.map((c) => c.toJson()).toList()),
            ),
          ),
        );

        for (final q in lesson.questions) {
          final previous = previousAudio[q.id];
          final localAudio =
              localAudioByQuestionId[q.id] ??
              (previous?.url == q.audioUrl ? previous?.path : null);
          await into(cachedQuestions).insertOnConflictUpdate(
            CachedQuestionsCompanion.insert(
              id: q.id,
              lessonId: q.lessonId,
              sortOrder: q.sortOrder,
              type: q.type.wireValue,
              skill: q.skill.wireValue,
              grammarTag: q.grammarTag,
              conceptId: Value(q.conceptId),
              promptJa: q.promptJa,
              promptMy: q.promptMy,
              optionsJson: jsonEncode(q.options),
              correctAnswer: q.correctAnswer,
              explanationMy: q.explanationMy,
              explanationEn: Value(q.explanationEn),
              audioUrl: Value(q.audioUrl),
              localAudioPath: Value(localAudio),
            ),
          );
        }
      }
    });
  }

  Future<List<UnitSummary>> getCachedUnits() async {
    final rows = await (select(
      cachedUnits,
    )..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).get();
    return rows
        .map(
          (r) => UnitSummary(
            id: r.id,
            level: r.level,
            sortOrder: r.sortOrder,
            titleJa: r.titleJa,
            titleMy: r.titleMy,
            version: r.version,
          ),
        )
        .toList();
  }

  Future<List<LessonItem>> getCachedLessonsForUnit(String unitId) async {
    final rows =
        await (select(cachedLessons)
              ..where((t) => t.unitId.equals(unitId))
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();
    return rows
        .map(
          (r) => LessonItem(
            id: r.id,
            unitId: r.unitId,
            sortOrder: r.sortOrder,
            titleJa: r.titleJa,
            titleMy: r.titleMy,
            studyCards: _decodeStudyCards(r.studyCardsJson),
          ),
        )
        .toList();
  }

  Future<List<StudyCard>> getCachedStudyCardsForLesson(String lessonId) async {
    final row = await (select(
      cachedLessons,
    )..where((t) => t.id.equals(lessonId))).getSingleOrNull();
    if (row == null) return const [];
    return _decodeStudyCards(row.studyCardsJson);
  }

  List<StudyCard> _decodeStudyCards(String rawJson) {
    final decoded = jsonDecode(rawJson) as List<dynamic>;
    return decoded
        .map((e) => StudyCard.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<QuestionItem>> getCachedQuestionsForLesson(
    String lessonId,
  ) async {
    final rows =
        await (select(cachedQuestions)
              ..where((t) => t.lessonId.equals(lessonId))
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();
    return rows.map(_mapQuestion).toList();
  }

  Future<void> deleteCachedUnit(String unitId) async {
    await transaction(() async {
      final lessons = await (select(
        cachedLessons,
      )..where((t) => t.unitId.equals(unitId))).get();
      final lessonIds = lessons.map((l) => l.id).toList();
      if (lessonIds.isNotEmpty) {
        await (delete(
          cachedQuestions,
        )..where((t) => t.lessonId.isIn(lessonIds))).go();
      }
      await (delete(cachedLessons)..where((t) => t.unitId.equals(unitId))).go();
      await (delete(cachedUnits)..where((t) => t.id.equals(unitId))).go();
    });
  }

  Future<void> recordLessonCompletion({
    required String resultId,
    required String lessonId,
    required int xp,
    required double accuracy,
    required int minutesSpent,
    DateTime? now,
  }) async {
    final timestamp = now ?? DateTime.now();
    final dateKey = formatDateKey(timestamp);

    await transaction(() async {
      await into(localLessonResults).insert(
        LocalLessonResultsCompanion.insert(
          id: resultId,
          lessonId: lessonId,
          xp: xp,
          accuracy: accuracy,
          completedAt: timestamp.toUtc(),
        ),
      );

      final existing = await (select(
        localDailyActivity,
      )..where((t) => t.activityDate.equals(dateKey))).getSingleOrNull();

      if (existing == null) {
        await into(localDailyActivity).insert(
          LocalDailyActivityCompanion.insert(
            activityDate: dateKey,
            xp: Value(xp),
            minutes: Value(minutesSpent),
          ),
        );
      } else {
        await (update(
          localDailyActivity,
        )..where((t) => t.activityDate.equals(dateKey))).write(
          LocalDailyActivityCompanion(
            xp: Value(existing.xp + xp),
            minutes: Value(existing.minutes + minutesSpent),
          ),
        );
      }
    });
  }

  Future<Map<String, double>> getBestAccuracyByLesson() async {
    final rows = await select(localLessonResults).get();
    final best = <String, double>{};
    for (final row in rows) {
      final prev = best[row.lessonId];
      if (prev == null || row.accuracy > prev) {
        best[row.lessonId] = row.accuracy;
      }
    }
    return best;
  }

  Future<List<LocalDailyActivityData>> getAllDailyActivity() async {
    return (select(
      localDailyActivity,
    )..orderBy([(t) => OrderingTerm.desc(t.activityDate)])).get();
  }

  Future<int> getTotalXp() async {
    final rows = await select(localDailyActivity).get();
    return rows.fold<int>(0, (sum, row) => sum + row.xp);
  }

  static String formatDateKey(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  static ({int nextStage, DateTime? nextReviewAt}) computeNextReview({
    required bool correct,
    required int currentStage,
    required DateTime now,
    bool hadPriorMistake = false,
  }) {
    if (!correct) {
      return (nextStage: 0, nextReviewAt: now.add(const Duration(days: 1)));
    }
    if (!hadPriorMistake) {
      return (nextStage: 3, nextReviewAt: null);
    }
    if (currentStage == 0) {
      return (nextStage: 1, nextReviewAt: now.add(const Duration(days: 3)));
    }
    if (currentStage == 1) {
      return (nextStage: 2, nextReviewAt: now.add(const Duration(days: 7)));
    }
    return (nextStage: 3, nextReviewAt: null);
  }

  Future<void> upsertCachedQuestion(QuestionItem q) async {
    await into(cachedQuestions).insertOnConflictUpdate(
      CachedQuestionsCompanion.insert(
        id: q.id,
        lessonId: q.lessonId,
        sortOrder: q.sortOrder,
        type: q.type.wireValue,
        skill: q.skill.wireValue,
        grammarTag: q.grammarTag,
        conceptId: q.conceptId == null
            ? const Value.absent()
            : Value(q.conceptId),
        promptJa: q.promptJa,
        promptMy: q.promptMy,
        optionsJson: jsonEncode(q.options),
        correctAnswer: q.correctAnswer,
        explanationMy: q.explanationMy,
        explanationEn: q.explanationEn == null
            ? const Value.absent()
            : Value(q.explanationEn),
        audioUrl: Value(q.audioUrl),
      ),
    );
  }

  Future<void> cachePracticeQuestions(List<QuestionItem> questions) {
    return transaction(() async {
      for (final question in questions) {
        await upsertCachedQuestion(question);
      }
    });
  }

  Future<void> recordQuestionAttempt({
    required String attemptId,
    required String questionId,
    required String skill,
    required bool correct,
    DateTime? now,
    bool synced = false,
  }) async {
    final timestamp = (now ?? DateTime.now()).toUtc();
    final previous =
        await (select(localQuestionAttempts)
              ..where((t) => t.questionId.equals(questionId))
              ..orderBy([(t) => OrderingTerm.desc(t.attemptedAt)])
              ..limit(1))
            .getSingleOrNull();

    final hadPendingReview = previous != null && previous.nextReviewAt != null;
    final currentStage = previous?.reviewStage ?? 0;
    final schedule = computeNextReview(
      correct: correct,
      currentStage: currentStage,
      now: timestamp,
      hadPriorMistake: hadPendingReview,
    );

    await into(localQuestionAttempts).insert(
      LocalQuestionAttemptsCompanion.insert(
        id: attemptId,
        questionId: questionId,
        skill: skill,
        correct: correct,
        attemptedAt: timestamp,
        nextReviewAt: Value(schedule.nextReviewAt),
        reviewStage: Value(schedule.nextStage),
        synced: Value(synced),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<List<({QuestionItem question, DateTime nextReviewAt, int stage})>>
  getTrackedMistakes() async {
    final attempts = await (select(
      localQuestionAttempts,
    )..orderBy([(t) => OrderingTerm.desc(t.attemptedAt)])).get();

    final latestByQuestion = <String, LocalQuestionAttempt>{};
    for (final row in attempts) {
      latestByQuestion.putIfAbsent(row.questionId, () => row);
    }

    final pendingIds = latestByQuestion.values
        .where((a) => a.nextReviewAt != null)
        .map((a) => a.questionId)
        .toList();
    if (pendingIds.isEmpty) return [];

    final cached = await (select(
      cachedQuestions,
    )..where((t) => t.id.isIn(pendingIds))).get();
    final questionById = {for (final q in cached) q.id: _mapQuestion(q)};

    final items =
        <({QuestionItem question, DateTime nextReviewAt, int stage})>[];
    for (final id in pendingIds) {
      final attempt = latestByQuestion[id]!;
      final question = questionById[id];
      if (question != null && attempt.nextReviewAt != null) {
        items.add((
          question: question,
          nextReviewAt: attempt.nextReviewAt!,
          stage: attempt.reviewStage,
        ));
      }
    }
    items.sort((a, b) => a.nextReviewAt.compareTo(b.nextReviewAt));
    return items;
  }

  Future<List<LocalQuestionAttempt>> getRecentQuestionAttempts({
    int limit = 200,
  }) async {
    return (select(localQuestionAttempts)
          ..orderBy([(t) => OrderingTerm.desc(t.attemptedAt)])
          ..limit(limit))
        .get();
  }

  Future<List<QuestionItem>> getAllCachedQuestions() async {
    final rows = await select(cachedQuestions).get();
    return rows.map(_mapQuestion).toList();
  }

  Future<List<LocalLessonResult>> getAllLessonResults() async {
    return select(localLessonResults).get();
  }

  Future<void> clearAccountProgress() => transaction(() async {
    await delete(localQuestionAttempts).go();
    await delete(localLessonResults).go();
    await delete(localDailyActivity).go();
  });

  Future<void> mergeRestoredProgress({
    required List<LocalLessonResultsCompanion> lessons,
    required List<LocalQuestionAttemptsCompanion> attempts,
    required List<LocalDailyActivityData> days,
  }) {
    return batch((batch) {
      batch.insertAll(
        localLessonResults,
        lessons,
        mode: InsertMode.insertOrIgnore,
      );
      batch.insertAll(
        localQuestionAttempts,
        attempts,
        mode: InsertMode.insertOrIgnore,
      );
      for (final day in days) {
        batch.insert(
          localDailyActivity,
          day,
          onConflict:
              DoUpdate<$LocalDailyActivityTable, LocalDailyActivityData>(
                (old) => LocalDailyActivityCompanion.custom(
                  xp: FunctionCallExpression<int>('max', [
                    old.xp,
                    Variable(day.xp),
                  ]),
                  minutes: FunctionCallExpression<int>('max', [
                    old.minutes,
                    Variable(day.minutes),
                  ]),
                ),
              ),
        );
      }
    });
  }

  Future<List<LocalQuestionAttempt>> getUnsyncedQuestionAttempts() async {
    return (select(
      localQuestionAttempts,
    )..where((t) => t.synced.equals(false))).get();
  }

  Future<void> markQuestionAttemptsSynced(List<String> ids) async {
    if (ids.isEmpty) return;
    await (update(localQuestionAttempts)..where((t) => t.id.isIn(ids))).write(
      const LocalQuestionAttemptsCompanion(synced: Value(true)),
    );
  }

  QuestionItem _mapQuestion(CachedQuestion r) {
    final decoded = (jsonDecode(r.optionsJson) as List<dynamic>)
        .map((e) => e.toString())
        .toList();
    return QuestionItem(
      id: r.id,
      lessonId: r.lessonId,
      sortOrder: r.sortOrder,
      type: ExerciseType.fromWire(r.type),
      skill: SkillType.fromWire(r.skill),
      grammarTag: r.grammarTag,
      conceptId: r.conceptId,
      promptJa: r.promptJa,
      promptMy: r.promptMy,
      options: decoded,
      correctAnswer: r.correctAnswer,
      explanationMy: r.explanationMy,
      explanationEn: r.explanationEn,
      audioUrl: r.audioUrl,
      localAudioPath: r.localAudioPath,
    );
  }
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final accountId = ref.watch(currentAccountIdProvider);
  final db = AppDatabase(null, accountId);
  ref.onDispose(db.close);
  return db;
});
