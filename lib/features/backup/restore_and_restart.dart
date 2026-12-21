import 'dart:developer' as developer;
import 'dart:io';

import 'package:birdbreeder/app.dart';
import 'package:birdbreeder/features/account_gate/demo_mode.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/backup/cloud/cloud_backup_manager.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/initialization_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/platform/database/database_file.dart';
import 'package:birdbreeder/services/platform/reload/page_reload.dart';
import 'package:birdbreeder/services/snackbar_service.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:flutter/foundation.dart';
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
  await _prepareRestore();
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

  await _startAgain();

  if (failure != null) {
    final message =
        t.backup.events.restore_failed(Error: restoreErrorMessage(failure));
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => s1.get<SnackbarService>().showError(message),
    );
  }
}

/// Starts the app afresh on the data that is stored now.
///
/// Used after the data left the device, so every screen and cubit forgets
/// it. The browser reloads the page; a device rebuilds its services and the
/// widget tree, as after a restore.
Future<void> restartApp() async {
  if (kIsWeb) {
    reloadPage();
    return;
  }
  if (s1.isRegistered<AppDatabase>()) {
    await s1.get<AppDatabase>().close();
  }
  await s1.reset();
  await _startAgain();
}

/// Registers every service again, preferences first, and shows the app.
Future<void> _startAgain() async {
  await InitializationService.initialize();
  await initializeDependencyInjection();
  runApp(TranslationProvider(child: const App()));
}

/// Shows the shared Bestand [id], or the own one, after a restart (B-91).
Future<void> switchBestand(String? id) async {
  await s1<ActiveBestand>().select(id);
  await restartApp();
}

/// Replaces the browser's data with the backup [bytes] and reloads the page.
///
/// As in [restoreAndRestart], the backup is checked before the running
/// database closes, so a wrong file throws a [FormatException] and changes
/// nothing. After that the page reloads in any case: the app cannot go on
/// with a closed database, and the reload opens whatever is stored.
Future<void> restoreInBrowser(List<int> bytes) async {
  final database = Uint8List.fromList(BackupService.databaseOf(bytes));
  // Photos first: should the database step fail, unused ones are cleaned up
  // on a later start, while a restored database never lacks its photos.
  await BackupService.restoreImagesOf(bytes);
  await _prepareRestore();
  if (s1.isRegistered<AppDatabase>()) {
    await s1.get<AppDatabase>().close();
  }
  try {
    await replaceDatabaseFile(database);
  } on Object catch (e, st) {
    developer.log(
      'Browser restore failed after the database was closed',
      name: 'backup',
      level: 1000,
      error: e,
      stackTrace: st,
    );
  }
  reloadPage();
}

/// A backup always holds the own Bestand, so a restore shows it afterwards.
/// It no longer counts as synced or as the demo: the next start connects it
/// with the account and asks which version wins.
Future<void> _prepareRestore() async {
  if (!s1.isRegistered<ActiveBestand>()) return;
  await s1<ActiveBestand>().select(null);
  final prefs = s1<ActiveBestand>().prefs;
  await SyncLink(prefs).setLinkedUser(null);
  await DemoMode(prefs).setActive(active: false);
}

/// The part of a restore error worth showing: a rejected file explains itself
/// through its [FormatException.message], anything else keeps its text.
String restoreErrorMessage(Object error) =>
    error is FormatException ? error.message : error.toString();
