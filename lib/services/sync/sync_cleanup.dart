import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:drift/drift.dart';

/// What can be found twice and merged (B-16c).
enum DuplicateKind {
  /// Birds with the same ring number and species.
  bird('birds'),

  /// Contacts with the same breeder number or the same name.
  contact('contacts'),

  /// Species with the same name.
  species('species'),

  /// Colours with the same name.
  color('bird_colors');

  const DuplicateKind(this.table);

  /// The table the records live in.
  final String table;
}

/// One record of a [DuplicateGroup].
typedef DuplicateEntry = ({String id, String name, DateTime? created});

/// Records that look like the same thing, oldest first.
typedef DuplicateGroup = ({DuplicateKind kind, List<DuplicateEntry> entries});

/// Tidies the records after a sync: entries of deleted records (B-16a), one
/// own contact (B-27), and duplicates two offline devices created (B-16c).
///
/// Every change goes through the [tracker], so the other devices and the
/// server end up with the same tidy records.
class SyncCleanup {
  /// Works on [database]; [clock] is replaceable for tests.
  SyncCleanup(this.database, {this.tracker, DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  /// The local records.
  final AppDatabase database;

  /// Hands the changes to the sync.
  final SyncTracker? tracker;

  final DateTime Function() _clock;

  /// Live entries whose parent is in the trash, as
  /// `(table, parent table, parent column)`.
  static const _orphans = [
    ('bird_images', 'birds', 'bird'),
    ('health_records', 'birds', 'bird'),
    ('broods', 'breeding_pairs', 'breeding_pair'),
    ('eggs', 'broods', 'brood'),
  ];

  /// Columns that point at a record of each kind, as `(table, column)`.
  static const Map<DuplicateKind, List<(String, String)>> _references = {
    DuplicateKind.bird: [
      ('birds', 'father'),
      ('birds', 'mother'),
      ('breeding_pairs', 'father'),
      ('breeding_pairs', 'mother'),
      ('eggs', 'bird_id'),
      ('bird_images', 'bird'),
      ('health_records', 'bird'),
      ('finances', 'bird'),
    ],
    DuplicateKind.contact: [
      ('birds', 'owner'),
      ('birds', 'breeder'),
      ('birds', 'bought_from'),
      ('birds', 'sold_to'),
    ],
    DuplicateKind.species: [
      ('birds', 'species'),
      ('eggs', 'species'),
    ],
    DuplicateKind.color: [
      ('birds', 'color'),
      ('eggs', 'color'),
    ],
  };

  /// Runs the automatic steps; returns how many records changed.
  Future<int> run() async => await cleanOrphans() + await keepOneOwnContact();

  /// Moves live entries of trashed records into the trash with them, with
  /// the parent's mark, so restoring the parent brings them back (B-16a).
  Future<int> cleanOrphans() async {
    var changed = 0;
    // Pairs first: their broods' eggs follow in the same run.
    for (final (table, parent, column) in _orphans) {
      final where = 'deleted IS NULL AND $column IN '
          '(SELECT id FROM $parent WHERE deleted IS NOT NULL)';
      changed += await _update(
        table,
        where,
        'deleted = (SELECT p.deleted FROM $parent p '
        'WHERE p.id = $table.$column), updated = ?',
        [Variable(_now())],
      );
    }
    return changed;
  }

  /// Keeps the own-contact mark only on the most recently changed contact
  /// when two devices marked different ones offline (B-27).
  Future<int> keepOneOwnContact() async {
    final own = await database
        .customSelect(
          'SELECT id FROM contacts WHERE is_app_user = 1 AND deleted IS NULL '
          "ORDER BY COALESCE(updated, created, '') DESC, id DESC",
        )
        .get();
    if (own.length < 2) return 0;
    final keep = own.first.read<String>('id');
    return _update(
      'contacts',
      'is_app_user = 1 AND id <> ?',
      'is_app_user = 0, updated = ?',
      [Variable(_now())],
      whereVariables: [Variable(keep)],
    );
  }

  /// Groups of live records that look like the same thing.
  Future<List<DuplicateGroup>> duplicates() async => [
        ...await _groups(
          DuplicateKind.bird,
          'SELECT id, ringnumber AS name, created, '
          "LOWER(TRIM(ringnumber)) || '|' || COALESCE(species, '') AS k "
          "FROM birds WHERE deleted IS NULL AND TRIM(COALESCE(ringnumber, '')) "
          "<> '' AND NOT COALESCE(is_external, 0)",
        ),
        ...await _groups(
          DuplicateKind.contact,
          "SELECT id, TRIM(COALESCE(first_name, '') || ' ' || "
          "COALESCE(last_name, '')) AS name, created, "
          "CASE WHEN TRIM(COALESCE(number, '')) <> '' "
          "THEN 'n|' || LOWER(TRIM(number)) "
          "ELSE 'p|' || LOWER(TRIM(COALESCE(first_name, ''))) || '|' || "
          "LOWER(TRIM(COALESCE(last_name, ''))) END AS k "
          'FROM contacts WHERE deleted IS NULL AND (TRIM(COALESCE(number, '
          "'')) <> '' OR TRIM(COALESCE(first_name, '') || "
          "COALESCE(last_name, '')) <> '')",
        ),
        ...await _groups(
          DuplicateKind.species,
          'SELECT id, name, created, LOWER(TRIM(name)) AS k FROM species '
          "WHERE deleted IS NULL AND TRIM(COALESCE(name, '')) <> ''",
        ),
        ...await _groups(
          DuplicateKind.color,
          'SELECT id, name, created, LOWER(TRIM(name)) AS k FROM bird_colors '
          "WHERE deleted IS NULL AND TRIM(COALESCE(name, '')) <> ''",
        ),
      ];

  /// Points every reference of [others] at [keep] and moves [others] into
  /// the trash (B-16c). A merged own contact passes its mark to [keep].
  Future<void> merge(
    DuplicateKind kind, {
    required String keep,
    required List<String> others,
  }) async {
    final merged = others.where((id) => id != keep).toList();
    if (merged.isEmpty) return;
    final marks = List.filled(merged.length, '?').join(', ');
    final ids = [for (final id in merged) Variable<String>(id)];
    final now = _now();
    await database.transaction(() async {
      for (final (table, column) in _references[kind]!) {
        await _update(
          table,
          '$column IN ($marks)',
          '$column = ?, updated = ?',
          [Variable(keep), Variable(now)],
          whereVariables: ids,
        );
      }
      if (kind == DuplicateKind.contact) {
        await _update(
          'contacts',
          'id = ? AND EXISTS (SELECT 1 FROM contacts '
              'WHERE is_app_user = 1 AND id IN ($marks))',
          'is_app_user = 1, updated = ?',
          [Variable(now)],
          whereVariables: [Variable(keep), ...ids],
        );
      }
      await _update(
        kind.table,
        'id IN ($marks) AND deleted IS NULL',
        'deleted = ?, updated = ?',
        [Variable(now), Variable(now)],
        whereVariables: ids,
      );
    });
  }

  Future<List<DuplicateGroup>> _groups(DuplicateKind kind, String sql) async {
    final rows = await database.customSelect('$sql ORDER BY created, id').get();
    final byKey = <String, List<DuplicateEntry>>{};
    for (final row in rows) {
      byKey.putIfAbsent(row.read<String>('k'), () => []).add(
        (
          id: row.read<String>('id'),
          name: row.read<String?>('name') ?? '',
          created: _date(row.data['created']),
        ),
      );
    }
    return [
      for (final entries in byKey.values)
        if (entries.length > 1) (kind: kind, entries: entries),
    ];
  }

  /// Sets [set] on the rows of [table] matching [where], tracked; returns
  /// how many rows changed.
  Future<int> _update(
    String table,
    String where,
    String set,
    List<Variable> setVariables, {
    List<Variable> whereVariables = const [],
  }) async {
    var changed = 0;
    Future<void> write() async {
      changed = await database.customUpdate(
        'UPDATE $table SET $set WHERE $where',
        variables: [...setVariables, ...whereVariables],
        updates: {
          for (final info in database.allTables)
            if (info.actualTableName == table) info,
        },
        updateKind: UpdateKind.update,
      );
    }

    final tracked = tracker;
    if (tracked == null) {
      await write();
    } else {
      await tracked.recordWhere(table, where, whereVariables, write);
    }
    return changed;
  }

  String _now() => TrashService.stamp(_clock());

  static DateTime? _date(Object? value) => switch (value) {
        final String text => DateTime.tryParse(text),
        final int seconds => DateTime.fromMillisecondsSinceEpoch(
            seconds * 1000,
            isUtc: true,
          ),
        _ => null,
      };
}
