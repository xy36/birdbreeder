import 'package:birdbreeder/features/account/online/online_sign_in_page.dart';
import 'package:birdbreeder/features/onboarding/onboarding_screen.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/snackbar_service.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/account/fake_account_service.dart';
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

  testWidgets('an account still signed in skips the sign-in page',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final device =
        LinkDevice(LinkAccount(), await SharedPreferences.getInstance());
    addTearDown(device.close);
    s1
      ..registerSingleton<SyncLinker>(device.linker)
      ..registerSingleton<AccountService>(
        FakeAccountService(
          user: const AccountUser(
            id: 'user-1',
            email: 'a@example.com',
            emailConfirmed: true,
          ),
        ),
      );
    await pump(tester);

    final signIn = find.text(onboarding.sign_in_with_account);
    await tester.ensureVisible(signIn);
    await tester.tap(signIn);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(OnlineSignInPage), findsNothing);
    expect(find.text(onboarding.account_without_bestand), findsOneWidget);
  });
}
