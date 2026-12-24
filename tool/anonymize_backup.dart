/// Anonymises an app backup so it can be checked in as test data.
///
/// Names, contact details, ring numbers, free text and photos are replaced;
/// tables, ids, links between records, dates and numbers stay, so the backup
/// still exercises migrations and restores like the original.
///
/// ```sh
/// dart run tool/anonymize_backup.dart in.bbb.zip out.bbb.zip
/// ```
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:image/image.dart' as img;
import 'package:sqlite3/sqlite3.dart';

const _manifestEntry = 'manifest.json';
const _databaseEntry = 'db/birdbreeder.sqlite';
const _imagePrefix = 'images/';

Future<void> main(List<String> arguments) async {
  if (arguments.length != 2) {
    stderr.writeln('usage: dart run tool/anonymize_backup.dart IN OUT');
    exitCode = 64;
    return;
  }
  final input = File(arguments[0]).readAsBytesSync();
  final output = anonymizeBackup(input, workDirectory: Directory.systemTemp);
  File(arguments[1]).writeAsBytesSync(output);
  stdout.writeln('wrote ${arguments[1]} (${output.length} bytes)');
}

/// Returns an anonymised copy of the backup [bundle] (`.bbb.zip`).
///
/// [workDirectory] holds the database briefly while it is rewritten.
/// Throws a [FormatException] when [bundle] holds no database.
Uint8List anonymizeBackup(
  List<int> bundle, {
  required Directory workDirectory,
}) {
  final archive = ZipDecoder().decodeBytes(bundle);
  final databaseFile = archive.findFile(_databaseEntry);
  if (databaseFile == null) {
    throw const FormatException('backup has no database');
  }
  final manifest = archive.findFile(_manifestEntry) == null
      ? <String, dynamic>{'format': 1}
      : jsonDecode(
          utf8.decode(archive.findFile(_manifestEntry)!.content as List<int>),
        ) as Map<String, dynamic>;

  final temp = workDirectory.createTempSync('anonymize');
  try {
    final file = File('${temp.path}/db.sqlite')
      ..writeAsBytesSync(databaseFile.content as List<int>);
    final database = sqlite3.open(file.path);
    final Map<String, Uint8List> images;
    try {
      database.execute('PRAGMA secure_delete = ON');
      _Anonymizer(database).run();
      images = _replaceImages(database);
      // Rewrites every page, so no replaced text survives in free pages.
      database.execute('VACUUM');
    } finally {
      database.dispose();
    }

    final hashes = images.keys.toList()..sort();
    final newManifest = {
      ...manifest,
      'hasImages': hashes.isNotEmpty,
      'imageHashes': hashes,
      'imageMode': hashes.isEmpty ? 'none' : 'embedded',
    };
    final out = Archive();
    final manifestBytes = utf8.encode(jsonEncode(newManifest));
    out.addFile(
      ArchiveFile(_manifestEntry, manifestBytes.length, manifestBytes),
    );
    final databaseBytes = file.readAsBytesSync();
    out.addFile(
      ArchiveFile(_databaseEntry, databaseBytes.length, databaseBytes),
    );
    for (final hash in hashes) {
      final bytes = images[hash]!;
      out.addFile(ArchiveFile('$_imagePrefix$hash', bytes.length, bytes));
    }
    return Uint8List.fromList(ZipEncoder().encode(out)!);
  } finally {
    temp.deleteSync(recursive: true);
  }
}

