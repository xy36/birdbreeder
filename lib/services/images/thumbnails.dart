import 'dart:developer' as developer;

import 'package:birdbreeder/services/images/image_store.dart';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// Makes the small previews that lists show instead of the originals (B-22).
///
/// A photo is stored at up to 1600 px and a few hundred KB; a list row shows
/// it at under 100 px. Decoding the original for every row costs memory and
/// scroll smoothness, and once photos sync it would cost every device the full
/// download. The preview is about 320 px and 20 KB.
abstract final class Thumbnails {
  /// Longest edge of a preview, in pixels.
  static const maxEdge = 320;

  /// JPEG quality of a preview.
  static const quality = 75;

  /// Encodes a preview of [original], or returns null if it is no image the
  /// decoder understands.
  ///
  /// Turns the picture upright first, because the preview carries no EXIF
  /// orientation. Never enlarges: a small original keeps its size.
  static Uint8List? create(Uint8List original) {
    final decoded = _decode(original);
    if (decoded == null) return null;
    final upright = img.bakeOrientation(decoded);
    final landscape = upright.width >= upright.height;
    final longest = landscape ? upright.width : upright.height;
    final resized = longest <= maxEdge
        ? upright
        : img.copyResize(
            upright,
            width: landscape ? maxEdge : null,
            height: landscape ? null : maxEdge,
            interpolation: img.Interpolation.average,
          );
    return img.encodeJpg(resized, quality: quality);
  }

  /// Decodes [bytes], or returns null if they are no image.
  ///
  /// The decoder probes every format it knows and some probes throw on short
  /// or foreign input instead of declining it.
  static img.Image? _decode(Uint8List bytes) {
    try {
      return img.decodeImage(bytes);
    } on Object {
      return null;
    }
  }

  /// Makes the preview for the stored original with [hash] unless it exists.
  ///
  /// Returns whether a preview exists afterwards. Decoding runs on a
  /// background isolate so the UI keeps scrolling.
  static Future<bool> ensure(String hash) async {
    if (await ImageStore.thumbnail(hash) != null) return true;
    final original = await ImageStore.readBytes(hash);
    if (original == null) return false;
    final preview = await compute(create, original);
    if (preview == null) return false;
    await ImageStore.putThumbnail(hash, preview);
    return true;
  }

  /// Makes the missing previews for [hashes], one after another.
  ///
  /// For photos taken before previews existed, and after a restore, since
  /// backups leave previews out. A photo that fails is logged and skipped so
  /// one broken file does not stop the rest. Returns how many were made.
  static Future<int> backfill(Iterable<String> hashes) async {
    var made = 0;
    for (final hash in hashes) {
      try {
        if (await ImageStore.thumbnail(hash) != null) continue;
        if (await ensure(hash)) made++;
      } on Object catch (error, stackTrace) {
        developer.log(
          'Could not make a preview for $hash',
          name: 'birdbreeder.images',
          level: 900,
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return made;
  }
}
