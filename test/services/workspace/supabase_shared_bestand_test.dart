@Tags(['supabase'])
library;

import 'dart:io';

import 'package:birdbreeder/services/account/supabase_account_service.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/supabase_sync_server_info.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:birdbreeder/services/workspace/shared_bestand_loader.dart';
import 'package:birdbreeder/services/workspace/supabase_shared_bestand_service.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

/// Acceptance of #133 against the local Supabase: an owner invites, a member
/// joins and gets the shared Bestand in a database of its own, the own
/// Bestand stays as it was, and a removed member is told the Bestand is gone.
///
/// Run with `SUPABASE_URL=… SUPABASE_ANON_KEY=… flutter test --tags supabase`.
final String? _url = Platform.environment['SUPABASE_URL'];
final String? _anonKey = Platform.environment['SUPABASE_ANON_KEY'];

Future<(SupabaseClient, String)> _account() async {
  final client = SupabaseClient(
    _url!,
    _anonKey!,
    authOptions: const AuthClientOptions(
      autoRefreshToken: false,
      authFlowType: AuthFlowType.implicit,
    ),
  );
  final user = await SupabaseAccountService(client).register(
    email: 'share-${const Uuid().v4()}@example.com',
    password: 'long-enough-password',
  );
  return (client, user!.id);
}

SyncEngine _engine(
  AppDatabase db,
  SupabaseClient client,
  SyncLink link,
  String ws,
) =>
    SyncEngine(
      db: db,
      transport: SupabaseRpcTransport(
        baseUrl: _url!,
        anonKey: _anonKey!,
        accessToken: () async => client.auth.currentSession!.accessToken,
      ),
      workspaceId: ws,
      deviceId: link.deviceId(),
    );

SyncLinker _linker(
  AppDatabase db,
  WorkspaceService workspace,
  SupabaseClient client,
  SyncLink link, {
  String? shared,
}) =>
    SyncLinker(
      database: db,
      workspace: workspace,
      link: link,
      server: SupabaseSyncServerInfo(client, sharedBestand: shared),
      engineFor: (ws) => _engine(db, client, link, ws),
    );

Future<String> _withBirds(AppDatabase db, String name, int birds) async {
  final ws = await WorkspaceService(db).id();
  await db.customStatement(
    'INSERT INTO contacts (id, first_name, last_name, is_app_user, '
    'workspace_id) VALUES (?, ?, ?, 1, ?)',
    ['me-$name', name, name, ws],
  );
  for (var i = 0; i < birds; i++) {
    await db.customStatement(
      'INSERT INTO birds (id, ringnumber, owner, workspace_id) '
      'VALUES (?, ?, ?, ?)',
      ['$name-$i', 'DE-$i', 'me-$name', ws],
    );
  }
  return ws;
}

Future<List<String>> _birds(AppDatabase db) async => [
      for (final row
          in await db.customSelect('SELECT id FROM birds ORDER BY id').get())
        row.read<String>('id'),
    ];

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final skip = _url == null || _anonKey == null
      ? 'needs SUPABASE_URL and SUPABASE_ANON_KEY'
      : null;

  test(
    'a member joins, loads the shared Bestand apart and keeps the own one',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final folder = await Directory.systemTemp.createTemp('bestands');
      addTearDown(() => folder.delete(recursive: true));

      final (olga, olgaId) = await _account();
      final olgaDb = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(olgaDb.close);
      final shared = await _withBirds(olgaDb, 'olga', 2);
      await _linker(olgaDb, WorkspaceService(olgaDb), olga, SyncLink(prefs))
          .upload(olgaId);

      final (ben, benId) = await _account();
      final benDb = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(benDb.close);
      final own = await _withBirds(benDb, 'ben', 1);
      await _linker(benDb, WorkspaceService(benDb), ben, SyncLink(prefs))
          .upload(benId);

      final invite = await SupabaseSharedBestandService(olga).invite(shared);
      final joined = await SupabaseSharedBestandService(ben).join(invite.code);
      expect(joined.id, shared);
      expect(joined.isOwner, isFalse);

      AppDatabase open(String name) => AppDatabase.forTesting(
            NativeDatabase(File('${folder.path}/$name.sqlite')),
          );
      final loader = SharedBestandLoader(
        prefs: prefs,
        open: open,
        linkerFor: (db, workspace, link, id) =>
            _linker(db, workspace, ben, link, shared: id),
      );
      await loader.load(shared, benId);

      final loaded = open('birdbreeder-$shared');
      addTearDown(loaded.close);
      expect(await _birds(loaded), ['olga-0', 'olga-1']);
      expect(await WorkspaceService(loaded).id(), shared);
      expect(SyncLink(prefs, sharedBestand: shared).linkedUser, benId);
      expect(await _birds(benDb), ['ben-0']);
      expect(
        (await SupabaseSyncServerInfo(ben).myBestand())?.id,
        own,
        reason: 'joining never moves the own Bestand',
      );
      expect(
        (await SupabaseSharedBestandService(ben).mine()).map((b) => b.id),
        [own, shared],
      );

      await SupabaseSharedBestandService(olga).remove(shared, benId);
      final engine = _engine(
        loaded,
        ben,
        SyncLink(prefs, sharedBestand: shared),
        shared,
      );
      await engine.open();
      await expectLater(
        engine.pull(),
        throwsA(predicate(SyncCubit.isBestandGone)),
      );
    },
    skip: skip,
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
