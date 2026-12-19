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

  /// Reads the id from the database again, after a transaction that moved
  /// the Bestand was rolled back.
  void reload() => _id = null;

  /// Moves the local Bestand and all its records to [newId], for example to
  /// take over the server's Bestand or to detach from an account.
  ///
  /// Records without a Bestand join it too. Runs inside the caller's
  /// transaction, if any.
  Future<void> moveTo(String newId, Iterable<String> tables) async {
    final old = await id();
    for (final table in tables) {
      await database.customStatement(
        'UPDATE $table SET workspace_id = ? '
        'WHERE workspace_id = ? OR workspace_id IS NULL',
        [newId, old],
      );
    }
    await database.customStatement('DELETE FROM workspaces');
    await database.customStatement(
      'INSERT INTO workspaces (id) VALUES (?)',
      [newId],
    );
    _id = Future.value(newId);
  }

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
