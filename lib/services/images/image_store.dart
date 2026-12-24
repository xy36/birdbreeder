import 'dart:async';
import 'dart:io';

import 'package:birdbreeder/services/images/storage/blob_storage.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';

/// Content-addressed store for local image blobs.
///
/// Every blob is stored under the SHA-256 of its bytes, so identical images
/// collapse onto one entry (natural deduplication) and are never stored twice.
/// The database only ever keeps the hash string (plus an extension in a
/// separate column), never the bytes, which keeps DB snapshots small.
///
/// The apps keep the blobs as files in `<docs>/images/<sha256>`, the browser
/// keeps them in IndexedDB; see [BlobStorage].
///
/// Bird photos are written here by `addBirdImage` (via `BirdImagePicker`);
/// the backup system uploads/restores the blobs by hash and [gc] reclaims
/// unreferenced ones on startup.
///
/// Small previews for lists are stored under the **original's** hash, so
/// finding one needs no database column and a sync can address it by the same
/// hash (B-22). Previews can always be rebuilt from the original, so backups
/// leave them out.
class ImageStore {
  /// Where the blobs are kept; tests swap in their own.
  @visibleForTesting
  static BlobStorage storage = createBlobStorage();

  static BlobStorage get _storage => storage;

  static final _additions = StreamController<String>.broadcast();

  /// The hash of every original or preview as it is stored, so an image on
  /// screen can appear once its file arrives.
  static Stream<String> get additions => _additions.stream;

  /// Stores [bytes] as the preview of the original with [hash].
  static Future<void> putThumbnail(String hash, Uint8List bytes) async {
    await _storage.write(BlobKind.thumbnail, hash, bytes);
    _additions.add(hash);
  }

  /// The preview of the original with [hash], or null if none was made yet.
  static Future<Uint8List?> readThumbnail(String hash) =>
      _storage.read(BlobKind.thumbnail, hash);

  /// Whether a preview of the original with [hash] exists.
  static Future<bool> hasThumbnail(String hash) =>
      _storage.exists(BlobKind.thumbnail, hash);

  /// The SHA-256 of [bytes] as a lowercase hex string.
  static String hashBytes(Uint8List bytes) => sha256.convert(bytes).toString();

  /// Stores [bytes] and returns their content hash.
  ///
  /// Idempotent: if a blob with the same hash already exists it is left
  /// untouched and its hash is returned, so re-storing the same image is a
  /// no-op.
  static Future<String> put(Uint8List bytes) async {
    final hash = hashBytes(bytes);
    if (!await exists(hash)) {
      await _storage.write(BlobKind.original, hash, bytes);
      _additions.add(hash);
    }
    return hash;
  }

  /// The file of the blob for [hash], or null if it is not stored locally.
  ///
  /// Only the file-based backups of the apps need this; it is always null in
  /// the browser. Everything else uses [readBytes].
  static Future<File?> get(String hash) => _storage.file(hash);

  /// The bytes of the blob for [hash], or null if it is not stored locally.
  static Future<Uint8List?> readBytes(String hash) =>
      _storage.read(BlobKind.original, hash);

  /// Whether the blob for [hash] is stored locally.
  static Future<bool> exists(String hash) =>
      _storage.exists(BlobKind.original, hash);

  /// The hashes of all locally stored blobs.
  static Future<Set<String>> list() async =>
      (await _storage.list(BlobKind.original)).keys.toSet();

  /// Deletes the blob for [hash] and its preview.
  static Future<void> delete(String hash) async {
    for (final kind in BlobKind.values) {
      await _storage.delete(kind, hash);
    }
  }

  /// Deletes stored blobs whose hash is not in [referenced].
  ///
  /// A [grace] window protects freshly written blobs whose referencing
  /// database row may not exist yet (e.g. a capture mid-flight). Returns the
  /// number of blobs deleted.
  static Future<int> gc(
    Set<String> referenced, {
    Duration grace = const Duration(hours: 24),
  }) async {
    final now = DateTime.now();
    var deleted = 0;
    final originals = await _storage.list(BlobKind.original);
    for (final MapEntry(key: hash, value: written) in originals.entries) {
      if (referenced.contains(hash)) continue;
      if (now.difference(written) < grace) continue;
      await _storage.delete(BlobKind.original, hash);
      deleted++;
    }
    // A preview goes with its original; it is not counted, being derived.
    // A synced device may hold only the preview of a referenced photo and
    // fetch the original when it is opened (B-22), so that one stays.
    for (final hash in (await _storage.list(BlobKind.thumbnail)).keys) {
      if (referenced.contains(hash) || await exists(hash)) continue;
      await _storage.delete(BlobKind.thumbnail, hash);
    }
    return deleted;
  }
}
