import 'package:birdbreeder/features/account/online/online_account_cubit.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../services/account/fake_account_service.dart';

void main() {
  late FakeAccountService service;
  late OnlineAccountCubit cubit;
  late List<OnlineAccountEvent> events;

  setUp(() {
    service = FakeAccountService();
    cubit = OnlineAccountCubit(service);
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

  test('ignores a second call while one is running', () async {
    final first = cubit.signIn('a@example.com', 'secret123');
    final second = cubit.signOut();
    await Future.wait([first, second]);

    expect(service.calls, ['signIn a@example.com']);
  });
}
