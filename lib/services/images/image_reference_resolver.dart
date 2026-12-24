import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';

/// Resolves which image hashes the live database currently references.
///
/// This is the single source of truth used by both the backup/cloud sync
/// (which uploads only referenced blobs) and `ImageStore.gc` (which deletes
/// unreferenced blobs). Queried straight from the database so it stays correct
/// regardless of cubit/DI state (e.g. right after a restore).
class ImageReferenceResolver {
  const ImageReferenceResolver._();

  /// Opens another Bestand's database by name; tests replace it.
  static AppDatabase Function(String name) openNamed = AppDatabase.new;

  /// The set of image hashes referenced by the own Bestand.
  ///
  /// Every table that stores an ImageStore hash has to appear here. Backups
  /// always hold the own Bestand, so they take their photos from here, also
  /// while a shared Bestand is shown (B-91).
  static Future<Set<String>> referencedHashes() async {
    final active = _active;
    if (active == null || !active.isShared) return _runningHashes();
    return _hashesOf(ActiveBestand.ownDatabaseName);
  }

  /// The image hashes referenced by any Bestand on this device.
  ///
  /// All Bestände share one photo store, so a photo is an orphan only when
  /// none of them references it. A blob missing from this set is deleted by
  /// `ImageStore.gc` once the grace window passes.
  static Future<Set<String>> referencedHashesOnDevice() async {
    final hashes = await _runningHashes();
    final active = _active;
    if (active == null) return hashes;
    final names = {
      ActiveBestand.ownDatabaseName,
      for (final id in active.sharedOnDevice) ActiveBestand.databaseNameFor(id),
    }..remove(active.databaseName);
    for (final name in names) {
      hashes.addAll(await _hashesOf(name));
    }
    return hashes;
  }

  static ActiveBestand? get _active =>
      s1.isRegistered<ActiveBestand>() ? s1<ActiveBestand>() : null;

  static Future<Set<String>> _runningHashes() async {
    if (!s1.isRegistered<AppDatabase>()) return <String>{};
    return _hashesIn(s1.get<AppDatabase>());
  }

  static Future<Set<String>> _hashesOf(String name) async {
    final database = openNamed(name);
    try {
      return await _hashesIn(database);
    } finally {
      await database.close();
    }
  }

  static Future<Set<String>> _hashesIn(AppDatabase db) async {
    final rows = await db
        .customSelect(
          'SELECT DISTINCT hash FROM bird_images '
          'UNION '
          'SELECT DISTINCT logo_hash AS hash FROM pdf_header_profiles '
          'WHERE logo_hash IS NOT NULL '
          'UNION '
          'SELECT DISTINCT photo_hash AS hash FROM contacts '
          'WHERE photo_hash IS NOT NULL',
        )
        .get();
    return rows.map((r) => r.read<String>('hash')).toSet();
  }

  /// The hashes of all bird and contact photos, the images that get list
  /// previews.
  static Future<Set<String>> previewedHashes() async {
    if (!s1.isRegistered<AppDatabase>()) return const <String>{};
    final rows = await s1
        .get<AppDatabase>()
        .customSelect(
          'SELECT hash FROM bird_images '
          'UNION '
          'SELECT photo_hash AS hash FROM contacts '
          'WHERE photo_hash IS NOT NULL',
        )
        .get();
    return rows.map((r) => r.read<String>('hash')).toSet();
  }
}
