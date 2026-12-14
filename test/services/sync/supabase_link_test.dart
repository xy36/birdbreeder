@Tags(['supabase'])
library;

import 'dart:io';

import 'package:birdbreeder/services/account/supabase_account_service.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/supabase_sync_server_info.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

/// Acceptance of package 4.2 against the local Supabase: the first device
/// uploads, a further device takes over, signing out detaches, and another
/// account can then link the same device.
///
/// Run with `SUPABASE_URL=… SUPABASE_ANON_KEY=… flutter test --tags supabase`.
final String? _url = Platform.environment['SUPABASE_URL'];
final String? _anonKey = Platform.environment['SUPABASE_ANON_KEY'];

/// A registered account: its client and user id.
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
    email: 'link-${const Uuid().v4()}@example.com',
    password: 'long-enough-password',
  );
  return (client, user!.id);
}

/// The linker of a device with [db], signed in as [client].
SyncLinker _linker(
  AppDatabase db,
  WorkspaceService workspace,
  SupabaseClient client,
  SyncLink link,
) =>
    SyncLinker(
      database: db,
      workspace: workspace,
      link: link,
      server: SupabaseSyncServerInfo(client),
      engineFor: (ws) => SyncEngine(
        db: db,
        transport: SupabaseRpcTransport(
          baseUrl: _url!,
          anonKey: _anonKey!,
          accessToken: () async => client.auth.currentSession!.accessToken,
        ),
        workspaceId: ws,
        deviceId: link.deviceId(),
      ),
    );

/// One device signed in with its own database.
class _Device {
  _Device(SupabaseClient client, this.prefs)
      : db = AppDatabase.forTesting(NativeDatabase.memory()) {
    workspace = WorkspaceService(db);
    linker = _linker(db, workspace, client, SyncLink(prefs));
  }

  final SharedPreferences prefs;

  final AppDatabase db;
  late final WorkspaceService workspace;
  late final SyncLinker linker;

  Future<void> breeder(String name, {int birds = 0}) async {
    final ws = await workspace.id();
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
  }

  Future<List<String>> ids(String table) async => [
        for (final row
            in await db.customSelect('SELECT id FROM $table ORDER BY id').get())
          row.read<String>('id'),
      ];
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final skip = _url == null || _anonKey == null
      ? 'needs SUPABASE_URL and SUPABASE_ANON_KEY'
      : null;

  Future<_Device> device(SupabaseClient client) async {
    SharedPreferences.setMockInitialValues({});
    final d = _Device(client, await SharedPreferences.getInstance());
    addTearDown(d.db.close);
    return d;
  }

  test(
    'first device uploads, further device takes over, sign-out detaches',
    () async {
      final (client, userId) = await _account();
      final phone = await device(client);
      await phone.breeder('anna', birds: 3);

      expect(await phone.linker.plan(), isA<LinkUpload>());
      final progress = <int>[];
      await phone.linker.upload(
        userId,
        onProgress: (sent, total) => progress.add(sent),
      );
      expect(progress.last, 4);
      final bestand = await SupabaseSyncServerInfo(client).myBestand();
      expect(bestand?.id, await phone.workspace.id());

      final tablet = await device(client);
      await tablet.breeder('tablet', birds: 1);
      expect(await tablet.linker.plan(), const LinkPlan.adopt(localRecords: 2));
      await tablet.linker.adopt(userId);
      expect(await tablet.ids('birds'), ['anna-0', 'anna-1', 'anna-2']);
      expect(await tablet.ids('contacts'), ['me-anna']);

      // Signing out with "keep" gives the phone a Bestand of its own, which
      // another account can then link.
      await phone.linker.detach();
      final (other, otherId) = await _account();
      final reused = _linker(
        phone.db,
        phone.workspace,
        other,
        SyncLink(phone.prefs),
      );
      expect(await reused.plan(), isA<LinkUpload>());
      await reused.upload(otherId);
      expect(
        (await SupabaseSyncServerInfo(other).myBestand())?.id,
        await phone.workspace.id(),
      );
    },
    skip: skip,
    timeout: const Timeout(Duration(minutes: 2)),
  );

  test(
    'the free plan refuses a Bestand over its bird limit',
    () async {
      final (client, userId) = await _account();
      final phone = await device(client);
      final limit = await SupabaseSyncServerInfo(client).freeBirdLimit();
      expect(limit, isNotNull);
      await phone.breeder('big', birds: limit! + 1);

      await expectLater(
        phone.linker.upload(userId),
        throwsA(isA<LinkOverLimitException>()),
      );
      expect(await SupabaseSyncServerInfo(client).myBestand(), isNull);
    },
    skip: skip,
  );
}
