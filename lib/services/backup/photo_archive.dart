import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:birdbreeder/features/export/domain/export_file_name.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/shared/utils/zip_reader.dart';
import 'package:intl/intl.dart';

/// One photo in a photo archive: its readable file name and content hash.
typedef PhotoEntry = ({String name, String hash});

/// The user's photos as plain image files, split into zip parts.
///
/// For people who want their photos, and for backups too large to carry
/// them: the data backup stays small and the photos come separately. The
/// files have readable names such as `DE-123-24-7_1.jpg`; importing them
/// needs no names, because the image store finds every photo by its content.
abstract final class PhotoArchive {
  /// How many bytes of photos one part holds at most, about 100 MB.
  ///
  /// A browser keeps a whole part in memory while making or reading it; at
  /// this size Safari on an iPhone copes.
  static const int partBytes = 100 * 1024 * 1024;

  static const _photoFolder = 'fotos';
  static const _logoFolder = 'logos';
  static const _contactFolder = 'kontakte';

  /// Every photo the database references, with a readable name each.
  ///
  /// Bird photos come first, by ring number and position; then contact
  /// photos and letterhead logos. A photo used twice is listed once.
  static Future<List<PhotoEntry>> entries(AppDatabase database) async {
    final rows = await database
        .customSelect(
          'SELECT bi.hash AS hash, b.ringnumber AS ring, b.id AS bird '
          'FROM bird_images bi LEFT JOIN birds b ON b.id = bi.bird '
          'WHERE bi.deleted IS NULL '
          'ORDER BY b.ringnumber, bi.bird, bi.position',
        )
        .get();
    final contacts = await database
        .customSelect(
          'SELECT photo_hash AS hash, '
          "TRIM(COALESCE(first_name, '') || ' ' || COALESCE(last_name, '')) "
          'AS name FROM contacts '
          'WHERE photo_hash IS NOT NULL AND deleted IS NULL ORDER BY name',
        )
        .get();
    final logos = await database
        .customSelect(
          'SELECT logo_hash AS hash, name FROM pdf_header_profiles '
          'WHERE logo_hash IS NOT NULL ORDER BY name',
        )
        .get();
    final seen = <String>{};
    final names = <String>{};
    final counts = <String, int>{};
    String unique(String name) {
      var candidate = name;
      for (var i = 2; !names.add(candidate); i++) {
        candidate = '${name}_$i';
      }
      return candidate;
    }

    return [
      for (final row in rows)
        if (seen.add(row.read<String>('hash')))
          (
            name: unique(
              _birdPhotoName(
                ring: row.read<String?>('ring'),
                bird: row.read<String?>('bird') ?? '',
                counts: counts,
              ),
            ),
            hash: row.read<String>('hash'),
          ),
      for (final row in contacts)
        if (seen.add(row.read<String>('hash')))
          (
            name: unique(
              '$_contactFolder/${ExportFileName.sanitize(
                row.read<String>('name'),
                fallback: 'kontakt',
              )}',
            ),
            hash: row.read<String>('hash'),
          ),
      for (final row in logos)
        if (seen.add(row.read<String>('hash')))
          (
            name: unique(
              '$_logoFolder/${ExportFileName.sanitize(
                row.read<String>('name'),
                fallback: 'logo',
              )}',
            ),
            hash: row.read<String>('hash'),
          ),
    ];
  }

  static String _birdPhotoName({
    required String? ring,
    required String bird,
    required Map<String, int> counts,
  }) {
    final fallback = 'vogel-${bird.length > 8 ? bird.substring(0, 8) : bird}';
    final base = ExportFileName.sanitize(ring ?? '', fallback: fallback);
    final number = counts.update(bird, (n) => n + 1, ifAbsent: () => 1);
    return '$_photoFolder/${base}_$number';
  }

  /// Packs the photos of [entries] that are on this device into zip parts.
  ///
  /// A part closes once the next photo would take it past [maxBytes]; a
  /// single larger photo gets a part of its own. Each file carries the
  /// extension its bytes call for. Photos not on this device are skipped.
  static Stream<Uint8List> parts(
    List<PhotoEntry> entries, {
    int maxBytes = partBytes,
  }) async* {
    var archive = Archive();
    var size = 0;
    for (final entry in entries) {
      final bytes = await ImageStore.readBytes(entry.hash);
      if (bytes == null) continue;
      if (size > 0 && size + bytes.length > maxBytes) {
        yield _encode(archive);
        archive = Archive();
        size = 0;
      }
      final name = '${entry.name}.${extensionOf(bytes)}';
      archive.addFile(ArchiveFile.noCompress(name, bytes.length, bytes));
      size += bytes.length;
    }
    if (archive.isNotEmpty) yield _encode(archive);
  }

  // Photos are compressed already; storing them saves the work.
  static Uint8List _encode(Archive archive) =>
      Uint8List.fromList(ZipEncoder().encode(archive, level: 0)!);

  /// The file name of photo part [number], e.g. `birdbreeder-fotos-…-1.zip`.
  static String partName(DateTime at, int number) =>
      'birdbreeder-fotos-${_timestamp.format(at)}-$number.zip';

  static final _timestamp = DateFormat('yyyy-MM-dd_HH-mm');

  /// Puts every image in the zip [bytes] into the image store.
  ///
  /// Returns how many images it held. Accepts photo parts and backups with
  /// photos alike; anything that is no image is skipped.
  ///
  /// Throws a [FormatException] if [bytes] are no zip file.
  static Future<int> importArchive(List<int> bytes) async {
    final Archive archive;
    try {
      archive = decodeZip(bytes);
    } on Object {
      throw const FormatException('The file is no zip archive.');
    }
    var count = 0;
    for (final file in archive) {
      if (!file.isFile) continue;
      final content = Uint8List.fromList(file.content as List<int>);
      if (_formatOf(content) == null) continue;
      await ImageStore.put(content);
      count++;
    }
    return count;
  }

  /// The file extension for the image [bytes]; `bin` if unknown.
  static String extensionOf(Uint8List bytes) => _formatOf(bytes) ?? 'bin';

  static String? _formatOf(Uint8List bytes) {
    bool startsWith(List<int> magic, [int offset = 0]) =>
        bytes.length >= offset + magic.length &&
        [
          for (var i = 0; i < magic.length; i++) bytes[offset + i] == magic[i],
        ].every((same) => same);

    if (startsWith([0xFF, 0xD8, 0xFF])) return 'jpg';
    if (startsWith([0x89, 0x50, 0x4E, 0x47])) return 'png';
    if (startsWith([0x47, 0x49, 0x46, 0x38])) return 'gif';
    if (startsWith([0x52, 0x49, 0x46, 0x46]) &&
        startsWith([0x57, 0x45, 0x42, 0x50], 8)) {
      return 'webp';
    }
    if (startsWith([0x66, 0x74, 0x79, 0x70], 4)) return 'heic';
    return null;
  }
}
