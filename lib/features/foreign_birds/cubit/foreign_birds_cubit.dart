import 'dart:developer' as developer;

import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/features/foreign_birds/foreign_birds.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'foreign_birds_cubit.freezed.dart';
part 'foreign_birds_state.dart';

/// Takes birds of other owners over as sold, and back again.
class ForeignBirdsCubit extends Cubit<ForeignBirdsState> {
  /// Creates the cubit writing to [records]; [backup] runs before a change.
  ForeignBirdsCubit(
    this.records, {
    this.backup = _snapshot,
  }) : super(const ForeignBirdsState());

  /// The app's records.
  final BirdBreederCubit records;

  /// Saves the data before it is changed.
  final Future<void> Function() backup;

  /// The browser keeps no snapshots.
  static Future<void> _snapshot() async {
    if (AppPlatform.isWeb) return;
    await BackupService.createSnapshot();
    await BackupService.rotateSnapshots();
  }

  /// The chosen ones of [birds]; those the user bred are chosen at first.
  List<Bird> chosen(ForeignBirds birds) => [
        ...birds.bred.where((b) => state.choices[b.id] ?? true),
        ...birds.others.where((b) => state.choices[b.id] ?? false),
      ];

  /// Chooses [birds] or leaves them out.
  void choose(Iterable<Bird> birds, {required bool chosen}) => emit(
        state.copyWith(
          choices: {
            ...state.choices,
            for (final bird in birds) bird.id: chosen,
          },
        ),
      );

  /// Records [birds] as sold to their owners.
  Future<void> takeOver(List<Bird> birds) async {
    final me = records.state.birdBreederResources.contacts.appUser?.id;
    if (me == null || birds.isEmpty) return;
    emit(state.copyWith(status: ForeignBirdsStatus.working));
    try {
      await backup();
    } on Object catch (e, s) {
      developer.log(
        'Backup before taking birds over failed',
        name: 'birdbreeder.foreign_birds',
        level: 1000,
        error: e,
        stackTrace: s,
      );
      emit(state.copyWith(status: ForeignBirdsStatus.backupFailed));
      return;
    }
    final changed = await records.updateBirds(
      [for (final bird in birds) ForeignBirds.asSold(bird, me: me)],
    );
    final ids = {for (final bird in changed) bird.id};
    emit(
      state.copyWith(
        status:
            ids.isEmpty ? ForeignBirdsStatus.choosing : ForeignBirdsStatus.done,
        before: birds.where((bird) => ids.contains(bird.id)).toList(),
      ),
    );
  }

  /// Puts the birds taken over back as they were.
  Future<void> undo() async {
    final before = state.before;
    emit(state.copyWith(status: ForeignBirdsStatus.working));
    final restored = {
      for (final bird in await records.updateBirds(before)) bird.id,
    };
    final left = before.where((b) => !restored.contains(b.id)).toList();
    emit(
      state.copyWith(
        status: left.isEmpty
            ? ForeignBirdsStatus.choosing
            : ForeignBirdsStatus.done,
        before: left,
      ),
    );
  }
}
