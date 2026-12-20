import 'dart:developer' as developer;

import 'package:birdbreeder/services/workspace/shared_bestand_loader.dart';
import 'package:birdbreeder/services/workspace/shared_bestand_service.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_bestands_cubit.freezed.dart';

/// The Bestände of the account and the members of its own one.
@freezed
abstract class SharedBestandsState with _$SharedBestandsState {
  /// Creates the state.
  const factory SharedBestandsState({
    /// The shared Bestand shown on this device, `null` for the own one.
    String? activeId,
    @Default(true) bool loading,
    @Default(false) bool busy,

    /// The account's own Bestand on the server, `null` before it syncs.
    BestandSummary? own,
    @Default(<BestandSummary>[]) List<BestandSummary> joined,
    @Default(<BestandMember>[]) List<BestandMember> members,
    BestandInvite? invite,
    SharedBestandError? error,
  }) = _SharedBestandsState;
}

/// What the page reports once.
@freezed
sealed class SharedBestandsEvent with _$SharedBestandsEvent {
  /// A member was removed from the own Bestand.
  const factory SharedBestandsEvent.removed() = SharedBestandsRemoved;

  /// The account left a shared Bestand.
  const factory SharedBestandsEvent.left() = SharedBestandsLeft;

  /// A call failed.
  const factory SharedBestandsEvent.failed(SharedBestandError error) =
      SharedBestandsFailed;
}

/// Lists, joins, switches and manages shared Bestände (B-89 to B-92).
class SharedBestandsCubit extends Cubit<SharedBestandsState>
    with BlocPresentationMixin<SharedBestandsState, SharedBestandsEvent> {
  /// Creates the cubit for the signed-in [userId].
  ///
  /// [switchTo] restarts the app on a shared Bestand or, with `null`, on the
  /// own one. [shareName] shares the own name with the other members before joining
  /// or inviting; it may fail.
  SharedBestandsCubit({
    required SharedBestandService service,
    required SharedBestandLoader loader,
    required String userId,
    required Future<void> Function(String? id) switchTo,
    String? activeId,
    Future<void> Function()? shareName,
  })  : _service = service,
        _loader = loader,
        _userId = userId,
        _switchTo = switchTo,
        _shareName = shareName,
        super(SharedBestandsState(activeId: activeId));

  final SharedBestandService _service;
  final SharedBestandLoader _loader;
  final String _userId;
  final Future<void> Function(String? id) _switchTo;
  final Future<void> Function()? _shareName;

  /// Reads the Bestände and the members of the own one.
  Future<void> load() async {
    try {
      final all = await _service.mine();
      final own = all.where((b) => b.isOwner).firstOrNull;
      final members = own == null
          ? const <BestandMember>[]
          : await _service.members(own.id);
      emit(
        state.copyWith(
          loading: false,
          own: own,
          joined: [
            for (final b in all)
              if (!b.isOwner) b,
          ],
          members: members,
          error: null,
        ),
      );
    } on SharedBestandException catch (error) {
      emit(state.copyWith(loading: false, error: error.error));
    }
  }

  /// Creates a new invitation to the own Bestand.
  Future<void> invite() => _run(() async {
        final own = state.own;
        if (own == null) return;
        await _publishName();
        emit(state.copyWith(invite: await _service.invite(own.id)));
        await load();
      });

  /// Withdraws the open invitation.
  Future<void> revokeInvite() => _run(() async {
        final own = state.own;
        if (own == null) return;
        await _service.revokeInvite(own.id);
        emit(state.copyWith(invite: null));
      });

  /// Joins the Bestand behind [code], downloads it and shows it.
  Future<void> join(String code) => _run(() async {
        await _publishName();
        final bestand = await _service.join(code.trim());
        await _open(bestand.id);
      });

  /// Shows the shared Bestand [id], or the own one with `null`.
  Future<void> open(String? id) => _run(() async {
        if (id == state.activeId) return;
        await _open(id);
      });

  Future<void> _open(String? id) async {
    if (id != null) await _loader.load(id, _userId);
    await _switchTo(id);
  }

  /// Removes [userId] from the own Bestand.
  Future<void> remove(String userId) => _run(() async {
        final own = state.own;
        if (own == null) return;
        await _service.remove(own.id, userId);
        emitPresentation(const SharedBestandsEvent.removed());
        await load();
      });

  /// Leaves the shared Bestand [id] and forgets it on this device.
  Future<void> leave(String id) => _run(() async {
        await _service.leave(id);
        await _loader.forget(id);
        if (state.activeId == id) return _switchTo(null);
        emitPresentation(const SharedBestandsEvent.left());
        await load();
      });

  Future<void> _publishName() async {
    try {
      await _shareName?.call();
    } on Object catch (error, stackTrace) {
      developer.log(
        'Sharing the own name failed',
        name: 'birdbreeder.bestand',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _run(Future<void> Function() call) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true));
    try {
      await call();
    } on SharedBestandException catch (error) {
      emitPresentation(SharedBestandsEvent.failed(error.error));
    } on Object catch (error, stackTrace) {
      developer.log(
        'Bestand action failed',
        name: 'birdbreeder.bestand',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
      emitPresentation(
        const SharedBestandsEvent.failed(SharedBestandError.unknown),
      );
    } finally {
      if (!isClosed) emit(state.copyWith(busy: false));
    }
  }
}
