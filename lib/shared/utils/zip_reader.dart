import 'package:archive/archive.dart';
import 'package:flutter/foundation.dart';

/// Decodes the zip [bytes] on every platform the app runs on.
///
/// archive 3.6 inflates through the platform's zlib, and the WebAssembly web
/// build has none: it throws "inflateBuffer requires html or io" on the first
/// compressed entry. In the browser this reads the zip directory itself and
/// inflates each entry with the package's Dart implementation; the apps keep
/// the faster native zlib.
///
/// Throws like `ZipDecoder.decodeBytes` on bytes that are no zip file.
Archive decodeZip(List<int> bytes) =>
    kIsWeb ? decodeZipInDart(bytes) : ZipDecoder().decodeBytes(bytes);

/// Decodes the zip [bytes] without the platform's zlib.
///
/// Public for tests; the app calls [decodeZip].
@visibleForTesting
Archive decodeZipInDart(List<int> bytes) {
  final directory = ZipDirectory.read(InputStream(bytes));
  final archive = Archive();
  for (final header in directory.fileHeaders) {
    final zip = header.file;
    final raw = zip?.rawContent;
    if (zip == null || raw == null) continue;
    final content = zip.compressionMethod == ZipFile.zipCompressionDeflate
        ? Inflate.buffer(raw, zip.uncompressedSize).getBytes()
        : raw.toUint8List();
    archive.addFile(
      ArchiveFile(zip.filename, content.length, content)
        ..isFile = !zip.filename.endsWith('/'),
    );
  }
  return archive;
}
