/// The web app's own storage: keeping it and wiping it.
///
/// The native apps keep their data in the app's folder, which the system
/// never clears on its own, so their versions do nothing.
library;

export 'browser_data_native.dart'
    if (dart.library.js_interop) 'browser_data_web.dart';
