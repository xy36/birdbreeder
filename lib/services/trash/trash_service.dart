import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:birdbreeder/services/write_lock.dart';
import 'package:drift/drift.dart';

/// What the trash holds as one entry (B-16b).
///
/// Other records, such as a single photo or booking, are marked as deleted
/// too, so the sync can pass the deletion on, but they are not offered for
/// restoring on their own.
enum TrashKind {
  /// A bird, with its photos and health records.
  bird('birds'),

  /// A breeding pair, with its broods and their eggs.
  breedingPair('breeding_pairs'),

  /// A brood, with its eggs.
  brood('broods'),

  /// A contact.
  contact('contacts');

  const TrashKind(this.table);

  /// The table the entry lives in.
  final String table;
}

/// One entry of the trash.
typedef TrashEntry = ({
  TrashKind kind,
  String id,
  DateTime deletedAt,
  String name,
  DateTime? date,
  int dependents,
});

/// Moves records into the trash, back out of it, and out for good (B-16b).
///
/// A record and the entries that depend on it are marked with one and the
/// same time, so restoring the record brings back exactly what went with it,
/// while an entry deleted on its own earlier stays in the trash.
class TrashService {
  /// Works on [database]; [clock] is replaceable for tests.
  TrashService(
    this.database, {
    DateTime Function()? clock,
    this.tracker,
    this.lock,
  }) : _clock = clock ?? DateTime.now;

  /// The database whose records this moves.
  final AppDatabase database;

  /// Hands trashed and restored rows to the sync. Purging is not passed on:
  /// every device empties its own trash once the deletion has synced.
  final SyncTracker? tracker;

  /// Refuses changes by the user while records may only be viewed.
  final WriteLock? lock;

  void _checkLock() {
    if (lock?.refuses() ?? false) throw const RecordsLockedException();
  }

  Future<void> _tracked(
    String table,
    String where,
    List<Variable> variables,
    Future<void> Function() write,
  ) =>
      tracker?.recordWhere(table, where, variables, write) ?? write();

  final DateTime Function() _clock;

  /// How long an entry stays in the trash.
  static const keep = Duration(days: 30);

  /// Dependents of each kind, as `(table, where)` with `?` for the id.
  static const Map<TrashKind, List<(String, String)>> _dependents = {
    TrashKind.bird: [
      ('bird_images', 'bird = ?'),
      ('health_records', 'bird = ?'),
    ],
    TrashKind.breedingPair: [
      ('broods', 'breeding_pair = ?'),
      ('eggs', 'brood IN (SELECT id FROM broods WHERE breeding_pair = ?)'),
    ],
    TrashKind.brood: [
      ('eggs', 'brood = ?'),
    ],
    TrashKind.contact: <(String, String)>[],
  };

  /// Every table the repository writes, which all carry a trash mark.
  static const _tables = [
    'birds',
    'breeding_pairs',
    'broods',
    'eggs',
    'bird_images',
    'health_records',
    'contacts',
    'finances',
    'finance_categories',
    'species',
    'cages',
    'bird_colors',
  ];

  /// The time as the repository writes it: UTC ISO text in milliseconds.
  static String stamp(DateTime time) =>
      time.toUtc().copyWith(microsecond: 0).toIso8601String();

  Set<TableInfo<Table, dynamic>> _infos(Iterable<String> names) => {
        for (final table in database.allTables)
          if (names.contains(table.actualTableName)) table,
      };

  /// Moves the [kind] record [id] and its live dependents into the trash.
  ///
  /// Throws a [RecordsLockedException] while the records are locked, as do
  /// [restore] and [purge].
  Future<void> trash(TrashKind kind, String id) async {
    _checkLock();
    final now = stamp(_clock());
    return _write(kind, (table, where) async {
      await _tracked(
        table,
        '($where) AND deleted IS NULL',
        [Variable(id)],
        () => database.customUpdate(
          'UPDATE $table SET deleted = ?, updated = ? '
          'WHERE ($where) AND deleted IS NULL',
          variables: [Variable(now), Variable(now), Variable(id)],
        ),
      );
    });
  }

  /// Brings the [kind] record [id] back with what was trashed together with
  /// it.
  Future<void> restore(TrashKind kind, String id) async {
    _checkLock();
    final deleted = await _deletedOf(kind, id);
    if (deleted == null) return;
    final now = stamp(_clock());
    await _write(kind, (table, where) async {
      await _tracked(
        table,
        '($where) AND deleted = ?',
        [Variable(id), Variable(deleted)],
        () => database.customUpdate(
          'UPDATE $table SET deleted = NULL, updated = ? '
          'WHERE ($where) AND deleted = ?',
          variables: [Variable(now), Variable(id), Variable(deleted)],
        ),
      );
    });
  }

  /// Removes the trashed [kind] record [id] and what went with it for good.
  Future<void> purge(TrashKind kind, String id) async {
    _checkLock();
    final deleted = await _deletedOf(kind, id);
    if (deleted == null) return;
    if (kind == TrashKind.bird) await _forgetBirds('id = ?', [Variable(id)]);
    // Dependents first: their condition may read the record itself.
    await _write(kind, reverse: true, (table, where) async {
      await database.customUpdate(
        'DELETE FROM $table WHERE ($where) AND deleted = ?',
        variables: [Variable(id), Variable(deleted)],
        updateKind: UpdateKind.delete,
      );
    });
  }

