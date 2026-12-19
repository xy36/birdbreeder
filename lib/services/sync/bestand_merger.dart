/// Rows of the synced tables by table name, as the database returns them.
typedef BestandRows = Map<String, List<Map<String, Object?>>>;

/// What merging a device's Bestand into the account's adds and matches.
typedef MergeCounts = ({
  /// Local records that are new to the account, by table.
  Map<String, int> added,

  /// Local records the account already has, by table.
  Map<String, int> matched,

  /// Matched records whose fields differ; the account's version stays.
  int differing,
});

/// The rows to insert into the account's Bestand, and what that means.
typedef MergePlan = ({
  /// Local rows new to the account, references already pointing at the
  /// account's records, by table in insert order.
  BestandRows inserts,
  MergeCounts counts,
});

/// Merges a device's own records into the account's Bestand (#132).
///
/// A local record matches an account record with the same id (both came
/// from the same backup) or, failing that, the same content key: names for
/// species, colours, cages and finance categories, name and breeder number
/// for contacts, ring number and species for birds, and parent records plus
/// a date or number for the rest. The own contact always matches the
/// account's own contact.
///
/// A match keeps the account's version and points the local references at
/// it, so a local child of a matched bird hangs under the account's bird.
/// Everything else is added. Deleted account records match only by id.
class BestandMerger {
  /// Creates the merger for [local] (living rows only) and [server] (the
  /// account's rows, trashed ones included).
  BestandMerger({required this.local, required this.server});

  /// The device's records.
  final BestandRows local;

  /// The account's records.
  final BestandRows server;

  /// The tables in an order where every key's references are mapped first.
  static const order = [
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
  ];

  /// The columns of each table that hold the id of a record in another.
  static const references = <String, Map<String, String>>{
    'birds': {
      'species': 'species',
      'color': 'bird_colors',
      'father': 'birds',
      'mother': 'birds',
      'cage': 'cages',
      'brood': 'broods',
      'bought_from': 'contacts',
      'sold_to': 'contacts',
      'owner': 'contacts',
      'breeder': 'contacts',
    },
    'breeding_pairs': {'father': 'birds', 'mother': 'birds', 'cage': 'cages'},
    'broods': {'breeding_pair': 'breeding_pairs', 'cage': 'cages'},
    'eggs': {
      'brood': 'broods',
      'color': 'bird_colors',
      'cage': 'cages',
      'species': 'species',
      'bird_id': 'birds',
    },
    'finances': {'category': 'finance_categories', 'bird': 'birds'},
    'health_records': {'bird': 'birds'},
    'bird_images': {'bird': 'birds'},
  };

  /// Columns that say nothing about a record's content.
  static const _meta = {'workspace_id', 'created', 'updated', 'user'};

  final _ids = <String, Map<String, String>>{};

  /// Works out the plan.
  MergePlan plan() {
    final added = <String, int>{};
    final matched = <String, int>{};
    var differing = 0;
    final pending = <String, List<Map<String, Object?>>>{};
    for (final table in order) {
      final ids = _ids[table] = {};
      final serverRows = server[table] ?? const [];
      final byId = {for (final row in serverRows) row['id']: row};
      final byKey = <String, Map<String, Object?>>{
        for (final row in serverRows)
          if (row['deleted'] == null)
            if (_key(table, row, mapped: false) case final key?) key: row,
      };
      for (final row in local[table] ?? const <Map<String, Object?>>[]) {
        final id = row['id']! as String;
        final match = byId[id] ??
            switch (_key(table, row, mapped: true)) {
              final key? => byKey[key],
              null => null,
            };
        if (match == null) {
          ids[id] = id;
          (pending[table] ??= []).add(row);
          continue;
        }
        ids[id] = match['id']! as String;
        matched[table] = (matched[table] ?? 0) + 1;
      }
    }
    // Only now is every id known: a bird refers to birds and broods that
    // come later in the order.
    final inserts = <String, List<Map<String, Object?>>>{};
    for (final table in order) {
      for (final row in pending[table] ?? const <Map<String, Object?>>[]) {
        (inserts[table] ??= []).add(_remap(table, row));
        added[table] = (added[table] ?? 0) + 1;
      }
    }
    for (final table in order) {
      final byId = {
        for (final row in server[table] ?? const <Map<String, Object?>>[])
          row['id']: row,
      };
      for (final row in local[table] ?? const <Map<String, Object?>>[]) {
        final target = _ids[table]![row['id']];
        if (target == row['id'] && !byId.containsKey(target)) continue;
        if (_differs(_remap(table, row), byId[target]!)) differing++;
      }
    }
    return (
      inserts: inserts,
      counts: (added: added, matched: matched, differing: differing),
    );
  }

  /// The id a local reference to [table] points at after the merge.
  String? _mapped(String table, Object? id) =>
      id == null ? null : _ids[table]?[id] ?? id as String;

  Map<String, Object?> _remap(String table, Map<String, Object?> row) => {
        ...row,
        for (final MapEntry(key: column, value: target)
            in (references[table] ?? const <String, String>{}).entries)
          if (row.containsKey(column)) column: _mapped(target, row[column]),
      };

  bool _differs(Map<String, Object?> local, Map<String, Object?> server) {
    for (final MapEntry(:key, :value) in local.entries) {
      if (key == 'id' || _meta.contains(key)) continue;
      if (_text(value) != _text(server[key])) return true;
    }
    return false;
  }

  /// The content key of [row]; `null` when it has nothing to match on.
  ///
  /// With [mapped], references are first translated to the account's ids;
  /// account rows already carry them.
  String? _key(String table, Map<String, Object?> row, {required bool mapped}) {
    String? ref(String column) {
      final target = references[table]![column]!;
      return mapped ? _mapped(target, row[column]) : row[column] as String?;
    }

    String? join(List<Object?> parts) =>
        parts.any((p) => p == null || _text(p).isEmpty)
            ? null
            : parts.map(_text).join('|');

    return switch (table) {
      'contacts' when row['is_app_user'] == 1 || row['is_app_user'] == true =>
        'me',
      'contacts' => _anyText([row['first_name'], row['last_name']])
          ? [row['first_name'], row['last_name'], row['number']]
              .map(_text)
              .join('|')
          : null,
      'species' || 'bird_colors' || 'cages' => join([row['name']]),
      'finance_categories' => join([row['name'], row['kind']]),
      'birds' => switch (join([row['ringnumber']])) {
          final ring? => '$ring|${_text(ref('species'))}',
          null => null,
        },
      'breeding_pairs' =>
        join([ref('father'), ref('mother'), row['start'] ?? '-']),
      'broods' => join([ref('breeding_pair'), row['start'] ?? '-']),
      'eggs' => join([ref('brood'), row['number']]),
      'finances' => join([
          row['title'],
          row['amount'],
          row['date'] ?? '-',
          ref('category'),
        ]),
      'health_records' =>
        join([ref('bird'), row['kind'], row['date'], row['name'] ?? '-']),
      'bird_images' => join([ref('bird'), row['hash']]),
      _ => null,
    };
  }

  static bool _anyText(List<Object?> values) =>
      values.any((v) => _text(v).isNotEmpty);

  /// Compares texts without case and surrounding spaces.
  static String _text(Object? value) =>
      value == null ? '' : value.toString().trim().toLowerCase();
}
