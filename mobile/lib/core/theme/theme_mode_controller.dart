import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final themeModeProvider = AsyncNotifierProvider<ThemeModeController, ThemeMode>(
  ThemeModeController.new,
);

class ThemeModeController extends AsyncNotifier<ThemeMode> {
  static const _preferenceKey = 'app_theme_mode';

  @override
  Future<ThemeMode> build() async {
    final preferences = await SharedPreferences.getInstance();
    final mode = preferences.getString(_preferenceKey);
    return ThemeMode.values.asNameMap()[mode] ?? ThemeMode.system;
  }

  Future<void> setMode(ThemeMode mode) async {
    final preferences = await SharedPreferences.getInstance();
    if (!await preferences.setString(_preferenceKey, mode.name)) {
      throw StateError('Could not save the theme preference.');
    }
    if (ref.mounted) state = AsyncData(mode);
  }
}
