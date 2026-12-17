import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:birdbreeder/shared/utils/zip_reader.dart';
import 'package:flutter_test/flutter_test.dart';

/// The browser decodes zips without the platform zlib; it must read what the
/// native decoder reads.
void main() {
  test('compressed and stored entries read like the native decoder', () {
    final text = utf8.encode('Wellensittich ' * 500);
    final photo = Uint8List.fromList(List.generate(3000, (i) => i % 251));
    final archive = Archive()
      ..addFile(ArchiveFile('manifest.json', text.length, text))
      ..addFile(ArchiveFile.noCompress('images/abc', photo.length, photo));
    final bytes = ZipEncoder().encode(archive)!;

    final dart = decodeZipInDart(bytes);
    final native = ZipDecoder().decodeBytes(bytes);

    expect(dart.files.map((f) => f.name), native.files.map((f) => f.name));
    expect(dart.findFile('manifest.json')!.content, text);
    expect(dart.findFile('images/abc')!.content, photo);
  });

  test('a file that is no zip is refused', () {
    expect(
      () => decodeZipInDart(utf8.encode('no zip at all')),
      throwsA(isA<Object>()),
    );
  });
}
