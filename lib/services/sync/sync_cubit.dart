import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:math';

import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_cubit.freezed.dart';

/// Where the sync of this device stands.
@freezed
sealed class SyncState with _$SyncState {
  /// No account is signed in; the device works local-only.
  const factory SyncState.off() = SyncOff;

  /// An account is signed in, but this device is not linked to it yet.
  ///
  /// [gone] tells that it was linked until the server's Bestand disappeared;
  /// the data stayed on the device.
  const factory SyncState.notLinked({@Default(false) bool gone}) =
      SyncNotLinked;

  /// Everything known is synced.
  const factory SyncState.idle({DateTime? lastSync, @Default(0) int pending}) =
      SyncIdle;

  /// Changes are being exchanged with the server.
  const factory SyncState.syncing({DateTime? lastSync}) = SyncSyncing;

  /// The last attempt failed; the next one runs at [retryAt].
  const factory SyncState.failed({
    required DateTime retryAt,
    required int attempt,
    DateTime? lastSync,
  }) = SyncFailed;

  /// The server no longer accepts the session; the user must sign in again.
  const factory SyncState.signInRequired({DateTime? lastSync}) =
      SyncSignInRequired;

  /// The Bestand is over its plan after the grace period (B-08): the server
  /// takes changes again once it is back within the limit.
  const factory SyncState.paused({DateTime? lastSync}) = SyncPaused;

  /// The device was offline so long that the server forgot deletions it
  /// never saw: it must load the Bestand anew ([SyncCubit.resync]).
  const factory SyncState.resyncRequired({DateTime? lastSync}) =
      SyncResyncRequired;

  /// The server no longer serves this app version (B-62): changes are kept
  /// on the device and go up once the app is updated to [minimum].
  const factory SyncState.outdated({String? minimum, DateTime? lastSync}) =
      SyncOutdated;
}

/// Opens the engine for [user], or `null` while the device is not linked.
typedef SyncConnector = Future<SyncEngine?> Function(AccountUser user);

/// Runs the sync of this device: when, how often, and what after a failure.
///
/// It syncs when an account is signed in and the device is linked, shortly
/// after local changes ([debounce]), every [interval], when the app returns
/// to the foreground and when the user asks. A failed attempt is retried
/// with exponential backoff and jitter, at most [maxBackoff] apart, so many
/// devices coming back online do not hit the server at the same moment.
class SyncCubit extends Cubit<SyncState> {
  /// Creates the cubit; [start] sets it going.
  SyncCubit({
    required AccountService account,
    required SyncTracker tracker,
    required SyncConnector connect,
    Future<void> Function(SyncEngine engine)? afterSync,
    Future<void> Function(String userId)? reload,
    Future<void> Function()? onGone,
    this.debounce = const Duration(seconds: 2),
    this.interval = const Duration(minutes: 5),
    this.firstBackoff = const Duration(seconds: 5),
    this.maxBackoff = const Duration(minutes: 5),
    Random? random,
    DateTime Function()? clock,
  })  : _account = account,
        _tracker = tracker,
        _connect = connect,
        _afterSync = afterSync,
        _reload = reload,
        _onGone = onGone,
        _random = random ?? Random(),
        _clock = clock ?? DateTime.now,
        super(const SyncState.off());

  final AccountService _account;
  final SyncTracker _tracker;
  final SyncConnector _connect;
  final Future<void> Function(SyncEngine engine)? _afterSync;

  /// Replaces the local Bestand with the server's for the user.
  final Future<void> Function(String userId)? _reload;

  /// Separates the local data from a Bestand the server no longer has.
  final Future<void> Function()? _onGone;
  final Random _random;
  final DateTime Function() _clock;

  /// Wait after a local change before syncing, to bundle quick edits.
  final Duration debounce;

  /// Time between syncs while nothing else triggers one.
  final Duration interval;

  /// Wait before the first retry.
  final Duration firstBackoff;

  /// Longest wait between retries.
  final Duration maxBackoff;

