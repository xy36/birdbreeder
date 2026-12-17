import 'dart:io';
import 'dart:typed_data';

import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/thumbnails.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _FakePathProvider extends PathProviderPlatform
    with MockPlatformInterfaceMixin {
  _FakePathProvider(this.root);
  final String root;

  @override
  Future<String?> getApplicationDocumentsPath() async => root;
}

/// A photo-like JPEG: smooth gradients with some fine texture, so the size
/// check is met neither by a flat colour nor failed by pure noise.
Uint8List _photo(int width, int height, {int? orientation}) {
  final image = img.Image(width: width, height: height);
  for (final pixel in image) {
    final texture = (pixel.x ~/ 4 + pixel.y ~/ 4).isEven ? 12 : 0;
    pixel
      ..r = pixel.x * 200 ~/ width + texture
      ..g = pixel.y * 200 ~/ height + texture
      ..b = (pixel.x + pixel.y) * 200 ~/ (width + height);
  }
  if (orientation != null) image.exif.imageIfd.orientation = orientation;
  return img.encodeJpg(image, quality: 85);
}

img.Image _decode(Uint8List bytes) => img.decodeJpg(bytes)!;

void main() {
  group('Thumbnails.create', () {
    test('shrinks the longest edge to 320 px and keeps the ratio', () {
      final landscape = _decode(Thumbnails.create(_photo(1600, 1200))!);
      expect((landscape.width, landscape.height), (320, 240));

      final portrait = _decode(Thumbnails.create(_photo(900, 1600))!);
      expect((portrait.width, portrait.height), (180, 320));
    });

    test('is small enough to sync with every list', () {
      final original = _photo(1600, 1200);
      final preview = Thumbnails.create(original)!;

      expect(preview.length, lessThan(40 * 1024));
      expect(preview.length, lessThan(original.length ~/ 5));
    });

    test('never enlarges a small original', () {
      final preview = _decode(Thumbnails.create(_photo(200, 100))!);
      expect((preview.width, preview.height), (200, 100));
    });

    test('turns a rotated camera photo upright', () {
      // EXIF 6: stored landscape, shown rotated 90° clockwise.
      final preview = _decode(
        Thumbnails.create(_photo(1600, 1200, orientation: 6))!,
      );
      expect((preview.width, preview.height), (240, 320));
    });

    test('returns null for bytes that are no image', () {
      expect(Thumbnails.create(Uint8List.fromList([1, 2, 3])), isNull);
    });
  });

  group('with a store', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('thumbnails_test');
      PathProviderPlatform.instance = _FakePathProvider(tempDir.path);
    });

    tearDown(() async {
      if (tempDir.existsSync()) await tempDir.delete(recursive: true);
    });

    test('backfill makes missing previews once and skips broken files',
        () async {
      final photo = await ImageStore.put(_photo(1600, 1200));
      final broken = await ImageStore.put(Uint8List.fromList([1, 2, 3]));

      expect(await Thumbnails.backfill([photo, broken, 'missing']), 1);
      expect(await ImageStore.hasThumbnail(photo), isTrue);
      expect(await ImageStore.hasThumbnail(broken), isFalse);
      expect(await Thumbnails.backfill([photo]), 0);
    });

    test('previews stay out of the blob list that backups copy', () async {
      final photo = await ImageStore.put(_photo(400, 300));
      await Thumbnails.ensure(photo);

      expect(await ImageStore.list(), {photo});
    });

    test('a preview goes when its original is collected or deleted', () async {
      final kept = await ImageStore.put(_photo(400, 300));
      final orphan = await ImageStore.put(_photo(300, 400));
      await Thumbnails.backfill([kept, orphan]);

      await ImageStore.gc({kept}, grace: Duration.zero);
      expect(await ImageStore.hasThumbnail(kept), isTrue);
      expect(await ImageStore.hasThumbnail(orphan), isFalse);

      await ImageStore.delete(kept);
      expect(await ImageStore.hasThumbnail(kept), isFalse);
    });
  });
}