  /// Removes everything that has been in the trash longer than [keep].
  ///
  /// Returns how many records went.
  Future<int> purgeExpired() async {
    final cutoff = stamp(_clock().subtract(keep));
    var removed = 0;
    await database.transaction(() async {
      await _forgetBirds('deleted < ?', [Variable(cutoff)]);
      for (final table in _tables) {
        removed += await database.customUpdate(
          'DELETE FROM $table WHERE deleted IS NOT NULL AND deleted < ?',
          variables: [Variable(cutoff)],
          updates: _infos([table]),
          updateKind: UpdateKind.delete,
        );
      }
    });
    return removed;
  }

  /// The entries of the trash, newest first, updated as it changes.
  Stream<List<TrashEntry>> watch() => database
      .customSelect(
        _entriesSql,
        readsFrom: _infos(_tables),
      )
      .watch()
      .map((rows) => [for (final row in rows) _entry(row)]);

  /// Eggs keep no link to a bird that is gone for good.
  Future<void> _forgetBirds(String where, List<Variable> variables) =>
      database.customUpdate(
        'UPDATE eggs SET bird_id = NULL '
        'WHERE bird_id IN (SELECT id FROM birds WHERE $where)',
        variables: variables,
        updates: _infos(['eggs']),
      );

  Future<String?> _deletedOf(TrashKind kind, String id) async {
    final row = await database.customSelect(
      'SELECT deleted FROM ${kind.table} WHERE id = ?',
      variables: [Variable(id)],
    ).getSingleOrNull();
    return row?.read<String?>('deleted');
  }

  /// Runs [step] for the record and each dependent table in one
  /// transaction, then tells the watchers of those tables.
  Future<void> _write(
    TrashKind kind,
    Future<void> Function(String table, String where) step, {
    bool reverse = false,
  }) async {
    final targets = [(kind.table, 'id = ?'), ..._dependents[kind]!];
    await database.transaction(() async {
      for (final (table, where) in reverse ? targets.reversed : targets) {
        await step(table, where);
      }
    });
    database.notifyUpdates({
      for (final table in _infos(targets.map((t) => t.$1)))
        TableUpdate.onTable(table),
    });
  }

  static const _entriesSql = '''
SELECT 'bird' AS kind, b.id, b.deleted, COALESCE(b.ringnumber, '') AS name,
  NULL AS date,
  (SELECT COUNT(*) FROM bird_images i WHERE i.bird = b.id
     AND i.deleted = b.deleted)
  + (SELECT COUNT(*) FROM health_records h WHERE h.bird = b.id
     AND h.deleted = b.deleted) AS dependents
FROM birds b WHERE b.deleted IS NOT NULL
UNION ALL
SELECT 'breedingPair', p.id, p.deleted,
  COALESCE((SELECT ringnumber FROM birds WHERE id = p.father), '?')
  || ' × ' ||
  COALESCE((SELECT ringnumber FROM birds WHERE id = p.mother), '?'),
  p.start,
  (SELECT COUNT(*) FROM broods r WHERE r.breeding_pair = p.id
     AND r.deleted = p.deleted)
FROM breeding_pairs p WHERE p.deleted IS NOT NULL
UNION ALL
SELECT 'brood', r.id, r.deleted,
  COALESCE((SELECT f.ringnumber || ' × ' || m.ringnumber
    FROM breeding_pairs p
    LEFT JOIN birds f ON f.id = p.father
    LEFT JOIN birds m ON m.id = p.mother
    WHERE p.id = r.breeding_pair), ''),
  r.start,
  (SELECT COUNT(*) FROM eggs e WHERE e.brood = r.id AND e.deleted = r.deleted)
FROM broods r WHERE r.deleted IS NOT NULL
UNION ALL
SELECT 'contact', c.id, c.deleted,
  TRIM(COALESCE(c.first_name, '') || ' ' || COALESCE(c.last_name, '')),
  NULL, 0
FROM contacts c WHERE c.deleted IS NOT NULL
ORDER BY 3 DESC
''';

  TrashEntry _entry(QueryRow row) => (
        kind: TrashKind.values.byName(row.read<String>('kind')),
        id: row.read<String>('id'),
        deletedAt: DateTime.parse(row.read<String>('deleted')),
        name: row.read<String>('name'),
        date: _date(row.data['date']),
        dependents: row.read<int>('dependents'),
      );

  /// Dates are stored as seconds, milliseconds or ISO text, depending on
  /// which app version wrote them.
  static DateTime? _date(Object? value) => switch (value) {
        final int number when number > 100000000000 =>
          DateTime.fromMillisecondsSinceEpoch(number),
        final int seconds =>
          DateTime.fromMillisecondsSinceEpoch(seconds * 1000),
        final String text => DateTime.tryParse(text),
        _ => null,
      };
}
