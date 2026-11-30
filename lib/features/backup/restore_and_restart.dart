import 'dart:developer' as developer;
import 'dart:io';

import 'package:birdbreeder/app.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/backup/cloud/cloud_backup_manager.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/snackbar_service.dart';
import 'package:flutter/widgets.dart';

/// Replaces the live data with the backup [file] and restarts the app.
///
/// The file is checked before the running database is closed, so a wrong or
/// broken file throws a [FormatException] and leaves the app as it was.
///
/// A failure after that point can no longer be reported to the caller: the
/// widget tree that started the restore belongs to the closed database. The
/// app is then started again on whatever database is on disk (the swap is
/// atomic, so the old one unless the new one landed) and the error is shown
/// there as a snackbar.
///
/// Photos of an image-free bundle are pulled from the cloud folder after the
/// database is in place; embedded photos come out of the bundle itself.
Future<void> restoreAndRestart(File file) async {
  await BackupService.validateBackup(file);
  final externalHashes = await CloudBackupManager.imageHashesFromBundle(file);

  if (s1.isRegistered<AppDatabase>()) {
    await s1.get<AppDatabase>().close();
  }
  await s1.reset();

  Object? failure;
  try {
    await BackupService.overwriteDatabase(file);
    await CloudBackupManager.restoreExternalImages(externalHashes);
  } on Object catch (e, st) {
    failure = e;
    developer.log(
      'Restore failed after the database was closed',
      name: 'backup',
      level: 1000,
      error: e,
      stackTrace: st,
    );
  }

  await initializeDependencyInjection();
  runApp(TranslationProvider(child: const App()));

  if (failure != null) {
    final message =
        t.backup.events.restore_failed(Error: restoreErrorMessage(failure));
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => s1.get<SnackbarService>().showError(message),
    );
  }
}

/// The part of a restore error worth showing: a rejected file explains itself
/// through its [FormatException.message], anything else keeps its text.
String restoreErrorMessage(Object error) =>
    error is FormatException ? error.message : error.toString();
