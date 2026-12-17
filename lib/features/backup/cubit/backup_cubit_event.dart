import 'package:freezed_annotation/freezed_annotation.dart';

part 'backup_cubit_event.freezed.dart';

@freezed
class BackupCubitEvent with _$BackupCubitEvent {
  const factory BackupCubitEvent.created() = BackupCreated;

  /// The backup holds the data only; its photos were too large to carry.
  const factory BackupCubitEvent.createdWithoutPhotos() =
      BackupCreatedWithoutPhotos;

  /// The photos were saved as [parts] zip files.
  const factory BackupCubitEvent.photosDownloaded(int parts) =
      BackupPhotosDownloaded;

  /// There were no photos to save.
  const factory BackupCubitEvent.noPhotos() = BackupNoPhotos;

  /// [count] photos were put back from photo files.
  const factory BackupCubitEvent.photosImported(int count) =
      BackupPhotosImported;
  const factory BackupCubitEvent.createFailed(String message) =
      BackupCreateFailed;
  const factory BackupCubitEvent.shareFailed(String message) =
      BackupShareFailed;
  const factory BackupCubitEvent.restoreFailed(String message) =
      BackupRestoreFailed;
}
