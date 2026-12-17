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
  });

  final List<String> ids;
  final int position;
  final Map<String, String> responses;
  final Map<String, int> timeMicros;
  final DateTime? deadline;
  final bool review;

  Map<String, Object?> toJson() => {
    'ids': ids,
    'position': position,
    'responses': responses,
    'timeMicros': timeMicros,
    'deadline': deadline?.toUtc().toIso8601String(),
    'review': review,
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
            ids.toSet().length == ids.length &&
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
      );
    }
    return null;
  }
}
