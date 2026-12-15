import 'package:birdbreeder/features/account/online/sync_status_row.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../services/account/fake_account_service.dart';

/// A sync whose state the test sets and whose "sync now" it counts.
class _StubSync extends SyncCubit {
  _StubSync(SyncState initial, SyncTracker tracker)
      : super(
          account: FakeAccountService(),
          tracker: tracker,
          connect: (_) async => null,
        ) {
    emit(initial);
  }

  int requests = 0;
  int reloads = 0;

  @override
  Future<void> syncNow() async => requests++;

  @override
  Future<void> resync() async => reloads++;
}

void main() {
  late AppDatabase db;
  final sync = t.account.online.sync;

  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<_StubSync> pump(
    WidgetTester tester,
    SyncState state, {
    Uri? storeUrl,
    void Function(Uri url)? onUpdate,
  }) async {
    final stub = _StubSync(state, SyncTracker(db));
    addTearDown(stub.close);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: SyncStatusRow(
              sync: stub,
              storeUrl: storeUrl,
              onUpdate: onUpdate ?? (_) {},
            ),
          ),
        ),
      ),
    );
    return stub;
  }

  testWidgets('an unlinked device says so and offers no button',
      (tester) async {
    await pump(tester, const SyncState.notLinked());

    expect(find.text(sync.not_linked), findsOneWidget);
    expect(find.byTooltip(sync.sync_now), findsNothing);
  });

  testWidgets('a synced device shows the time and syncs on request',
      (tester) async {
    final stub = await pump(
      tester,
      SyncState.idle(lastSync: DateTime(2026, 12, 14, 9, 5)),
    );

    expect(find.text(sync.synced_at(Time: '9:05 AM')), findsOneWidget);
    await tester.tap(find.byTooltip(sync.sync_now));
    expect(stub.requests, 1);
  });

  testWidgets('a running sync shows progress instead of the button',
      (tester) async {
    await pump(tester, const SyncState.syncing());

    expect(find.text(sync.syncing), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.byTooltip(sync.sync_now), findsNothing);
  });

  testWidgets('a failure names the next attempt and can be retried now',
      (tester) async {
    final stub = await pump(
      tester,
      SyncState.failed(retryAt: DateTime(2026, 12, 14, 9, 10), attempt: 2),
    );

    expect(find.text(sync.failed(Time: '9:10 AM')), findsOneWidget);
    await tester.tap(find.byTooltip(sync.sync_now));
    expect(stub.requests, 1);
  });

  testWidgets('a rejected session asks to sign in again', (tester) async {
    await pump(tester, const SyncState.signInRequired());

    expect(find.text(sync.sign_in_required), findsOneWidget);
  });

  testWidgets('a paused Bestand says so and can be retried', (tester) async {
    final stub = await pump(tester, const SyncState.paused());

    expect(find.text(sync.paused), findsOneWidget);
    await tester.tap(find.byTooltip(sync.sync_now));
    expect(stub.requests, 1);
  });

  testWidgets('an outdated app leads to the store', (tester) async {
    final opened = <Uri>[];
    final store = Uri.parse('https://play.google.com/store/apps/details');
    await pump(
      tester,
      const SyncState.outdated(minimum: '1.20.0'),
      storeUrl: store,
      onUpdate: opened.add,
    );

    expect(find.text(sync.outdated), findsOneWidget);
    expect(find.byTooltip(sync.sync_now), findsNothing);
    await tester.tap(find.text(sync.update));
    expect(opened, [store]);
  });

  testWidgets('an outdated web app asks to reload', (tester) async {
    await pump(tester, const SyncState.outdated());

    expect(find.text(sync.outdated_web), findsOneWidget);
    expect(find.text(sync.update), findsNothing);
  });

  testWidgets('a deleted Bestand says the data stayed and offers sync again',
      (tester) async {
    await pump(tester, const SyncState.notLinked(gone: true));

    expect(find.text(sync.gone), findsOneWidget);
  });

  testWidgets('a device behind the purge offers to reload', (tester) async {
    final stub = await pump(tester, const SyncState.resyncRequired());

    expect(find.text(sync.resync_required), findsOneWidget);
    expect(find.byTooltip(sync.sync_now), findsNothing);
    await tester.tap(find.text(sync.reload));
    expect(stub.reloads, 1);
  });
}
