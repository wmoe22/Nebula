import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';
import '../../core/db/app_database.dart';
import '../auth/auth_controller.dart';

final deleteAccountProvider = Provider((ref) {
  return () async {
    final auth = Supabase.instance.client.auth;
    final session = auth.currentSession;
    final accountId = ref.read(currentAccountIdProvider);
    if (session == null || accountId != session.user.id) {
      throw StateError('Sign in again to delete this account.');
    }
    final db = ref.read(appDatabaseProvider);
    final controller = ref.read(authControllerProvider.notifier);
    final prefs = await SharedPreferences.getInstance();
    final response = await http
        .delete(
          Uri.parse('${AppConfig.apiBaseUrl}/account'),
          headers: {'Authorization': 'Bearer ${session.accessToken}'},
        )
        .timeout(const Duration(seconds: 20));
    if (response.statusCode != 204) {
      throw StateError('Account deletion failed.');
    }

    try {
      for (final key in prefs.getKeys().where(
        (key) => key.endsWith('.$accountId'),
      )) {
        await prefs.remove(key);
      }
      await db.clearAccountProgress();
    } finally {
      if (auth.currentSession?.user.id == accountId) await controller.signOut();
    }
  };
});
