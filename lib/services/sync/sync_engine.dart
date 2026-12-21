/// The own sync (B-15a): outbox, push and pull for one Bestand.
///
/// Started in Phase 0 as a prototype for gate G1; since package 4.1 it covers
/// every synchronized table and runs under the `SyncCubit`.
library;

import 'dart:convert';
import 'dart:math';

import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/hlc.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:birdbreeder/services/sync/sync_values.dart';
import 'package:drift/drift.dart';

/// Columns that never travel: keys, the local owner field and the
/// Bestand, which the server knows from the push itself.
const _localOnly = {'id', 'workspace_id', 'user'};

/// Tables the sync covers, as the server's `synced_tables()` lists them.
const syncTables = {
  'contacts',
  'species',
  'bird_colors',
  'cages',
  'finance_categories',
  'birds',
  'breeding_pairs',
  'broods',
  'eggs',
  'finances',
  'health_records',
  'bird_images',
};

/// Valid values for required enum columns; the type default would not parse.
const _enumDefaults = <String, Map<String, Object>>{
  'birds': {'sex': 'unknown', 'sale_status': 'notForSale'},
  'breeding_pairs': {'status': 'active'},
  'finance_categories': {'kind': 'expense'},
  'health_records': {'kind': 'care'},
};

/// Values for the required columns of [table].
///
/// A push carries only changed fields, so a pulled row can arrive before all
/// of its fields have (B-15b). The local table still needs every required
/// column filled; the real values follow with later changes.
Map<String, Object> requiredDefaults(TableInfo<Table, dynamic> table) => {
      for (final column in table.$columns)
        if (!column.$nullable &&
            column.defaultValue == null &&
            column.clientDefault == null &&
            !_localOnly.contains(column.name))
          column.name: switch (column.type) {
            DriftSqlType.bool || DriftSqlType.int || DriftSqlType.bigInt => 0,
            DriftSqlType.double => 0.0,
            DriftSqlType.dateTime => 0,
            _ => '',
          },
      ..._enumDefaults[table.actualTableName] ?? const {},
    };

/// Keeps one device's Bestand in step with the server.
class SyncEngine {
  /// Creates the engine for the Bestand [workspaceId] in [db].
  SyncEngine({
    required this.db,
    required this.transport,
    required this.workspaceId,
    required String deviceId,
    DateTime Function()? clock,
    this.onTrack,
  }) : _hlc = Hlc(deviceId, clock: clock);

  /// Called with every change this device records, in the server's form.
  ///
  /// Tests use it to know which write must win each field.
  final void Function(SyncChange change)? onTrack;

  /// The local database.
  final AppDatabase db;

  /// The server connection.
  final SyncTransport transport;

  /// The local Bestand this engine synchronizes.
  final String workspaceId;
  final Hlc _hlc;

  /// Rows per push call.
  static const pushBatch = 200;

  /// Creates the engine's bookkeeping tables and restores its clock.
  Future<void> open() async {
    await db.customStatement(
      'CREATE TABLE IF NOT EXISTS sync_outbox ( '
      'seq INTEGER PRIMARY KEY AUTOINCREMENT, tbl TEXT NOT NULL, '
      'id TEXT NOT NULL, fields TEXT NOT NULL, stamps TEXT NOT NULL)',
    );
    await db.customStatement(
      'CREATE TABLE IF NOT EXISTS sync_field_ts ( '
      'tbl TEXT NOT NULL, id TEXT NOT NULL, stamps TEXT NOT NULL, '
      'PRIMARY KEY (tbl, id))',
    );
    await db.customStatement(
      'CREATE TABLE IF NOT EXISTS sync_state ( '
      'key TEXT PRIMARY KEY, value TEXT NOT NULL)',
    );
    final last = await _state('hlc');
    if (last != null) _hlc.receive(last);
  }

