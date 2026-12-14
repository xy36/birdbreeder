import 'dart:developer' as developer;

import 'package:birdbreeder/services/sync/sync_cleanup.dart';
import 'package:bloc/bloc.dart';

/// Holds the duplicates found after a sync and merges them (B-16c).
class DuplicatesCubit extends Cubit<List<DuplicateGroup>> {
  /// Creates the cubit on [cleanup].
  DuplicatesCubit(this.cleanup) : super(const []);

  /// Finds and merges the records.
  final SyncCleanup cleanup;

  /// Looks for duplicates again.
  Future<void> refresh() async {
    try {
      final groups = await cleanup.duplicates();
      if (!isClosed) emit(groups);
    } on Object catch (error, stackTrace) {
      developer.log(
        'Looking for duplicates failed',
        name: 'birdbreeder.sync',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// Keeps [keep] of [group] and merges the others into it.
  Future<void> keep(DuplicateGroup group, String keep) async {
    await cleanup.merge(
      group.kind,
      keep: keep,
      others: [for (final entry in group.entries) entry.id],
    );
    await refresh();
  }
}
