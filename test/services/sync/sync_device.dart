import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

/// One simulated device: its own database and sync engine.
class SyncDevice {
  SyncDevice._(this.db, this.engine, this.clock);

  /// Opens a device with an empty database that syncs [workspaceId].
  static Future<SyncDevice> open({
    required String name,
    required String workspaceId,
    required SyncTransport transport,
    AppDatabase? database,
    DateTime? start,
    void Function(SyncChange change)? onTrack,
  }) async {
    final db = database ?? AppDatabase.forTesting(NativeDatabase.memory());
    final clock = SyncClock(start ?? DateTime.utc(2026));
    final engine = SyncEngine(
      db: db,
      transport: transport,
      workspaceId: workspaceId,
      deviceId: name,
      clock: clock.read,
      onTrack: onTrack,
    );
    await engine.open();
    return SyncDevice._(db, engine, clock);
  }

  /// The device's database.
  final AppDatabase db;

  /// The device's sync engine.
  final SyncEngine engine;

  /// The device's wall clock, which tests move by hand.
  final SyncClock clock;

  /// Moves the wall clock forward by [step].
  void tick([Duration step = const Duration(milliseconds: 1)]) =>
      clock.now = clock.now.add(step);

  /// Writes [fields] of bird [id] as the app would and records the change.
  Future<void> writeBird(String id, Map<String, Object?> fields) =>
      write('birds', id, fields);

  /// Writes [fields] of row [id] in [table] and records the change.
  Future<void> write(
    String table,
    String id,
    Map<String, Object?> fields,
  ) async {
    final info = db.allTables.firstWhere((t) => t.actualTableName == table);
    final columns = fields.keys.toList();
    final updated = await db.customUpdate(
      'UPDATE $table SET ${columns.map((c) => '$c = ?').join(', ')} '
      'WHERE id = ?',
      variables: [
        for (final column in columns) Variable(fields[column]),
        Variable(id),
      ],
      updates: {info},
    );
    if (updated == 0) {
      await db.customInsert(
        'INSERT INTO $table (id, workspace_id, ${columns.join(', ')}) '
        'VALUES (?, ?, ${List.filled(columns.length, '?').join(', ')})',
        variables: [
          Variable(id),
          Variable(engine.workspaceId),
          for (final column in columns) Variable(fields[column]),
        ],
        updates: {info},
      );
    }
    await engine.track(table, id, fields);
  }

  /// Columns of bird [id], or null if the device has no such bird.
  Future<Map<String, Object?>?> bird(String id) async => (await db.customSelect(
        'SELECT * FROM birds WHERE id = ?',
        variables: [Variable(id)],
      ).getSingleOrNull())
          ?.data;

  /// Every row of [table], keyed by id, without device-local columns.
  Future<Map<String, Map<String, Object?>>> rows(String table) async {
    final result = await db.customSelect('SELECT * FROM $table').get();
    return {
      for (final row in result)
        row.data['id'] as String: Map.of(row.data)
          ..remove('workspace_id')
          ..remove('user'),
    };
  }
}

/// A wall clock that tests move by hand.
class SyncClock {
  /// Starts the clock at [now].
  SyncClock(this.now);

  /// The current time.

  DateTime now;

  /// Reads the clock.
  DateTime read() => now;
}
