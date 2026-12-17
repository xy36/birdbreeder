import 'dart:async';
import 'dart:io';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

import 'package:birdbreeder/services/images/storage/blob_storage.dart';
import 'package:web/web.dart' as web;

/// The storage of the web app: IndexedDB in the browser.
BlobStorage createBlobStorage() => IndexedDbBlobStorage();

/// Keeps every blob as a record in IndexedDB, one object store per kind.
///
/// IndexedDB is in every browser the app supports, Safari included, and holds
/// binary data without encoding it. The photos stay next to the database in
/// the same origin, so a "clear site data" removes both together.
class IndexedDbBlobStorage implements BlobStorage {
  /// Creates the storage; the database opens on first use.
  IndexedDbBlobStorage({this.databaseName = 'birdbreeder_images'});

  /// The IndexedDB database the blobs live in.
  final String databaseName;

  static const _version = 1;

  // Each record is `{bytes, modified}`: the blob and when it was written,
  // which the clean-up's grace window needs.
  static const _bytes = 'bytes';
  static const _modified = 'modified';

  Future<web.IDBDatabase>? _database;

  static String _store(BlobKind kind) => switch (kind) {
        BlobKind.original => 'originals',
        BlobKind.thumbnail => 'thumbnails',
      };

  Future<web.IDBDatabase> _open() => _database ??= _openDatabase();

  Future<web.IDBDatabase> _openDatabase() {
    final request = web.window.indexedDB.open(databaseName, _version);
    request.onupgradeneeded = (web.Event _) {
      final database = request.result! as web.IDBDatabase;
      for (final kind in BlobKind.values) {
        final name = _store(kind);
        if (!database.objectStoreNames.contains(name)) {
          database.createObjectStore(name);
        }
      }
    }.toJS;
    return _complete<web.IDBDatabase>(request);
  }

  Future<web.IDBObjectStore> _objectStore(BlobKind kind, String mode) async {
    final name = _store(kind);
    return (await _open()).transaction(name.toJS, mode).objectStore(name);
  }

  @override
  Future<Uint8List?> read(BlobKind kind, String hash) async {
    final store = await _objectStore(kind, 'readonly');
    final record = await _complete<JSObject?>(store.get(hash.toJS));
    if (record == null) return null;
    return record.getProperty<JSUint8Array>(_bytes.toJS).toDart;
  }

  @override
  Future<void> write(BlobKind kind, String hash, Uint8List bytes) async {
    final store = await _objectStore(kind, 'readwrite');
    final record = JSObject()
      ..setProperty(_bytes.toJS, bytes.toJS)
      ..setProperty(
        _modified.toJS,
        DateTime.now().millisecondsSinceEpoch.toJS,
      );
    await _complete<JSAny?>(store.put(record, hash.toJS));
  }

  @override
  Future<bool> exists(BlobKind kind, String hash) async {
    final store = await _objectStore(kind, 'readonly');
    final count = await _complete<JSNumber>(store.count(hash.toJS));
    return count.toDartInt > 0;
  }

  @override
  Future<void> delete(BlobKind kind, String hash) async {
    final store = await _objectStore(kind, 'readwrite');
    await _complete<JSAny?>(store.delete(hash.toJS));
  }

  @override
  Future<Map<String, DateTime>> list(BlobKind kind) async {
    final store = await _objectStore(kind, 'readonly');
    final keys = await _complete<JSArray<JSString>>(store.getAllKeys());
    final records = await _complete<JSArray<JSObject>>(store.getAll());
    final names = keys.toDart;
    final values = records.toDart;
    return {
      for (var i = 0; i < names.length; i++)
        names[i].toDart: DateTime.fromMillisecondsSinceEpoch(
          values[i].getProperty<JSNumber>(_modified.toJS).toDartInt,
        ),
    };
  }

  @override
  Future<File?> file(String hash) async => null;

  /// Waits for [request] and returns its result, or throws its error.
  static Future<T> _complete<T extends JSAny?>(web.IDBRequest request) {
    final completer = Completer<T>();
    request
      ..onsuccess = (web.Event _) {
        completer.complete(request.result as T);
      }.toJS
      ..onerror = (web.Event _) {
        completer.completeError(
          StateError('IndexedDB request failed: ${request.error?.message}'),
        );
      }.toJS;
    return completer.future;
  }
}
