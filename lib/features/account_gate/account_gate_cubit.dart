import 'dart:async';

import 'package:birdbreeder/features/account_gate/account_grace.dart';
import 'package:birdbreeder/features/account_gate/demo_mode.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/write_lock.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_gate_cubit.freezed.dart';

/// What stands between the user and the app.
@freezed
sealed class AccountGateState with _$AccountGateState {
  /// Nothing; with [demo], the example Bestand is shown.
  ///
  /// [daysLeft] is set while data from before the account requirement is
  /// used without an account; at `0` it can only be viewed and exported.
  const factory AccountGateState.open({
    @Default(false) bool demo,
    int? daysLeft,
  }) = AccountGateOpen;

  /// No account and no data: sign in, register or look at the demo.
  const factory AccountGateState.welcome() = AccountGateWelcome;

  /// Signed in as [userId]; the Bestand still has to be connected.
  const factory AccountGateState.linking(String userId) = AccountGateLinking;

  /// Signed in, but the data on this device belongs to another account.
  const factory AccountGateState.foreignData() = AccountGateForeignData;
}

/// Decides whether the app may open (B-96): it needs an account whose
/// Bestand this device shows.
///
/// Never locks anybody out of data that is on the device: without an
/// account it stays open for it, read-only once [AccountGrace] is over, and
/// connecting can be put off while the server is out of reach.
class AccountGateCubit extends Cubit<AccountGateState> {
  /// Creates the gate and follows [account]. Without a server both
  /// [account] and [link] are `null` and it stays open.
  AccountGateCubit({
    required this.account,
    required this.link,
    required this.demo,
    required this.grace,
    required this.lock,
    required this.hasLocalData,
    required this.leaveDemo,
    this.showsShared = false,
  }) : super(const AccountGateState.open()) {
    refresh();
    _subscription = account?.changes.listen((_) => refresh());
  }

  /// The online account, or `null` in a build without a server.
  final AccountService? account;

  /// The account this device's Bestand is linked to.
  final SyncLink? link;

  /// Whether the example Bestand is shown.
  final DemoMode demo;

  /// How long existing data stays editable without an account.
  final AccountGrace grace;

  /// Closed while the data can only be viewed.
  final WriteLock lock;

  /// Whether the user's own records are on this device.
  final bool Function() hasLocalData;

  /// Removes the example Bestand and starts the app again.
  final Future<void> Function() leaveDemo;

  /// Whether a shared Bestand is open, which is linked on its own (B-91).
  final bool showsShared;

  StreamSubscription<AccountUser?>? _subscription;
  bool _postponed = false;

  /// Decides anew, for example after the Bestand was connected.
  void refresh() {
    if (isClosed) return;
    final next = _decide();
    lock.isLocked = next is AccountGateOpen && next.daysLeft == 0;
    emit(next);
  }

  /// Decides anew after the records on this device changed.
  ///
  /// Only while signed out: when signing out empties the device, the account
  /// is still there for a moment and must not load everything back.
  void recordsChanged() {
    if (account?.current == null) refresh();
  }

  /// Opens the app without connecting the Bestand; the next start tries
  /// again.
  void postpone() {
    _postponed = true;
    refresh();
  }

  AccountGateState _decide() {
    final account = this.account;
    if (account == null || showsShared) return const AccountGateState.open();
    final user = account.current;
    if (demo.isActive) {
      if (user != null) unawaited(leaveDemo());
      return const AccountGateState.open(demo: true);
    }
    final linked = link?.linkedUser;
    if (user == null) {
      if (linked != null) return const AccountGateState.open();
      return hasLocalData()
          ? AccountGateState.open(daysLeft: grace.daysLeft())
          : const AccountGateState.welcome();
    }
    if (linked == user.id || _postponed) return const AccountGateState.open();
    if (linked != null) return const AccountGateState.foreignData();
    return AccountGateState.linking(user.id);
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
