part of 'passport_import_cubit.dart';

/// Where the import of a passport stands.
@freezed
sealed class PassportImportState with _$PassportImportState {
  /// No file chosen yet.
  const factory PassportImportState.idle() = PassportImportIdle;

  /// The chosen file is being read.
  const factory PassportImportState.reading() = PassportImportReading;

  /// The preview: what the import will do, with the buyer's choices.
  const factory PassportImportState.preview({
    required PassportImportPlan plan,
    required PassportImportChoices choices,
    @Default(false) bool importing,
  }) = PassportImportPreview;

  /// The file could not be read.
  const factory PassportImportState.problem(PassportProblem problem) =
      PassportImportProblem;
}

/// One-off events for the page: the result of the import.
@freezed
sealed class PassportImportEvent with _$PassportImportEvent {
  /// The bird was imported.
  const factory PassportImportEvent.imported(Bird bird) = PassportImported;

  /// The import failed and was rolled back.
  const factory PassportImportEvent.failed() = PassportImportFailed;

  /// The plan has no room for the bird (B-96).
  const factory PassportImportEvent.limitReached() = PassportImportLimitReached;
}
