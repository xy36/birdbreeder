import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// The web app builds its backup from the database bytes; the result must be
/// a bundle every app version restores.
void main() {
  late Directory dir;
  late AppDatabase db;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('browser-bundle');
    db = AppDatabase.forTesting(
      NativeDatabase(File('${dir.path}/live.sqlite')),
    );
    s1.registerSingleton<AppDatabase>(db);
  });
  tearDown(() async {
    await db.close();
    await s1.reset();
    await dir.delete(recursive: true);
  });

  Future<Uint8List> liveDatabase() async {
    await db.customStatement("VACUUM INTO '${dir.path}/copy.sqlite'");
    return File('${dir.path}/copy.sqlite').readAsBytes();
  }

  Map<String, dynamic> manifestOf(Uint8List bundle) => jsonDecode(
        utf8.decode(
          ZipDecoder().decodeBytes(bundle).findFile('manifest.json')!.content
              as List<int>,
        ),
      ) as Map<String, dynamic>;

  test('the bundle carries the database and passes the restore check',
      () async {
    final database = await liveDatabase();

    final bundle = await BackupService.bundleBytes(database);

    expect(BackupService.databaseOf(bundle), database);
    final file = File('${dir.path}/backup.bbb.zip');
    await file.writeAsBytes(bundle);
    await expectLater(BackupService.validateBackup(file), completes);
    expect(manifestOf(bundle)['format'], BackupService.currentFormatVersion);
    expect(
      manifestOf(bundle)['schemaVersion'],
      AppDatabase.latestSchemaVersion,
    );
  });

  test('photos are listed as external, not embedded', () async {
    await db.customInsert(
      'INSERT INTO pdf_header_profiles (id, name, logo_hash, created, updated) '
      "VALUES ('p1', 'Kopf', 'abc', 0, 0)",
    );

    final bundle = await BackupService.bundleBytes(await liveDatabase());

    expect(manifestOf(bundle)['imageMode'], 'external');
    expect(manifestOf(bundle)['imageHashes'], ['abc']);
    expect(
      ZipDecoder()
          .decodeBytes(bundle)
          .files
          .where((f) => f.name.startsWith('images/')),
      isEmpty,
    );
  });

  test('a file that is no backup is refused', () {
    expect(
      () => BackupService.databaseOf(utf8.encode('not a backup')),
      throwsFormatException,
    );
  });

  test('a backup file name names the format', () {
    expect(
      BackupService.bundleFileName(DateTime(2026, 12, 17, 9, 30)),
      allOf(startsWith('birdbreeder-'), endsWith('.bbb.zip')),
    );
  });
}
