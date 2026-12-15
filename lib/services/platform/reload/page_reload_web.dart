import 'dart:js_interop';

@JS('window.location.reload')
external void _reload();

/// Loads the page again, so the browser fetches the new version.
void reloadPage() => _reload();
