import 'package:birdbreeder/features/onboarding/onboarding_screen.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/snackbar_service.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/sync/link_fixtures.dart';

/// The third onboarding path (B-26) is only offered with a server.
void main() {
  final onboarding = t.onboarding;

  setUp(() {
    s1
      ..registerSingleton(SnackbarService())
      ..registerSingleton(LoggingService());
  });
  tearDown(s1.reset);

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: const MaterialApp(home: OnboardingScreen()),
      ),
    );
    await tester.pump();
  }

  testWidgets('local-only builds show no account sign-in', (tester) async {
    await pump(tester);

    expect(find.text(onboarding.restore_backup), findsOneWidget);
    expect(find.text(onboarding.sign_in_with_account), findsNothing);
  });

  testWidgets('builds with a server offer signing in with an account',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final device =
        LinkDevice(LinkAccount(), await SharedPreferences.getInstance());
    addTearDown(device.close);
    s1.registerSingleton<SyncLinker>(device.linker);

    await pump(tester);

    expect(find.text(onboarding.sign_in_with_account), findsOneWidget);
  });
}
