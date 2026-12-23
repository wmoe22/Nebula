import 'dart:math';

import '../catalog/ged_catalog.dart';

Duration gedQuestionTimeTarget(GedQuestion question) =>
    question.expectedSeconds != null
    ? Duration(seconds: question.expectedSeconds!)
    : question is GedWrittenQuestion && question.isExtendedResponse
    ? const Duration(minutes: 45)
    : const Duration(minutes: 2);

Duration gedSetDuration(Iterable<GedQuestion> items) =>
    items.fold(Duration.zero, (total, q) => total + gedQuestionTimeTarget(q));

int gedOfficialMinutes(GedSubject subject) => switch (subject) {
  GedSubject.math => 115,
  GedSubject.languageArts => 150,
  GedSubject.science => 90,
  GedSubject.socialStudies => 70,
};

Set<String> gedExposureKeys(GedSubject subject, GedQuestion question) => {
  question.id,
  if (question.variantGroup case final String id)
    'group/${subject.name}/variant/$id',
  if (question.passageGroup case final String id)
    'group/${subject.name}/passage/$id',
};

/// Eligibility is evaluated against the whole subject, including close variants
/// that belong to another topic. Items from the same passage stay adjacent.
List<GedQuestion> selectGedSet(
  GedSet set, {
  required Set<String> exposed,
  required Set<String> assigned,
  required int limit,
  String? topic,
  String? skill,
  bool review = false,
  Random? random,
  Duration? timeBudget,
  bool scoredChoicesOnly = false,
}) {
  final seenPassages = <String>{};
  final seenVariants = <String>{};
  final blockedPassages = <String>{};
  final blockedVariants = <String>{};
  for (final item in set.questions) {
    if (exposed.contains(item.id)) {
      if (item.passageGroup case final String id) seenPassages.add(id);
      if (item.variantGroup case final String id) seenVariants.add(id);
    }
    if (item.reserveForTest ||
        (item.isDiagnostic && (!review || !exposed.contains(item.id))) ||
        assigned.contains(item.id)) {
      if (item.passageGroup case final String id) blockedPassages.add(id);
      if (item.variantGroup case final String id) blockedVariants.add(id);
    }
  }
  final groups = <String, List<GedQuestion>>{};
  for (final item in set.questions) {
    final groupKey = item.passageGroup == null
        ? 'item:${item.id}'
        : 'passage:${item.passageGroup}';
    groups.putIfAbsent(groupKey, () => []).add(item);
  }
  final byTopic = <String, List<List<GedQuestion>>>{};
  for (final group in groups.values) {
    if (group.any(
      (q) =>
          q.reserveForTest ||
          (q.isDiagnostic && (!review || !exposed.contains(q.id))) ||
          assigned.contains(q.id) ||
          blockedPassages.contains(q.passageGroup) ||
          blockedVariants.contains(q.variantGroup),
    )) {
      continue;
    }
    if (scoredChoicesOnly &&
        group.any((q) => q is! GedChoiceQuestion || !q.solution.isScored)) {
      continue;
    }
    if (skill != null &&
        group.any((q) => q.skill != skill || !q.solution.isScored)) {
      continue;
    }
    final match = group
        .where((q) => topic == null || q.topic == topic)
        .firstOrNull;
    if (match == null) continue;
    final familiar = group.any(
      (q) =>
          gedExposureKeys(set.subject, q).any(exposed.contains) ||
          seenPassages.contains(q.passageGroup) ||
          seenVariants.contains(q.variantGroup),
    );
    if (familiar != review) continue;
    byTopic.putIfAbsent(match.topic, () => []).add(group);
  }
  final buckets = byTopic.values.toList()..shuffle(random);
  for (final bucket in buckets) {
    bucket.shuffle(random);
    bucket.sort((a, b) => a.length.compareTo(b.length));
  }
  final selected = <GedQuestion>[];
  final variants = <String>{};
  while (selected.length < limit && buckets.isNotEmpty) {
    for (final bucket in buckets) {
      while (bucket.isNotEmpty) {
        final group = bucket.removeLast();
        if (group.length > limit - selected.length ||
            group.any((q) => variants.contains(q.variantGroup))) {
          continue;
        }
        if (timeBudget != null) {
          final duration = gedSetDuration(group);
          if (duration > timeBudget) continue;
          timeBudget -= duration;
        }
        selected.addAll(group);
        variants.addAll(group.map((q) => q.variantGroup).nonNulls);
        break;
      }
    }
    buckets.removeWhere((bucket) => bucket.isEmpty);
  }
  return selected;
}

/// Reserve only the next passage, so pausing practice leaves other topics free.
List<GedQuestion> nextPracticeGroup(
  GedSet set, {
  required String? topic,
  required Set<String> exposed,
  required Set<String> assigned,
  required Map<String, String> responses,
  required List<GedQuestion> previous,
  Map<String, GedAnswerOutcome> outcomes = const {},
  Random? random,
}) {
  for (final review in [false, true]) {
    final pool = selectGedSet(
      set,
      exposed: exposed,
      assigned: assigned,
      limit: set.questions.length,
      topic: topic,
      review: review,
      random: random,
    );
    final groups = <String, List<GedQuestion>>{};
    for (final q in pool) {
      if (topic != null && q.topic != topic) continue;
      final key = q.passageGroup == null
          ? 'item/${q.id}'
          : 'passage/${q.passageGroup}';
      groups.putIfAbsent(key, () => []).add(q);
    }
    if (groups.isEmpty) continue;
    final choices = groups.values.toList()..shuffle(random);
    if (!review) return choices.first;
    final counts = <String, int>{};
    for (final q in previous) {
      counts.update(q.id, (n) => n + 1, ifAbsent: () => 1);
    }
    final least = choices.map((g) => counts[g.first.id] ?? 0).reduce(min);
    final due = choices
        .where((g) => (counts[g.first.id] ?? 0) == least)
        .toList();
    if (previous.isNotEmpty && due.length > 1) {
      due.removeWhere((g) => g.any((q) => q.id == previous.last.id));
    }
    return due.firstWhere(
      (g) => g.any(
        (q) =>
            (outcomes[q.id] ?? q.solution.assess(responses[q.id])) ==
            GedAnswerOutcome.incorrect,
      ),
      orElse: () => due.first,
    );
  }
  return [];
}
