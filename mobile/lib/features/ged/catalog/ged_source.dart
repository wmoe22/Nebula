import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'ged_catalog.dart';

final gedSourceProvider = Provider((ref) => GedSource());

class GedSource {
  SupabaseClient get _client => Supabase.instance.client;

  Future<List<GedSet>> load() async => parseGedIndex(
    await _client.rpc('ged_practice_index').timeout(const Duration(seconds: 8)),
  );

  Future<List<GedSet>> questions(Set<String> ids) async => parseGedSets(
    await _client
        .rpc('ged_practice_questions', params: {'question_ids': ids.toList()})
        .timeout(const Duration(seconds: 15)),
  );

  Future<List<GedQuestion>> resolve(List<GedQuestion> selected) async {
    final ids = {
      for (final q in selected)
        if (q.needsContent) q.id,
    };
    if (ids.isEmpty) return selected;
    final sets = await questions(ids);
    final byId = {
      for (final set in sets)
        for (final q in set.questions) q.id: q,
    };
    return selected.map((q) {
      if (!q.needsContent) return q;
      final full = byId[q.id];
      if (full == null ||
          full.runtimeType != q.runtimeType ||
          full.skill != q.skill ||
          full.isDiagnostic != q.isDiagnostic) {
        throw const FormatException('Practice selection has changed');
      }
      return full;
    }).toList();
  }

  Future<bool> available() => _client
      .rpc<bool>('ged_practice_available')
      .timeout(const Duration(seconds: 6));

  Future<Uint8List> figure(String path) => _client.storage
      .from('ged-admin-figures')
      .download(path)
      .timeout(const Duration(seconds: 15));
}
