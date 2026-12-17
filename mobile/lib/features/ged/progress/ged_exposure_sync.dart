import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/config/app_config.dart';

/// The local ledger remains usable before migration, during sign-out or offline.
class GedExposureSync {
  GedExposureSync(this.accountId);

  final String? accountId;
  final _acknowledged = <String>{};
  final _inFlight = <String>{};

  SupabaseClient? get _client {
    if (accountId == null || !AppConfig.hasSupabase) return null;
    final client = Supabase.instance.client;
    return client.auth.currentUser?.id == accountId ? client : null;
  }

  Future<void> upload(Set<String> local) async {
    final client = _client;
    if (client == null) return;
    final missing = local.difference(_acknowledged)..removeAll(_inFlight);
    _inFlight.addAll(missing);
    try {
      final keys = missing.toList();
      for (var i = 0; i < keys.length; i += 250) {
        final batch = keys.skip(i).take(250);
        await client
            .from('ged_exposure')
            .upsert(
              [
                for (final key in batch)
                  {'user_id': accountId, 'exposure_key': key},
              ],
              onConflict: 'user_id,exposure_key',
              ignoreDuplicates: true,
            )
            .timeout(const Duration(seconds: 4));
        _acknowledged.addAll(batch);
      }
    } on Exception {
      // The next selection or application start retries from local storage.
    } finally {
      _inFlight.removeAll(missing);
    }
  }

  Future<Set<String>> refresh() async {
    final client = _client;
    if (client == null) return const {};
    String? cursor;
    try {
      while (true) {
        var query = client
            .from('ged_exposure')
            .select('exposure_key')
            .eq('user_id', accountId!);
        if (cursor != null) query = query.gt('exposure_key', cursor);
        final rows = await query
            .order('exposure_key')
            .limit(500)
            .timeout(const Duration(seconds: 3));
        for (final row in rows) {
          _acknowledged.add(row['exposure_key'] as String);
        }
        if (rows.length < 500) break;
        cursor = rows.last['exposure_key'] as String;
      }
    } on Exception {
      // A partial download still contains verified exposures.
    }
    return Set.of(_acknowledged);
  }
}
