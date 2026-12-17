import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

/// Preserve ordinary passages verbatim. Only full, rectangular pipe tables
/// with a Markdown separator are interpreted as tabular data.
class GedPassage extends StatelessWidget {
  const GedPassage(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final style = AppTypeScale.body(context).copyWith(height: 1.55);
    final blocks = text.split('\n\n');
    final tables = blocks.map(_parseTable).toList();
    if (tables.every((rows) => rows == null)) return _prose(text, style);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [
        for (final (i, block) in blocks.indexed)
          if (tables[i] case final rows?)
            _PassageTable(rows)
          else
            _prose(block, style),
      ],
    );
  }

  // Only format leading headings and source labels, leaving math intact.
  static final _label = RegExp(
    r'^(\*\*|\*)([^*\n]+)\1(?=\s|$)',
    multiLine: true,
  );

  static Text _prose(String value, TextStyle style) {
    if (!_label.hasMatch(value)) return Text(value, style: style);
    final spans = <TextSpan>[];
    var start = 0;
    for (final match in _label.allMatches(value)) {
      spans.add(TextSpan(text: value.substring(start, match.start)));
      spans.add(
        TextSpan(
          text: match[2],
          style: match[1] == '**'
              ? const TextStyle(fontWeight: FontWeight.bold)
              : const TextStyle(fontStyle: FontStyle.italic),
        ),
      );
      start = match.end;
    }
    spans.add(TextSpan(text: value.substring(start)));
    return Text.rich(TextSpan(children: spans), style: style);
  }

  static List<List<String>>? _parseTable(String block) {
    if (!block.startsWith('|')) return null;
    final lines = block.split('\n');
    if (lines.length < 3 ||
        lines.any(
          (line) =>
              line.length < 3 || !line.startsWith('|') || !line.endsWith('|'),
        )) {
      return null;
    }
    final rows = [
      for (final line in lines)
        line
            .substring(1, line.length - 1)
            .split('|')
            .map((s) => s.trim())
            .toList(),
    ];
    if (rows.first.length < 2 ||
        rows.any((row) => row.length != rows.first.length) ||
        !rows[1].every(RegExp(r'^:?-{3,}:?$').hasMatch)) {
      return null;
    }
    return rows;
  }
}

class _PassageTable extends StatefulWidget {
  const _PassageTable(this.rows);
  final List<List<String>> rows;

  @override
  State<_PassageTable> createState() => _PassageTableState();
}

class _PassageTableState extends State<_PassageTable> {
  final controller = ScrollController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final style = AppTypeScale.body(context);
    final rows = widget.rows;
    return Scrollbar(
      controller: controller,
      thumbVisibility: true,
      child: SingleChildScrollView(
        controller: controller,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Table(
          defaultColumnWidth: const IntrinsicColumnWidth(),
          border: TableBorder.all(color: palette.border),
          children: [
            for (final (i, row) in rows.indexed)
              if (i != 1)
                TableRow(
                  decoration: i == 0
                      ? BoxDecoration(color: palette.surfaceHigh)
                      : null,
                  children: [
                    for (final (j, cell) in row.indexed)
                      Container(
                        constraints: const BoxConstraints(maxWidth: 160),
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        child: Semantics(
                          header: i == 0,
                          label: i == 0 ? cell : '${rows.first[j]}, $cell',
                          excludeSemantics: true,
                          child: Text(
                            cell,
                            textAlign: rows[1][j].endsWith(':')
                                ? TextAlign.end
                                : TextAlign.start,
                            style: i == 0
                                ? style.copyWith(fontWeight: FontWeight.w600)
                                : style,
                          ),
                        ),
                      ),
                  ],
                ),
          ],
        ),
      ),
    );
  }
}
