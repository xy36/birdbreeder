import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

/// A bundle with the given manifest and a stand-in database entry.
Future<File> _bundle(Directory dir, Map<String, dynamic> manifest) async {
  final archive = Archive()
    ..addFile(_entry('manifest.json', utf8.encode(jsonEncode(manifest))))
    ..addFile(_entry('db/birdbreeder.sqlite', utf8.encode('db')));
  final file = File('${dir.path}/backup.bbb.zip');
  await file.writeAsBytes(ZipEncoder().encode(archive)!);
  return file;
}

ArchiveFile _entry(String name, List<int> bytes) =>
    ArchiveFile(name, bytes.length, bytes);

void main() {
  late Directory dir;

  setUp(() async => dir = await Directory.systemTemp.createTemp('backup'));
  tearDown(() => dir.delete(recursive: true));

  Map<String, dynamic> manifest({required int format, int? schema}) => {
        'format': format,
        'createdAt': '2026-12-13T00:00:00.000Z',
        'hasImages': false,
        if (schema != null) 'schemaVersion': schema,
      };

  test('writes format 3, which apps that know only format 2 refuse', () {
    expect(BackupService.currentFormatVersion, 3);
  });

  test('a format 2 backup from v1.13 is still accepted', () async {
    final file = await _bundle(dir, manifest(format: 2));

    await expectLater(BackupService.validateBackup(file), completes);
  });

  test('a backup of the current schema is accepted', () async {
    final file = await _bundle(
      dir,
      manifest(format: 3, schema: AppDatabase.latestSchemaVersion),
    );

    await expectLater(BackupService.validateBackup(file), completes);
  });

  test('a backup of a newer schema is refused', () async {
    final file = await _bundle(
      dir,
      manifest(format: 3, schema: AppDatabase.latestSchemaVersion + 1),
    );

    await expectLater(
      BackupService.validateBackup(file),
      throwsA(isA<FormatException>()),
    );
  });

  test('a backup of a newer format is refused', () async {
    final file = await _bundle(dir, manifest(format: 4));

    await expectLater(
      BackupService.validateBackup(file),
      throwsA(isA<FormatException>()),
    );
  });
}
