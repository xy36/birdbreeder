import 'dart:typed_data';

import 'package:birdbreeder/services/sync/image_sync.dart';

/// The photo sync of the linked Bestand, for widgets that need an original
/// that is not on the device yet (B-22).
class ImageSyncHub {
  /// The running photo sync, or `null` while the device does not sync.
  ImageSync? active;

  /// The original of [hash] from the server, or `null` without sync or file.
  Future<Uint8List?> fetchOriginal(String hash) async => active?.original(hash);

  /// Hashes of photos that stay on this device because the plan's per-bird
  /// limit is reached (B-23); empty without sync.
  Future<Set<String>> localOnly() async => await active?.localOnly() ?? {};
}
