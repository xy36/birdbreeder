import 'package:birdbreeder/features/onboarding/onboarding_screen.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/snackbar_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../services/account/fake_account_service.dart';

/// Creating the own breeder, after signing in where there is a server (B-96).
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

  testWidgets('local-only builds offer no account', (tester) async {
    await pump(tester);

    expect(find.text(onboarding.restore_backup), findsOneWidget);
    expect(find.text(t.account.online.sign_out), findsNothing);
  });

  testWidgets('a signed-in account without data can restore or sign out',
      (tester) async {
    final account = FakeAccountService(
      user: const AccountUser(
        id: 'u1',
        email: 'a@example.com',
        emailConfirmed: true,
      ),
    );
    s1.registerSingleton<AccountService>(account);
    await pump(tester);

    expect(find.text(onboarding.restore_backup), findsOneWidget);
    final signOut = find.text(t.account.online.sign_out);
    await tester.ensureVisible(signOut);
    await tester.tap(signOut);
    await tester.pump();

    expect(account.calls, ['signOut']);
  });
}
