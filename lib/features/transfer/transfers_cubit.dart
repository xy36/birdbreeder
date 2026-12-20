import 'dart:typed_data';

import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:birdbreeder/services/transfer/transfer_reconciler.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transfers_cubit.freezed.dart';

/// What "My transfers" and "Accept a transfer" show.
@freezed
abstract class TransfersState with _$TransfersState {
  /// Creates the state.
  const factory TransfersState({
    @Default(<ServerTransfer>[]) List<ServerTransfer> outgoing,
    @Default(<ServerTransfer>[]) List<ServerTransfer> received,

    /// Open transfers sent directly to this account (issue #134).
    @Default(<ServerTransfer>[]) List<ServerTransfer> incoming,
    @Default(false) bool loading,
    @Default(false) bool busy,
  }) = _TransfersState;
}

/// One-off results for the UI.
@freezed
sealed class TransfersEvent with _$TransfersEvent {
  /// A call failed with [error].
  const factory TransfersEvent.failed(TransferError error) = TransfersFailed;

  /// A transfer was withdrawn.
  const factory TransfersEvent.revoked() = TransfersRevoked;

  /// [count] accepted transfers were applied to the local data.
  const factory TransfersEvent.reconciled(int count) = TransfersReconciled;

  /// A package is ready for the import preview.
  const factory TransfersEvent.openImport(Uint8List package) =
      TransfersOpenImport;
}

/// Lists, withdraws and accepts transfers; applies accepted ones (B-38a).
class TransfersCubit extends Cubit<TransfersState>
    with BlocPresentationMixin<TransfersState, TransfersEvent> {
  /// Creates the cubit.
  TransfersCubit(this._service, {TransferReconciler? reconciler})
      : _reconciler = reconciler,
        super(const TransfersState());

  final TransferService _service;
  final TransferReconciler? _reconciler;

  /// Applies accepted transfers, then loads all lists.
  Future<void> load() async {
    emit(state.copyWith(loading: true));
    try {
      final handled = await _reconciler?.run() ?? 0;
      if (handled > 0) emitPresentation(TransfersEvent.reconciled(handled));
      final outgoing = await _service.outgoing();
      final received = await _service.received();
      final incoming = await _service.incoming();
      emit(
        state.copyWith(
          outgoing: outgoing,
          received: received,
          incoming: incoming,
        ),
      );
    } on TransferException catch (error) {
      emitPresentation(TransfersEvent.failed(error.error));
    } finally {
      if (!isClosed) emit(state.copyWith(loading: false));
    }
  }

  /// Withdraws the open transfer [id].
  Future<void> revoke(String id) => _run(() async {
        await _service.revoke(id);
        emit(
          state.copyWith(
            outgoing: [
              for (final t in state.outgoing)
                if (t.id != id) t,
            ],
          ),
        );
        emitPresentation(const TransfersEvent.revoked());
      });

  /// Takes the transfer with [code] and hands its package to the import.
  Future<void> accept(String code, {BuyerProfile? profile}) => _run(() async {
        final transfer = await _service.accept(code, profile: profile);
        emitPresentation(
          TransfersEvent.openImport(await _service.download(transfer)),
        );
      });

  /// Downloads a received package again, e.g. after a cancelled import.
  Future<void> importAgain(ServerTransfer transfer) => _run(() async {
        emitPresentation(
          TransfersEvent.openImport(await _service.download(transfer)),
        );
      });

  Future<void> _run(Future<void> Function() call) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true));
    try {
      await call();
    } on TransferException catch (error) {
      emitPresentation(TransfersEvent.failed(error.error));
    } finally {
      if (!isClosed) emit(state.copyWith(busy: false));
    }
  }
}
