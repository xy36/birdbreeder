import 'package:birdbreeder/services/database/app_database.dart';
import 'package:uuid/uuid.dart';

/// Knows the id of the local Bestand (B-19).
///
/// The id lives in the database, not in the preferences, so a restored
/// backup keeps the Bestand it was made from and its records keep matching
/// it.
class WorkspaceService {
  /// Reads the Bestand of [database].
  WorkspaceService(this.database);

  /// The database whose Bestand this is.
  final AppDatabase database;

  Future<String>? _id;

  /// The id of the local Bestand, created on first use if the database has
  /// none yet.
  Future<String> id() => _id ??= _readOrCreate();

  Future<String> _readOrCreate() async {
    final existing = await database
        .customSelect('SELECT id FROM workspaces ORDER BY id LIMIT 1')
        .getSingleOrNull();
    if (existing != null) return existing.read<String>('id');
    final id = const Uuid().v7();
    await database.customStatement(
      'INSERT INTO workspaces (id) VALUES (?)',
      [id],
    );
    return id;
  }
}
