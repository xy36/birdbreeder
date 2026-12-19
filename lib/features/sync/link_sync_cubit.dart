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

  /// The plan allows fewer active birds than the Bestand has (B-06).
  const factory LinkSyncState.overLimit({
    required int activeBirds,
    required int limit,
  }) = LinkSyncOverLimit;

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
  /// Creates the cubit for [userId]; [onLinked] starts the sync.
  LinkSyncCubit({
    required SyncLinker linker,
    required String userId,
    required void Function() onLinked,
  })  : _linker = linker,
        _userId = userId,
        _onLinked = onLinked,
        super(const LinkSyncState.loading());

  final SyncLinker _linker;
  final String _userId;
  final void Function() _onLinked;

  /// Works out the plan.
  Future<void> load() async {
    emit(const LinkSyncState.loading());
    try {
      final plan = await _linker.plan();
      final limit = plan is LinkUpload ? plan.birdLimit : null;
      if (plan is LinkUpload && limit != null && plan.activeBirds > limit) {
        emit(
          LinkSyncState.overLimit(
            activeBirds: plan.activeBirds,
            limit: limit,
          ),
        );
        return;
      }
      emit(LinkSyncState.ready(plan));
    } on Object catch (error, stackTrace) {
      _fail(error, stackTrace);
    }
  }

  /// Runs the confirmed plan.
  Future<void> confirm() async {
    final current = state;
    if (current is! LinkSyncReady) return;
    final adopting = current.plan is LinkAdopt;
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
    } on LinkOverLimitException catch (e) {
      emit(LinkSyncState.overLimit(activeBirds: e.activeBirds, limit: e.limit));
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
      final limit = preview.birdLimit;
      if (limit != null && preview.activeBirds > limit) {
        emit(
          LinkSyncState.overLimit(
            activeBirds: preview.activeBirds,
            limit: limit,
          ),
        );
        return;
      }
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
    } on LinkOverLimitException catch (e) {
      emit(LinkSyncState.overLimit(activeBirds: e.activeBirds, limit: e.limit));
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
