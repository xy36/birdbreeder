/// Reloads the web app's page; does nothing in the native apps.
///
/// The web build swaps in the browser implementation.
library;

export 'page_reload_native.dart'
    if (dart.library.js_interop) 'page_reload_web.dart';
