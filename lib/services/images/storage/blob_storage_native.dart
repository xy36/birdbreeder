import 'dart:io';
import 'dart:typed_data';

import 'package:birdbreeder/services/images/storage/blob_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// The storage of the native apps: files in the documents folder.
BlobStorage createBlobStorage() => const FileBlobStorage();

/// Keeps originals in `<docs>/images/<hash>` and previews in
/// `<docs>/images/thumbs/<hash>`, the layout older versions already use.
class FileBlobStorage implements BlobStorage {
  /// Creates the storage.
  const FileBlobStorage();

  static const _dirName = 'images';
  static const _thumbnailDirName = 'thumbs';

  Future<Directory> _dir(BlobKind kind) async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(
      switch (kind) {
        BlobKind.original => p.join(docs.path, _dirName),
        BlobKind.thumbnail => p.join(docs.path, _dirName, _thumbnailDirName),
      },
    );
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<File> _fileFor(BlobKind kind, String hash) async =>
      File(p.join((await _dir(kind)).path, hash));

  @override
  Future<Uint8List?> read(BlobKind kind, String hash) async {
    final file = await _fileFor(kind, hash);
    return file.existsSync() ? file.readAsBytes() : null;
  }

  @override
  Future<void> write(BlobKind kind, String hash, Uint8List bytes) async {
    final file = await _fileFor(kind, hash);
    await file.writeAsBytes(bytes, flush: true);
  }

  @override
  Future<bool> exists(BlobKind kind, String hash) async =>
      (await _fileFor(kind, hash)).existsSync();

  @override
  Future<void> delete(BlobKind kind, String hash) async {
    final file = await _fileFor(kind, hash);
    if (file.existsSync()) {
      await file.delete();
    }
  }

  @override
  Future<Map<String, DateTime>> list(BlobKind kind) async {
    final dir = await _dir(kind);
    return {
      for (final file in dir.listSync().whereType<File>())
        p.basename(file.path): file.lastModifiedSync(),
    };
  }

  @override
  Future<File?> file(String hash) async {
    final file = await _fileFor(BlobKind.original, hash);
    return file.existsSync() ? file : null;
  }
}
