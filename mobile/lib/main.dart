import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/config/app_config.dart';
import 'features/ged/ged_account_gate.dart';
import 'features/ged/ged_app.dart';

export 'main_jlpt.dart' show JlptN5App;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!AppConfig.hasSupabase) {
    runApp(
      const ProviderScope(
        child: GedPrepApp(
          home: Scaffold(
            body: Center(
              child: Text('GED practice requires a Supabase connection.'),
            ),
          ),
        ),
      ),
    );
    return;
  }
  await Supabase.initialize(
    url: AppConfig.effectiveSupabaseUrl,
    publishableKey: AppConfig.supabasePublishableKey,
  );
  runApp(const ProviderScope(child: GedAccountGate()));
}
