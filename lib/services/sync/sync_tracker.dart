import 'dart:async';

import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:drift/drift.dart';

/// Records which fields local writes change, for the sync to push (B-16).
///
/// The repositories and the trash route their writes through it. While no
/// engine is attached, that is while the device syncs nothing, it only runs
/// the write: a local-only user gets no outbox. Once one is set, it compares
/// each affected row before and after the write and hands the changed fields
/// to the engine in the same transaction, so a crash cannot lose a change.
class SyncTracker {
  /// Creates the tracker for [database].
  SyncTracker(this.database);

  /// The local database.
  final AppDatabase database;

  SyncEngine? _engine;
  final _changes = StreamController<void>.broadcast();

  /// Whether writes are being recorded.
  bool get active => _engine != null;

  /// Fires after every recorded write, for the sync to schedule a push.
  Stream<void> get changes => _changes.stream;

  /// The engine writes are recorded into; null stops recording.
  // ignore: avoid_setters_without_getters
  set engine(SyncEngine? engine) => _engine = engine;

  /// Runs [write] on row [id] of [table] and records what it changed.
  Future<T> recordRow<T>(
    String table,
    String id,
    Future<T> Function() write,
  ) =>
      _record(table, () async => [id], write);

  /// Runs [write] and records what it changed in the rows of [table] that
  /// match [where] with [variables] before the write.
  Future<T> recordWhere<T>(
    String table,
    String where,
    List<Variable> variables,
    Future<T> Function() write,
  ) =>
      _record(
        table,
        () async => [
          for (final row in await database
              .customSelect(
                'SELECT id FROM $table WHERE $where',
                variables: variables,
              )
              .get())
            row.data['id'] as String,
        ],
        write,
      );

  Future<T> _record<T>(
    String table,
    Future<List<String>> Function() ids,
    Future<T> Function() write,
  ) async {
    final engine = _engine;
    if (engine == null || !syncTables.contains(table)) return write();
    final result = await database.transaction(() async {
      final affected = await ids();
      final before = await _rows(table, affected);
      final result = await write();
      final after = await _rows(table, affected);
      for (final MapEntry(key: id, value: row) in after.entries) {
        final changed = changedFields(before[id], row);
        if (changed.isNotEmpty) await engine.track(table, id, changed);
      }
      return result;
    });
    _changes.add(null);
    return result;
  }

  Future<Map<String, Map<String, Object?>>> _rows(
    String table,
    List<String> ids,
  ) async {
    if (ids.isEmpty) return {};
    final rows = await database.customSelect(
      'SELECT * FROM $table WHERE id IN (${List.filled(ids.length, '?').join(', ')})',
      variables: [for (final id in ids) Variable(id)],
    ).get();
    return {for (final row in rows) row.data['id'] as String: row.data};
  }

  /// Closes the change stream.
  Future<void> dispose() => _changes.close();
}

/// The fields of [after] that differ from [before]; all of them for a new
/// row.
Map<String, Object?> changedFields(
  Map<String, Object?>? before,
  Map<String, Object?> after,
) =>
    {
      for (final MapEntry(:key, :value) in after.entries)
        if (before == null || before[key] != value) key: value,
    };
