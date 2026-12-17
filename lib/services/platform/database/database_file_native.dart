import 'dart:typed_data';

/// Native builds read the database file through `BackupService`.
Future<Uint8List> readDatabaseFile() =>
    throw UnsupportedError('Read the database file through BackupService.');

/// Native builds restore through `BackupService.overwriteDatabase`.
Future<void> replaceDatabaseFile(Uint8List bytes) =>
    throw UnsupportedError('Restore through BackupService.');
