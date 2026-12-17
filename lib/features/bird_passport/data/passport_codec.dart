import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/shared/utils/zip_reader.dart';
import 'package:crypto/crypto.dart';

/// Why a file could not be read as a passport.
enum PassportProblem {
  /// Not a zip file, or a zip without a manifest.
  notAPassport,

  /// Written by a newer app; the user should update.
  newerFormat,

  /// An entry does not match its checksum, or is not valid JSON.
  damaged,
}

/// Thrown when a file is not a readable passport.
class PassportFormatException implements Exception {
  /// Creates the exception for [problem].
  const PassportFormatException(this.problem, [this.detail]);

  /// What is wrong with the file.
  final PassportProblem problem;

  /// Developer-facing detail, for logs.
  final String? detail;

  @override
  String toString() => 'PassportFormatException($problem, $detail)';
}

/// Writes and reads passport files (`.bbpass.zip`).
///
/// Layout: `manifest.json`, `bird.json`, `ancestors.json`,
/// `images/<sha256>.jpg` and `thumbs/<sha256>.jpg`. The manifest holds the
/// SHA-256 of both JSON entries; photos are named by their own hash.
abstract final class PassportCodec {
  static const _manifest = 'manifest.json';
  static const _bird = 'bird.json';
  static const _ancestors = 'ancestors.json';
  static const _images = 'images/';
  static const _thumbs = 'thumbs/';

  /// The passport as zip bytes.
  static Uint8List encode(BirdPassport passport) {
    final bird = _json(passport.bird.toJson());
    final ancestors = _json([
      for (final ancestor in passport.ancestors) ancestor.toJson(),
    ]);
    final manifest = passport.manifest.copyWith(
      checksums: {_bird: _sha(bird), _ancestors: _sha(ancestors)},
    );
    final archive = Archive()
      ..addFile(_entry(_manifest, _json(manifest.toJson())))
      ..addFile(_entry(_bird, bird))
      ..addFile(_entry(_ancestors, ancestors));
    passport.images.forEach(
      (hash, bytes) => archive.addFile(_entry('$_images$hash.jpg', bytes)),
    );
    passport.thumbnails.forEach(
      (hash, bytes) => archive.addFile(_entry('$_thumbs$hash.jpg', bytes)),
    );
    final zip = ZipEncoder().encode(archive);
    if (zip == null) {
      throw const PassportFormatException(PassportProblem.damaged, 'encode');
    }
    return Uint8List.fromList(zip);
  }

  /// Reads a passport from zip [bytes].
  ///
  /// Throws [PassportFormatException] for anything that is not a complete,
  /// undamaged passport this app can read. Photos whose content does not
  /// match their name are left out rather than failing the whole import.
  static BirdPassport decode(List<int> bytes) {
    final archive = _archive(bytes);
    final rawManifest = _map(
      _read(archive, _manifest, PassportProblem.notAPassport),
    );
    final manifest = _parse(() => PassportManifest.fromJson(rawManifest));
    if (manifest.format > passportFormatVersion) {
      throw PassportFormatException(
        PassportProblem.newerFormat,
        'format ${manifest.format}',
      );
    }
    final bird = _checked(archive, manifest, _bird);
    final ancestors = _checked(archive, manifest, _ancestors);
    return BirdPassport(
      manifest: manifest,
      bird: _parse(() => PassportBird.fromJson(_map(bird))),
      ancestors: _parse(
        () => [
          for (final item in jsonDecode(utf8.decode(ancestors)) as List)
            PassportBird.fromJson(item as Map<String, dynamic>),
        ],
      ),
      images: _photos(archive, _images),
      thumbnails: _photos(archive, _thumbs, verify: false),
    );
  }

  static Archive _archive(List<int> bytes) {
    try {
      return decodeZip(bytes);
    } on Object catch (e) {
      throw PassportFormatException(PassportProblem.notAPassport, '$e');
    }
  }

  static List<int> _read(
    Archive archive,
    String name,
    PassportProblem problem,
  ) {
    final file = archive.findFile(name);
    if (file == null) throw PassportFormatException(problem, 'missing $name');
    return file.content as List<int>;
  }

  static List<int> _checked(
    Archive archive,
    PassportManifest manifest,
    String name,
  ) {
    final bytes = _read(archive, name, PassportProblem.damaged);
    final expected = manifest.checksums[name];
    if (expected != null && expected != _sha(bytes)) {
      throw PassportFormatException(PassportProblem.damaged, 'checksum $name');
    }
    return bytes;
  }

  static Map<String, List<int>> _photos(
    Archive archive,
    String folder, {
    bool verify = true,
  }) {
    final photos = <String, List<int>>{};
    for (final file in archive.files) {
      if (!file.isFile || !file.name.startsWith(folder)) continue;
      final hash = file.name.substring(folder.length).split('.').first;
      final bytes = file.content as List<int>;
      if (verify && _sha(bytes) != hash) continue;
      photos[hash] = bytes;
    }
    return photos;
  }

  static T _parse<T>(T Function() read) {
    try {
      return read();
    } on Object catch (e) {
      throw PassportFormatException(PassportProblem.damaged, '$e');
    }
  }

  static Map<String, dynamic> _map(List<int> bytes) => _parse(
        () => jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>,
      );

  static List<int> _json(Object value) => utf8.encode(jsonEncode(value));

  static String _sha(List<int> bytes) => sha256.convert(bytes).toString();

  static ArchiveFile _entry(String name, List<int> bytes) =>
      ArchiveFile(name, bytes.length, bytes);
}
