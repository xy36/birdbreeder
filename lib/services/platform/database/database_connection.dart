/// Opens the app's SQLite database for the platform the app is built for.
///
/// Native builds use a file in the documents folder; the browser build uses
/// drift's WebAssembly setup, which needs `sqlite3.wasm` and
/// `drift_worker.js` next to `index.html` (added with the web roadmap
/// packages).
library;

export 'database_connection_native.dart'
    if (dart.library.js_interop) 'database_connection_web.dart';
