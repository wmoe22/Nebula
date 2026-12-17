import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import 'review_deck.dart';

class ClassificationPage extends StatefulWidget {
  const ClassificationPage({super.key, this.deck});
  final ReviewDeck? deck;
  @override
  State<ClassificationPage> createState() => _ClassificationPageState();
}

class _ClassificationPageState extends State<ClassificationPage> {
  late final Future<ReviewDeck> load = widget.deck == null
      ? ReviewDeck.load()
      : Future.value(widget.deck);
  @override
  Widget build(BuildContext context) => SafeArea(
    child: FutureBuilder(
      future: load,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
            child: Text(
              'Could not open the private review deck. Check the owner build and saved data.',
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return _Cards(deck: snapshot.requireData);
      },
    ),
  );
}

class _Cards extends StatefulWidget {
  const _Cards({required this.deck});
  final ReviewDeck deck;
  @override
  State<_Cards> createState() => _CardsState();
}

class _CardsState extends State<_Cards> {
  ReviewDeck get deck => widget.deck;
  late List<RecordMap> remaining = deck.visible;
  late final history = <String>[for (final e in deck.events) e['id']];
  RecordMap? get current => remaining.firstOrNull;
  bool busy = false;

  void message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> decide(String choice, {String? notes, bool? issue}) async {
    if (busy || current == null) return;
    final card = current!;
    final prior = deck.latest[card['id']];
    setState(() => busy = true);
    try {
      await deck.record(
        card,
        choice,
        notes ?? prior?['notes'] ?? '',
        issue ?? prior?['issue'] ?? false,
      );
      if (!mounted) return;
      HapticFeedback.selectionClick();
      setState(() {
        history.add(card['id']);
        remaining = remaining.skip(1).toList();
      });
    } catch (_) {
      if (mounted) {
        message('Could not save. This card is still open. Try again.');
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  void back() {
    setState(() {
      while (history.isNotEmpty) {
        final id = history.removeLast();
        if (id == current?['id']) continue;
        final card = deck.cards.firstWhere((c) => c['id'] == id);
        remaining = [card, ...remaining.where((c) => c['id'] != id)];
        break;
      }
    });
  }

  Future<void> export() async {
    setState(() => busy = true);
    try {
      final ok = await const MethodChannel(
        'nebula/owner_review',
      ).invokeMethod<bool>('export', deck.export());
      if (mounted && ok == true) {
        message('Saved ${deck.latest.length} reviews as JSON.');
      }
    } catch (_) {
      if (mounted) {
        message('Export failed. Your reviews are still on this device.');
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> filters() async {
    var subject = deck.subject;
    var tests = deck.testsOnly;
    var mode = deck.queue;
    final apply = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, change) => SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Choose cards', style: AppTypeScale.title2(context)),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    for (final s in <String>{
                      '',
                      for (final c in deck.cards) c['subject'],
                    })
                      ChoiceChip(
                        label: Text(s.isEmpty ? 'All subjects' : s),
                        selected: s == subject,
                        onSelected: (_) => change(() => subject = s),
                      ),
                  ],
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Pretests and full tests only'),
                  value: tests,
                  onChanged: (v) => change(() => tests = v),
                ),
                Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    for (final q in ReviewQueue.values)
                      ChoiceChip(
                        label: Text(q.title),
                        selected: q == mode,
                        onSelected: (_) => change(() => mode = q),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Show cards'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (apply == true && mounted) {
      setState(() {
        deck.subject = subject;
        deck.testsOnly = tests;
        deck.queue = mode;
        remaining = deck.visible;
      });
    }
  }

  Future<void> edit() async {
    final c = current!;
    final result =
        await showModalBottomSheet<({String choice, String notes, bool issue})>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          useSafeArea: true,
          builder: (context) => _Editor(deck: deck, card: c),
        );
    if (mounted && result != null) {
      await decide(result.choice, notes: result.notes, issue: result.issue);
    }
  }

