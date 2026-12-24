import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/image_sync.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// The server's files; counts every upload call.
class _Remote implements RemoteImages {
  final files = <String, Uint8List>{};
  final uploads = <String>[];
  String? failOn;
  Duration latency = Duration.zero;
  int _inFlight = 0;

  /// The most uploads that ran at the same time.
  int peak = 0;

  @override
  Future<void> upload(String workspaceId, String path, Uint8List bytes) async {
    if (failOn != null && path.contains(failOn!)) throw Exception('offline');
    peak = max(peak, ++_inFlight);
    await Future<void>.delayed(latency);
    _inFlight--;
    uploads.add('$workspaceId/$path');
    files.putIfAbsent('$workspaceId/$path', () => bytes);
  }

  @override
  Future<Uint8List?> download(String workspaceId, String path) async =>
      files['$workspaceId/$path'];
}

/// One device's files.
class _Local implements LocalImages {
  final originals = <String, Uint8List>{};
  final previews = <String, Uint8List>{};

  @override
  Future<Uint8List?> original(String hash) async => originals[hash];

  @override
  Future<Uint8List?> preview(String hash) async {
    final stored = previews[hash];
    if (stored != null || originals[hash] == null) return stored;
    return previews[hash] = Uint8List.fromList(
      [1, ...hash.codeUnits.take(4)],
    );
  }

  @override
  Future<bool> hasPreview(String hash) async => previews.containsKey(hash);

  @override
  Future<bool> putOriginal(String hash, Uint8List bytes) async {
    if (sha256.convert(bytes).toString() != hash) return false;
    originals[hash] = bytes;
    return true;
  }

  @override
  Future<void> putPreview(String hash, Uint8List bytes) async =>
      previews[hash] = bytes;
}

Uint8List _photo(String name) => Uint8List.fromList(utf8.encode('photo $name'));
String _hash(Uint8List bytes) => sha256.convert(bytes).toString();

