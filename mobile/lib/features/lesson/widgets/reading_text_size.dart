import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_localizations.dart';

enum ReadingTextSize {
  extraSmall('XS', 0.8),
  small('SM', 0.9),
  medium('MD', 1),
  large('Large', 1.2);

  const ReadingTextSize(this.label, this.factor);

  final String label;
  final double factor;
}

class ReadingTextSizeNotifier extends Notifier<ReadingTextSize> {
  @override
  ReadingTextSize build() => ReadingTextSize.medium;

  void select(ReadingTextSize size) => state = size;
}

final readingTextSizeProvider =
    NotifierProvider<ReadingTextSizeNotifier, ReadingTextSize>(
      ReadingTextSizeNotifier.new,
    );

class ReadingTextSizeControl extends ConsumerWidget {
  const ReadingTextSizeControl({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(readingTextSizeProvider);
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.readingTextSize,
            style: Theme.of(context).textTheme.labelMedium,
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final size in ReadingTextSize.values)
                ChoiceChip(
                  label: Text(
                    size.label,
                    semanticsLabel: l10n.readingSizeOption(size.label),
                  ),
                  materialTapTargetSize: MaterialTapTargetSize.padded,
                  selected: selected == size,
                  onSelected: (_) =>
                      ref.read(readingTextSizeProvider.notifier).select(size),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
