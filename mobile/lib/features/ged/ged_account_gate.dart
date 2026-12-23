import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/ios_components.dart';
import '../auth/auth_controller.dart';
import '../auth/auth_screen.dart';
import '../auth/auth_state.dart';
import 'ged_app.dart';
import 'reminders/ged_reminders.dart';

class GedAccountGate extends ConsumerStatefulWidget {
  const GedAccountGate({super.key});

  @override
  ConsumerState<GedAccountGate> createState() => _GedAccountGateState();
}

class _GedAccountGateState extends ConsumerState<GedAccountGate> {
  @override
  void initState() {
    super.initState();
    ref.listenManual(authControllerProvider, (previous, next) {
      if (next.status == AuthStatus.unauthenticated &&
          previous?.status != AuthStatus.unauthenticated) {
        unawaited(
          GedReminders.instance
              .synchronize(null, burmese: false)
              .catchError(
                (Object error) =>
                    debugPrint('Could not clear GED reminders: $error'),
              ),
        );
      }
    }, fireImmediately: true);
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authControllerProvider);
    final accountId = auth.userId;
    return GedPrepApp(
      key: ValueKey((auth.status, accountId)),
      home: switch ((auth.status, accountId)) {
        (AuthStatus.loading, _) => const Scaffold(body: IosStateView.loading()),
        (AuthStatus.authenticated, final String id) when id.trim().isNotEmpty =>
          GedHomePage(
            accountId: id,
            email: auth.email,
            displayName: auth.displayName,
          ),
        _ => const AuthScreen(presentation: AuthPresentation.ged),
      },
    );
  }
}
