part of 'foreign_birds_cubit.dart';

/// Where taking over birds as sold stands.
enum ForeignBirdsStatus {
  /// The user is choosing birds.
  choosing,

  /// Birds are being written.
  working,

  /// The backup failed, so nothing was changed.
  backupFailed,

  /// The chosen birds are taken over.
  done,
}

/// The user's choice and its progress.
@freezed
abstract class ForeignBirdsState with _$ForeignBirdsState {
  /// Creates a state.
  const factory ForeignBirdsState({
    /// Birds the user chose or left out, against what was suggested.
    @Default({}) Map<String, bool> choices,
    @Default(ForeignBirdsStatus.choosing) ForeignBirdsStatus status,

    /// The birds taken over, as they were before.
    @Default([]) List<Bird> before,
  }) = _ForeignBirdsState;
}
