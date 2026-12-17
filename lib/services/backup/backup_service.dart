import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive_io.dart';
import 'package:birdbreeder/services/backup/models/backup_manifest.dart';
import 'package:birdbreeder/services/backup/photo_archive.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/images/image_reference_resolver.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/shared/utils/zip_reader.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// How often an automatic backup snapshot is created on app launch.
///
/// There is no background scheduler — the check runs at startup, so a snapshot
/// is created at most once per interval, the next time the app is opened.
enum AutoBackupInterval {
  everyLaunch(Duration.zero),
  daily(Duration(days: 1)),
  weekly(Duration(days: 7)),
  off(null);

  const AutoBackupInterval(this.minAge);

  /// Minimum age of the latest snapshot before a new one is due. `null` for
  /// [off] (auto snapshots disabled).
  final Duration? minAge;

  static AutoBackupInterval fromName(String? name) =>
      AutoBackupInterval.values.firstWhere(
        (i) => i.name == name,
        orElse: () => AutoBackupInterval.daily,
      );
}

class BackupService {
  static const _dbFileName = 'birdbreeder.sqlite';
  static const _backupDirName = 'backups';
  static const _filePrefix = 'birdbreeder-';

  static const _bundleExt = '.bbb.zip';
  static const _legacyExt = '.sqlite';

  static const _manifestEntry = 'manifest.json';
  static const _dbEntry = 'db/$_dbFileName';

  static const _imagesEntryPrefix = 'images/';

  /// Bump when bundle structure changes in an incompatible way.
  ///
  /// v2 adds `imageHashes` + `imageMode` to the manifest and an optional
  /// embedded `images/<hash>` directory. v1 bundles (no such keys) still
  /// restore unchanged via the tolerant [BackupManifest.fromJson] defaults.
  ///
  /// v3 records the database schema. It was raised with schema 9 so that
  /// apps that only know v2 (such as v1.13) refuse a database they could not
  /// open instead of overwriting their own with it.
  static const int currentFormatVersion = 3;

  static const int keepDaily = 7;
  static const int keepWeekly = 4;

  static const _prefsLastExternalKey = 'backup_last_external_at';
  static const _prefsSnoozeUntilKey = 'backup_reminder_snooze_until';
  static const _prefsAutoIntervalKey = 'backup_auto_interval';
  static const _prefsInstalledAtKey = 'backup_installed_at';
  static const Duration reminderThreshold = Duration(days: 7);
  static const Duration snoozeDuration = Duration(days: 3);

  /// How long a fresh installation is left alone before the external-backup
  /// reminder may appear.
  ///
  /// Deliberately a separate constant from [reminderThreshold] even though the
  /// values match: "how old is this installation" and "how stale is the last
  /// backup" are different questions that will want different tuning.
  static const Duration graceAfterInstall = Duration(days: 7);

