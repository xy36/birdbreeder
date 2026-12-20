import 'dart:async';
import 'dart:developer' as developer;
import 'dart:js_interop';

import 'package:birdbreeder/services/images/storage/blob_storage_web.dart';
import 'package:birdbreeder/services/platform/database/database_file_web.dart';
import 'package:web/web.dart' as web;

/// Marks, for one reload, that this tab's next start wipes the data.
const _resetKey = 'birdbreeder.reset_scheduled';

/// Asks the browser to keep the app's data when storage runs low.
///
/// Without it a browser may evict the database and photos of a site that
/// was not visited for a while. Chrome and Edge decide on their own, Firefox
/// asks the user once. Returns whether the data is kept.
Future<bool> requestPersistentStorage() async {
  try {
    final storage = web.window.navigator.storage;
    if ((await storage.persisted().toDart).toDart) return true;
    return (await storage.persist().toDart).toDart;
  } on Object catch (error) {
    developer.log(
      'Requesting persistent storage failed',
      name: 'birdbreeder.storage',
      level: 900,
      error: error,
    );
    return false;
  }
}

/// Reloads the page into a start that deletes all data of this browser.
///
/// The deleting happens before anything opens the database or the photos,
/// so nothing holds them while they go.
void scheduleBrowserReset() {
  web.window.sessionStorage.setItem(_resetKey, '1');
  web.window.location.reload();
}

/// Deletes the database, the photos and every setting, if a reset was
/// scheduled for this start.
///
/// The settings include a signed-in account, so the app starts signed out;
/// what was synced stays on the server.
Future<void> resetBrowserDataIfScheduled() async {
  final session = web.window.sessionStorage;
  if (session.getItem(_resetKey) == null) return;
  session.removeItem(_resetKey);
  await deleteAllBestandDatabases();
  await _deleteIndexedDb(IndexedDbBlobStorage().databaseName);
  web.window.localStorage.clear();
  developer.log('Browser data reset', name: 'birdbreeder.storage');
}

Future<void> _deleteIndexedDb(String name) {
  final done = Completer<void>();
  final request = web.window.indexedDB.deleteDatabase(name);
  void finish(web.Event _) {
    if (!done.isCompleted) done.complete();
  }

  request
    ..onsuccess = finish.toJS
    ..onerror = finish.toJS
    ..onblocked = finish.toJS;
  return done.future;
}
