/// An omitted prototype item. The page locates its numbered question in GED.pdf.
class GedMissingReference {
  const GedMissingReference({
    required this.number,
    required this.questionPage,
    required this.component,
  });

  final int number;
  final int questionPage;
  final String component;

  static List<GedMissingReference> parseList(
    Object? value,
    Iterable<int?> playableNumbers,
  ) {
    if (value == null) return const [];
    if (value is! List<Object?>) {
      throw const FormatException('Expected a list of missing GED references.');
    }
    final used = playableNumbers.toSet();
    return List.unmodifiable(
      value.map((entry) {
        if (entry
            case {
              'number': final int number,
              'questionPage': final int page,
              'component': final String component,
            }
            when number > 0 &&
                page > 0 &&
                component.trim().isNotEmpty &&
                used.add(number)) {
          return GedMissingReference(
            number: number,
            questionPage: page,
            component: component,
          );
        }
        throw const FormatException(
          'Invalid or duplicate GED reference placeholder.',
        );
      }),
    );
  }
}
