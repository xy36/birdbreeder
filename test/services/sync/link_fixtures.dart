import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:drift/native.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_sync_server.dart';

/// The server side of one account: the sync rows and which Bestand it owns.
class LinkAccount implements SyncServerInfo, SyncTransport {
  final rows = FakeSyncServer();

  /// Makes the next push fail, as a lost connection would.
  bool failPush = false;
  String? bestand;
  int? limit = 10;

  @override
  Future<ServerBestand?> myBestand() async => bestand == null
      ? null
      : (id: bestand!, maxActiveBirds: limit, maxImagesPerBird: null);

  @override
  Future<int?> birdLimit() async => limit;

  @override
  Future<void> link(String workspaceId) async => bestand ??= workspaceId;

  @override
  Future<void> push(String workspaceId, List<SyncChange> changes) async {
    if (failPush) throw Exception('offline');
    await rows.push(workspaceId, changes);
  }

  @override
  Future<SyncPage> pull(
    String workspaceId,
    int cursor, {
    int maxRows = 500,
    int? since,
  }) =>
      rows.pull(workspaceId, cursor, maxRows: maxRows, since: since);
}

/// One device with its own database.
class LinkDevice {
  LinkDevice(this.account, this.prefs, {AppDatabase? database})
      : db = database ?? AppDatabase.forTesting(NativeDatabase.memory()) {
    workspace = WorkspaceService(db);
    linker = SyncLinker(
      database: db,
      workspace: workspace,
      link: SyncLink(prefs),
      server: account,
      engineFor: (ws) => SyncEngine(
        db: db,
        transport: account,
        workspaceId: ws,
        deviceId: '$hashCode',
      ),
      backup: () async => backups++,
    );
  }

  final LinkAccount account;
  final SharedPreferences prefs;
  final AppDatabase db;
  late final WorkspaceService workspace;
  late final SyncLinker linker;
  int backups = 0;

  /// The own breeder and [birds] own living birds, as the app writes them.
  Future<void> breeder(String name, {int birds = 0}) async {
    final ws = await workspace.id();
    await db.customStatement(
      'INSERT INTO contacts (id, first_name, is_app_user, workspace_id) '
      "VALUES ('me-$name', ?, 1, ?)",
      [name, ws],
    );
    for (var i = 0; i < birds; i++) {
      await db.customStatement(
        'INSERT INTO birds (id, ringnumber, owner, workspace_id) '
        "VALUES ('$name-$i', 'DE-$i', 'me-$name', ?)",
        [ws],
      );
    }
  }

  Future<List<String>> ids(String table) async => [
        for (final row
            in await db.customSelect('SELECT id FROM $table ORDER BY id').get())
          row.read<String>('id'),
      ];

  Future<void> close() => db.close();
}
