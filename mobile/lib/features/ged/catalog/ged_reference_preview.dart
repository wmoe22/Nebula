import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import 'ged_catalog.dart';

class GedReferencePreview extends StatelessWidget {
  const GedReferencePreview({super.key, required this.set});

  final GedSet set;

  @override
  Widget build(BuildContext context) {
    final burmese = AppLocalizations.of(context).isBurmese;
    final references = set.missingReferences;
    final count = references.length;
    return ExpansionTile(
      key: PageStorageKey('missing-references-${set.subject.name}'),
      tilePadding: EdgeInsets.zero,
      leading: const Icon(Icons.hide_image_outlined),
      title: Text(
        burmese
            ? 'ဖြည့်သွင်းရန် မေးခွန်း ($count)'
            : 'Incomplete questions ($count)',
      ),
      subtitle: Text(
        burmese
            ? 'လိုအပ်သော အချက်အလက်များ ကြည့်ရန်'
            : 'Preview missing references',
      ),
      children: [
        for (final reference in references)
          Card.outlined(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    burmese
                        ? 'မေးခွန်း ${reference.number} · PDF စာမျက်နှာ ${reference.questionPage}'
                        : 'Question ${reference.number} · PDF page ${reference.questionPage}',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          const ExcludeSemantics(
                            child: Icon(Icons.hide_image_outlined),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(reference.component)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
