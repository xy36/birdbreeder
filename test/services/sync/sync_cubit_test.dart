import 'dart:async';

import 'dart:math';

import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:drift/native.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';

import '../account/fake_account_service.dart';
import 'fake_sync_server.dart';

/// A server that counts sync rounds and can be told to fail the next ones.
class _FlakyServer implements SyncTransport {
  final server = FakeSyncServer();
  final failures = <Exception>[];
  int pushes = 0;
  int rounds = 0;

  void _maybeFail() {
    if (failures.isNotEmpty) throw failures.removeAt(0);
  }

  @override
  Future<void> link(String workspaceId) => server.link(workspaceId);

  @override
  Future<void> push(String workspaceId, List<SyncChange> changes) async {
    pushes++;
    await server.push(workspaceId, changes);
  }

  @override
  Future<SyncPage> pull(
    String workspaceId,
    int cursor, {
    int maxRows = 500,
    int? since,
  }) async {
    rounds++;
    _maybeFail();
    return server.pull(workspaceId, cursor, maxRows: maxRows, since: since);
  }
}

/// Always returns the same share, so backoff waits are predictable.
class _FixedRandom implements Random {
  _FixedRandom(this.value);
  final double value;
  @override
  double nextDouble() => value;
  @override
  bool nextBool() => false;
  @override
  int nextInt(int max) => 0;
}

const _user = AccountUser(id: 'u1', email: 'a@b.c', emailConfirmed: true);