  /// Records that [fields] (local column names and values) of a row changed.
  Future<void> track(
    String table,
    String id,
    Map<String, Object?> fields,
  ) async {
    final changed = {
      for (final entry in fields.entries)
        if (!_localOnly.contains(entry.key))
          entry.key: toServerValue(entry.key, entry.value),
    };
    if (changed.isEmpty) return;
    final stamps = {for (final column in changed.keys) column: _hlc.now()};
    await db.transaction(() async {
      await _mergeStamps(table, id, stamps);
      await db.customInsert(
        'INSERT INTO sync_outbox (tbl, id, fields, stamps) VALUES (?, ?, ?, ?)',
        variables: [
          Variable(table),
          Variable(id),
          Variable(jsonEncode(changed)),
          Variable(jsonEncode(stamps)),
        ],
      );
      await _setState('hlc', _hlc.last);
    });
    onTrack?.call((table: table, id: id, fields: changed, stamps: stamps));
  }

  /// Tracks every row of the synced tables, as the first upload does.
  Future<int> trackAll() async {
    var rows = 0;
    for (final table in syncTables) {
      final result = await db.customSelect(
        'SELECT * FROM $table WHERE workspace_id = ?',
        variables: [Variable(workspaceId)],
      ).get();
      for (final row in result) {
        await track(table, row.data['id'] as String, row.data);
        rows++;
      }
    }
    return rows;
  }

  /// Number of changes waiting to be pushed.
  Future<int> pending() async {
    final row = await db
        .customSelect('SELECT COUNT(*) AS n FROM sync_outbox')
        .getSingle();
    return row.data['n'] as int;
  }

  /// Number of changes [db] still holds for the server; none on a device
  /// that never synced.
  static Future<int> pendingIn(AppDatabase db) async {
    final table = await db
        .customSelect(
          "SELECT 1 FROM sqlite_master WHERE type = 'table' "
          "AND name = 'sync_outbox'",
        )
        .get();
    if (table.isEmpty) return 0;
    final row = await db
        .customSelect('SELECT COUNT(*) AS n FROM sync_outbox')
        .getSingle();
    return row.read<int>('n');
  }

  /// Sends the outbox in batches and empties it.
  ///
  /// [onProgress] hears after every batch how many changes are sent of how
  /// many were waiting when the push began.
  Future<void> push({void Function(int sent, int total)? onProgress}) async {
    final total = onProgress == null ? 0 : await pending();
    var sent = 0;
    while (true) {
      final rows = await db.customSelect(
        'SELECT * FROM sync_outbox ORDER BY seq LIMIT ?',
        variables: [const Variable(pushBatch)],
      ).get();
      if (rows.isEmpty) return;
      await transport.push(workspaceId, [for (final row in rows) _change(row)]);
      await db.customStatement(
        'DELETE FROM sync_outbox WHERE seq <= ?',
        [rows.last.data['seq']],
      );
      sent += rows.length;
      onProgress?.call(min(sent, total), total);
    }
  }

  /// Forgets everything this device knew about the sync: what waits to be
  /// sent, the field stamps and how far it has pulled.
  ///
  /// For a device that leaves its Bestand or takes over another one.
  static Future<void> forget(AppDatabase db) async {
    for (final table in [
      'sync_outbox',
      'sync_field_ts',
      'sync_state',
      'sync_images',
    ]) {
      final exists = await db.customSelect(
        "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?",
        variables: [Variable(table)],
      ).getSingleOrNull();
      if (exists != null) await db.customStatement('DELETE FROM $table');
    }
  }

  /// Fetches everything changed on the server and applies the newer fields.
  ///
  /// Returns the number of rows that changed locally.
  Future<int> pull({int pageSize = 500}) async {
    var applied = 0;
    final since = int.parse(await _state('cursor') ?? '0');
    while (true) {
      final cursor = int.parse(await _state('cursor') ?? '0');
      final page = await transport.pull(
        workspaceId,
        cursor,
        maxRows: pageSize,
        since: since,
      );
      if (page.changes.isEmpty) {
        if (applied > 0) await _trashOrphanedImages();
        return applied;
      }
      await db.transaction(() async {
        for (final change in page.changes) {
          if (await _apply(change)) applied++;
        }
        await _setState('cursor', '${page.cursor}');
        await _setState('hlc', _hlc.last);
      });
    }
  }

