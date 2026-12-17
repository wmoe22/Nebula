import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

typedef RecordMap = Map<String, dynamic>;
typedef SaveReview = Future<void> Function(String);

enum ReviewQueue {
  pending('To review'),
  wrong('Rejected'),
  unsure('Unsure'),
  corrected('Corrected'),
  accepted('Accepted'),
  flagged('Flagged');

  const ReviewQueue(this.title);
  final String title;
}

RecordMap _decode(String text) => jsonDecode(text) as RecordMap;

class ReviewDeck {
  ReviewDeck(RecordMap data, this.save, {RecordMap? previous})
    : revision = data['revision'],
      cards = (data['cards'] as List).cast<RecordMap>(),
      tasks = data['tasks'],
      limits = data['limits'] {
    if (previous != null) {
      if (previous['revision'] != revision) {
        throw StateError('The saved review belongs to another deck.');
      }
      events.addAll((previous['history'] as List).cast<RecordMap>());
      for (final e in events) {
        latest[e['id']] = e;
      }
    }
  }

  final String revision;
  final List<RecordMap> cards;
  final RecordMap tasks, limits;
  final SaveReview save;
  final List<RecordMap> events = [];
  final Map<String, RecordMap> latest = {};
  String subject = '';
  bool testsOnly = false;
  ReviewQueue queue = ReviewQueue.pending;

  static Future<ReviewDeck> load() async {
    final raw = await rootBundle.loadString('assets/owner/deck.json');
    final data = await compute(_decode, raw);
    final dir = await getApplicationSupportDirectory();
    final file = File('${dir.path}/owner-${data['revision']}.json');
    final previous = await file.exists()
        ? _decode(await file.readAsString())
        : null;
    return ReviewDeck(data, (payload) async {
      final temp = File('${file.path}.tmp');
      await temp.writeAsString(payload, flush: true);
      await temp.rename(file.path);
    }, previous: previous);
  }

  bool matches(RecordMap card, ReviewQueue mode) {
    if (subject.isNotEmpty && card['subject'] != subject) return false;
    if (testsOnly && !['Pretest', 'Full test'].contains(card['source'])) {
      return false;
    }
    final entry = latest[card['id']];
    return switch (mode) {
      ReviewQueue.pending => entry == null,
      ReviewQueue.flagged => entry?['issue'] == true,
      _ => entry?['verdict'] == mode.name,
    };
  }

  List<RecordMap> get visible => cards.where((c) => matches(c, queue)).toList();
  String name(String task) => tasks[task]['name'];
  String guide(String task) => tasks[task]['guide'];

  Future<void> record(
    RecordMap card,
    String choice,
    String notes,
    bool issue,
  ) async {
    final original = card['task'] as String;
    final corrected = tasks.containsKey(choice);
    if (!corrected && choice != 'wrong' && choice != 'unsure') {
      throw ArgumentError(choice);
    }
    final event = <String, dynamic>{
      'id': card['id'],
      'suggested': original,
      'assessed': original,
      'choice': choice,
      'notes': notes.trim(),
      'issue': issue,
      'verdict': choice == original
          ? 'accepted'
          : corrected
          ? 'corrected'
          : choice,
      'updated': DateTime.now().toUtc().toIso8601String(),
    };
    // Commit only after an atomic replacement succeeds. Revisions never erase history.
    await save(
      jsonEncode({
        'revision': revision,
        'history': [...events, event],
      }),
    );
    events.add(event);
    latest[card['id']] = event;
  }

  String export() {
    final entries = <RecordMap>[];
    for (final card in cards) {
      final e = latest[card['id']];
      if (e == null) continue;
      final choice = e['choice'] as String;
      entries.add({
        ...e,
        for (final key in [
          'subject',
          'file',
          'line',
          'part',
          'source',
          'book',
          'page',
        ])
          key: card[key],
        'originalStatus': 'match',
        'done': true,
        'classification': tasks.containsKey(choice) ? name(choice) : choice,
        'confirmedTask': tasks.containsKey(choice) && e['issue'] == false
            ? choice
            : null,
      });
    }
    return jsonEncode({
      'version': 1,
      'revision': revision,
      'entries': entries,
      'history': events,
    });
  }
}
