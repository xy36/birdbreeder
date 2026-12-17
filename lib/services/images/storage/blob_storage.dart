/// Where the image store keeps its bytes: files in the apps, IndexedDB in the
/// browser.
library;

import 'dart:io';
import 'dart:typed_data';

export 'blob_storage_native.dart'
    if (dart.library.js_interop) 'blob_storage_web.dart';

/// The two kinds of blob the image store keeps, each in its own space.
enum BlobKind {
  /// A photo or logo as the user picked it.
  original,

  /// The small list preview of an original, stored under the original's hash.
  thumbnail,
}

/// Byte storage keyed by content hash, one space per [BlobKind].
///
/// Only the image store talks to this; everything else goes through it.
abstract interface class BlobStorage {
  /// The bytes stored under [hash], or null if there are none.
  Future<Uint8List?> read(BlobKind kind, String hash);

  /// Stores [bytes] under [hash], replacing what was there.
  Future<void> write(BlobKind kind, String hash, Uint8List bytes);

  /// Whether bytes are stored under [hash].
  Future<bool> exists(BlobKind kind, String hash);

  /// Removes the bytes under [hash]; does nothing if there are none.
  Future<void> delete(BlobKind kind, String hash);

  /// Every stored hash with the time it was written.
  Future<Map<String, DateTime>> list(BlobKind kind);

  /// The file behind an original, for the file-based backups of the apps.
  ///
  /// Always null in the browser, which has no files.
  Future<File?> file(String hash);
}
