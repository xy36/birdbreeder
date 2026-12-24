import 'dart:async';
import 'dart:developer' as developer;

import 'package:birdbreeder/services/database/app_database.dart';
import 'package:drift/drift.dart';

/// Photo files on the server, addressed by Bestand and hash.
abstract interface class RemoteImages {
  /// Stores [bytes] at [path] of [workspaceId]; a file already there stays.
  Future<void> upload(String workspaceId, String path, Uint8List bytes);

  /// The file at [path] of [workspaceId], or `null` if there is none.
  Future<Uint8List?> download(String workspaceId, String path);
}

/// Photo files on this device.
abstract interface class LocalImages {
  /// The original with [hash], or `null` if it is not on the device.
  Future<Uint8List?> original(String hash);

  /// The preview of [hash], made from the original if needed; `null` if
  /// neither is on the device.
  Future<Uint8List?> preview(String hash);

  /// Whether the preview of [hash] is on the device.
  Future<bool> hasPreview(String hash);

  /// Stores a downloaded original; returns whether its content matched
  /// [hash].
  Future<bool> putOriginal(String hash, Uint8List bytes);

  /// Stores a downloaded preview.
  Future<void> putPreview(String hash, Uint8List bytes);
}

/// What one run of the photo sync did.
typedef ImageSyncResult = ({int uploaded, int downloaded, int failed});

/// Syncs the photo files of one Bestand (B-21 to B-23).
///
/// The records travel with the record sync; this moves the files. A photo
/// goes up as preview and original once and is then remembered, so neither
/// a second run nor a second device uploads it again: files are named after
/// their content. Each bird uploads at most [imageLimit] photos, in their
/// order; the rest stays on this device. A contact's one photo always syncs.
/// Other devices fetch previews only;
/// an original comes down when it is opened ([original]).
class ImageSync {
  /// Creates the sync for [workspaceId].
  ImageSync({
    required this.database,
    required this.remote,
    required this.local,
    required this.workspaceId,
    required this.imageLimit,
  });

  /// The local database.
  final AppDatabase database;

  /// The server's files.
  final RemoteImages remote;

  /// The device's files.
  final LocalImages local;

  /// The Bestand whose photos are synced.
  final String workspaceId;

  /// Photos per bird the plan syncs; `null` for no limit.
  final Future<int?> Function() imageLimit;

  /// Photos of the last [run] whose preview is neither here nor on the server.
  Set<String> get absent => _absent;
  Set<String> _absent = const {};

  /// Uploads what is missing on the server and fetches missing previews.
  ///
  /// Up to [parallel] files move at once: one at a time a first sync of a
  /// large Bestand waits mostly on round trips.
  Future<ImageSyncResult> run() async {
    await _open();
    final limit = await imageLimit();
    final rows = await _photos();
    final contacts = await _contactPhotos();
    final synced = await _synced();
    var uploaded = 0;
    var downloaded = 0;
    var failed = 0;
    await _eachInParallel(
      [
        ...{
          for (final hash in contacts.followedBy(_allowed(rows, limit)))
            if (!synced.contains(hash)) hash,
        },
      ],
      (hash) async {
        try {
          if (await _upload(hash)) uploaded++;
        } on Object catch (error, stackTrace) {
          failed++;
          _log('upload of $hash failed', error, stackTrace);
        }
      },
    );
    final missing = [
      for (final hash in {...contacts, for (final row in rows) row.hash})
        if (!await local.hasPreview(hash)) hash,
    ];
    final absent = <String>{};
    await _eachInParallel(missing, (hash) async {
      try {
        final bytes = await remote.download(workspaceId, _previewPath(hash));
        if (bytes == null) {
          absent.add(hash);
          return;
        }
        await local.putPreview(hash, bytes);
        await _markSynced(hash);
        downloaded++;
      } on Object catch (error, stackTrace) {
        failed++;
        _log('download of $hash failed', error, stackTrace);
      }
    });
    _absent = absent;
    return (uploaded: uploaded, downloaded: downloaded, failed: failed);
  }

  /// Files that move at once in [run].
  static const parallel = 6;

  /// Runs [action] for every item with at most [parallel] running at once.
  static Future<void> _eachInParallel(
    List<String> items,
    Future<void> Function(String item) action,
  ) async {
    final pending = items.iterator;
    Future<void> worker() async {
      while (pending.moveNext()) {
        await action(pending.current);
      }
    }

    await Future.wait([for (var i = 0; i < parallel; i++) worker()]);
  }

