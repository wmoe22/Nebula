import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/core/config/app_config.dart';

void main() {
  test('settings links default to the public Nebula pages', () {
    const site = 'https://nebula-ged-prep.vercel.app';
    expect(AppConfig.supportUrl, Uri.parse('$site/support'));
    expect(AppConfig.privacyPolicyUrl, Uri.parse('$site/privacy'));
    expect(AppConfig.termsOfServiceUrl, Uri.parse('$site/terms'));
  });

  group('AppConfig proxy resolution', () {
    test('defaults to apiBaseUrl/supabase when directSupabase is false', () {
      final resolved = AppConfig.resolveSupabaseUrl(
        proxyUrl: '',
        directUrl: 'https://proj.supabase.co',
        apiBaseUrl: 'https://api.example.com/',
        directSupabase: false,
      );
      expect(resolved, 'https://api.example.com/supabase');
    });

    test('prefers explicit proxyUrl over apiBaseUrl', () {
      final resolved = AppConfig.resolveSupabaseUrl(
        proxyUrl: 'https://edge.example.com/sb/',
        directUrl: 'https://proj.supabase.co',
        apiBaseUrl: 'https://api.example.com',
        directSupabase: true,
      );
      expect(resolved, 'https://edge.example.com/sb');
    });

    test(
      'uses directUrl only when directSupabase is true and proxyUrl empty',
      () {
        final resolved = AppConfig.resolveSupabaseUrl(
          proxyUrl: '',
          directUrl: 'https://proj.supabase.co/',
          apiBaseUrl: 'https://api.example.com',
          directSupabase: true,
        );
        expect(resolved, 'https://proj.supabase.co');
      },
    );

    test('rewrites *.supabase.co storage URLs through proxyBaseUrl', () {
      final rewritten = AppConfig.resolveStorageUrl(
        'https://proj.supabase.co/storage/v1/object/public/audio/u1_q1.mp3?t=1',
        proxyBaseUrl: 'https://api.example.com/supabase',
      );
      expect(
        rewritten,
        'https://api.example.com/supabase/storage/v1/object/public/audio/u1_q1.mp3?t=1',
      );
    });

    test('leaves non-supabase URLs unchanged', () {
      const original = 'https://cdn.example.com/audio/u1_q1.mp3';
      expect(
        AppConfig.resolveStorageUrl(
          original,
          proxyBaseUrl: 'https://api.example.com/supabase',
        ),
        original,
      );
    });
  });
}
