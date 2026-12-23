import 'package:flutter/foundation.dart';

class AppConfig {
  const AppConfig._();

  static const gedAppName = 'Nebula GED Prep';

  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String supabaseProxyUrl = String.fromEnvironment(
    'SUPABASE_PROXY_URL',
  );
  static const bool directSupabase = bool.fromEnvironment(
    'DIRECT_SUPABASE',
    defaultValue: false,
  );
  static const String supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );
  static final supportUrl = _settingsLink(
    const String.fromEnvironment('SUPPORT_URL'),
    '/support',
  );
  static final privacyPolicyUrl = _settingsLink(
    const String.fromEnvironment('PRIVACY_POLICY_URL'),
    '/privacy',
  );
  static final termsOfServiceUrl = _settingsLink(
    const String.fromEnvironment('TERMS_OF_SERVICE_URL'),
    '/terms',
  );

  static Uri? _settingsLink(String value, String path) {
    if (value.trim().isEmpty) return Uri.https('nebula-ged-prep.vercel.app', path);
    final uri = Uri.tryParse(value.trim());
    if (uri == null ||
        uri.scheme != 'https' ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty) {
      return null;
    }
    return uri;
  }

  static const String _apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: kDebugMode
        ? (kIsWeb ? 'http://localhost:8000' : 'http://10.0.2.2:8000')
        : '',
  );

  static String get apiBaseUrl {
    final url = _validBaseUrl(_apiBaseUrl);
    if (url.isEmpty) {
      throw StateError('API_BASE_URL must be configured with an HTTPS URL.');
    }
    return url;
  }

  static bool get hasAccountApi => _validBaseUrl(_apiBaseUrl).isNotEmpty;

  static String get effectiveSupabaseUrl => resolveSupabaseUrl(
    proxyUrl: supabaseProxyUrl,
    directUrl: supabaseUrl,
    apiBaseUrl: _apiBaseUrl,
    directSupabase: directSupabase,
  );

  static String resolveSupabaseUrl({
    required String proxyUrl,
    required String directUrl,
    required String apiBaseUrl,
    required bool directSupabase,
  }) {
    if (proxyUrl.trim().isNotEmpty) {
      return _validBaseUrl(proxyUrl);
    }
    if (directSupabase && directUrl.trim().isNotEmpty) {
      return _validBaseUrl(directUrl);
    }
    final trimmedApi = _validBaseUrl(apiBaseUrl);
    if (trimmedApi.isNotEmpty) {
      return '$trimmedApi/supabase';
    }
    return _validBaseUrl(directUrl);
  }

  static String _validBaseUrl(String raw) {
    final url = raw.trim().replaceFirst(RegExp(r'/+$'), '');
    final uri = Uri.tryParse(url);
    if (uri == null ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        !(uri.scheme == 'https' || (kDebugMode && uri.scheme == 'http'))) {
      return '';
    }
    return url;
  }

  static String resolveStorageUrl(String url, {String? proxyBaseUrl}) {
    final trimmedUrl = url.trim();
    if (trimmedUrl.isEmpty) return trimmedUrl;
    final parsed = Uri.tryParse(trimmedUrl);
    if (parsed == null || !parsed.hasScheme) return trimmedUrl;
    if (!parsed.host.toLowerCase().endsWith('.supabase.co')) {
      return trimmedUrl;
    }
    final base = (proxyBaseUrl ?? effectiveSupabaseUrl).trim().replaceFirst(
      RegExp(r'/+$'),
      '',
    );
    if (base.isEmpty) return trimmedUrl;
    final baseUri = Uri.tryParse(base);
    if (baseUri == null) return trimmedUrl;
    final basePath = baseUri.path.replaceFirst(RegExp(r'/+$'), '');
    final targetPath = parsed.path.startsWith('/')
        ? parsed.path
        : '/${parsed.path}';
    return baseUri
        .replace(
          path: '$basePath$targetPath',
          query: parsed.hasQuery ? parsed.query : null,
        )
        .toString();
  }

  static bool get hasSupabase =>
      effectiveSupabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
}
