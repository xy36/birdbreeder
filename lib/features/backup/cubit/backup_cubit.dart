import 'dart:async';
import 'dart:developer' as developer;
import 'dart:io';
import 'dart:typed_data';

import 'package:birdbreeder/features/backup/cubit/backup_cubit_event.dart';
import 'package:birdbreeder/features/backup/restore_and_restart.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/backup/cloud/cloud_backup_manager.dart';
import 'package:birdbreeder/services/backup/photo_archive.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:birdbreeder/services/platform/database/database_file.dart';
import 'package:birdbreeder/services/platform/files/shareable_file.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:file_picker/file_picker.dart';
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
  /// The browser keeps no snapshots, so this is its only backup. Photos too
  /// large to carry are left out and reported, so the user downloads them
  /// separately with [downloadPhotos].
  Future<void> downloadBrowserBackup() async {
    try {
      final bundle = await BackupService.bundleBytes(await readDatabaseFile());
      await _download(
        bundle.bytes,
        BackupService.bundleFileName(DateTime.now()),
      );
      emitPresentation(
        bundle.photosIncluded
            ? const BackupCubitEvent.created()
            : const BackupCubitEvent.createdWithoutPhotos(),
      );
    } on Object catch (e, st) {
      _logFailure('Browser backup failed', e, st);
      emitPresentation(BackupCubitEvent.createFailed(e.toString()));
    }
  }

  /// Saves every photo as plain image files, in zip parts of about 100 MB.
  Future<void> downloadPhotos() async {
    try {
      final entries = await PhotoArchive.entries(s1<AppDatabase>());
      final now = DateTime.now();
      var parts = 0;
      await for (final part in PhotoArchive.parts(entries)) {
        parts++;
        await _download(part, PhotoArchive.partName(now, parts));
      }
      emitPresentation(
        parts == 0
            ? const BackupCubitEvent.noPhotos()
            : BackupCubitEvent.photosDownloaded(parts),
      );
    } on Object catch (e, st) {
      _logFailure('Photo download failed', e, st);
      emitPresentation(BackupCubitEvent.createFailed(e.toString()));
    }
  }

  /// Lets the user pick photo files and puts their photos back.
  ///
  /// Takes the parts of [downloadPhotos] and backups with photos; reads one
  /// file at a time so a browser never holds them all at once.
  Future<void> importPhotos() async {
    try {
      final picked = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        withReadStream: true,
        type: FileType.custom,
        allowedExtensions: ['zip'],
      );
      if (picked == null) return;
      var count = 0;
      for (final file in picked.files) {
        final stream = file.readStream;
        if (stream == null) continue;
        final bytes = await stream.fold<BytesBuilder>(
          BytesBuilder(copy: false),
          (builder, chunk) => builder..add(chunk),
        );
        count += await PhotoArchive.importArchive(bytes.takeBytes());
      }
      emitPresentation(BackupCubitEvent.photosImported(count));
    } on Object catch (e, st) {
      _logFailure('Photo import failed', e, st);
      emitPresentation(
        BackupCubitEvent.restoreFailed(restoreErrorMessage(e)),
      );
    }
  }

  Future<void> _download(Uint8List bytes, String name) async {
    final file = await createShareableFile(
      bytes,
      name: name,
      mimeType: 'application/zip',
    );
    await file.saveTo(file.name);
  }

  void _logFailure(String message, Object error, StackTrace stackTrace) =>
      developer.log(
        message,
        name: 'backup',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );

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