  /// The original of [hash], fetched from the server if it is not on the
  /// device yet; `null` if neither has it.
  Future<Uint8List?> original(String hash) async {
    final stored = await local.original(hash);
    if (stored != null) return stored;
    final bytes = await remote.download(workspaceId, '$hash.jpg');
    if (bytes == null || !await local.putOriginal(hash, bytes)) return null;
    // Without waiting: whoever opened the photo only needs the original.
    unawaited(_makePreview(hash));
    return bytes;
  }

  /// Fills a gap the server's previews left, for lists.
  Future<void> _makePreview(String hash) async {
    try {
      await local.preview(hash);
    } on Object catch (error, stackTrace) {
      _log('preview of $hash failed', error, stackTrace);
    }
  }

  /// Photos that stay on this device because their bird is over the plan's
  /// limit (B-23).
  Future<Set<String>> localOnly() async {
    final limit = await imageLimit();
    if (limit == null) return {};
    final rows = await _photos();
    final allowed = {
      ...await _contactPhotos(),
      ..._allowed(rows, limit),
    };
    return {
      for (final row in rows)
        if (!allowed.contains(row.hash)) row.hash,
    };
  }

  /// How many photos of [database] are on this device but not on the server.
  static Future<int> notUploaded(
    AppDatabase database,
    LocalImages local,
  ) async {
    await database.customStatement(_createSynced);
    final rows = await database
        .customSelect(
          'SELECT hash FROM ( '
          'SELECT hash FROM bird_images WHERE deleted IS NULL '
          'UNION '
          'SELECT photo_hash FROM contacts '
          'WHERE deleted IS NULL AND photo_hash IS NOT NULL) '
          'WHERE hash NOT IN (SELECT hash FROM sync_images)',
        )
        .get();
    var count = 0;
    for (final row in rows) {
      if (await local.original(row.read<String>('hash')) != null) count++;
    }
    return count;
  }

  Future<bool> _upload(String hash) async {
    final original = await local.original(hash);
    if (original == null) return false;
    final preview = await local.preview(hash);
    if (preview != null) {
      await remote.upload(workspaceId, _previewPath(hash), preview);
    }
    await remote.upload(workspaceId, '$hash.jpg', original);
    await _markSynced(hash);
    return true;
  }

  static String _previewPath(String hash) => 'thumbs/$hash.jpg';

  /// The live photos of the Bestand, per bird in their order.
  Future<List<({String bird, String hash})>> _photos() async => [
        for (final row in await database.customSelect(
          'SELECT bird, hash FROM bird_images '
          'WHERE deleted IS NULL AND (workspace_id = ? OR workspace_id IS NULL) '
          'ORDER BY bird, position, created, id',
          variables: [Variable(workspaceId)],
        ).get())
          (bird: row.read<String>('bird'), hash: row.read<String>('hash')),
      ];

  /// The photos of the Bestand's live contacts.
  Future<Set<String>> _contactPhotos() async => {
        for (final row in await database.customSelect(
          'SELECT photo_hash FROM contacts '
          'WHERE deleted IS NULL AND photo_hash IS NOT NULL '
          'AND (workspace_id = ? OR workspace_id IS NULL)',
          variables: [Variable(workspaceId)],
        ).get())
          row.read<String>('photo_hash'),
      };

  /// The hashes the plan allows to sync: the first [limit] of every bird.
  static Iterable<String> _allowed(
    List<({String bird, String hash})> rows,
    int? limit,
  ) sync* {
    final perBird = <String, int>{};
    for (final row in rows) {
      final count = perBird.update(row.bird, (n) => n + 1, ifAbsent: () => 1);
      if (limit == null || count <= limit) yield row.hash;
    }
  }

  static const _createSynced = 'CREATE TABLE IF NOT EXISTS sync_images ( '
      'workspace_id TEXT NOT NULL, hash TEXT NOT NULL, '
      'PRIMARY KEY (workspace_id, hash))';

  Future<void> _open() => database.customStatement(_createSynced);

  Future<Set<String>> _synced() async => {
        for (final row in await database.customSelect(
          'SELECT hash FROM sync_images WHERE workspace_id = ?',
          variables: [Variable(workspaceId)],
        ).get())
          row.read<String>('hash'),
      };

  Future<void> _markSynced(String hash) => database.customStatement(
        'INSERT OR IGNORE INTO sync_images (workspace_id, hash) VALUES (?, ?)',
        [workspaceId, hash],
      );

  void _log(String message, Object error, StackTrace stackTrace) =>
      developer.log(
        message,
        name: 'birdbreeder.sync.images',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
}
