import 'dart:developer' as developer;
import 'dart:js_interop';

import 'package:web/web.dart' as web;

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

/// Deletes every setting except those named in [keep] and reloads the page.
///
/// The settings include a signed-in account, so the app starts signed out;
/// what was synced stays on the server.
void clearSettingsAndReload({Set<String> keep = const {}}) {
  final storage = web.window.localStorage;
  // shared_preferences stores its keys with this prefix.
  final kept = {
    for (final key in keep) 'flutter.$key': storage.getItem('flutter.$key'),
  };
  storage.clear();
  for (final MapEntry(:key, :value) in kept.entries) {
    if (value != null) storage.setItem(key, value);
  }
  web.window.location.reload();
}
