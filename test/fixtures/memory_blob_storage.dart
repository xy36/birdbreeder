import 'dart:io';
import 'dart:typed_data';

import 'package:birdbreeder/services/images/storage/blob_storage.dart';

/// Image storage in memory, without files, like the browser's IndexedDB.
class MemoryBlobStorage implements BlobStorage {
  final _blobs = <BlobKind, Map<String, (Uint8List, DateTime)>>{
    for (final kind in BlobKind.values) kind: {},
  };

  /// The time the next write records.
  DateTime now = DateTime.now();

  @override
  Future<Uint8List?> read(BlobKind kind, String hash) async =>
      _blobs[kind]![hash]?.$1;

  @override
  Future<void> write(BlobKind kind, String hash, Uint8List bytes) async =>
      _blobs[kind]![hash] = (bytes, now);

  @override
  Future<bool> exists(BlobKind kind, String hash) async =>
      _blobs[kind]!.containsKey(hash);

  @override
  Future<void> delete(BlobKind kind, String hash) async =>
      _blobs[kind]!.remove(hash);

  @override
  Future<Map<String, DateTime>> list(BlobKind kind) async =>
      {for (final entry in _blobs[kind]!.entries) entry.key: entry.value.$2};

  @override
  Future<File?> file(String hash) async => null;
}
