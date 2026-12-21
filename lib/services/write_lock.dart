import 'dart:async';

/// Keeps the records on this device from being changed while they may only
/// be viewed and exported (B-99).
///
/// Everything the user edits goes through the record repositories and the
/// trash, and both ask here first. The sync and a restore are not held up:
/// they are the way out of the lock.
class WriteLock {
  final StreamController<void> _refusals = StreamController.broadcast();

  /// Whether changes are refused at the moment.
  bool isLocked = false;

  /// Fires for each refused change, so the app can say why.
  Stream<void> get refusals => _refusals.stream;

  /// Whether a change must not happen; reports it when so.
  bool refuses() {
    if (isLocked) _refusals.add(null);
    return isLocked;
  }

  /// Ends [refusals].
  Future<void> dispose() => _refusals.close();
}

/// A change was refused by the [WriteLock].
class RecordsLockedException implements Exception {
  /// Creates the exception.
  const RecordsLockedException();

  @override
  String toString() => 'RecordsLockedException: an account is needed';
}