/// Swaps every referenced photo for a small placeholder and returns the
/// placeholders by their new hash.
Map<String, Uint8List> _replaceImages(Database database) {
  if (!_hasColumn(database, 'bird_images', 'hash')) return {};
  final contactPhotos = _hasColumn(database, 'contacts', 'photo_hash');
  final old = database
      .select(
        'SELECT hash FROM bird_images '
        "${contactPhotos ? 'UNION SELECT photo_hash FROM contacts '
            'WHERE photo_hash IS NOT NULL ' : ''}"
        'ORDER BY hash',
      )
      .map((row) => row['hash'] as String)
      .toList();
  final images = <String, Uint8List>{};
  final update = database.prepare(
    'UPDATE bird_images SET hash = ? WHERE hash = ?',
  );
  try {
    for (final (i, hash) in old.indexed) {
      final picture = img.Image(width: 8, height: 8)
        ..clear(img.ColorRgb8(i % 256, (i ~/ 256) % 256, 200));
      final bytes = Uint8List.fromList(img.encodePng(picture));
      final newHash = sha256.convert(bytes).toString();
      images[newHash] = bytes;
      update.execute([newHash, hash]);
      if (contactPhotos) {
        database.execute(
          'UPDATE contacts SET photo_hash = ? WHERE photo_hash = ?',
          [newHash, hash],
        );
      }
    }
  } finally {
    update.dispose();
  }
  return images;
}

bool _hasColumn(Database database, String table, String column) => database
    .select('PRAGMA table_info("$table")')
    .any((row) => row['name'] == column);

class _Anonymizer {
  _Anonymizer(this._database);

  final Database _database;

  void run() {
    _contacts();
    _ringNumbers();
    for (final table in [
      'birds',
      'breeding_pairs',
      'broods',
      'eggs',
      'finances',
      'finance_categories',
      'species',
      'cages',
      'bird_colors',
      'health_records',
    ]) {
      _replace(table, 'notes', "'Notiz'");
    }
    _replace('birds', 'death_cause', "'Ursache'");
    _replace('birds', 'origin_breeder', "'Züchter ' || rowid");
    _replace('finances', 'title', "'Buchung ' || rowid");
    _replace('cages', 'description', "'Beschreibung'");
    _replace('cages', 'location', "'Ort'");
    _replace('health_records', 'dose', "'Dosis'");
    _replace('species', 'image_url', 'NULL');
    for (final column in [
      'address_override',
      'title_template',
      'subtitle_template',
      'footer_template',
    ]) {
      _replace('pdf_header_profiles', column, "'Text'");
    }
    _replace('pdf_header_profiles', 'logo_hash', 'NULL');
    for (final table in [
      'birds',
      'breeding_pairs',
      'broods',
      'contacts',
      'species',
      'cages',
      'bird_colors',
    ]) {
      _replace(table, 'user', "'user'");
    }
  }

  void _replace(String table, String column, String value) {
    if (!_hasColumn(_database, table, column)) return;
    _database.execute(
      'UPDATE "$table" SET "$column" = $value WHERE "$column" IS NOT NULL',
    );
  }

  void _contacts() {
    const fields = {
      'first_name': "'Vorname ' || rowid",
      'last_name': "'Nachname ' || rowid",
      'number': "'ZN-' || rowid",
      'phone': "'0000 ' || rowid",
      'cell_phone_number': "'0000 ' || rowid",
      'email': "'kontakt' || rowid || '@example.com'",
      'address': "'Beispielweg ' || rowid",
      'city': "'Beispielstadt'",
      'postal_code': "'00000'",
      'website': "'https://example.com'",
    };
    for (final MapEntry(:key, :value) in fields.entries) {
      _replace('contacts', key, value);
    }
  }

  /// Ring numbers carry the breeder's number, so each distinct one gets a
  /// neutral replacement, the same in birds and eggs.
  void _ringNumbers() {
    final tables = [
      for (final table in ['birds', 'eggs'])
        if (_hasColumn(_database, table, 'ringnumber')) table,
    ];
    final rings = <String>{
      for (final table in tables)
        for (final row in _database.select(
          'SELECT ringnumber FROM "$table" WHERE ringnumber IS NOT NULL',
        ))
          row['ringnumber'] as String,
    }.toList()
      ..sort();
    for (final table in tables) {
      final update = _database.prepare(
        'UPDATE "$table" SET ringnumber = ? WHERE ringnumber = ?',
      );
      try {
        for (final (i, ring) in rings.indexed) {
          update.execute(['RING-${(i + 1).toString().padLeft(5, '0')}', ring]);
        }
      } finally {
        update.dispose();
      }
    }
  }
}