/// Pins the sync's state machine: when it runs, what a failure leads to, and
/// that a device without account or link keeps its data to itself.
void main() {
  late AppDatabase db;
  late SyncTracker tracker;
  late _FlakyServer server;
  late FakeAccountService account;
  late bool linked;
  late DateTime now;

  SyncCubit cubit({
    Future<void> Function(String userId)? reload,
    Future<void> Function()? onGone,
  }) =>
      SyncCubit(
        account: account,
        tracker: tracker,
        reload: reload,
        onGone: onGone,
        connect: (user) async {
          if (!linked) return null;
          final engine = SyncEngine(
            db: db,
            transport: server,
            workspaceId: 'w-${user.id}',
            deviceId: 'a',
          );
          await engine.open();
          return engine;
        },
        random: _FixedRandom(1),
        clock: () => now,
      );

  Future<void> writeBird(String id) async {
    await tracker.recordRow(
      'birds',
      id,
      () => db.customStatement(
        "INSERT INTO birds (id, ringnumber) VALUES ('$id', 'DE-$id')",
      ),
    );
  }

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tracker = SyncTracker(db);
    server = _FlakyServer();
    account = FakeAccountService(user: _user);
    linked = true;
    now = DateTime.utc(2026, 12, 14, 10);
  });
  tearDown(() => db.close());

  void run(void Function(FakeAsync async) body) => fakeAsync((async) {
        body(async);
        async.flushMicrotasks();
      });

  test('stays off without an account', () {
    run((async) {
      account = FakeAccountService();
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();

      expect(sync.state, const SyncState.off());
      expect(tracker.active, isFalse);
      sync.close();
    });
  });

  test('waits for the link while the device is not linked', () {
    run((async) {
      linked = false;
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();

      expect(sync.state, const SyncState.notLinked());
      expect(tracker.active, isFalse);
      sync.close();
    });
  });

  test('syncs once linked and records local writes from then on', () {
    run((async) {
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();

      expect(sync.state, SyncState.idle(lastSync: now));
      expect(tracker.active, isTrue);
      sync.close();
    });
  });

  test('a second connect during the first sync still ends idle', () {
    run((async) {
      // On start the account is reported twice, so a second engine replaces
      // the first while it pulls; the sync goes on with the new one.
      final sync = cubit()..start(followLifecycle: false);
      unawaited(sync.syncNow());
      async.flushMicrotasks();

      expect(sync.state, SyncState.idle(lastSync: now));
      sync.close();
    });
  });

  test('pushes local changes after the debounce, bundled', () {
    run((async) {
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();
      final before = server.pushes;

      writeBird('b1');
      async
        ..flushMicrotasks()
        ..elapse(const Duration(seconds: 1));
      writeBird('b2');
      async
        ..flushMicrotasks()
        ..elapse(const Duration(seconds: 1));
      expect(server.pushes, before, reason: 'still within the debounce');

      async.elapse(const Duration(seconds: 1));
      expect(server.pushes, before + 1);
      expect(sync.state, isA<SyncIdle>());
      sync.close();
    });
  });

  test('syncs again after the interval', () {
    run((async) {
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();
      final before = server.rounds;

      async.elapse(const Duration(minutes: 4));
      expect(server.rounds, before);
      async.elapse(const Duration(minutes: 1));
      expect(server.rounds, greaterThan(before));
      sync.close();
    });
  });

  test('retries a failure with growing waits and recovers', () {
    run((async) {
      server.failures.addAll([Exception('offline'), Exception('offline')]);
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();

      expect(
        sync.state,
        SyncState.failed(
          retryAt: now.add(const Duration(seconds: 5)),
          attempt: 1,
        ),
      );
      async.elapse(const Duration(seconds: 5));
      expect(
        sync.state,
        SyncState.failed(
          retryAt: now.add(const Duration(seconds: 10)),
          attempt: 2,
        ),
      );
      async.elapse(const Duration(seconds: 9));
      expect(sync.state, isA<SyncFailed>(), reason: 'second wait not over');
      async.elapse(const Duration(seconds: 1));
      expect(sync.state, SyncState.idle(lastSync: now));
      sync.close();
    });
  });

  test('a local change does not cut a retry wait short', () {
    run((async) {
      server.failures.add(Exception('offline'));
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();
      final before = server.rounds;

      writeBird('b1');
      async
        ..flushMicrotasks()
        ..elapse(const Duration(seconds: 3));
      expect(server.rounds, before);
      async.elapse(const Duration(seconds: 2));
      expect(server.rounds, greaterThan(before));
      sync.close();
    });
  });

  test('coming back to the foreground syncs, but not during a retry wait', () {
    run((async) {
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();
      final before = server.rounds;

      sync.onResumed();
      async.flushMicrotasks();
      expect(server.rounds, greaterThan(before));

      server.failures.add(Exception('offline'));
      sync.syncNow();
      async.flushMicrotasks();
      final failed = server.rounds;
      sync.onResumed();
      async.flushMicrotasks();
      expect(server.rounds, failed);
      sync.close();
    });
  });

  test('a rejected session waits for the user instead of retrying', () {
    run((async) {
      server.failures.add(const SyncTransportException('sync_pull', 401, ''));
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();
      final before = server.rounds;

      expect(sync.state, const SyncState.signInRequired());
      async.elapse(const Duration(hours: 1));
      expect(server.rounds, before);

      sync.syncNow();
      async.flushMicrotasks();
      expect(sync.state, isA<SyncIdle>());
      sync.close();
    });
  });

  test('an outdated app stops syncing until it is updated', () {
    run((async) {
      server.failures.add(
        const SyncTransportException(
          'sync_push',
          426,
          '{"code":"PT426","details":"1.20.0","message":"app version too old"}',
        ),
      );
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();
      expect(sync.state, const SyncState.outdated(minimum: '1.20.0'));
      final pushes = server.pushes;

      writeBird('kept');
      async
        ..flushMicrotasks()
        ..elapse(const Duration(hours: 1));
      sync.syncNow();
      async.flushMicrotasks();
      expect(server.pushes, pushes, reason: 'only an update helps');
      expect(sync.state, isA<SyncOutdated>());
      sync.close();
    });
  });

  test('a device behind the trash purge waits for a reload', () {
    run((async) {
      server.failures.add(
        const SyncTransportException(
          'sync_pull',
          409,
          '{"code":"PT409","message":"resync required"}',
        ),
      );
      final reloads = <String>[];
      final sync = cubit(reload: (user) async => reloads.add(user))
        ..start(followLifecycle: false);
      async.flushMicrotasks();
      expect(sync.state, const SyncState.resyncRequired());
      final rounds = server.rounds;

      writeBird('waiting');
      async
        ..flushMicrotasks()
        ..elapse(const Duration(hours: 1));
      expect(server.rounds, rounds, reason: 'no sync until the reload');

      sync.resync();
      async.flushMicrotasks();
      expect(reloads, ['u1']);
      expect(sync.state, isA<SyncIdle>());
      sync.close();
    });
  });

  test('a Bestand deleted on the server leaves the data on the device', () {
    run((async) {
      server.failures.add(
        const SyncTransportException(
          'sync_pull',
          403,
          '{"code":"42501","message":"not a member of w-u1"}',
        ),
      );
      var separated = 0;
      final sync = cubit(onGone: () async => separated++)
        ..start(followLifecycle: false);
      async.flushMicrotasks();

      expect(separated, 1);
      expect(sync.state, const SyncState.notLinked(gone: true));
      expect(tracker.active, isFalse);
      sync.close();
    });
  });

  test('a paused Bestand waits for a change instead of backing off', () {
    run((async) {
      server.failures.add(
        const SyncTransportException(
          'sync_push',
          400,
          '{"code":"P0001","message":"sync paused for w-u1"}',
        ),
      );
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();
      expect(sync.state, const SyncState.paused());
      final before = server.rounds;
      final pushes = server.pushes;

      async.elapse(const Duration(minutes: 1));
      expect(server.rounds, before, reason: 'no backoff retries');

      writeBird('sold');
      async
        ..flushMicrotasks()
        ..elapse(const Duration(seconds: 3));
      expect(server.pushes, pushes + 1, reason: 'a local change tries again');
      expect(sync.state, isA<SyncIdle>());
      sync.close();
    });
  });

  test('signing out stops recording and switches off', () {
    run((async) {
      final sync = cubit()..start(followLifecycle: false);
      async.flushMicrotasks();

      account.emit(null);
      async.flushMicrotasks();

      expect(sync.state, const SyncState.off());
      expect(tracker.active, isFalse);
      sync.close();
    });
  });

  test('the backoff doubles up to the cap and keeps half at least', () {
    final full = SyncCubit(
      account: FakeAccountService(),
      tracker: tracker,
      connect: (_) async => null,
      random: _FixedRandom(1),
    );
    final least = SyncCubit(
      account: FakeAccountService(),
      tracker: tracker,
      connect: (_) async => null,
      random: _FixedRandom(0),
    );

    expect(full.backoff(1), const Duration(seconds: 5));
    expect(full.backoff(3), const Duration(seconds: 20));
    expect(full.backoff(30), const Duration(minutes: 5));
    expect(least.backoff(30), const Duration(minutes: 2, seconds: 30));
  });
}
