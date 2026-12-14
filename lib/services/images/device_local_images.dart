import 'dart:typed_data';

import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/thumbnails.dart';
import 'package:birdbreeder/services/sync/image_sync.dart';

/// The photo files in the app's [ImageStore], for the photo sync.
class DeviceLocalImages implements LocalImages {
  /// Creates the adapter.
  const DeviceLocalImages();

  @override
  Future<Uint8List?> original(String hash) => ImageStore.readBytes(hash);

  @override
  Future<Uint8List?> preview(String hash) async {
    if (!await Thumbnails.ensure(hash)) return null;
    return (await ImageStore.thumbnail(hash))?.readAsBytes();
  }

  @override
  Future<bool> hasPreview(String hash) async =>
      await ImageStore.thumbnail(hash) != null;

  @override
  Future<bool> putOriginal(String hash, Uint8List bytes) async {
    if (ImageStore.hashBytes(bytes) != hash) return false;
    await ImageStore.put(bytes);
    return true;
  }

  @override
  Future<void> putPreview(String hash, Uint8List bytes) =>
      ImageStore.putThumbnail(hash, bytes);
}
