import 'dart:typed_data';

import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/platform/database/database_connection_web.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:drift/wasm.dart';

Future<WasmProbeResult> _probe() => WasmDatabase.probe(
      sqlite3Uri: sqlite3Uri,
      driftWorkerUri: driftWorkerUri,
      databaseName: databaseName,
    );

/// The stored copies of the app's database; usually one.
List<ExistingDatabase> _existing(WasmProbeResult probe) => [
      for (final database in probe.existingDatabases)
        if (database.$2 == databaseName) database,
    ];

/// The database as a SQLite file.
///
/// The drift worker serves this between queries, so the copy is consistent.
Future<Uint8List> readDatabaseFile() async {
  final probe = await _probe();
  for (final database in _existing(probe)) {
    final bytes = await probe.exportDatabase(database);
    if (bytes != null) return bytes;
  }
  throw StateError('No stored database to export.');
}

/// Replaces the stored database with the SQLite file [bytes].
///
/// The caller closes the running database first and reloads the page after:
/// the old copy is deleted, then the new one is opened once, which also
/// migrates it to the app's schema.
Future<void> replaceDatabaseFile(Uint8List bytes) async {
  await deleteDatabaseFiles();
  final result = await WasmDatabase.open(
    databaseName: databaseName,
    sqlite3Uri: sqlite3Uri,
    driftWorkerUri: driftWorkerUri,
    initializeDatabase: () => bytes,
  );
  final database = AppDatabase.connect(result.resolvedExecutor);
  try {
    await database.customSelect('SELECT 1').get();
  } finally {
    await database.close();
  }
}

/// Deletes every stored copy of the database.
///
/// Only safe while no database of this page is open.
Future<void> deleteDatabaseFiles() async {
  final probe = await _probe();
  for (final database in _existing(probe)) {
    await probe.deleteDatabase(database);
  }
}

/// Deletes the databases of every Bestand in this browser: the own one and
/// each shared one (B-91), whose data belongs to others.
///
/// Only safe while no database of this page is open.
Future<void> deleteAllBestandDatabases() async {
  final probe = await _probe();
  for (final database in probe.existingDatabases) {
    if (ActiveBestand.isBestandDatabase(database.$2)) {
      await probe.deleteDatabase(database);
    }
  }
}
