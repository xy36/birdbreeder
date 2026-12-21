import 'package:async/async.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:birdbreeder/services/write_lock.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

class LocalResourceRepository<TModel, TDto> implements ICrudRepository<TModel> {
  LocalResourceRepository({
    required this.database,
    required this.tableName,
    required this.loggingService,
    required this.toJson,
    required this.fromJson,
    required this.toDto,
    required this.fromDto,
    this.boolColumns = const {},
    DateTime Function()? clock,
    WorkspaceService? workspace,
    SyncTracker? tracker,
    WriteLock? lock,
  })  : _clock = clock ?? DateTime.now,
        _workspace = workspace ?? WorkspaceService(database),
        _tracker = tracker,
        _lock = lock;

  final AppDatabase database;
  final String tableName;
  final LoggingService loggingService;

  final Map<String, dynamic> Function(TDto obj) toJson;
  final TDto Function(Map<String, dynamic> json) fromJson;

  final TDto Function(TModel obj) toDto;
  final TModel Function(TDto dto) fromDto;

  /// Snake_case column names that store booleans (SQLite uses 0/1).
  final Set<String> boolColumns;

  /// Source of the current time for `created` and `updated`; injectable so
  /// tests can pin it.
  final DateTime Function() _clock;

  /// The Bestand new records are filed under (B-19).
  final WorkspaceService _workspace;

  /// Hands changed fields to the sync; without one, writes stay local.
  final SyncTracker? _tracker;

  /// Refuses changes while the records may only be viewed.
  final WriteLock? _lock;

  Result<T>? _refused<T>() => (_lock?.refuses() ?? false)
      ? Result.error(const RecordsLockedException())
      : null;

  Future<T> _tracked<T>(String id, Future<T> Function() write) =>
      _tracker?.recordRow(tableName, id, write) ?? write();

  /// Records marked as deleted wait in the trash (B-16b) and stay out of
  /// every read.
  static const _live = 'deleted IS NULL';

  /// The Drift table behind [tableName].
  ///
  /// The raw SQL below bypasses Drift's query builder, so writes must name
  /// the table they touch and watches the table they read; otherwise Drift
  /// cannot tell a stream that its data changed.
  late final TableInfo<Table, dynamic> _table = database.allTables
      .firstWhere((table) => table.actualTableName == tableName);

  // --------------------------
  // Helpers
  // --------------------------

  /// Convert camelCase to snake_case to match Drift column names.
  String _toSnakeCase(String input) {
    return input.replaceAllMapped(
      RegExp('[A-Z]'),
      (match) => '_${match.group(0)!.toLowerCase()}',
    );
  }

  /// Convert snake_case back to camelCase to match DTO field names.
  String _toCamelCase(String input) {
    return input.replaceAllMapped(
      RegExp('_([a-z])'),
      (match) => match.group(1)!.toUpperCase(),
    );
  }

  Map<String, dynamic> _snakeToCamelJson(Map<String, dynamic> json) {
    return json.map((key, value) {
      final camelKey = _toCamelCase(key);
      // SQLite stores booleans as 0/1 — convert back for Dart DTOs.
      if (boolColumns.contains(key) && value is int) {
        return MapEntry(camelKey, value == 1);
      }
      return MapEntry(camelKey, value);
    });
  }

  Map<String, dynamic> _cleanJson(Map<String, dynamic> json) {
    // Strip legacy backend-only fields and convert keys to snake_case
    final cleaned = <String, dynamic>{};
    for (final entry in json.entries) {
      if (entry.key == 'collectionId' || entry.key == 'collectionName') {
        continue;
      }
      cleaned[_toSnakeCase(entry.key)] = entry.value;
    }
    return cleaned;
  }

  /// The current time as UTC ISO-8601 with millisecond precision.
  ///
  /// Sync resolves conflicts by the latest change, so `created` and
  /// `updated` need milliseconds (B-63); finer digits would differ between
  /// platforms and the server.
  String _timestamp() => _formatTimestamp(_clock());

  String _formatTimestamp(DateTime time) {
    final utc = time.toUtc();
    return DateTime.utc(
      utc.year,
      utc.month,
      utc.day,
      utc.hour,
      utc.minute,
      utc.second,
      utc.millisecond,
    ).toIso8601String();
  }

  /// Brings a `created` handed in by the caller into the same format.
  ///
  /// Drift's JSON serializer turns dates into epoch milliseconds.
  String? _normalizeTimestamp(Object? value) {
    final time = switch (value) {
      final int milliseconds =>
        DateTime.fromMillisecondsSinceEpoch(milliseconds, isUtc: true),
      final String text => DateTime.tryParse(text),
      _ => null,
    };
    return time == null ? null : _formatTimestamp(time);
  }

  TModel _toModel(QueryRow row) =>
      fromDto(fromJson(_snakeToCamelJson(row.data)));

  String _buildInsertSql(Map<String, dynamic> data) {
    final columns = data.keys.join(', ');
    final placeholders = data.keys.map((k) => '?').join(', ');
    return 'INSERT INTO $tableName ($columns) VALUES ($placeholders)';
  }

  /// Updates every given column and fills `created` only where it is missing,
  /// so an edit never moves or erases the creation time.
  String _buildUpdateSql(Map<String, dynamic> data) {
    final sets = [
      for (final key in data.keys)
        if (key != 'id') '$key = ?',
      'created = COALESCE(created, ?)',
    ].join(', ');
    return 'UPDATE $tableName SET $sets WHERE id = ?';
  }