void main() {
  late _Remote remote;
  late List<AppDatabase> databases;

  setUp(() {
    remote = _Remote();
    databases = [];
  });
  tearDown(() async {
    for (final db in databases) {
      await db.close();
    }
  });

  /// A device whose database holds [photos] as bird → photo names; with
  /// [files], the originals are on the device too.
  Future<(ImageSync, _Local)> device(
    Map<String, List<String>> photos, {
    bool files = true,
    int? limit,
  }) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    databases.add(db);
    final local = _Local();
    var n = 0;
    for (final MapEntry(key: bird, value: names) in photos.entries) {
      for (final (position, name) in names.indexed) {
        final bytes = _photo(name);
        if (files) local.originals[_hash(bytes)] = bytes;
        await db.customStatement(
          'INSERT INTO bird_images (id, bird, hash, position, workspace_id) '
          'VALUES (?, ?, ?, ?, ?)',
          ['i${n++}', bird, _hash(bytes), position, 'w1'],
        );
      }
    }
    return (
      ImageSync(
        database: db,
        remote: remote,
        local: local,
        workspaceId: 'w1',
        imageLimit: () async => limit,
      ),
      local,
    );
  }

  test('500 photos sync to a second device without duplicates', () async {
    final photos = {
      for (var b = 0; b < 250; b++) 'bird-$b': ['$b-a', '$b-b'],
    };
    final (phone, _) = await device(photos);
    final (tablet, tabletFiles) = await device(photos, files: false);

    expect((await phone.run()).uploaded, 500);
    expect((await phone.run()).uploaded, 0, reason: 'remembered as synced');
    final pulled = await tablet.run();
    expect(pulled.downloaded, 500);
    expect(pulled.uploaded, 0, reason: 'the tablet has no originals');
    expect((await tablet.run()).downloaded, 0);

    expect(remote.uploads, hasLength(1000));
    expect(remote.uploads.toSet(), hasLength(1000), reason: 'no duplicates');
    expect(remote.files, hasLength(1000));
    expect(tabletFiles.previews, hasLength(500));
    expect(tabletFiles.originals, isEmpty, reason: 'originals on demand');
  });

  test('photos move several at once, never more than the cap', () async {
    remote.latency = const Duration(milliseconds: 5);
    final (phone, _) = await device({
      for (var b = 0; b < 20; b++) 'bird-$b': ['$b'],
    });

    expect((await phone.run()).uploaded, 20);
    expect(remote.peak, ImageSync.parallel);
  });

  test('a photo on two birds goes up once', () async {
    final (phone, _) = await device({
      'a': ['same'],
      'b': ['same'],
    });

    expect((await phone.run()).uploaded, 1);
    expect(remote.uploads, hasLength(2));
  });

  test('photos over the plan limit stay on the device (B-23)', () async {
    final (phone, _) = await device(
      {
        'a': ['1', '2', '3', '4'],
        'b': ['5'],
      },
      limit: 3,
    );

    expect((await phone.run()).uploaded, 4);
    expect(await phone.localOnly(), {_hash(_photo('4'))});
    expect(remote.files.keys, isNot(contains('w1/${_hash(_photo('4'))}.jpg')));
  });

  test("a contact's photo syncs beside the bird photos, whatever the limit",
      () async {
    final photo = _photo('face');
    final hash = _hash(photo);
    Future<void> contact(ImageSync sync, String id, String? deleted) =>
        sync.database.customStatement(
          'INSERT INTO contacts (id, photo_hash, workspace_id, deleted) '
          'VALUES (?, ?, ?, ?)',
          [id, hash, 'w1', deleted],
        );
    final (phone, phoneFiles) = await device({}, limit: 0);
    phoneFiles.originals[hash] = photo;
    await contact(phone, 'c1', null);
    final (tablet, tabletFiles) = await device({}, limit: 0);
    await contact(tablet, 'c1', null);
    final (trashed, trashedFiles) = await device({}, limit: 0);
    trashedFiles.originals[hash] = photo;
    await contact(trashed, 'c1', '2026-12-24T00:00:00.000Z');

    expect(await ImageSync.notUploaded(phone.database, phoneFiles), 1);
    expect((await trashed.run()).uploaded, 0);
    expect((await phone.run()).uploaded, 1);
    expect(await ImageSync.notUploaded(phone.database, phoneFiles), 0);
    expect(await phone.localOnly(), isEmpty);
    expect((await tablet.run()).downloaded, 1);
    expect(tabletFiles.previews.keys, [hash]);
  });

  test('an original comes down when opened and must match its hash', () async {
    final (phone, _) = await device({
      'a': ['1'],
    });
    await phone.run();
    final (tablet, tabletFiles) = await device(
      {
        'a': ['1'],
      },
      files: false,
    );
    final hash = _hash(_photo('1'));

    expect(await tablet.original(hash), _photo('1'));
    expect(tabletFiles.originals.keys, [hash]);

    remote.files['w1/${'f' * 64}.jpg'] = _photo('forged');
    expect(await tablet.original('f' * 64), isNull);
  });

  test('a preview the server lacks is absent until the photo is opened',
      () async {
    final photos = {
      'bird': ['a'],
    };
    final hash = _hash(_photo('a'));
    final (phone, _) = await device(photos);
    await phone.run();
    final preview = remote.files.remove('w1/thumbs/$hash.jpg');
    expect(preview, isNotNull);

    final (tablet, files) = await device(photos, files: false);
    await tablet.run();
    expect(tablet.absent, {hash});

    await tablet.original(hash);
    await pumpEventQueue();
    expect(files.previews, contains(hash));
    await tablet.run();
    expect(tablet.absent, isEmpty);
  });

  test('a failed upload is retried on the next run', () async {
    final (phone, _) = await device({
      'a': ['1', '2'],
    });
    remote.failOn = _hash(_photo('2'));

    final first = await phone.run();
    expect(first.uploaded, 1);
    expect(first.failed, 1);

    remote.failOn = null;
    expect((await phone.run()).uploaded, 1);
  });
}
