import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';

/// The own Bestand's database name in the browser's storage.
const databaseName = 'birdbreeder';

/// The SQLite build drift runs in the browser.
final Uri sqlite3Uri = Uri.parse('sqlite3.wasm');

/// The worker that hosts the database for every tab.
final Uri driftWorkerUri = Uri.parse('drift_worker.js');

/// Opens the database [name] in the browser's storage.
///
/// Drift picks the best storage the browser offers (OPFS, IndexedDB or, as a
/// last resort, memory).
QueryExecutor openDatabaseConnection([String name = databaseName]) =>
    LazyDatabase(() async {
      final result = await WasmDatabase.open(
        databaseName: name,
        sqlite3Uri: sqlite3Uri,
        driftWorkerUri: driftWorkerUri,
      );
      return result.resolvedExecutor;
    });

/// Deletes every stored copy of the database [name].
///
/// Only safe while it is not open.
Future<void> deleteDatabaseNamed(String name) async {
  final probe = await WasmDatabase.probe(
    sqlite3Uri: sqlite3Uri,
    driftWorkerUri: driftWorkerUri,
    databaseName: name,
  );
  for (final database in probe.existingDatabases) {
    if (database.$2 == name) await probe.deleteDatabase(database);
  }
}
