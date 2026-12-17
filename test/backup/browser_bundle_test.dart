import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/storage/blob_storage.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/memory_blob_storage.dart';

/// The web app builds its backup from the database bytes; the result must be
/// a bundle every app version restores.
void main() {
  late Directory dir;
  late AppDatabase db;
  late BlobStorage storage;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('browser-bundle');
    db = AppDatabase.forTesting(
      NativeDatabase(File('${dir.path}/live.sqlite')),
    );
    s1.registerSingleton<AppDatabase>(db);
    storage = ImageStore.storage;
    ImageStore.storage = MemoryBlobStorage();
  });
  tearDown(() async {
    ImageStore.storage = storage;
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

    final bundle = (await BackupService.bundleBytes(database)).bytes;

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

  test('photos in this browser travel inside the bundle', () async {
    final photo = Uint8List.fromList('logo'.codeUnits);
    final hash = await ImageStore.put(photo);
    await db.customInsert(
      'INSERT INTO pdf_header_profiles (id, name, logo_hash, created, updated) '
      "VALUES ('p1', 'Kopf', '$hash', 0, 0), ('p2', 'Alt', 'gone', 0, 0)",
    );

    final bundle =
        (await BackupService.bundleBytes(await liveDatabase())).bytes;

    expect(manifestOf(bundle)['imageMode'], 'embedded');
    expect(manifestOf(bundle)['imageHashes'], unorderedEquals([hash, 'gone']));
    expect(
      ZipDecoder()
          .decodeBytes(bundle)
          .files
          .where((f) => f.name.startsWith('images/'))
          .map((f) => f.name),
      ['images/$hash'],
    );

    ImageStore.storage = MemoryBlobStorage();
    await BackupService.restoreImagesOf(bundle);
    expect(await ImageStore.readBytes(hash), photo);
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
