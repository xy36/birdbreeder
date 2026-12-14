import 'package:birdbreeder/features/sync/link_sync_cubit.dart';
import 'package:birdbreeder/features/sync/link_sync_page.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/sync/link_fixtures.dart';

void main() {
  late LinkAccount account;
  late LinkDevice phone;
  late int started;
  final link = t.account.online.link;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    account = LinkAccount();
    phone = LinkDevice(account, await SharedPreferences.getInstance());
    await phone.breeder('anna', birds: 2);
    started = 0;
  });
  tearDown(() => phone.close());

  LinkSyncCubit cubit() => LinkSyncCubit(
        linker: phone.linker,
        userId: 'u1',
        onLinked: () => started++,
      );

  group('cubit', () {
    test('uploads with progress and starts the sync', () async {
      final sync = cubit();
      await sync.load();
      expect(sync.state, isA<LinkSyncReady>());

      final states = <LinkSyncState>[];
      final sub = sync.stream.listen(states.add);
      await sync.confirm();
      await sub.cancel();

      expect(states.whereType<LinkSyncWorking>(), isNotEmpty);
      expect(sync.state, const LinkSyncState.done());
      expect(started, 1);
      await sync.close();
    });

    test('stops at the bird limit before anything changes', () async {
      account.limit = 1;
      final sync = cubit();
      await sync.load();

      expect(
        sync.state,
        const LinkSyncState.overLimit(activeBirds: 2, limit: 1),
      );
      expect(account.bestand, isNull);
      await sync.close();
    });

    test('a lost connection after queueing leaves the rest to the sync',
        () async {
      account.failPush = true;
      final sync = cubit();
      await sync.load();
      await sync.confirm();

      expect(sync.state, const LinkSyncState.done(pending: true));
      expect(started, 1);
      await sync.close();
    });

    test('a failure before linking can be retried', () async {
      final sync = LinkSyncCubit(
        linker: phone.linker,
        userId: 'u1',
        onLinked: () => started++,
      );
      account.bestand = 'other';
      await account.rows.push('other', [
        (
          table: 'birds',
          id: 'x',
          fields: {'id': 'x'},
          stamps: {'id': '1'},
        ),
      ]);
      await sync.load();
      expect(sync.state, isA<LinkSyncReady>());
      await phone.close();
      await sync.confirm();

      expect(sync.state, const LinkSyncState.failed());
      expect(started, 0);
      await sync.close();
    });
  });

  group('page', () {
    Future<LinkSyncCubit> pump(
      WidgetTester tester, {
      bool hasBackup = true,
    }) async {
      final sync = cubit();
      addTearDown(sync.close);
      await tester.runAsync(sync.load);
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: BlocProvider.value(
              value: sync,
              child: SyncLinkView(hasBackup: hasBackup),
            ),
          ),
        ),
      );
      return sync;
    }

    testWidgets('explains the upload and the backup', (tester) async {
      await pump(tester);

      expect(find.text(link.upload_body(Birds: 2, Records: 3)), findsOneWidget);
      expect(find.text(link.backup_note), findsOneWidget);
      expect(find.text(link.confirm_upload), findsOneWidget);
    });

    testWidgets('warns on the web that nothing is backed up', (tester) async {
      await pump(tester, hasBackup: false);

      expect(find.text(link.no_backup_warning), findsOneWidget);
    });

    testWidgets('shows success once the upload is through', (tester) async {
      final sync = await pump(tester);

      await tester.runAsync(sync.confirm);
      await tester.pump();

      expect(find.text(link.done), findsOneWidget);
    });
  });
}
