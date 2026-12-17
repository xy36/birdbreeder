import 'dart:async';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:birdbreeder/features/backup/cubit/backup_cubit_event.dart';
import 'package:birdbreeder/features/backup/restore_and_restart.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/backup/cloud/cloud_backup_manager.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:birdbreeder/services/platform/database/database_file.dart';
import 'package:birdbreeder/services/platform/files/shareable_file.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'backup_cubit.freezed.dart';
part 'backup_state.dart';

class BackupCubit extends Cubit<BackupState>
    with BlocPresentationMixin<BackupState, BackupCubitEvent> {
  BackupCubit() : super(const BackupState.initial()) {
    unawaited(refresh());
  }

  /// Reloads the latest snapshot and the days since the last export.
  ///
  /// The web app keeps no snapshot files, so it reports none.
  Future<void> refresh() async {
    if (AppPlatform.isWeb) {
      emit(const BackupState.loaded());
      return;
    }
    final latest = await BackupService.latestSnapshot();
    final days = await BackupService.daysSinceLastExternal();
    emit(
      BackupState.loaded(
        latestSnapshot: latest,
        daysSinceExternal: days,
      ),
    );
  }

  Future<void> createBackup() async {
    try {
      final snapshot = await BackupService.createSnapshot();
      await BackupService.rotateSnapshots();
      emitPresentation(const BackupCubitEvent.created());
      // Best-effort mirror to the cloud folder if the user enabled it; the
      // local snapshot already succeeded, so cloud failure stays silent here
      // (the dedicated cloud section surfaces its own status).
      if (await CloudBackupManager.isEnabled()) {
        unawaited(CloudBackupManager.syncSnapshot(snapshot));
      }
      await refresh();
    } on Exception catch (e) {
      emitPresentation(BackupCubitEvent.createFailed(e.toString()));
    }
  }

  /// Builds a self-contained export bundle (photos embedded) and shares it.
  ///
  /// The bundle lives in the temp directory and is deleted after the share
  /// sheet closes; the local snapshot history stays image-free.
  Future<void> shareExportBundle() async {
    try {
      final bundle = await BackupService.createExportBundle();
      try {
        await BackupService.shareSnapshot(bundle);
      } finally {
        if (bundle.existsSync()) await bundle.delete();
      }
      await refresh();
    } on Exception catch (e) {
      emitPresentation(BackupCubitEvent.shareFailed(e.toString()));
    }
  }

  /// Saves all data as a backup file in the browser's downloads.
  ///
  /// The browser keeps no snapshots, so this is its only backup.
  Future<void> downloadBrowserBackup() async {
    try {
      final bundle = await BackupService.bundleBytes(await readDatabaseFile());
      final file = await createShareableFile(
        bundle,
        name: BackupService.bundleFileName(DateTime.now()),
        mimeType: 'application/zip',
      );
      await file.saveTo(file.name);
      emitPresentation(const BackupCubitEvent.created());
    } on Object catch (e, st) {
      developer.log(
        'Browser backup failed',
        name: 'backup',
        level: 1000,
        error: e,
        stackTrace: st,
      );
      emitPresentation(BackupCubitEvent.createFailed(e.toString()));
    }
  }

  /// Opens file picker. Returns null if user cancels or on error.
  /// Errors are reported via [BackupCubitEvent.restoreFailed].
  Future<File?> pickRestoreFile() async {
    try {
      return await BackupService.pickRestoreFile();
    } on Exception catch (e) {
      emitPresentation(BackupCubitEvent.restoreFailed(restoreErrorMessage(e)));
      return null;
    }
  }

  /// Caller must have already confirmed; this commits and restarts.
  Future<void> restoreFromFile(File file) async {
    try {
      await restoreAndRestart(file);
    } on Exception catch (e) {
      emitPresentation(BackupCubitEvent.restoreFailed(restoreErrorMessage(e)));
    }
  }
}