  void evidence() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => _Evidence(card: current!, deck: deck),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = current;
    final palette = AppColors.of(context);
    final count = deck.latest.length;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: 'Revisit last decision',
                  onPressed: busy || !history.any((id) => id != c?['id'])
                      ? null
                      : back,
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
                Expanded(
                  child: Text('Classify', style: AppTypeScale.title2(context)),
                ),
                IconButton(
                  tooltip: 'Filter cards',
                  onPressed: busy ? null : filters,
                  icon: const Icon(Icons.tune_rounded),
                ),
                IconButton(
                  tooltip: 'Export reviews',
                  onPressed: busy || count == 0 ? null : export,
                  icon: const Icon(Icons.file_download_outlined),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          [
                            deck.queue.title,
                            if (deck.subject.isNotEmpty) deck.subject,
                            if (deck.testsOnly) 'Tests',
                          ].join(' · '),
                          style: AppTypeScale.footnote(context),
                        ),
                      ),
                      Text(
                        '$count / ${deck.cards.length} reviewed',
                        style: AppTypeScale.footnote(
                          context,
                          color: palette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  LinearProgressIndicator(
                    value: count / deck.cards.length,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  0,
                ),
                child: c == null
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.done_all_rounded, size: 40),
                            Text(
                              'Queue complete',
                              style: AppTypeScale.title2(context),
                            ),
                            TextButton(
                              onPressed: filters,
                              child: const Text('Choose another queue'),
                            ),
                          ],
                        ),
                      )
                    : _SwipeCard(
                        key: ValueKey(c['id']),
                        card: c,
                        deck: deck,
                        busy: busy,
                        onChoice: decide,
                        onOpen: evidence,
                      ),
              ),
            ),
            if (c != null) ...[
              Wrap(
                alignment: WrapAlignment.spaceEvenly,
                children: [
                  TextButton.icon(
                    onPressed: evidence,
                    icon: const Icon(Icons.menu_book_outlined),
                    label: const Text('Source'),
                  ),
                  TextButton.icon(
                    onPressed: busy ? null : edit,
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Edit / note'),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Row(
                  children: [
                    for (final action in [
                      ('No', Icons.arrow_back, 'wrong'),
                      ('Unsure', Icons.arrow_downward, 'unsure'),
                      ('Yes', Icons.arrow_forward, c['task'] as String),
                    ])
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.sm,
                              ),
                            ),
                            onPressed: busy ? null : () => decide(action.$3),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(action.$2, size: 18),
                                Text(action.$1),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ],
        ),
      ),
    );
  }
}

