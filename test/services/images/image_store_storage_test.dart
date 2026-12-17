import 'dart:typed_data';

import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/storage/blob_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fixtures/memory_blob_storage.dart';

void main() {
  late BlobStorage original;
  late MemoryBlobStorage storage;

  setUp(() {
    original = ImageStore.storage;
    storage = MemoryBlobStorage();
    ImageStore.storage = storage;
  });

  tearDown(() => ImageStore.storage = original);

  Uint8List bytes(String text) => Uint8List.fromList(text.codeUnits);

  test('photos and previews work without files', () async {
    final hash = await ImageStore.put(bytes('photo'));
    await ImageStore.putThumbnail(hash, bytes('preview'));

    expect(await ImageStore.readBytes(hash), bytes('photo'));
    expect(await ImageStore.readThumbnail(hash), bytes('preview'));
    expect(await ImageStore.hasThumbnail(hash), isTrue);
    expect(await ImageStore.list(), {hash});
    expect(await ImageStore.get(hash), isNull);
  });

  test('clean-up goes by the time the storage recorded', () async {
    storage.now = DateTime.now().subtract(const Duration(days: 2));
    final old = await ImageStore.put(bytes('old'));
    await ImageStore.putThumbnail(old, bytes('old preview'));
    storage.now = DateTime.now();
    final fresh = await ImageStore.put(bytes('fresh'));

    expect(await ImageStore.gc({}), 1);
    expect(await ImageStore.exists(old), isFalse);
    expect(await ImageStore.hasThumbnail(old), isFalse);
    expect(await ImageStore.exists(fresh), isTrue);
  });

  test('delete removes the photo and its preview', () async {
    final hash = await ImageStore.put(bytes('photo'));
    await ImageStore.putThumbnail(hash, bytes('preview'));

    await ImageStore.delete(hash);

    expect(await ImageStore.exists(hash), isFalse);
    expect(await ImageStore.hasThumbnail(hash), isFalse);
  });
}
