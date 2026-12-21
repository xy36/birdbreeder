import 'dart:async';
import 'dart:developer' as developer;

import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:birdbreeder/services/write_lock.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The entries of the trash; `null` until the first read arrives.
class TrashCubit extends Cubit<List<TrashEntry>?> {
  /// Follows the given trash from now on.
  TrashCubit(this._trash) : super(null) {
    _subscription = _trash.watch().listen(
          emit,
          onError: (Object error, StackTrace stackTrace) => developer.log(
            'Reading the trash failed',
            name: 'birdbreeder.trash',
            level: 1000,
            error: error,
            stackTrace: stackTrace,
          ),
        );
  }

  final TrashService _trash;
  late final StreamSubscription<List<TrashEntry>> _subscription;

  /// Brings [entry] back with what was deleted together with it.
  ///
  /// Returns `false` while the records may only be viewed.
  Future<bool> restore(TrashEntry entry) =>
      _unlessLocked(() => _trash.restore(entry.kind, entry.id));

  /// Removes [entry] and what went with it for good.
  Future<bool> purge(TrashEntry entry) =>
      _unlessLocked(() => _trash.purge(entry.kind, entry.id));

  /// The lock itself tells the user why nothing happened.
  static Future<bool> _unlessLocked(Future<void> Function() change) async {
    try {
      await change();
      return true;
    } on RecordsLockedException {
      return false;
    }
  }

  /// Days until [entry] is removed for good, rounded up and at least zero,
  /// so a record deleted just now shows the full 30 days.
  static int daysLeft(TrashEntry entry, DateTime now) {
    final left = entry.deletedAt.add(TrashService.keep).difference(now);
    final days = (left.inMinutes / Duration.minutesPerDay).ceil();
    return days.clamp(0, TrashService.keep.inDays);
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
