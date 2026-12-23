import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/config/app_config.dart';
import 'core/l10n/app_localizations.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_mode_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (AppConfig.hasSupabase) {
    await Supabase.initialize(
      url: AppConfig.effectiveSupabaseUrl,
      publishableKey: AppConfig.supabasePublishableKey,
    );
  }
  runApp(const ProviderScope(child: JlptN5App()));
}

class JlptN5App extends ConsumerWidget {
  const JlptN5App({super.key, this.useGoogleFonts = true});

  final bool useGoogleFonts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final router = ref.watch(routerProvider);
    final isBurmese = locale.languageCode == 'my';

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'JLPT N5 Prep',
      theme: AppTheme.light(
        isBurmese: isBurmese,
        useGoogleFonts: useGoogleFonts,
      ),
      darkTheme: AppTheme.dark(
        isBurmese: isBurmese,
        useGoogleFonts: useGoogleFonts,
      ),
      themeMode: ref.watch(themeModeProvider).value ?? ThemeMode.system,
      locale: locale,
      supportedLocales: const [Locale('my'), Locale('en')],
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    );
  }
}
