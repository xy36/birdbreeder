import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Opens `<name>.sqlite` in the documents folder on a background isolate.
QueryExecutor openDatabaseConnection([String name = 'birdbreeder']) =>
    LazyDatabase(
      () async => NativeDatabase.createInBackground(await databaseFile(name)),
    );

/// The file of the database [name].
Future<File> databaseFile(String name) async {
  final folder = await getApplicationDocumentsDirectory();
  return File(p.join(folder.path, '$name.sqlite'));
}

/// Deletes the database [name] with its journal files, if there is one.
///
/// Only safe while it is not open.
Future<void> deleteDatabaseNamed(String name) async {
  final file = await databaseFile(name);
  for (final path in [file.path, '${file.path}-wal', '${file.path}-shm']) {
    final part = File(path);
    if (part.existsSync()) await part.delete();
  }
}
