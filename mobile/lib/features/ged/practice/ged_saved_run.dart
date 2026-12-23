/// A device-local assignment. IDs, responses and wall-clock deadline survive
/// route changes and process restarts.
class GedSavedRun {
  const GedSavedRun({
    required this.ids,
    required this.position,
    required this.responses,
    required this.timeMicros,
    required this.deadline,
    required this.review,
    this.indexed = false,
    this.checked = false,
    this.correctIds,
  });

  final List<String> ids;
  final int position;
  final Map<String, String> responses;
  final Map<String, int> timeMicros;
  final DateTime? deadline;
  final bool review;
  // Continuous practice can revisit the same question in separate turns.
  final bool indexed;
  final bool checked;
  // Submission-time grades for completed diagnostics only.
  final Set<String>? correctIds;
  Iterable<String> get assignedIds => indexed ? ids.skip(position) : ids;
  String answerKey(int index) => indexed ? '$index' : ids[index];

  // Preserve the current question, or advance to the next surviving one.
  GedSavedRun? retainAvailable(Set<String> eligible) {
    final kept = [
      for (final (i, id) in ids.indexed)
        if (eligible.contains(id)) i,
    ];
    if (kept.isEmpty) return null;
    if (kept.length == ids.length) return this;
    final next = kept
        .takeWhile((i) => i < position)
        .length
        .clamp(0, kept.length - 1);
    Map<String, T> remap<T>(Map<String, T> values) => {
      for (final (i, old) in kept.indexed)
        (indexed ? '$i' : ids[old]): ?values[answerKey(old)],
    };
    return GedSavedRun(
      ids: [for (final i in kept) ids[i]],
      position: next,
      responses: remap(responses),
      timeMicros: remap(timeMicros),
      deadline: deadline,
      review: review,
      indexed: indexed,
      checked: checked && kept[next] == position,
    );
  }

  Map<String, Object?> toJson() => {
    'ids': ids,
    'position': position,
    'responses': responses,
    'timeMicros': timeMicros,
    'deadline': deadline?.toUtc().toIso8601String(),
    'review': review,
    if (indexed) 'indexed': true,
    if (checked) 'checked': true,
    if (correctIds != null) 'correctIds': correctIds!.toList(),
  };

  static GedSavedRun? parse(Object? json) {
    if (json
        case {
          'ids': final List<Object?> ids,
          'position': final int position,
          'responses': final Map<String, Object?> responses,
          'timeMicros': final Map<String, Object?> times,
          'deadline': final Object? deadline,
          'review': final bool review,
        }
        when ids.every((id) => id is String) &&
            (json['indexed'] == true || ids.toSet().length == ids.length) &&
            position >= 0 &&
            position < ids.length &&
            responses.values.every((value) => value is String) &&
            times.values.every((value) => value is int && value >= 0) &&
            (deadline == null ||
                deadline is String && DateTime.tryParse(deadline) != null)) {
      return GedSavedRun(
        ids: ids.cast<String>(),
        position: position,
        responses: responses.cast<String, String>(),
        timeMicros: times.cast<String, int>(),
        deadline: deadline is String ? DateTime.parse(deadline) : null,
        review: review,
        indexed: json['indexed'] == true,
        checked: json['checked'] == true,
        correctIds: switch (json['correctIds']) {
          final List<Object?> grades when grades.every(ids.contains) =>
            grades.cast<String>().toSet(),
          _ => null,
        },
      );
    }
    return null;
  }
}
