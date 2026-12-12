import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';

/// Opens the `birdbreeder` database in the browser's storage.
///
/// Drift picks the best storage the browser offers (OPFS, IndexedDB or, as a
/// last resort, memory).
QueryExecutor openDatabaseConnection() => LazyDatabase(() async {
      final result = await WasmDatabase.open(
        databaseName: 'birdbreeder',
        sqlite3Uri: Uri.parse('sqlite3.wasm'),
        driftWorkerUri: Uri.parse('drift_worker.js'),
      );
      return result.resolvedExecutor;
    });
