import 'dart:async';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:birdbreeder/features/backup/cubit/backup_list_cubit_event.dart';
import 'package:birdbreeder/features/backup/restore_and_restart.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/backup/cloud/cloud_backup_manager.dart';
import 'package:birdbreeder/services/backup/cloud/cloud_backup_target.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'backup_list_cubit.freezed.dart';
part 'backup_list_state.dart';

class BackupListCubit extends Cubit<BackupListState>
    with BlocPresentationMixin<BackupListState, BackupListCubitEvent> {
  BackupListCubit() : super(const BackupListState.loading()) {
    unawaited(refresh());
  }

  /// Reloads the local snapshots.
  ///
  /// Runs unawaited from the constructor, so a failure must not escape: it
  /// leaves the list empty instead. The web app has no local snapshots.
  Future<void> refresh() async {
    if (AppPlatform.isWeb) {
      emit(const BackupListState.loaded(snapshots: []));
      return;
    }
    try {
      final list = await BackupService.listSnapshots();
      emit(BackupListState.loaded(snapshots: list));
    } on Object catch (e, s) {
      developer.log(
        'Listing local snapshots failed',
        name: 'birdbreeder.backup',
        level: 1000,
        error: e,
        stackTrace: s,
      );
      if (!isClosed) emit(const BackupListState.loaded(snapshots: []));
    }
  }

  Future<void> createSnapshot() async {
    try {
      await BackupService.createSnapshot();
      await BackupService.rotateSnapshots();
      await refresh();
      emitPresentation(const BackupListCubitEvent.created());
    } on Exception catch (e) {
      emitPresentation(BackupListCubitEvent.createFailed(e.toString()));
    }
  }

  Future<void> share(File f) async {
    try {
      await BackupService.shareSnapshot(f);
    } on Exception catch (e) {
      emitPresentation(BackupListCubitEvent.shareFailed(e.toString()));
    }
  }

  Future<void> delete(File f) async {
    try {
      await f.delete();
      await refresh();
    } on Exception catch (e) {
      emitPresentation(BackupListCubitEvent.deleteFailed(e.toString()));
    }
  }

  Future<void> restore(File f) async {
    try {
      // Local snapshots are image-free: photos missing on this device are
      // pulled from the cloud folder by restoreAndRestart.
      await restoreAndRestart(f);
    } on Exception catch (e) {
      emitPresentation(
        BackupListCubitEvent.restoreFailed(restoreErrorMessage(e)),
      );
    }
  }

  /// Snapshot bundles present in the configured cloud folder, newest first.
  Future<List<CloudEntry>> cloudSnapshots() =>
      CloudBackupManager.listRemoteSnapshots();

  /// Downloads a cloud snapshot, restores the DB and pulls any referenced
  /// external image blobs before restarting the app.
  Future<void> restoreFromCloud(CloudEntry entry) async {
    try {
      final file = await CloudBackupManager.fetchForRestore(entry);
      await restoreAndRestart(file);
    } on Exception catch (e) {
      emitPresentation(
        BackupListCubitEvent.restoreFailed(restoreErrorMessage(e)),
      );
    }
  }
}
