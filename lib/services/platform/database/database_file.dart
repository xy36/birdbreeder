/// Reads and replaces the database as a whole in the browser, for backups.
///
/// Native builds back up the database file directly (see `BackupService`),
/// so their side only throws.
library;

export 'database_file_native.dart'
    if (dart.library.js_interop) 'database_file_web.dart';
