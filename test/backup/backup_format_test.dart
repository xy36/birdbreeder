import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

/// The first page of a SQLite file whose header names [schema].
List<int> _sqlite(int schema) {
  final bytes = Uint8List(100)
    ..setAll(0, [...utf8.encode('SQLite format 3'), 0]);
  ByteData.sublistView(bytes).setUint32(60, schema);
  return bytes;
}

/// A bundle with the given manifest and a database of [schema].
Future<File> _bundle(
  Directory dir,
  Map<String, dynamic>? manifest, {
  int? schema,
  List<int>? database,
}) async {
  final archive = Archive();
  if (manifest != null) {
    archive.addFile(
      _entry('manifest.json', utf8.encode(jsonEncode(manifest))),
    );
  }
  archive.addFile(
    _entry(
      'db/birdbreeder.sqlite',
      database ?? _sqlite(schema ?? AppDatabase.latestSchemaVersion),
    ),
  );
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
    final file = await _bundle(dir, manifest(format: 2), schema: 5);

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

  test('a format 1 backup and a bundle without manifest are accepted',
      () async {
    for (final file in [
      await _bundle(dir, manifest(format: 1), schema: 3),
      await _bundle(dir, null, schema: 4),
    ]) {
      await expectLater(BackupService.validateBackup(file), completes);
    }
  });

  test('a raw database file of an older schema is accepted', () async {
    final file = File('${dir.path}/birdbreeder.sqlite')
      ..writeAsBytesSync(_sqlite(2));

    await expectLater(BackupService.validateBackup(file), completes);
  });

  test('a newer database is refused even where the manifest is silent',
      () async {
    const newer = AppDatabase.latestSchemaVersion + 1;
    final raw = File('${dir.path}/birdbreeder.sqlite')
      ..writeAsBytesSync(_sqlite(newer));

    for (final file in [
      await _bundle(dir, manifest(format: 2), schema: newer),
      raw,
    ]) {
      await expectLater(
        BackupService.validateBackup(file),
        throwsA(isA<FormatException>()),
      );
    }
  });

  test('a bundle whose database is not SQLite is refused', () async {
    final file = await _bundle(
      dir,
      manifest(format: 3, schema: AppDatabase.latestSchemaVersion),
      database: utf8.encode('not a database'),
    );

    await expectLater(
      BackupService.validateBackup(file),
      throwsA(isA<FormatException>()),
    );
  });
}
