import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth_controller.dart';
import '../../features/auth/auth_screen.dart';
import '../../features/auth/auth_state.dart';
import '../../features/home/main_tab_shell.dart';
import '../../features/lesson/lesson_screen.dart';
import '../../features/onboarding/onboarding_controller.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../widgets/ios_components.dart';

const _entryPaths = {'/loading', '/auth', '/onboarding'};
const _legacyTabs = {
  '/mistakes': HomeTab.review,
  '/mock-test': HomeTab.mock,
  '/profile': HomeTab.profile,
};

String? _protectedDestination(Uri? uri) {
  if (uri == null || uri.hasScheme || uri.hasAuthority) return null;
  if (uri.path == '/home' || _legacyTabs.containsKey(uri.path)) {
    return uri.toString();
  }
  final segments = uri.pathSegments;
  if (uri.path.startsWith('/') &&
      segments.length == 2 &&
      segments.first == 'lesson' &&
      segments.last.isNotEmpty) {
    return uri.toString();
  }
  return null;
}

String _entryLocation(String path, String? next) => Uri(
  path: path,
  queryParameters: next == null ? null : {'next': next},
).toString();

class _RouterRefreshNotifier extends ChangeNotifier {
  void notify() => notifyListeners();
}

final routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _RouterRefreshNotifier();
  ref.listen<AuthState>(
    authControllerProvider,
    (_, _) => refreshNotifier.notify(),
  );
  ref.listen<OnboardingState>(
    onboardingProvider,
    (_, _) => refreshNotifier.notify(),
  );
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    initialLocation: '/loading',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      final onboarding = ref.read(onboardingProvider);
      final path = state.matchedLocation;
      final atEntry = _entryPaths.contains(path);
      final rawNext = state.uri.queryParameters['next'];
      final next = _protectedDestination(
        atEntry ? (rawNext == null ? null : Uri.tryParse(rawNext)) : state.uri,
      );
      final entryPath = switch ((
        auth.status,
        onboarding.isLoading,
        onboarding.completed,
      )) {
        (AuthStatus.loading, _, _) || (_, true, _) => '/loading',
        (AuthStatus.unauthenticated, _, _) => '/auth',
        (AuthStatus.authenticated, _, false) => '/onboarding',
        _ => null,
      };
      if (entryPath != null) {
        return path == entryPath ? null : _entryLocation(entryPath, next);
      }
      return atEntry ? next ?? '/home' : null;
    },
    routes: [
      GoRoute(
        path: '/loading',
        builder: (context, state) =>
            const Scaffold(body: IosStateView.loading()),
      ),
      GoRoute(path: '/auth', builder: (context, state) => const AuthScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => MainTabShell(
          initialTab: switch (state.uri.queryParameters['tab']) {
            'review' => HomeTab.review,
            'mock' => HomeTab.mock,
            'study' => HomeTab.study,
            'profile' => HomeTab.profile,
            _ => HomeTab.practice,
          },
        ),
      ),
      for (final entry in _legacyTabs.entries)
        GoRoute(
          path: entry.key,
          redirect: (context, state) => '/home?tab=${entry.value.name}',
        ),
      GoRoute(
        path: '/lesson/:lessonId',
        builder: (context, state) =>
            LessonScreen(lessonId: state.pathParameters['lessonId']!),
      ),
    ],
  );
});