  /// Moves photos to the trash whose bird a pull put there (B-16a).
  ///
  /// Another device may have added a photo while this bird was trashed
  /// elsewhere. The photo takes the bird's stamp, so restoring the bird
  /// brings it back like the photos trashed together with it.
  Future<void> _trashOrphanedImages() async {
    final orphans = await db
        .customSelect(
          'SELECT i.id, b.deleted FROM bird_images i '
          'JOIN birds b ON b.id = i.bird '
          'WHERE i.deleted IS NULL AND b.deleted IS NOT NULL',
        )
        .get();
    for (final row in orphans) {
      final id = row.data['id'] as String;
      final deleted = row.data['deleted'];
      await db.customUpdate(
        'UPDATE bird_images SET deleted = ? WHERE id = ?',
        variables: [Variable(deleted), Variable(id)],
        updates: {db.birdImages},
      );
      await track('bird_images', id, {'deleted': deleted});
    }
  }

  /// Pushes local changes, then pulls the server's.
  Future<int> sync() async {
    await push();
    return pull();
  }

  SyncChange _change(QueryRow row) => (
        table: row.data['tbl'] as String,
        id: row.data['id'] as String,
        fields: Map<String, Object?>.from(
          jsonDecode(row.data['fields'] as String) as Map,
        ),
        stamps: Map<String, String>.from(
          jsonDecode(row.data['stamps'] as String) as Map,
        ),
      );

  Future<bool> _apply(SyncChange change) async {
    if (!syncTables.contains(change.table)) return false;
    final local = await _stamps(change.table, change.id);
    final taken = <String, Object?>{};
    final takenStamps = <String, String>{};
    for (final MapEntry(key: column, value: stamp) in change.stamps.entries) {
      _hlc.receive(stamp);
      final mine = local[column];
      if (mine != null && mine.compareTo(stamp) >= 0) continue;
      taken[column] = toLocalValue(column, change.fields[column]);
      takenStamps[column] = stamp;
    }
    if (taken.isEmpty) return false;
    await _write(change.table, change.id, taken);
    await _mergeStamps(change.table, change.id, takenStamps);
    return true;
  }

  Future<void> _write(String table, String id, Map<String, Object?> values) {
    final info = db.allTables.firstWhere((t) => t.actualTableName == table);
    final row = {
      ...requiredDefaults(info),
      'workspace_id': workspaceId,
      ...values,
    };
    final columns = row.keys.toList();
    return db.customInsert(
      'INSERT INTO $table (id, ${columns.join(', ')}) '
      'VALUES (?, ${List.filled(columns.length, '?').join(', ')}) '
      'ON CONFLICT (id) DO UPDATE SET '
      '${values.keys.map((c) => '$c = excluded.$c').join(', ')}',
      variables: [
        Variable(id),
        for (final column in columns) Variable(row[column]),
      ],
      updates: {info},
    );
  }

  Future<Map<String, String>> _stamps(String table, String id) async {
    final row = await db.customSelect(
      'SELECT stamps FROM sync_field_ts WHERE tbl = ? AND id = ?',
      variables: [Variable(table), Variable(id)],
    ).getSingleOrNull();
    if (row == null) return {};
    return Map<String, String>.from(
      jsonDecode(row.data['stamps'] as String) as Map,
    );
  }

  Future<void> _mergeStamps(
    String table,
    String id,
    Map<String, String> stamps,
  ) async {
    final merged = {...await _stamps(table, id), ...stamps};
    await db.customStatement(
      'INSERT INTO sync_field_ts (tbl, id, stamps) VALUES (?, ?, ?) '
      'ON CONFLICT (tbl, id) DO UPDATE SET stamps = excluded.stamps',
      [table, id, jsonEncode(merged)],
    );
  }

  Future<String?> _state(String key) async {
    final row = await db.customSelect(
      'SELECT value FROM sync_state WHERE key = ?',
      variables: [Variable(key)],
    ).getSingleOrNull();
    return row?.data['value'] as String?;
  }

  Future<void> _setState(String key, String value) => db.customStatement(
        'INSERT INTO sync_state (key, value) VALUES (?, ?) '
        'ON CONFLICT (key) DO UPDATE SET value = excluded.value',
        [key, value],
      );
}
