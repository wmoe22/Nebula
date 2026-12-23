import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ged_progress.dart';

// The account gate replaces the entire navigator on sign-in changes. Keep
// outstanding writes and their retry state above that navigator.
final gedProgressStoreProvider = Provider.family<GedProgressStore, String>(
  (ref, accountId) => GedProgressStore(accountId),
);

class GedProgressStore {
  GedProgressStore(this.accountId);

  final String accountId;
  final failed = ValueNotifier(false);
  Future<void> _tail = Future.value();
  GedProgress? _pending;

  Future<GedProgress> load() async =>
      _pending ?? await loadGedProgress(accountId);

  Future<void> save(GedProgress progress) {
    _pending = progress;
    return _tail = _tail.then((_) async {
      if (!identical(_pending, progress)) return;
      try {
        await progress.save(accountId);
        if (!identical(_pending, progress)) return;
        _pending = null;
        failed.value = false;
      } catch (_) {
        // Preferences may already have updated its cache despite a disk error.
        if (identical(_pending, progress)) failed.value = true;
      }
    });
  }
}
