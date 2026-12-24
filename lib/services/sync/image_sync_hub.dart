import 'package:birdbreeder/services/sync/image_sync.dart';
import 'package:flutter/foundation.dart';

/// The photo sync of the linked Bestand, for widgets that need an original
/// that is not on the device yet (B-22).
class ImageSyncHub {
  /// The running photo sync, or `null` while the device does not sync.
  ImageSync? active;

  final ValueNotifier<Set<String>> _absent = ValueNotifier(const {});

  /// Hashes of photos without a preview here or on the server, as of the last
  /// run. Any other missing preview may still arrive.
  ValueListenable<Set<String>> get absent => _absent;

  /// Runs [images] and makes it the [active] one.
  Future<void> run(ImageSync images) async {
    active = images;
    await images.run();
    _absent.value = images.absent;
  }

  /// The original of [hash] from the server, or `null` without sync or file.
  Future<Uint8List?> fetchOriginal(String hash) async => active?.original(hash);

  /// Hashes of photos that stay on this device because the plan's per-bird
  /// limit is reached (B-23); empty without sync.
  Future<Set<String>> localOnly() async => await active?.localOnly() ?? {};
}
