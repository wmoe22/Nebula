part of '../ged_app.dart';

class _OrderResponse extends StatelessWidget {
  const _OrderResponse({
    required this.options,
    required this.response,
    required this.onChanged,
  });

  final List<String> options;
  final String? response;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final order = response?.split(' → ') ?? List.of(options);
    void move(int from, int to) {
      final next = List.of(order);
      next.insert(to, next.removeAt(from));
      onChanged?.call(next.join(' → '));
    }

    return Column(
      children: [
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          buildDefaultDragHandles: false,
          itemCount: order.length,
          onReorderItem: move,
          itemBuilder: (context, i) => ListTile(
            key: ValueKey(order[i]),
            leading: ReorderableDragStartListener(
              index: i,
              enabled: onChanged != null,
              child: const Icon(Icons.drag_handle),
            ),
            title: Text(order[i]),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: l10n._gedCopy('Move up', 'အပေါ်သို့'),
                  icon: const Icon(Icons.arrow_upward),
                  onPressed: i == 0 || onChanged == null
                      ? null
                      : () => move(i, i - 1),
                ),
                IconButton(
                  tooltip: l10n._gedCopy('Move down', 'အောက်သို့'),
                  icon: const Icon(Icons.arrow_downward),
                  onPressed: i + 1 == order.length || onChanged == null
                      ? null
                      : () => move(i, i + 1),
                ),
              ],
            ),
          ),
        ),
        if (response == null)
          TextButton(
            onPressed: onChanged == null
                ? null
                : () => onChanged!(order.join(' → ')),
            child: Text(l10n._gedCopy('Use this order', 'ဤအစီအစဉ်ကို သုံးမည်')),
          ),
      ],
    );
  }
}

class _AreaResponse extends StatelessWidget {
  const _AreaResponse({
    required this.question,
    required this.selected,
    required this.onChanged,
  });

  final GedChoiceQuestion question;
  final int? selected;
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) {
    final figure = question.figure!;
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            _GedImage(
              figure.asset,
              width: double.infinity,
              excludeFromSemantics: true,
            ),
            Positioned.fill(
              child: LayoutBuilder(
                builder: (context, size) => Stack(
                  children: [
                    for (final (i, rect) in question.regions.indexed)
                      Positioned(
                        left: size.maxWidth * rect.x,
                        top: size.maxHeight * rect.y,
                        width: size.maxWidth * rect.width,
                        height: size.maxHeight * rect.height,
                        child: ExcludeSemantics(
                          child: GestureDetector(
                            onTap: onChanged == null
                                ? null
                                : () => onChanged!(i),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: selected == i
                                      ? colors.primary
                                      : colors.outline,
                                  width: selected == i ? 3 : 1,
                                ),
                                color: selected == i
                                    ? colors.primary.withValues(alpha: 0.2)
                                    : Colors.transparent,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Text(figure.description),
        Wrap(
          spacing: 8,
          children: [
            for (final (i, label) in question.choices.indexed)
              ChoiceChip(
                label: Text(label),
                selected: selected == i,
                onSelected: onChanged == null ? null : (_) => onChanged!(i),
              ),
          ],
        ),
      ],
    );
  }
}
