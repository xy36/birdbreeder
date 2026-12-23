import 'package:birdbreeder/features/sync/outdated_banner.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../services/account/fake_account_service.dart';

/// A sync whose state the test sets.
class _StubSync extends SyncCubit {
  _StubSync(SyncTracker tracker)
      : super(
          account: FakeAccountService(),
          tracker: tracker,
          connect: (_) async => null,
        );

  void show(SyncState state) => emit(state);
}

void main() {
  late AppDatabase db;
  late _StubSync sync;
  final tr = t.account.online.sync;
  final store = Uri.parse('https://store.example/app');

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    sync = _StubSync(SyncTracker(db));
  });
  tearDown(() async {
    await sync.close();
    await db.close();
  });

  Future<void> pump(
    WidgetTester tester, {
    bool web = false,
    Uri? storeUrl,
    VoidCallback? onReload,
    void Function(Uri url)? onUpdate,
  }) =>
      tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: OutdatedBanner(
                sync: sync,
                web: web,
                storeUrl: storeUrl,
                onReload: onReload ?? () {},
                onUpdate: onUpdate ?? (_) {},
                child: const TextField(),
              ),
            ),
          ),
        ),
      );

  testWidgets('appears once the server refuses the version and keeps the app',
      (tester) async {
    final opened = <Uri>[];
    await pump(tester, storeUrl: store, onUpdate: opened.add);
    await tester.enterText(find.byType(TextField), 'half typed');
    expect(find.text(tr.outdated), findsNothing);

    sync.show(const SyncState.outdated(minimum: '1.20.0'));
    await tester.pump();
    expect(find.text(tr.outdated), findsOneWidget);
    expect(find.text('half typed'), findsOneWidget);

    await tester.tap(find.text(tr.update));
    expect(opened, [store]);
  });

  testWidgets('the web app reloads instead', (tester) async {
    var reloads = 0;
    sync.show(const SyncState.outdated());
    await pump(tester, web: true, onReload: () => reloads++);

    expect(find.text(tr.outdated_web), findsOneWidget);
    await tester.tap(find.text(tr.reload));
    expect(reloads, 1);
  });

  testWidgets('without a known store there is no button', (tester) async {
    sync.show(const SyncState.outdated());
    await pump(tester);

    expect(find.text(tr.outdated), findsOneWidget);
    expect(find.text(tr.update), findsNothing);
  });
}
