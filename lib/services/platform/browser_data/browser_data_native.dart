/// The app's folder is never evicted.
Future<bool> requestPersistentStorage() async => true;

/// Resetting is a browser feature.
void scheduleBrowserReset() {}

/// Nothing is ever scheduled outside the browser.
Future<void> resetBrowserDataIfScheduled() async {}
