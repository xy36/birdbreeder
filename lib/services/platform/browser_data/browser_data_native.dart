/// The app's folder is never evicted.
Future<bool> requestPersistentStorage() async => true;

/// Resetting is a browser feature.
void clearSettingsAndReload({Set<String> keep = const {}}) {}