  static Future<Directory> _backupDir() async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, _backupDirName));
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  static Future<File> _dbFile() async {
    final docs = await getApplicationDocumentsDirectory();
    return File(p.join(docs.path, _dbFileName));
  }

  static String _timestamp(DateTime dt) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${dt.year}-${two(dt.month)}-${two(dt.day)}_'
        '${two(dt.hour)}-${two(dt.minute)}';
  }

  /// Folds the WAL into the main DB file so a copy is consistent.
  static Future<void> _checkpointWal() async {
    if (!s1.isRegistered<AppDatabase>()) return;
    try {
      await s1
          .get<AppDatabase>()
          .customStatement('PRAGMA wal_checkpoint(FULL)');
    } on Object catch (e) {
      s1
          .get<LoggingService>()
          .logger
          .w('WAL checkpoint failed (continuing): $e');
    }
  }

  /// Create snapshot bundle of current SQLite DB. Returns the new file.
  static Future<File> createSnapshot() async {
    final logger = s1.get<LoggingService>().logger;
    final src = await _dbFile();
    if (!src.existsSync()) {
      throw StateError('Database file not found at ${src.path}');
    }

    await _checkpointWal();

    final dir = await _backupDir();
    final target = File(
      p.join(dir.path, '$_filePrefix${_timestamp(DateTime.now())}$_bundleExt'),
    );

    await _writeBundle(dbFile: src, target: target);
    logger.i('Backup bundle created: ${target.path}');
    return target;
  }

  /// Creates a self-contained export bundle with all photos embedded.
  ///
  /// Unlike [createSnapshot] the blobs are packed into the zip, so the file
  /// restores completely on a device without access to the cloud folder
  /// (device migration, sharing). Written to the temp directory — not to
  /// `backups/` — so large bundles never enter the rotation. The caller is
  /// responsible for deleting the returned file after use.
  static Future<File> createExportBundle() async {
    final logger = s1.get<LoggingService>().logger;
    final src = await _dbFile();
    if (!src.existsSync()) {
      throw StateError('Database file not found at ${src.path}');
    }

    await _checkpointWal();

    final tmp = await getTemporaryDirectory();
    final target = File(
      p.join(tmp.path, '$_filePrefix${_timestamp(DateTime.now())}$_bundleExt'),
    );

    await _writeBundle(dbFile: src, target: target, embedImages: true);
    logger.i('Export bundle created: ${target.path}');
    return target;
  }

  /// Writes a bundle containing the manifest and DB.
  ///
  /// By default the bundle is **image-free**: it only records the referenced
  /// image hashes in the manifest, and the blobs are resolved elsewhere (the
  /// device's [ImageStore] or the cloud folder). This keeps every snapshot
  /// small instead of duplicating all images into each file.
  ///
  /// Pass [embedImages] to build a self-contained bundle that carries the blobs
  /// under `images/<hash>` — used when exporting/sharing to another device.
  static Future<void> _writeBundle({
    required File dbFile,
    required File target,
    bool embedImages = false,
  }) async {
    final hashes = (await ImageReferenceResolver.referencedHashes()).toList();
    final hasImages = hashes.isNotEmpty;
    final mode = !hasImages
        ? ImageMode.none
        : embedImages
            ? ImageMode.embedded
            : ImageMode.external;

    final manifest = BackupManifest(
      format: currentFormatVersion,
      createdAt: DateTime.now().toUtc(),
      hasImages: hasImages,
      imageHashes: hashes,
      imageMode: mode,
      schemaVersion: AppDatabase.latestSchemaVersion,
    );

    final encoder = ZipFileEncoder()..create(target.path);
    try {
      final manifestBytes = utf8.encode(jsonEncode(manifest.toJson()));
      encoder.addArchiveFile(
        ArchiveFile(_manifestEntry, manifestBytes.length, manifestBytes),
      );
      // Stream DB into zip to avoid loading the whole file into memory.
      await encoder.addFile(dbFile, _dbEntry);

      if (mode == ImageMode.embedded) {
        for (final hash in hashes) {
          final blob = await ImageStore.get(hash);
          if (blob != null) {
            await encoder.addFile(blob, '$_imagesEntryPrefix$hash');
          }
        }
      }
    } finally {
      await encoder.close();
    }
  }

  /// List snapshots, newest first. Includes legacy .sqlite snapshots.
  static Future<List<File>> listSnapshots() async {
    final dir = await _backupDir();
    final files = dir
        .listSync()
        .whereType<File>()
        .where(_isSnapshotFile)
        .toList()
      ..sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));
    return files;
  }

  static bool _isSnapshotFile(File f) {
    final name = p.basename(f.path);
    if (!name.startsWith(_filePrefix)) return false;
    final lower = name.toLowerCase();
    return lower.endsWith(_bundleExt) || lower.endsWith(_legacyExt);
  }

  static Future<File?> latestSnapshot() async {
    final list = await listSnapshots();
    return list.isEmpty ? null : list.first;
  }

  /// Keep [keepDaily] newest daily snapshots + [keepWeekly] weekly snapshots
  /// (one per ISO week, oldest weeks dropped). Delete the rest.
  static Future<void> rotateSnapshots() async {
    final logger = s1.get<LoggingService>().logger;
    final all = await listSnapshots();
    if (all.isEmpty) return;

    final keep = <String>{};

    final seenDays = <String>{};
    for (final f in all) {
      final d = f.lastModifiedSync();
      final dayKey = '${d.year}-${d.month}-${d.day}';
      if (seenDays.add(dayKey)) {
        keep.add(f.path);
        if (seenDays.length >= keepDaily) break;
      }
    }

    final seenWeeks = <String>{};
    for (final f in all) {
      if (keep.contains(f.path)) continue;
      final d = f.lastModifiedSync();
      final weekKey = '${d.year}-W${_isoWeek(d)}';
      if (seenWeeks.add(weekKey)) {
        keep.add(f.path);
        if (seenWeeks.length >= keepWeekly) break;
      }
    }

    for (final f in all) {
      if (!keep.contains(f.path)) {
        try {
          await f.delete();
          logger.d('Rotated out: ${f.path}');
        } on Object catch (e) {
          logger.w('Failed to delete ${f.path}: $e');
        }
      }
    }
  }

  static int _isoWeek(DateTime date) {
    final thursday = date.add(Duration(days: 4 - date.weekday));
    final firstThursday = DateTime(thursday.year, 1, 4);
    final diff = thursday.difference(firstThursday).inDays;
    return 1 + (diff / 7).floor();
  }

  static Future<void> shareSnapshot(File file) async {
    final isBundle = file.path.toLowerCase().endsWith(_bundleExt);
    await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile(
            file.path,
            mimeType: isBundle ? 'application/zip' : 'application/vnd.sqlite3',
          ),
        ],
        subject: 'BirdBreeder Backup',
        text: 'BirdBreeder Backup vom ${_timestamp(file.lastModifiedSync())}',
      ),
    );
    await markSharedExternally();
  }

  static Future<void> markSharedExternally() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _prefsLastExternalKey,
      DateTime.now().toUtc().toIso8601String(),
    );
    await prefs.remove(_prefsSnoozeUntilKey);
  }

  static Future<void> snoozeReminder() async {
    final prefs = await SharedPreferences.getInstance();
    final until = DateTime.now().toUtc().add(snoozeDuration);
    await prefs.setString(_prefsSnoozeUntilKey, until.toIso8601String());
  }

  static Future<DateTime?> lastExternalShare() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsLastExternalKey);
    if (raw == null) return null;
    return DateTime.tryParse(raw);
  }

  static Future<int?> daysSinceLastExternal() async {
    final last = await lastExternalShare();
    if (last == null) return null;
    return DateTime.now().toUtc().difference(last).inDays;
  }

  /// When this installation first ran, persisted on first call.
  ///
  /// Existing installations updating into this feature have no stored value.
  /// Rather than treating them as brand new — which would mute the reminder for
  /// everyone for a full [graceAfterInstall] window, including the people it
  /// exists for — the value is backdated to the oldest snapshot on disk. An
  /// installation with backup history is demonstrably not new. Only a genuinely
  /// fresh install, which has no snapshots, falls back to "now".
  static Future<DateTime> installedAt() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsInstalledAtKey);
    final stored = raw == null ? null : DateTime.tryParse(raw);
    if (stored != null) return stored;

    final snapshots = await listSnapshots();
    final resolved = snapshots.isEmpty
        ? DateTime.now().toUtc()
        : snapshots.last.lastModifiedSync().toUtc();

    await prefs.setString(_prefsInstalledAtKey, resolved.toIso8601String());
    return resolved;
  }

  /// Whether the database holds at least one bird.
  ///
  /// Returns false when the database isn't registered yet, which keeps the
  /// reminder quiet during early startup rather than guessing.
  static Future<bool> hasBirds() async {
    if (!s1.isRegistered<AppDatabase>()) return false;
    final db = s1.get<AppDatabase>();
    final rows = await db
        .customSelect('SELECT EXISTS(SELECT 1 FROM birds) AS present')
        .get();
    return rows.isNotEmpty && rows.first.read<int>('present') == 1;
  }

  static Future<bool> shouldShowReminder() async {
    final prefs = await SharedPreferences.getInstance();

    final snoozeRaw = prefs.getString(_prefsSnoozeUntilKey);
    if (snoozeRaw != null) {
      final until = DateTime.tryParse(snoozeRaw);
      if (until != null && DateTime.now().toUtc().isBefore(until)) {
        return false;
      }
    }

    // Nothing worth backing up yet. Without this the first launch after a
    // fresh install already qualifies: startup writes an auto-snapshot, so the
    // snapshot check below passes while the database is still empty.
    if (!await hasBirds()) return false;

    // A fresh installation has never had the chance to back anything up;
    // nagging on day one reads as a broken app rather than as advice.
    final age = DateTime.now().toUtc().difference(await installedAt());
    if (age < graceAfterInstall) return false;

    final snapshots = await listSnapshots();
    if (snapshots.isEmpty) return false;

    final last = await lastExternalShare();
    if (last == null) return true;
    return DateTime.now().toUtc().difference(last) > reminderThreshold;
  }

  /// Lets user pick a backup file. Returns the picked file or null.
  /// No filename check: cloud storages (Drive, iCloud) frequently rename
  /// shared files and strip the extension. The actual format is detected
  /// by content (magic bytes) in [overwriteDatabase].
  static Future<File?> pickRestoreFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result == null || result.files.isEmpty) return null;
    final path = result.files.single.path;
    if (path == null) return null;
    return File(path);
  }

  /// ZIP local file header: 50 4B 03 04 ("PK\x03\x04").
  static bool _isZipBytes(List<int> b) =>
      b.length >= 4 &&
      b[0] == 0x50 &&
      b[1] == 0x4B &&
      b[2] == 0x03 &&
      b[3] == 0x04;

  /// SQLite file header: "SQLite format 3 " (16 bytes).
  static bool _isSqliteBytes(List<int> b) {
    const header = 'SQLite format 3';
    if (b.length < header.length) return false;
    for (var i = 0; i < header.length; i++) {
      if (b[i] != header.codeUnitAt(i)) return false;
    }
    return true;
  }

  /// Refuses database bytes this app cannot open (B-19a).
  ///
  /// Backups up to format 2 and raw SQLite files name no schema version, so
  /// the database header is read instead: SQLite keeps the schema version
  /// Drift writes in its `user_version` field at byte 60. Without this, a
  /// backup from a newer app would replace the live database with one this
  /// app cannot open.
  static void _checkDatabase(List<int> bytes) {
    if (!_isSqliteBytes(bytes) || bytes.length < 64) {
      throw const FormatException('Das Backup ist beschädigt.');
    }
    final schema =
        (bytes[60] << 24) | (bytes[61] << 16) | (bytes[62] << 8) | bytes[63];
    if (schema > AppDatabase.latestSchemaVersion) {
      throw FormatException(
        'Datenbank-Schema $schema wird nicht unterstützt. '
        'Bitte App aktualisieren.',
      );
    }
  }

  /// Checks that [source] is a restorable backup without touching the live
  /// database.
  ///
  /// Throws a [FormatException] for every file [overwriteDatabase] would
  /// reject, so a restore can stop before it closes the running database.
  static Future<void> validateBackup(File source) async {
    _decodeBackup(await source.readAsBytes());
  }

  /// The name of a new backup file, e.g. `birdbreeder-<timestamp>.bbb.zip`.
  static String bundleFileName(DateTime at) =>
      '$_filePrefix${_timestamp(at)}$_bundleExt';

  /// A bundle of the SQLite file [database] with its photos, for the browser.
  ///
  /// The browser has no snapshots or cloud folder to keep photos beside the
  /// file, so the downloaded backup carries them, like an export does. A
  /// referenced photo that is not in this browser, such as a synced one of
  /// which only the preview came down yet, stays listed and is left out.
  ///
  /// Photos past [PhotoArchive.partBytes] in all would make the file too
  /// large for a phone's browser; then the bundle lists them as external and
  /// `photosIncluded` is false, and the photos go separately as a
  /// [PhotoArchive].
  static Future<({Uint8List bytes, bool photosIncluded})> bundleBytes(
    List<int> database,
  ) async {
    final hashes = (await ImageReferenceResolver.referencedHashes()).toList();
    final photos = await _photosWithin(hashes, PhotoArchive.partBytes);
    final manifest = BackupManifest(
      format: currentFormatVersion,
      createdAt: DateTime.now().toUtc(),
      hasImages: hashes.isNotEmpty,
      imageHashes: hashes,
      imageMode: hashes.isEmpty
          ? ImageMode.none
          : photos == null
              ? ImageMode.external
              : ImageMode.embedded,
      schemaVersion: AppDatabase.latestSchemaVersion,
    );
    final manifestBytes = utf8.encode(jsonEncode(manifest.toJson()));
    final archive = Archive()
      ..addFile(
        ArchiveFile(_manifestEntry, manifestBytes.length, manifestBytes),
      )
      ..addFile(ArchiveFile(_dbEntry, database.length, database));
    for (final (:hash, :bytes) in photos ?? const <_PhotoBlob>[]) {
      archive.addFile(
        ArchiveFile.noCompress('$_imagesEntryPrefix$hash', bytes.length, bytes),
      );
    }
    return (
      bytes: Uint8List.fromList(ZipEncoder().encode(archive)!),
      photosIncluded: photos != null,
    );
  }

  /// The local photos of [hashes], or null once they pass [maxBytes].
  static Future<List<_PhotoBlob>?> _photosWithin(
    List<String> hashes,
    int maxBytes,
  ) async {
    final photos = <_PhotoBlob>[];
    var size = 0;
    for (final hash in hashes) {
      final bytes = await ImageStore.readBytes(hash);
      if (bytes == null) continue;
      size += bytes.length;
      if (size > maxBytes) return null;
      photos.add((hash: hash, bytes: bytes));
    }
    return photos;
  }

  /// Puts the photos carried in the backup [bytes] into the image store.
  ///
  /// For the browser, which restores from bytes instead of a file. Does
  /// nothing for a backup without embedded photos.
  static Future<void> restoreImagesOf(List<int> bytes) async {
    final (:database, :archive, :manifest) = _decodeBackup(bytes);
    if (archive == null || manifest == null) return;
    await _restoreImagesIfAny(archive, manifest);
  }

  /// The SQLite file inside the backup [bytes].
  ///
  /// Throws a [FormatException] for every backup [validateBackup] rejects.
  static List<int> databaseOf(List<int> bytes) => _decodeBackup(bytes).database;

  /// The database bytes of a backup, plus the archive and manifest of a
  /// bundle (null for a legacy raw SQLite file).
  ///
  /// Detects the format by content, not by filename: cloud storages rename
  /// shared backups and drop the extension.
  static ({List<int> database, Archive? archive, BackupManifest? manifest})
      _decodeBackup(List<int> bytes) {
    if (_isSqliteBytes(bytes)) {
      _checkDatabase(bytes);
      return (database: bytes, archive: null, manifest: null);
    }
    if (!_isZipBytes(bytes)) {
      throw const FormatException(
        'Die Datei ist kein gültiges BirdBreeder-Backup '
        '(weder ZIP-Bundle noch SQLite-Datenbank).',
      );
    }

    final Archive archive;
    try {
      archive = decodeZip(bytes);
    } on Object catch (e, st) {
      developer.log(
        'Backup archive could not be decoded',
        name: 'backup',
        error: e,
        stackTrace: st,
      );
      throw const FormatException('Das Backup ist beschädigt.');
    }

    final manifest = _readManifest(archive);
    if (manifest.format > currentFormatVersion) {
      throw FormatException(
        'Backup-Format ${manifest.format} wird nicht unterstützt. '
        'Bitte App aktualisieren.',
      );
    }
    final schema = manifest.schemaVersion;
    if (schema != null && schema > AppDatabase.latestSchemaVersion) {
      throw FormatException(
        'Datenbank-Schema $schema wird nicht unterstützt. '
        'Bitte App aktualisieren.',
      );
    }

    final dbArchiveFile =
        archive.findFile(_dbEntry) ?? archive.findFile(_dbFileName);
    if (dbArchiveFile == null) {
      throw const FormatException('Backup enthält keine Datenbank-Datei.');
    }
    final database = dbArchiveFile.content as List<int>;
    _checkDatabase(database);
    return (
      database: database,
      archive: archive,
      manifest: manifest,
    );
  }

  /// Overwrites the live DB and restores embedded images from [source].
  ///
  /// Caller must have reset DI / closed the AppDatabase before calling, and
  /// must trigger an app restart afterwards.
  static Future<void> overwriteDatabase(File source) async {
    // Caller usually calls s1.reset() first, so do NOT touch GetIt here.
    final dst = await _dbFile();
    final backup = _decodeBackup(await source.readAsBytes());

    for (final suffix in const ['-wal', '-shm']) {
      final side = File('${dst.path}$suffix');
      if (side.existsSync()) {
        try {
          await side.delete();
        } on Object catch (_) {
          // ignore; best effort
        }
      }
    }

    // Written beside the live file and swapped in, so a failed write never
    // leaves a half-written database behind.
    final staging = File('${dst.path}.restore');
    await staging.writeAsBytes(backup.database, flush: true);
    await staging.rename(dst.path);

    final archive = backup.archive;
    final manifest = backup.manifest;
    if (archive != null && manifest != null) {
      await _restoreImagesIfAny(archive, manifest);
    }
    await markSharedExternally();
  }

  /// Reads the manifest of a bundle file, or null if it isn't a zip bundle
  /// (e.g. a legacy raw `.sqlite` backup).
  static Future<BackupManifest?> readManifest(File bundle) async {
    final bytes = await bundle.readAsBytes();
    if (!_isZipBytes(bytes)) return null;
    return _readManifest(decodeZip(bytes));
  }

  /// Image hashes referenced by the local snapshots that are still kept.
  ///
  /// Snapshots carry only the hashes, not the blobs. The image cleanup has to
  /// spare these blobs, or restoring an older snapshot brings a deleted photo
  /// back as an empty placeholder on a device without a cloud folder. A
  /// snapshot that cannot be read is skipped rather than failing the cleanup.
  static Future<Set<String>> imageHashesInSnapshots() async {
    final hashes = <String>{};
    for (final snapshot in await listSnapshots()) {
      try {
        final manifest = await readManifest(snapshot);
        if (manifest != null) hashes.addAll(manifest.imageHashes);
      } on Object catch (e, st) {
        developer.log(
          'Unreadable snapshot skipped: ${snapshot.path}',
          name: 'backup',
          level: 900,
          error: e,
          stackTrace: st,
        );
      }
    }
    return hashes;
  }

  static BackupManifest _readManifest(Archive archive) {
    final manifestFile = archive.findFile(_manifestEntry);
    if (manifestFile == null) {
      // Tolerate older zips without manifest: assume current format, no images.
      return BackupManifest(
        format: currentFormatVersion,
        createdAt: DateTime.now().toUtc(),
        hasImages: false,
      );
    }
    final raw = utf8.decode(manifestFile.content as List<int>);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return BackupManifest.fromJson(json);
  }

  /// Restores blobs embedded in the bundle into the local [ImageStore].
  ///
  /// Only bundles written with [ImageMode.embedded] carry blobs; for
  /// [ImageMode.external] the archive has none and the images are resolved by
  /// hash elsewhere (e.g. the cloud restore path downloads the missing ones).
  static Future<void> _restoreImagesIfAny(
    Archive archive,
    BackupManifest manifest,
  ) async {
    if (!manifest.hasImages) return;
    for (final entry in archive) {
      if (!entry.isFile || !entry.name.startsWith(_imagesEntryPrefix)) continue;
      final bytes = Uint8List.fromList(entry.content as List<int>);
      // put() re-hashes the bytes, so a tampered/renamed entry lands under its
      // true content hash rather than the (possibly wrong) archive name.
      await ImageStore.put(bytes);
    }
  }

  /// The configured automatic-backup interval (defaults to [AutoBackupInterval.daily]).
  static Future<AutoBackupInterval> getAutoInterval() async {
    final prefs = await SharedPreferences.getInstance();
    return AutoBackupInterval.fromName(prefs.getString(_prefsAutoIntervalKey));
  }

  static Future<void> setAutoInterval(AutoBackupInterval interval) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsAutoIntervalKey, interval.name);
  }

  static Future<bool> shouldAutoSnapshot() async {
    final interval = await getAutoInterval();
    final minAge = interval.minAge;
    if (minAge == null) return false; // AutoBackupInterval.off
    // Fresh install (or before the DB is first materialized): nothing to back
    // up yet, and createSnapshot would throw on the missing file.
    if (!(await _dbFile()).existsSync()) return false;
    final latest = await latestSnapshot();
    if (latest == null) return true;
    final age = DateTime.now().difference(latest.lastModifiedSync());
    return age >= minAge;
  }
}

/// A photo's content hash and bytes.
typedef _PhotoBlob = ({String hash, Uint8List bytes});
