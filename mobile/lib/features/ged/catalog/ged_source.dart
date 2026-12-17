import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'ged_catalog.dart';

final gedSourceProvider = Provider((ref) => GedSource());

class GedSource {
  SupabaseClient get _client => Supabase.instance.client;

  Future<List<GedSet>> load() async => parseGedSets(
    await _client.rpc('ged_practice_sets').timeout(const Duration(seconds: 20)),
  );

  Future<bool> available() => _client
      .rpc<bool>('ged_practice_available')
      .timeout(const Duration(seconds: 6));

  Future<Uint8List> figure(String path) => _client.storage
      .from('ged-admin-figures')
      .download(path)
      .timeout(const Duration(seconds: 15));
}
