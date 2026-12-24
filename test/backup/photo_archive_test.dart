import 'dart:io';

import 'package:archive/archive.dart';
import 'package:birdbreeder/services/backup/photo_archive.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/storage/blob_storage.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/memory_blob_storage.dart';

void main() {
  late AppDatabase db;
  late BlobStorage storage;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    storage = ImageStore.storage;
    ImageStore.storage = MemoryBlobStorage();
  });
  tearDown(() async {
    ImageStore.storage = storage;
    await db.close();
  });

  Uint8List jpeg(String text) =>
      Uint8List.fromList([0xFF, 0xD8, 0xFF, ...text.codeUnits]);

  Future<String> photo(
    String bird,
    String? ring,
    String text,
    int position,
  ) async {
    final hash = await ImageStore.put(jpeg(text));
    await db.customInsert(
      'INSERT OR IGNORE INTO birds (id, ringnumber) VALUES (?, ?)',
      variables: [Variable(bird), Variable(ring)],
    );
    await db.customInsert(
      'INSERT INTO bird_images (id, bird, hash, position) VALUES (?, ?, ?, ?)',
      variables: [
        Variable('$bird-$position'),
        Variable(bird),
        Variable(hash),
        Variable(position),
      ],
    );
    return hash;
  }

  test('contact photos come along under the name of the contact', () async {
    final hash = await ImageStore.put(jpeg('face'));
    await db.customInsert(
      'INSERT INTO contacts (id, first_name, last_name, photo_hash) '
      "VALUES ('c1', 'Karl', 'Meier', ?), ('c2', NULL, 'Ohne', NULL)",
      variables: [Variable(hash)],
    );

    final entries = await PhotoArchive.entries(db);

    expect(entries.single.hash, hash);
    expect(entries.single.name, startsWith('kontakte/Karl'));
  });

  test('photos get readable names by ring number and position', () async {
    await photo('b1', 'DE 12/24', 'one', 0);
    await photo('b1', 'DE 12/24', 'two', 1);
    await photo('b2', null, 'three', 0);

    final names = [
      for (final entry in await PhotoArchive.entries(db)) entry.name,
    ];

    expect(names, [
      'fotos/vogel-b2_1',
      'fotos/DE 12-24_1',
      'fotos/DE 12-24_2',
    ]);
  });

  test('parts stay below the limit and carry image extensions', () async {
    for (var i = 0; i < 5; i++) {
      await photo('b$i', 'R$i', 'photo number $i', 0);
    }
    final entries = await PhotoArchive.entries(db);

    final parts = await PhotoArchive.parts(entries, maxBytes: 40).toList();

    expect(parts, hasLength(3));
    final names = [
      for (final part in parts)
        for (final file in ZipDecoder().decodeBytes(part).files) file.name,
    ];
    expect(names, hasLength(5));
    expect(names.every((name) => name.endsWith('.jpg')), isTrue);
  });

  test('importing the parts puts every photo back', () async {
    final hashes = [
      await photo('b1', 'R1', 'first', 0),
      await photo('b2', 'R2', 'second', 0),
    ];
    final parts = await PhotoArchive.parts(
      await PhotoArchive.entries(db),
      maxBytes: 10,
    ).toList();

    ImageStore.storage = MemoryBlobStorage();
    var count = 0;
    for (final part in parts) {
      count += await PhotoArchive.importArchive(part);
    }

    expect(count, 2);
    for (final hash in hashes) {
      expect(await ImageStore.exists(hash), isTrue);
    }
  });

  test('a file that is no zip is refused', () {
    expect(
      () => PhotoArchive.importArchive(File('pubspec.yaml').readAsBytesSync()),
      throwsFormatException,
    );
  });

  test('the extension follows the image bytes', () {
    expect(PhotoArchive.extensionOf(jpeg('x')), 'jpg');
    expect(
      PhotoArchive.extensionOf(Uint8List.fromList([0x89, 0x50, 0x4E, 0x47])),
      'png',
    );
    expect(PhotoArchive.extensionOf(Uint8List.fromList([1, 2, 3])), 'bin');
  });
}
