import 'dart:developer' as developer;

import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'link_sync_cubit.freezed.dart';

/// Where switching on the sync for this device stands.
@freezed
sealed class LinkSyncState with _$LinkSyncState {
  /// Asking the server what linking would do.
  const factory LinkSyncState.loading() = LinkSyncLoading;

  /// Waiting for the user to confirm [plan].
  const factory LinkSyncState.ready(LinkPlan plan) = LinkSyncReady;

  /// Waiting for the user to confirm merging, as [preview] shows (#132).
  const factory LinkSyncState.mergePreview(MergePreview preview) =
      LinkSyncMergePreview;

  /// Uploading ([sent] of [total]) or taking over the account's Bestand.
  const factory LinkSyncState.working({
    @Default(false) bool adopting,
    @Default(false) bool merging,
    @Default(0) int sent,
    @Default(0) int total,
  }) = LinkSyncWorking;

  /// The device syncs; with [pending], the rest goes up in the background.
  const factory LinkSyncState.done({@Default(false) bool pending}) =
      LinkSyncDone;

  /// Something failed; the user can try again.
  const factory LinkSyncState.failed() = LinkSyncFailed;
}

/// Shows what linking would do, runs it and reports progress.
class LinkSyncCubit extends Cubit<LinkSyncState> {
  /// Creates the cubit for [userId]; [onLinked] starts the sync. With
  /// [automatic], it links without asking unless data could be lost (B-96).
  LinkSyncCubit({
    required SyncLinker linker,
    required String userId,
    required void Function() onLinked,
    this.automatic = false,
  })  : _linker = linker,
        _userId = userId,
        _onLinked = onLinked,
        super(const LinkSyncState.loading());

  final SyncLinker _linker;
  final String _userId;
  final void Function() _onLinked;

  /// Whether a plan that loses nothing runs without a question.
  final bool automatic;

  /// Works out the plan.
  Future<void> load() async {
    emit(const LinkSyncState.loading());
    try {
      final plan = await _linker.plan();
      emit(LinkSyncState.ready(plan));
      if (automatic && !_needsAnswer(plan)) await confirm();
    } on Object catch (error, stackTrace) {
      _fail(error, stackTrace);
    }
  }

  /// Whether running [plan] could replace something the user wants to keep.
  static bool _needsAnswer(LinkPlan plan) => switch (plan) {
        LinkUpload(:final overwrites) => overwrites,
        LinkAdopt(:final localRecords) => localRecords > 0,
      };

  /// Runs the confirmed plan.
  Future<void> confirm() async {
    final current = state;
    if (current is! LinkSyncReady) return;
    await _link(adopting: current.plan is LinkAdopt);
  }

  /// Takes the account's Bestand instead of overwriting it with the one on
  /// this device.
  Future<void> keepAccount() async {
    if (state is LinkSyncReady) await _link(adopting: true);
  }

  Future<void> _link({required bool adopting}) async {
    emit(LinkSyncState.working(adopting: adopting));
    try {
      if (adopting) {
        await _linker.adopt(_userId);
      } else {
        await _linker.upload(
          _userId,
          onProgress: (sent, total) => emit(
            LinkSyncState.working(sent: sent, total: total),
          ),
        );
      }
      _onLinked();
      emit(const LinkSyncState.done());
    } on Object catch (error, stackTrace) {
      if (_linker.link.linkedUser == _userId) {
        // Every record is queued; the sync finishes the upload.
        _onLinked();
        emit(const LinkSyncState.done(pending: true));
        return;
      }
      _fail(error, stackTrace);
    }
  }

  /// Works out what merging the local records into the account's Bestand
  /// would do.
  Future<void> previewMerge() async {
    emit(const LinkSyncState.loading());
    try {
      final preview = await _linker.previewMerge();
      emit(LinkSyncState.mergePreview(preview));
    } on Object catch (error, stackTrace) {
      _fail(error, stackTrace);
    }
  }

  /// Runs the merge the user saw in the preview.
  Future<void> confirmMerge() async {
    if (state is! LinkSyncMergePreview) return;
    emit(const LinkSyncState.working(merging: true));
    try {
      await _linker.merge(_userId);
      _onLinked();
      emit(const LinkSyncState.done());
    } on Object catch (error, stackTrace) {
      if (_linker.link.linkedUser == _userId) {
        // The records are merged and queued; the sync sends the rest.
        _onLinked();
        emit(const LinkSyncState.done(pending: true));
        return;
      }
      _fail(error, stackTrace);
    }
  }

  void _fail(Object error, StackTrace stackTrace) {
    developer.log(
      'Linking failed',
      name: 'birdbreeder.sync',
      level: 900,
      error: error,
      stackTrace: stackTrace,
    );
    emit(const LinkSyncState.failed());
  }
}
