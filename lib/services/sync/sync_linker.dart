import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/bestand_merger.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:drift/drift.dart' show Variable;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'sync_linker.freezed.dart';

/// The server's Bestand of the signed-in account.
typedef ServerBestand = ({
  String id,
  int? maxActiveBirds,
  int? maxImagesPerBird,
});

/// What the linker needs to know from the server.
abstract interface class SyncServerInfo {
  /// The account's Bestand, or `null` before any device linked one.
  Future<ServerBestand?> myBestand();

  /// How many active birds the account's plan allows, also before any
  /// device has linked a Bestand; `null` for no limit.
  Future<int?> birdLimit();
}

/// What linking this device would do, for the user to confirm.
@freezed
sealed class LinkPlan with _$LinkPlan {
  /// The local Bestand goes up: the account has none, or an empty one.
  const factory LinkPlan.upload({
    required int activeBirds,
    required int records,
    int? birdLimit,
  }) = LinkUpload;

  /// The account's Bestand comes down and replaces the local one (B-17).
  const factory LinkPlan.adopt({required int localRecords}) = LinkAdopt;
}

/// Linking is refused because the plan allows fewer active birds (B-06).
class LinkOverLimitException implements Exception {
  /// Creates the exception.
  const LinkOverLimitException(this.activeBirds, this.limit);

  /// Active birds in the local Bestand.
  final int activeBirds;

  /// What the plan allows.
  final int limit;
}

/// What merging this device's records into the account's Bestand would do.
typedef MergePreview = ({
  MergeCounts counts,

  /// Active birds of the merged Bestand.
  int activeBirds,

  /// What the plan allows; `null` for no limit.
  int? birdLimit,
});

/// Undoes a merge that only ran to be previewed.
class _Preview implements Exception {
  const _Preview(this.preview);

  final MergePreview preview;
}

/// Opens an engine that syncs [workspaceId].
typedef SyncEngineFactory = SyncEngine Function(String workspaceId);

/// Connects this device's Bestand with an account, and separates it again.
///
/// First device: the local Bestand is uploaded with the same id. Further
/// device: the account's Bestand replaces the local one after a backup
/// (B-17). Signing out either keeps the data as a Bestand of its own or
/// removes it (B-18).
class SyncLinker {
  /// Creates the linker.
  SyncLinker({
    required this.database,
    required this.workspace,
    required this.link,
    required this.server,
    required this.engineFor,
    this.backup,
  });

  /// The local database.
  final AppDatabase database;

  /// The local Bestand.
  final WorkspaceService workspace;

  /// Remembers the linked account.
  final SyncLink link;

  /// Answers about the account's Bestand.
  final SyncServerInfo server;

  /// Opens the engine for a Bestand.
  final SyncEngineFactory engineFor;

  /// Saves a backup before local data is replaced; `null` where the
  /// platform has none (web).
  final Future<void> Function()? backup;

  /// Works out what linking would do for this device.
  Future<LinkPlan> plan() async {
    final local = await workspace.id();
    final bestand = await server.myBestand();
    if (bestand != null &&
        bestand.id != local &&
        !await _serverIsEmpty(bestand.id)) {
      return LinkPlan.adopt(localRecords: await _records());
    }
    return LinkPlan.upload(
      activeBirds: await _activeBirds(),
      records: await _records(),
      birdLimit:
          bestand == null ? await server.birdLimit() : bestand.maxActiveBirds,
    );
  }

  /// Uploads the local Bestand and links the device to [userId].
  ///
  /// The device counts as linked once every record is queued, so the sync
  /// finishes an upload that the connection cuts short.
  Future<void> upload(
    String userId, {
    void Function(int sent, int total)? onProgress,
  }) async {
    final plan = await this.plan();
    if (plan is! LinkUpload) throw StateError('The account has a Bestand');
    final limit = plan.birdLimit;
    if (limit != null && plan.activeBirds > limit) {
      throw LinkOverLimitException(plan.activeBirds, limit);
    }
    if (plan.records > 0) await backup?.call();
    // Into the account's empty Bestand if it has one, and with every record
    // that still lacks a Bestand.
    final bestand = await server.myBestand();
    final target = bestand?.id ?? await workspace.id();
    await database.transaction(() => workspace.moveTo(target, syncTables));
    await SyncEngine.forget(database);
    final engine = engineFor(await workspace.id());
    await engine.open();
    await engine.transport.link(engine.workspaceId);
    await engine.trackAll();
    await link.setLinkedUser(userId);
    await engine.push(onProgress: onProgress);
  }

  /// Replaces the local Bestand with the account's and links the device to
  /// [userId] (B-17); saves a backup first.
  Future<void> adopt(String userId) async {
    final bestand = await server.myBestand();
    if (bestand == null) throw StateError('The account has no Bestand');
    if (await _records() > 0) await backup?.call();
    // One transaction, so the app never sees the Bestand empty in between
    // and does not fall back to the onboarding.
    await database.transaction(() async {
      await _wipe();
      await workspace.moveTo(bestand.id, syncTables);
      final engine = engineFor(bestand.id);
      await engine.open();
      await engine.pull();
    });
    await link.setLinkedUser(userId);
  }