  List<Variable<Object>> _buildVariables(Map<String, dynamic> data) {
    return data.values.map((v) {
      if (v == null) return const Variable<Object>(null);
      if (v is DateTime) {
        return Variable<Object>(v.millisecondsSinceEpoch ~/ 1000);
      }
      if (v is bool) return Variable<Object>(v ? 1 : 0);
      return Variable<Object>(v);
    }).toList();
  }

  List<Variable<Object>> _buildUpdateVariables(Map<String, dynamic> data) {
    final vars = <Variable<Object>>[];
    for (final entry in data.entries) {
      if (entry.key == 'id') continue;
      final v = entry.value;
      if (v == null) {
        vars.add(const Variable<Object>(null));
      } else if (v is DateTime) {
        vars.add(Variable<Object>(v.millisecondsSinceEpoch ~/ 1000));
      } else if (v is bool) {
        vars.add(Variable<Object>(v ? 1 : 0));
      } else {
        vars.add(Variable<Object>(v));
      }
    }
    // Fallback for `created`, then the id for the WHERE clause.
    vars
      ..add(Variable<Object>(data['updated']))
      ..add(Variable<Object>(data['id']));
    return vars;
  }

  // --------------------------
  // CRUD
  // --------------------------

  @override
  Future<Result<TModel>> create(TModel obj) async {
    if (_refused<TModel>() case final refused?) return refused;
    try {
      final dto = toDto(obj);
      final json = _cleanJson(toJson(dto));

      // New records get a time-ordered UUIDv7. Existing 15-character ids
      // from the PocketBase era stay as they are.
      if (json['id'] == null || json['id'] == '') {
        json['id'] = _uuid.v7();
      }

      // A given `created` survives, e.g. from an import; `updated` always
      // marks this write.
      final now = _timestamp();
      json['created'] = _normalizeTimestamp(json['created']) ?? now;
      json['updated'] = now;
      json['workspace_id'] = await _workspace.id();
      json['deleted'] = null;

      final sql = _buildInsertSql(json);
      final vars = _buildVariables(json);

      await _tracked(
        json['id'] as String,
        () => database.customInsert(sql, variables: vars, updates: {_table}),
      );

      // Read back the created record
      return await getById(json['id'] as String);
    } on Exception catch (e, s) {
      loggingService.logger.e('Create failed', error: e, stackTrace: s);
      return Result.error(e.toString());
    }
  }

  @override
  Future<Result<TModel>> update(String id, TModel obj) async {
    if (_refused<TModel>() case final refused?) return refused;
    try {
      final json = _cleanJson(toJson(toDto(obj)))
        ..['id'] = id
        ..remove('created')
        // The Bestand and the trash mark are not the form's to change.
        ..remove('workspace_id')
        ..remove('deleted')
        ..['updated'] = _timestamp();

      final sql = _buildUpdateSql(json);
      final vars = _buildUpdateVariables(json);

      await _tracked(
        id,
        () => database.customUpdate(
          sql,
          variables: vars,
          updates: {_table},
          updateKind: UpdateKind.update,
        ),
      );

      return await getById(id);
    } on Exception catch (e, s) {
      loggingService.logger.e('Update failed', error: e, stackTrace: s);
      return Result.error(e.toString());
    }
  }

  /// Marks the record as deleted instead of removing it (B-16b).
  ///
  /// The mark lets the sync pass the deletion on; the trash removes the
  /// record for good after `TrashService.keep`.
  @override
  Future<Result<void>> delete(String id) async {
    if (_refused<void>() case final refused?) return refused;
    try {
      final now = _timestamp();
      await _tracked(
        id,
        () => database.customUpdate(
          'UPDATE $tableName SET deleted = ?, updated = ? '
          'WHERE id = ? AND $_live',
          variables: [
            Variable<String>(now),
            Variable<String>(now),
            Variable<String>(id),
          ],
          updates: {_table},
          updateKind: UpdateKind.delete,
        ),
      );
      return Result.value(null);
    } on Exception catch (e, s) {
      loggingService.logger.e('Delete failed', error: e, stackTrace: s);
      return Result.error(e.toString());
    }
  }

  @override
  Future<Result<TModel>> getById(String id) async {
    try {
      final rows = await database.customSelect(
        'SELECT * FROM $tableName WHERE id = ? AND $_live',
        variables: [Variable<String>(id)],
      ).get();

      if (rows.isEmpty) {
        return Result.error('Not found');
      }

      return Result.value(_toModel(rows.first));
    } on Exception catch (e, s) {
      loggingService.logger.e('GetById failed', error: e, stackTrace: s);
      return Result.error(e.toString());
    }
  }

  @override
  Future<Result<List<TModel>>> getAll() async {
    try {
      final rows = await database
          .customSelect(
            'SELECT * FROM $tableName WHERE $_live',
          )
          .get();

      return Result.value(rows.map(_toModel).toList());
    } on Exception catch (e, s) {
      loggingService.logger.e('GetAll failed', error: e, stackTrace: s);
      return Result.error(e.toString());
    }
  }

  @override
  Stream<List<TModel>> watchAll() => database
      .customSelect(
        'SELECT * FROM $tableName WHERE $_live',
        readsFrom: {_table},
      )
      .watch()
      .map((rows) => rows.map(_toModel).toList());

  @override
  Stream<TModel?> watchById(String id) => database
      .customSelect(
        'SELECT * FROM $tableName WHERE id = ? AND $_live',
        variables: [Variable<String>(id)],
        readsFrom: {_table},
      )
      .watch()
      .map((rows) => rows.isEmpty ? null : _toModel(rows.first));
}
