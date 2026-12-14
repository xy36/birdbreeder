import 'dart:async';
import 'dart:developer' as developer;

import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/transfer/transfer_reconciler.dart';
import 'package:flutter/widgets.dart';

/// Applies accepted transfers without the seller opening "My transfers".
///
/// B-38a: the seller's bird is marked sold as soon as the buyer accepts. This
/// runs the [TransferReconciler] once at app start when signed in, after every
/// sign-in, and when the app comes back to the foreground (at most once per
/// [minInterval]). A failed run, for example offline, is only logged: the next
/// trigger tries again, and the reconciler never applies anything twice.
class TransferAutoReconcile {
  /// Creates the trigger; call [start] to begin.
  TransferAutoReconcile({
    required AccountService account,
    required TransferReconciler reconciler,
    this.minInterval = const Duration(minutes: 1),
    DateTime Function()? clock,
  })  : _account = account,
        _reconciler = reconciler,
        _clock = clock ?? DateTime.now;

  final AccountService _account;
  final TransferReconciler _reconciler;
  final DateTime Function() _clock;

  /// Shortest gap between two runs triggered by the app resuming.
  final Duration minInterval;

  StreamSubscription<AccountUser?>? _changes;
  AppLifecycleListener? _lifecycle;
  String? _lastUserId;
  DateTime? _lastRun;

  /// Runs now if signed in and follows sign-ins from then on.
  ///
  /// With [followLifecycle] the app returning to the foreground also triggers
  /// a run; tests without a running app pass `false`.
  void start({bool followLifecycle = true}) {
    _changes = _account.changes.listen(_onAccount);
    _onAccount(_account.current);
    if (followLifecycle) {
      _lifecycle = AppLifecycleListener(onResume: () => unawaited(onResumed()));
    }
  }

  /// Runs unless the last run was less than [minInterval] ago.
  Future<int> onResumed() async {
    final last = _lastRun;
    if (last != null && _clock().difference(last) < minInterval) return 0;
    return _run();
  }

  void _onAccount(AccountUser? user) {
    // The SDK reports the current session again right after subscribing; only
    // a different user, i.e. a real sign-in, warrants another run.
    if (user?.id == _lastUserId) return;
    _lastUserId = user?.id;
    if (user != null) unawaited(_run());
  }

  Future<int> _run() async {
    if (_account.current == null) return 0;
    _lastRun = _clock();
    try {
      return await _reconciler.run();
    } on Object catch (error, stackTrace) {
      developer.log(
        'Applying accepted transfers failed, retrying at the next trigger',
        name: 'birdbreeder.transfer',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
      return 0;
    }
  }

  /// Stops following sign-ins and the app lifecycle.
  Future<void> dispose() async {
    _lifecycle?.dispose();
    await _changes?.cancel();
  }
}