class _SwipeCard extends StatefulWidget {
  const _SwipeCard({
    super.key,
    required this.card,
    required this.deck,
    required this.busy,
    required this.onChoice,
    required this.onOpen,
  });
  final RecordMap card;
  final ReviewDeck deck;
  final bool busy;
  final ValueChanged<String> onChoice;
  final VoidCallback onOpen;
  @override
  State<_SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<_SwipeCard> {
  Offset delta = Offset.zero;
  String? get action {
    final x = delta.dx, y = delta.dy;
    if (y > 76 && y > x.abs() * 1.25) return 'unsure';
    if (x.abs() > 76 && x.abs() > y.abs() * 1.25) {
      return x > 0 ? widget.card['task'] : 'wrong';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.card;
    final task = c['task'] as String;
    final previous = widget.deck.latest[c['id']];
    final palette = AppColors.of(context);
    final choice = action;
    return GestureDetector(
      key: const Key('swipe-review'),
      behavior: HitTestBehavior.opaque,
      onTap: widget.onOpen,
      onPanUpdate: (event) {
        if (!widget.busy) setState(() => delta += event.delta);
      },
      onPanCancel: () => setState(() => delta = Offset.zero),
      onPanEnd: (_) {
        final pick = action;
        setState(() => delta = Offset.zero);
        if (!widget.busy && pick != null) widget.onChoice(pick);
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (choice != null)
            Align(
              alignment: choice == 'unsure'
                  ? Alignment.topCenter
                  : choice == 'wrong'
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Text(
                  choice == 'unsure'
                      ? 'Unsure'
                      : choice == 'wrong'
                      ? 'No'
                      : 'Yes',
                  style: AppTypeScale.headline(context),
                ),
              ),
            ),
          Transform.translate(
            offset: Offset(
              delta.dx.clamp(-100, 100).toDouble(),
              delta.dy.clamp(0, 100).toDouble(),
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: palette.surfaceLow,
                borderRadius: BorderRadius.circular(AppRadius.card),
                border: Border.all(
                  color: choice == null ? palette.border : palette.primary,
                  width: choice == null ? 1 : 2,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: LayoutBuilder(
                  builder: (context, box) {
                    final scale =
                        MediaQuery.textScalerOf(context).scale(16) / 16;
                    final lines = (box.maxHeight / (23 * scale)).floor();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (lines > 5)
                          Text(
                            '${c['subject']} · ${c['source']}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypeScale.footnote(
                              context,
                              color: palette.textSecondary,
                            ),
                          ),
                        if (previous != null && lines > 7)
                          Text(
                            'Last decision · ${previous['verdict']}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypeScale.footnote(context),
                          ),
                        Flexible(
                          flex: 2,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '$task · ${widget.deck.name(task)}',
                              style: AppTypeScale.headline(context),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ),
                        ),
                        if (lines >= 11)
                          Flexible(
                            flex: 2,
                            child: Text(
                              widget.deck.guide(task),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypeScale.subheadline(
                                context,
                                color: palette.textSecondary,
                              ),
                            ),
                          ),
                        if (lines > 4) const Divider(),
                        Expanded(
                          flex: 6,
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Text(
                              c['question'],
                              style: AppTypeScale.body(context),
                              maxLines: lines.clamp(1, 60),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        if (lines > 7)
                          Text(
                            c['passage'].isEmpty
                                ? 'Tap for full text and pages'
                                : 'Tap to read the shared passage',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypeScale.footnote(
                              context,
                              color: palette.textSecondary,
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Editor extends StatefulWidget {
  const _Editor({required this.deck, required this.card});
  final ReviewDeck deck;
  final RecordMap card;
  @override
  State<_Editor> createState() => _EditorState();
}

class _EditorState extends State<_Editor> {
  late final previous = widget.deck.latest[widget.card['id']];
  late final notes = TextEditingController(text: previous?['notes']);
  late String? choice = previous?['choice'];
  late bool issue = previous?['issue'] ?? false;
  @override
  void dispose() {
    notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.card['task'];
    final options = <String, String>{
      task: 'Yes · ${widget.deck.name(task)}',
      'wrong': 'No · Leave for later',
      'unsure': 'Unsure',
      for (final id in widget.deck.tasks.keys)
        if (id != task &&
            widget.deck.tasks[id]['subject'] == widget.card['subject'])
          id: '$id · ${widget.deck.name(id)}',
    };
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Review this card', style: AppTypeScale.title2(context)),
            const SizedBox(height: AppSpacing.lg),
            DropdownButtonFormField<String>(
              initialValue: choice,
              isExpanded: true,
              itemHeight: null,
              decoration: const InputDecoration(
                labelText: 'Decision or corrected type',
              ),
              items: [
                for (final o in options.entries)
                  DropdownMenuItem(
                    value: o.key,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.sm,
                      ),
                      child: Text(o.value),
                    ),
                  ),
              ],
              onChanged: (v) => setState(() => choice = v),
            ),
            if (widget.deck.tasks.containsKey(choice))
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Text(widget.deck.guide(choice!)),
              ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: issue,
              onChanged: (v) => setState(() => issue = v!),
              title: const Text('Flag a problem with the question'),
            ),
            TextField(
              controller: notes,
              minLines: 2,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Feedback (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton(
              onPressed: choice == null
                  ? null
                  : () => Navigator.pop(context, (
                      choice: choice!,
                      notes: notes.text,
                      issue: issue,
                    )),
              child: const Text('Save and continue'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Evidence extends StatefulWidget {
  const _Evidence({required this.card, required this.deck});
  final RecordMap card;
  final ReviewDeck deck;
  @override
  State<_Evidence> createState() => _EvidenceState();
}

class _EvidenceState extends State<_Evidence> {
  late int page = widget.card['page'];
  @override
  Widget build(BuildContext context) {
    final c = widget.card;
    final task = c['task'] as String;
    final book = c['book'];
    final limit = widget.deck.limits[book];
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Reference'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Question'),
              Tab(text: 'Context'),
              Tab(text: 'Pages'),
            ],
          ),
        ),
        body: SafeArea(
          child: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            children: [
              ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  Text(
                    '$task · ${widget.deck.name(task)}',
                    style: AppTypeScale.title2(context),
                  ),
                  Text(widget.deck.guide(task)),
                  const Divider(height: 32),
                  if (c['reason'] != '')
                    Text(c['reason'], style: AppTypeScale.headline(context)),
                  SelectableText(
                    c['question'],
                    style: AppTypeScale.body(context),
                  ),
                  const Divider(height: 32),
                  Text(
                    '${c['file']} · Line ${c['line']} · Entry ${c['part']}\n${c['section']} · ${c['source']}',
                  ),
                ],
              ),
              ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  for (final block in [
                    ('Shared source', 'passage'),
                    ('Before the question', 'before'),
                    ('Question', 'question'),
                    ('After the question', 'after'),
                  ])
                    if (c[block.$2] != '') ...[
                      Text(block.$1, style: AppTypeScale.title2(context)),
                      const SizedBox(height: AppSpacing.sm),
                      SelectableText(
                        c[block.$2],
                        style: AppTypeScale.body(context),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                    ],
                ],
              ),
              Column(
                children: [
                  Text('GED $book · estimated page ${c['page']}'),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        tooltip: 'Previous page',
                        onPressed: page > 1
                            ? () => setState(() => page--)
                            : null,
                        icon: const Icon(Icons.chevron_left),
                      ),
                      TextButton(
                        onPressed: () => setState(() => page = c['page']),
                        child: Text('$page / $limit'),
                      ),
                      IconButton(
                        tooltip: 'Next page',
                        onPressed: page < limit
                            ? () => setState(() => page++)
                            : null,
                        icon: const Icon(Icons.chevron_right),
                      ),
                    ],
                  ),
                  Expanded(
                    child: InteractiveViewer(
                      key: ValueKey(page),
                      maxScale: 6,
                      child: Image.asset(
                        'assets/owner/pages/$book-$page.jpg',
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) =>
                            const Center(child: Text('Page unavailable')),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