  SyncEngine? _engine;
  String? _userId;
  DateTime? _lastSync;
  int _attempt = 0;
  bool _again = false;
  Future<void>? _running;
  Timer? _timer;
  StreamSubscription<AccountUser?>? _accountSubscription;
  StreamSubscription<void>? _changeSubscription;
  AppLifecycleListener? _lifecycle;

  /// Follows the account and local changes, and the app's lifecycle unless
  /// [followLifecycle] is false.
  Future<void> start({bool followLifecycle = true}) async {
    _accountSubscription = _account.changes.listen(_onAccount);
    _changeSubscription = _tracker.changes.listen((_) => _onLocalChange());
    if (followLifecycle) _lifecycle = AppLifecycleListener(onResume: onResumed);
    await _onAccount(_account.current);
  }

  /// Syncs now, also after a failure or a rejected session.
  Future<void> syncNow() async {
    if (_engine == null) {
      final user = _account.current;
      if (user != null) await _attach(user);
      return;
    }
    _attempt = 0;
    await _sync();
  }

  /// Loads the Bestand anew from the server after [SyncResyncRequired]; the
  /// device's own changes went up before the server asked for it.
  Future<void> resync() async {
    final user = _account.current;
    final reload = _reload;
    if (user == null || reload == null) return;
    _detach();
    emit(SyncState.syncing(lastSync: _lastSync));
    try {
      await reload(user.id);
    } on Object catch (error, stackTrace) {
      developer.log(
        'Reloading the Bestand failed',
        name: 'birdbreeder.sync',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
      if (!isClosed) emit(const SyncState.resyncRequired());
      return;
    }
    if (!isClosed) await _attach(user);
  }

  /// Stops syncing this device, for example before it leaves its Bestand;
  /// the account stays signed in.
  void disconnect() {
    _detach();
    if (_userId != null) emit(const SyncState.notLinked());
  }

  /// Syncs when the app returns to the foreground, unless a retry is due.
  Future<void> onResumed() async {
    if (state is SyncIdle) await _sync();
  }

  Future<void> _onAccount(AccountUser? user) async {
    if (user?.id == _userId && (user == null || _engine != null)) return;
    _detach();
    _userId = user?.id;
    if (user == null) {
      emit(const SyncState.off());
      return;
    }
    await _attach(user);
  }

  Future<void> _attach(AccountUser user) async {
    final engine = await _connect(user);
    if (isClosed || _userId != user.id) return;
    if (engine == null) {
      emit(const SyncState.notLinked());
      return;
    }
    _engine = engine;
    _tracker.engine = engine;
    _attempt = 0;
    await _sync();
  }

  void _detach() {
    _timer?.cancel();
    _tracker.engine = null;
    _engine = null;
    _lastSync = null;
  }

  void _onLocalChange() {
    if (_engine == null || state is SyncFailed) return;
    _schedule(debounce);
  }

  void _schedule(Duration wait) {
    _timer?.cancel();
    _timer = Timer(wait, _sync);
  }

  Future<void> _sync() {
    // Only an update or loading the Bestand anew helps.
    if (state is SyncOutdated || state is SyncResyncRequired) {
      return Future.value();
    }
    if (_running != null) {
      _again = true;
      return _running!;
    }
    return _running = _syncOnce().whenComplete(() => _running = null);
  }

  Future<void> _syncOnce() async {
    do {
      _again = false;
      final engine = _engine;
      if (engine == null || isClosed) return;
      _timer?.cancel();
      emit(SyncState.syncing(lastSync: _lastSync));
      try {
        await engine.push();
        await engine.pull();
        if (_superseded(engine)) continue;
        await _runAfterSync(engine);
        if (_superseded(engine)) continue;
        _attempt = 0;
        _lastSync = _clock();
        emit(
          SyncState.idle(lastSync: _lastSync, pending: await engine.pending()),
        );
        _schedule(interval);
      } on Object catch (error, stackTrace) {
        if (_superseded(engine)) continue;
        _fail(error, stackTrace);
        return;
      }
    } while (_again);
  }

  /// Whether [engine] was replaced or the cubit closed while it synced.
  ///
  /// A replacement runs the loop again with the new engine: its own sync
  /// request only joined this run, so ending here would leave the state on
  /// syncing for good.
  bool _superseded(SyncEngine engine) {
    if (engine == _engine && !isClosed) return false;
    _again = !isClosed;
    return true;
  }

  /// Moves the photo files; a failure is logged and retried next time, so
  /// a slow photo never holds back the records.
  Future<void> _runAfterSync(SyncEngine engine) async {
    try {
      await _afterSync?.call(engine);
    } on Object catch (error, stackTrace) {
      developer.log(
        'Photo sync failed',
        name: 'birdbreeder.sync',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  void _fail(Object error, StackTrace stackTrace) {
    developer.log(
      'Sync failed',
      name: 'birdbreeder.sync',
      level: 900,
      error: error,
      stackTrace: stackTrace,
    );
    if (error is SyncTransportException && error.statusCode == 426) {
      _timer?.cancel();
      emit(
        SyncState.outdated(
          minimum: minimumVersionOf(error),
          lastSync: _lastSync,
        ),
      );
      return;
    }
    if (error is SyncTransportException &&
        error.statusCode == 409 &&
        error.body.contains('resync required')) {
      _timer?.cancel();
      emit(SyncState.resyncRequired(lastSync: _lastSync));
      return;
    }
    if (isBestandGone(error)) {
      unawaited(_leaveGoneBestand());
      return;
    }
    if (error is SyncTransportException && error.statusCode == 401) {
      emit(SyncState.signInRequired(lastSync: _lastSync));
      return;
    }
    if (isPausedByServer(error)) {
      // Waiting longer does not help: the next local change or the regular
      // interval tries again, so selling a bird lifts the pause at once.
      _attempt = 0;
      emit(SyncState.paused(lastSync: _lastSync));
      _schedule(interval);
      return;
    }
    _attempt++;
    final wait = backoff(_attempt);
    emit(
      SyncState.failed(
        retryAt: _clock().add(wait),
        attempt: _attempt,
        lastSync: _lastSync,
      ),
    );
    _schedule(wait);
  }

  /// The minimum version the server named when it refused this app.
  static String? minimumVersionOf(SyncTransportException error) {
    try {
      final body = jsonDecode(error.body);
      return body is Map ? body['details'] as String? : null;
    } on FormatException {
      return null;
    }
  }

  /// Whether [error] says the server no longer has this device's Bestand.
  static bool isBestandGone(Object error) =>
      error is SyncTransportException &&
      error.statusCode == 403 &&
      error.body.contains('not a member');

  Future<void> _leaveGoneBestand() async {
    _detach();
    try {
      await _onGone?.call();
    } on Object catch (error, stackTrace) {
      developer.log(
        'Separating from a deleted Bestand failed',
        name: 'birdbreeder.sync',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
    }
    if (!isClosed) emit(const SyncState.notLinked(gone: true));
  }

  /// Whether [error] is the server refusing changes of a paused Bestand.
  static bool isPausedByServer(Object error) =>
      error is SyncTransportException && error.body.contains('sync paused');

  /// The wait before retry number [attempt]: doubling from [firstBackoff],
  /// capped at [maxBackoff], then shortened by a random share of up to half.
  @visibleForTesting
  Duration backoff(int attempt) {
    final doubled = firstBackoff * pow(2, min(attempt - 1, 20)).toInt();
    final capped = doubled > maxBackoff ? maxBackoff : doubled;
    return capped * (0.5 + _random.nextDouble() / 2);
  }

  @override
  Future<void> close() async {
    _detach();
    _lifecycle?.dispose();
    await _accountSubscription?.cancel();
    await _changeSubscription?.cancel();
    return super.close();
  }
}
