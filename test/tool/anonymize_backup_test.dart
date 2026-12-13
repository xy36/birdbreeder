import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../tool/anonymize_backup.dart';
import '../fixtures/large_flock.dart';
import '../fixtures/test_repositories.dart';
import '../migrations/generated/schema.dart';

late Directory _temp;

/// A backup bundle around the database [file], with [images] embedded.
Uint8List _bundle(
  File file, {
  Map<String, Uint8List> images = const {},
  int format = 3,
}) {
  final archive = Archive();
  final manifest = utf8.encode(
    jsonEncode({
      'format': format,
      'createdAt': '2026-12-01T00:00:00.000Z',
      'hasImages': images.isNotEmpty,
      'imageHashes': images.keys.toList(),
      'imageMode': images.isEmpty ? 'none' : 'embedded',
      if (format >= 3) 'schemaVersion': AppDatabase.latestSchemaVersion,
    }),
  );
  final database = file.readAsBytesSync();
  archive
    ..addFile(ArchiveFile('manifest.json', manifest.length, manifest))
    ..addFile(
      ArchiveFile('db/birdbreeder.sqlite', database.length, database),
    );
  for (final MapEntry(:key, :value) in images.entries) {
    archive.addFile(ArchiveFile('images/$key', value.length, value));
  }
  return Uint8List.fromList(ZipEncoder().encode(archive)!);
}

/// Opens the database inside [bundle] with the app's schema.
Future<AppDatabase> _open(Uint8List bundle, String name) async {
  final archive = ZipDecoder().decodeBytes(bundle);
  final file = File('${_temp.path}/$name.sqlite')
    ..writeAsBytesSync(
      archive.findFile('db/birdbreeder.sqlite')!.content as List<int>,
    );
  return AppDatabase.forTesting(NativeDatabase(file));
}

void main() {
  setUp(() => _temp = Directory.systemTemp.createTempSync('anon_test'));
  tearDown(() => _temp.deleteSync(recursive: true));

  group('a large current backup', () {
    late Uint8List original;
    late Uint8List anonymized;
    late LargeFlock flock;

    setUp(() async {
      flock = LargeFlock.build(birds: 200, images: 300);
      final resources = flock.resources;
      final file = File('${_temp.path}/source.sqlite');
      final database = AppDatabase.forTesting(NativeDatabase(file));
      final bird = resources.birds.first;
      await TestRepositories(database).seed(
        resources.copyWith(
          birds: [
            bird.copyWith(
              notes: 'Geheime Notiz',
              isExternal: true,
              originBreeder: 'Hans Geheim',
            ),
            ...resources.birds.skip(1),
          ],
        ),
      );
      await database.close();
      original = _bundle(file, images: flock.images);
      anonymized = anonymizeBackup(original, workDirectory: _temp);
    });

    test('keeps no names, ring numbers, notes or photos', () {
      final text = latin1.decode(
        ZipDecoder()
            .decodeBytes(anonymized)
            .files
            .expand((f) => f.content as List<int>)
            .toList(),
        allowInvalid: true,
      );
      for (final secret in [
        'Erika',
        'Muster',
        'DE-T123',
        'example.com>',
        'Geheime Notiz',
        'Hans Geheim',
        'Vorname1',
      ]) {
        expect(text.contains(secret), isFalse, reason: secret);
      }
      final originalHashes = flock.images.keys.toSet();
      final names = ZipDecoder().decodeBytes(anonymized).files.map(
            (f) => f.name,
          );
      expect(
        names.where((n) => originalHashes.contains(n.split('/').last)),
        isEmpty,
      );
    });

    test('keeps records, links and photo references', () async {
      final before = await _open(original, 'before');
      final after = await _open(anonymized, 'after');
      addTearDown(before.close);
      addTearDown(after.close);

      for (final table in [
        'birds',
        'eggs',
        'contacts',
        'bird_images',
        'breeding_pairs',
        'finances',
        'health_records',
      ]) {
        final count = 'SELECT count(*) AS n FROM $table';
        expect(
          (await after.customSelect(count).getSingle()).read<int>('n'),
          (await before.customSelect(count).getSingle()).read<int>('n'),
          reason: table,
        );
      }
      const links = 'SELECT id, father, mother, brood FROM birds ORDER BY id';
      expect(
        (await after.customSelect(links).get()).map((r) => r.data),
        (await before.customSelect(links).get()).map((r) => r.data),
      );

      final archive = ZipDecoder().decodeBytes(anonymized);
      final hashes = (await after
              .customSelect('SELECT DISTINCT hash FROM bird_images')
              .get())
          .map((r) => r.read<String>('hash'));
      for (final hash in hashes) {
        final file = archive.findFile('images/$hash');
        expect(file, isNotNull, reason: hash);
        expect(
          sha256.convert(file!.content as List<int>).toString(),
          hash,
        );
      }
      final manifest = jsonDecode(
        utf8.decode(archive.findFile('manifest.json')!.content as List<int>),
      ) as Map<String, dynamic>;
      expect((manifest['imageHashes'] as List).toSet(), hashes.toSet());
      expect(manifest['schemaVersion'], AppDatabase.latestSchemaVersion);
    });

    test('still passes the app check for backups', () async {
      final file = File('${_temp.path}/anonymized.bbb.zip')
        ..writeAsBytesSync(anonymized);
      await BackupService.validateBackup(file);
    });
  });

  test('a backup from schema 5 (app 1.13) stays restorable', () async {
    final schema = await SchemaVerifier(GeneratedHelper()).schemaAt(5);
    final path = '${_temp.path}/v5.sqlite';
    schema.rawDatabase
      ..execute(
        'INSERT INTO contacts (id, first_name, last_name, email) VALUES '
        "('contact00000001', 'Hans', 'Geheim', 'hans@private.de')",
      )
      ..execute(
        'INSERT INTO birds (id, ringnumber, notes, owner) VALUES '
        "('bird00000000001', 'DE-PRIVAT-24-7', 'Privat', 'contact00000001')",
      )
      ..execute("VACUUM INTO '$path'");

    final anonymized = anonymizeBackup(
      _bundle(File(path), format: 2),
      workDirectory: _temp,
    );
    final database = await _open(anonymized, 'v5after');
    addTearDown(database.close);

    // Read like the app does: the repository keeps dates as text, which
    // Drift's typed reads do not parse yet (package 2.2).
    final bird = await database
        .customSelect('SELECT ringnumber, notes, owner FROM birds')
        .getSingle();
    expect(bird.read<String>('ringnumber'), 'RING-00001');
    expect(bird.read<String>('notes'), 'Notiz');
    expect(bird.read<String>('owner'), 'contact00000001');
    final contact = await database
        .customSelect('SELECT first_name, email FROM contacts')
        .getSingle();
    expect(contact.read<String?>('first_name'), isNot('Hans'));
    expect(contact.read<String?>('email'), isNot(contains('private')));
  });
}
