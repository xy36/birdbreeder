import 'dart:async';

import 'package:birdbreeder/features/account/online/online_account_cubit.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../services/account/fake_account_service.dart';

void main() {
  late FakeAccountService service;
  late OnlineAccountCubit cubit;
  late List<OnlineAccountEvent> events;

  setUp(() {
    service = FakeAccountService();
    cubit = OnlineAccountCubit(
      service,
      providerRetries: const [Duration.zero, Duration.zero],
    );
    events = [];
    cubit.presentation.listen(events.add);
  });
  tearDown(() async {
    await cubit.close();
    await service.dispose();
  });

  test('signing in sets the user and reports it', () async {
    await cubit.signIn(' a@example.com ', 'secret123');
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.user?.email, 'a@example.com');
    expect(cubit.state.busy, isFalse);
    expect(events, [const OnlineAccountEvent.signedIn()]);
  });

  test('a failed call reports the error and is no longer busy', () async {
    service.failWith = AccountError.invalidCredentials;

    await cubit.signIn('a@example.com', 'wrong');
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.user, isNull);
    expect(cubit.state.busy, isFalse);
    expect(events, [
      const OnlineAccountEvent.failed(AccountError.invalidCredentials),
    ]);
  });

  test('a registration that needs confirmation does not sign in', () async {
    service.requireConfirmation = true;

    await cubit.register('new@example.com ', 'secret123');
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.user, isNull);
    expect(events, [
      const OnlineAccountEvent.confirmationSent('new@example.com'),
    ]);
  });

  group('Google', () {
    const user =
        AccountUser(id: 'g1', email: 'g@example.com', emailConfirmed: true);
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('is offered when the server has it', () async {
      service.google = true;
      await cubit.loadProviders();
      expect(cubit.state.googleAvailable, isTrue);
    });

    test('is not offered while the server does not answer', () async {
      final cubit = OnlineAccountCubit(service, providerRetries: const []);
      addTearDown(cubit.close);
      service
        ..google = true
        ..failWith = AccountError.network;
      await cubit.loadProviders();
      expect(cubit.state.googleAvailable, isFalse);
      expect(events, isEmpty);
    });

    test('is offered once the server answers after a failure', () async {
      service
        ..google = true
        ..failWith = AccountError.network;
      await cubit.loadProviders();
      expect(service.calls, hasLength(2));
      expect(cubit.state.googleAvailable, isTrue);
    });

    test('stops asking once the page is closed', () async {
      final loading = cubit.loadProviders();
      await cubit.close();
      await loading;
      expect(service.calls, isEmpty);
    });

    test('is not offered on iOS', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      service.google = true;
      await cubit.loadProviders();
      expect(cubit.state.googleAvailable, isFalse);
    });

    test('reports the sign-in once the account arrives', () async {
      await cubit.signInWithGoogle();
      expect(cubit.state.busy, isFalse);
      expect(events, isEmpty);

      service.emit(user);
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.user, user);
      expect(events, [const OnlineAccountEvent.signedIn()]);
    });
  });

  test('deleting the account clears the user', () async {
    await cubit.signIn('a@example.com', 'secret123');
    await cubit.deleteAccount();
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.user, isNull);
    expect(service.calls, ['signIn a@example.com', 'deleteAccount']);
    expect(events.last, const OnlineAccountEvent.deleted());
  });

  test('follows sign-in changes from elsewhere', () async {
    const user =
        AccountUser(id: 'u2', email: 'b@example.com', emailConfirmed: false);

    service.emit(user);
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.user, user);
  });

  test('signing in may close the page before the call is done', () async {
    final hold = service.hold = Completer<void>();
    final done = cubit.resetPassword('a@example.com', '123456', 'secret');
    await cubit.close();
    hold.complete();

    await expectLater(done, completes);
  });

  test('ignores a second call while one is running', () async {
    final first = cubit.signIn('a@example.com', 'secret123');
    final second = cubit.signOut();
    await Future.wait([first, second]);

    expect(service.calls, ['signIn a@example.com']);
  });

  group('leaving the account (B-18)', () {
    late List<String> calls;
    late OnlineAccountCubit leaving;

    setUp(() async {
      calls = [];
      service.emit(
        const AccountUser(id: 'u1', email: 'a@b.c', emailConfirmed: true),
      );
      leaving = OnlineAccountCubit(
        service,
        leave: ({required removeData}) async =>
            calls.add(removeData ? 'remove' : 'keep'),
      );
    });
    tearDown(() => leaving.close());

    test('signing out keeps the data by default', () async {
      await leaving.signOut();

      expect(calls, ['keep']);
      expect(service.calls.last, 'signOut');
    });

    test('signing out can remove the data', () async {
      await leaving.signOut(removeData: true);

      expect(calls, ['remove']);
    });

    test('removing the data restarts the app after signing out', () async {
      final restarting = OnlineAccountCubit(
        service,
        leave: ({required removeData}) async =>
            calls.add(removeData ? 'remove' : 'keep'),
        restart: () async => calls.add('restart:${service.calls.last}'),
      );

      await restarting.signOut();
      expect(calls, ['keep']);

      await restarting.signOut(removeData: true);
      expect(calls, ['keep', 'remove', 'restart:signOut']);
      await restarting.close();
    });

    test('the data stays and the account stays signed in if leaving fails',
        () async {
      final failing = OnlineAccountCubit(
        service,
        leave: ({required removeData}) async => throw StateError('disk'),
      );
      final seen = <OnlineAccountEvent>[];
      failing.presentation.listen(seen.add);

      await failing.signOut();
      await Future<void>.delayed(Duration.zero);

      expect(service.calls, isNot(contains('signOut')));
      expect(seen, [const OnlineAccountEvent.failed(AccountError.unknown)]);
      expect(failing.state.busy, isFalse);
      await failing.close();
    });

    test('deleting the account detaches the local data', () async {
      await leaving.deleteAccount();

      expect(calls, ['keep']);
    });
  });

  test('signing out asks before unsynced data is lost (B-98)', () async {
    final calls = <String>[];
    var lost = (changes: 2, photos: 1);
    final cubit = OnlineAccountCubit(
      service,
      leave: ({required removeData}) async => calls.add('leave'),
      finalSync: () async {
        calls.add('sync');
        return lost;
      },
    );
    addTearDown(cubit.close);

    await cubit.signOut(
      removeData: true,
      confirmLoss: (data) async {
        expect(data, lost);
        return false;
      },
    );
    expect(calls, ['sync']);
    expect(service.calls, isNot(contains('signOut')));

    lost = (changes: 0, photos: 0);
    await cubit.signOut(removeData: true);
    expect(calls, ['sync', 'sync', 'leave']);
    expect(service.calls.last, 'signOut');
  });
}
