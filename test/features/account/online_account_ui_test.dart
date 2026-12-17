import 'package:birdbreeder/features/account/online/online_account_card.dart';
import 'package:birdbreeder/features/account/online/online_account_cubit.dart';
import 'package:birdbreeder/features/account/online/online_sign_in_page.dart';
import 'package:birdbreeder/features/backup/cubit/backup_cubit.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/snackbar_service.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../services/account/fake_account_service.dart';

void main() {
  late FakeAccountService service;
  final online = t.account.online;

  setUp(() {
    service = FakeAccountService();
    s1.registerSingleton(SnackbarService());
  });
  tearDown(() async {
    await s1.reset();
    await service.dispose();
  });

  Future<void> pump(WidgetTester tester, Widget child) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: BlocProvider(
              create: (_) => OnlineAccountCubit(service),
              child: child,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  group('online account section', () {
    testWidgets('is hidden in builds without a server', (tester) async {
      await tester.pumpWidget(
        TranslationProvider(
          child: const MaterialApp(home: OnlineAccountSection()),
        ),
      );

      expect(find.text(online.section.toUpperCase()), findsNothing);
      expect(find.text(online.sign_in_title), findsNothing);
    });

    testWidgets('offers sign-in once a server is configured', (tester) async {
      s1.registerSingleton<AccountService>(service);
      await tester.pumpWidget(
        TranslationProvider(
          child: const MaterialApp(
            home: Scaffold(body: OnlineAccountSection()),
          ),
        ),
      );

      expect(find.text(online.sign_in_title), findsOneWidget);
    });
  });

  group('online account card', () {
    testWidgets('a signed-in account shows its address and actions',
        (tester) async {
      service = FakeAccountService(
        user: const AccountUser(
          id: 'u1',
          email: 'a@example.com',
          emailConfirmed: false,
        ),
      );
      await pump(tester, const OnlineAccountCard());

      expect(
        find.text(online.signed_in_as(Email: 'a@example.com')),
        findsOneWidget,
      );
      expect(find.text(online.email_unconfirmed), findsOneWidget);
      expect(find.text(online.resend_confirmation), findsOneWidget);
      expect(find.text(online.sign_out), findsOneWidget);
      expect(find.text(online.delete), findsOneWidget);
    });

    testWidgets('offers to switch sync on for a device that is not linked',
        (tester) async {
      service = FakeAccountService(
        user: const AccountUser(
          id: 'u1',
          email: 'a@example.com',
          emailConfirmed: true,
        ),
      );
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final sync = _NotLinkedSync(service, SyncTracker(db));
      addTearDown(sync.close);
      s1.registerSingleton<SyncCubit>(sync);

      await pump(tester, const OnlineAccountCard());
      await tester.pump();

      expect(find.text(online.sync.turn_on), findsOneWidget);
    });

    testWidgets('deleting asks first and only then calls the server',
        (tester) async {
      service = FakeAccountService(
        user: const AccountUser(
          id: 'u1',
          email: 'a@example.com',
          emailConfirmed: true,
        ),
      );
      await pump(tester, const OnlineAccountCard());

      await tester.tap(find.text(online.delete));
      await tester.pumpAndSettle();
      expect(find.text(online.delete_title), findsOneWidget);

      await tester.tap(find.text(t.common.cancel));
      await tester.pumpAndSettle();
      expect(service.calls, isEmpty);

      await tester.tap(find.text(online.delete));
      await tester.pumpAndSettle();
      await tester.tap(find.text(online.delete_confirm));
      await tester.pumpAndSettle();

      expect(service.calls, ['deleteAccount']);
      expect(find.text(online.sign_in_title), findsOneWidget);
    });
    testWidgets('exports all data from the account card', (tester) async {
      service = FakeAccountService(
        user: const AccountUser(
          id: 'u1',
          email: 'a@example.com',
          emailConfirmed: true,
        ),
      );
      final backup = _FakeBackupCubit();
      addTearDown(backup.close);
      await pump(
        tester,
        BlocProvider<BackupCubit>.value(
          value: backup,
          child: const OnlineAccountCard(),
        ),
      );

      await tester.tap(find.text(online.export));
      await tester.pump();

      expect(backup.exports, 1);
      expect(service.calls, isEmpty);
    });
  });

  group('sign-in page', () {
    testWidgets('checks the fields before calling the server', (tester) async {
      await pump(tester, const OnlineSignInView());

      await tester
          .tap(find.widgetWithText(FilledButton, online.submit_sign_in));
      await tester.pump();

      expect(find.text(online.email_invalid), findsOneWidget);
      expect(service.calls, isEmpty);
    });

    testWidgets('signs in with the entered address', (tester) async {
      await pump(tester, const OnlineSignInView());

      await tester.enterText(
        find.widgetWithText(TextFormField, online.email),
        'a@example.com',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, online.password),
        'secret',
      );
      await tester
          .tap(find.widgetWithText(FilledButton, online.submit_sign_in));
      await tester.pumpAndSettle();

      expect(service.calls, ['signIn a@example.com']);
    });

    testWidgets('registration needs a long enough, repeated password',
        (tester) async {
      await pump(tester, const OnlineSignInView());
      await tester.tap(find.text(online.tab_register));
      await tester.pumpAndSettle();

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'new@example.com');
      await tester.enterText(fields.at(1), 'short');
      await tester.enterText(fields.at(2), 'other');
      await tester.tap(
        find.widgetWithText(FilledButton, online.submit_register),
      );
      await tester.pump();

      expect(find.text(online.password_too_short), findsOneWidget);
      expect(find.text(online.passwords_differ), findsOneWidget);
      expect(service.calls, isEmpty);

      await tester.enterText(fields.at(1), 'long-enough');
      await tester.enterText(fields.at(2), 'long-enough');
      await tester.tap(
        find.widgetWithText(FilledButton, online.submit_register),
      );
      await tester.pumpAndSettle();

      expect(service.calls, ['register new@example.com']);
    });
  });
}

/// A sync of a signed-in account whose device is not linked yet.
class _NotLinkedSync extends SyncCubit {
  _NotLinkedSync(AccountService account, SyncTracker tracker)
      : super(account: account, tracker: tracker, connect: (_) async => null) {
    emit(const SyncState.notLinked());
  }
}

/// Counts exports instead of building a backup file.
class _FakeBackupCubit extends BackupCubit {
  int exports = 0;

  @override
  Future<void> refresh() async {}

  @override
  Future<void> shareExportBundle() async => exports++;
}
