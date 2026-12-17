import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';

/// The database's name in the browser's storage.
const databaseName = 'birdbreeder';

/// The SQLite build drift runs in the browser.
final Uri sqlite3Uri = Uri.parse('sqlite3.wasm');

/// The worker that hosts the database for every tab.
final Uri driftWorkerUri = Uri.parse('drift_worker.js');

/// Opens the `birdbreeder` database in the browser's storage.
///
/// Drift picks the best storage the browser offers (OPFS, IndexedDB or, as a
/// last resort, memory).
QueryExecutor openDatabaseConnection() => LazyDatabase(() async {
      final result = await WasmDatabase.open(
        databaseName: databaseName,
        sqlite3Uri: sqlite3Uri,
        driftWorkerUri: driftWorkerUri,
      );
      return result.resolvedExecutor;
    });