  /// Shows what [merge] would do, without changing anything.
  ///
  /// The merge runs in full against the account's Bestand inside a
  /// transaction that is then rolled back.
  Future<MergePreview> previewMerge() async {
    try {
      await _merged(await _ownRows(), _noCommit);
    } on _Preview catch (rolledBack) {
      return rolledBack.preview;
    } finally {
      workspace.reload();
    }
    throw StateError('The preview was not rolled back');
  }

  /// Takes over the account's Bestand and adds this device's records that
  /// it lacks (#132); saves a backup first. Records both have keep the
  /// account's version.
  Future<void> merge(String userId) async {
    final local = await _ownRows();
    await backup?.call();
    late SyncEngine engine;
    try {
      await _merged(local, (opened) async => engine = opened);
    } finally {
      workspace.reload();
    }
    await link.setLinkedUser(userId);
    await engine.push();
  }

  /// Replaces the local records with the account's Bestand, adds [local]'s
  /// new records and runs [commit]; without one, rolls back with the
  /// preview.
  Future<void> _merged(
    BestandRows local,
    Future<void> Function(SyncEngine engine) commit,
  ) async {
    final bestand = await server.myBestand();
    if (bestand == null) throw StateError('The account has no Bestand');
    await database.transaction(() async {
      await _wipe();
      await workspace.moveTo(bestand.id, syncTables);
      final engine = engineFor(bestand.id);
      await engine.open();
      await engine.pull();
      final plan =
          BestandMerger(local: local, server: await _rows(all: true)).plan();
      for (final table in BestandMerger.order) {
        for (final row
            in plan.inserts[table] ?? const <Map<String, Object?>>[]) {
          final values = {...row, 'workspace_id': bestand.id};
          await _insert(table, values);
          await engine.track(table, row['id']! as String, values);
        }
      }
      final preview = (
        counts: plan.counts,
        activeBirds: await _activeBirds(),
        birdLimit: bestand.maxActiveBirds,
      );
      if (identical(commit, _noCommit)) throw _Preview(preview);
      final limit = preview.birdLimit;
      if (limit != null && preview.activeBirds > limit) {
        throw LinkOverLimitException(preview.activeBirds, limit);
      }
      await commit(engine);
    });
  }

  static Future<void> _noCommit(SyncEngine _) async {}

  Future<BestandRows> _ownRows() => _rows(all: false);

  /// The rows of every synced table; with [all], trashed ones too.
  Future<BestandRows> _rows({required bool all}) async => {
        for (final table in syncTables)
          table: [
            for (final row in await database
                .customSelect(
                  'SELECT * FROM $table${all ? '' : ' WHERE deleted IS NULL'}',
                )
                .get())
              row.data,
          ],
      };

  Future<void> _insert(String table, Map<String, Object?> values) {
    final columns = values.keys.toList();
    return database.customInsert(
      'INSERT INTO $table (${columns.join(', ')}) '
      'VALUES (${List.filled(columns.length, '?').join(', ')})',
      variables: [for (final c in columns) Variable(values[c])],
    );
  }

  /// Loads the account's Bestand anew after the server asked for it,
  /// because this device missed deletions it has since forgotten. Changes
  /// still waiting on this device go up first.
  Future<void> reload(String userId) async {
    final engine = engineFor(await workspace.id());
    await engine.open();
    await engine.push();
    await adopt(userId);
  }

  /// Separates the local data from the account; it stays as a Bestand of
  /// its own under a new id (B-18).
  Future<void> detach() async {
    await database.transaction(() async {
      await SyncEngine.forget(database);
      await workspace.moveTo(const Uuid().v7(), syncTables);
    });
    await link.setLinkedUser(null);
  }

  /// Removes all data from this device; the app opens the onboarding
  /// (B-18).
  Future<void> remove() async {
    await database.transaction(() async {
      await _wipe();
      await workspace.moveTo(const Uuid().v7(), syncTables);
    });
    await link.setLinkedUser(null);
  }

  Future<void> _wipe() async {
    await SyncEngine.forget(database);
    for (final table in syncTables) {
      await database.customStatement('DELETE FROM $table');
    }
  }

  Future<bool> _serverIsEmpty(String id) async {
    final page = await engineFor(id).transport.pull(id, 0, maxRows: 1);
    return page.changes.isEmpty;
  }

  Future<int> _records() async {
    var total = 0;
    for (final table in syncTables) {
      final row = await database
          .customSelect(
            'SELECT COUNT(*) AS n FROM $table WHERE deleted IS NULL',
          )
          .getSingle();
      total += row.read<int>('n');
    }
    return total;
  }

  /// Counts as the server does (B-28): living, unsold, not external birds
  /// owned by the own contact.
  Future<int> _activeBirds() async {
    final row = await database
        .customSelect(
          'SELECT COUNT(*) AS n FROM birds b JOIN contacts c ON c.id = b.owner '
          'WHERE c.is_app_user = 1 AND c.deleted IS NULL AND b.deleted IS NULL '
          "AND b.died_at IS NULL AND COALESCE(b.sale_status, '') <> 'sold' "
          'AND COALESCE(b.is_external, 0) = 0',
        )
        .getSingle();
    return row.read<int>('n');
  }
}
