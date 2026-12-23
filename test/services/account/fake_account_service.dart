import 'dart:async';

import 'package:birdbreeder/services/account/account_service.dart';

/// An in-memory account service that records calls and can fail on demand.
class FakeAccountService implements AccountService {
  /// Creates the fake, optionally already signed in as [user].
  FakeAccountService({AccountUser? user}) : _current = user;

  final _changes = StreamController<AccountUser?>.broadcast();
  AccountUser? _current;

  /// Calls in order, e.g. `signIn a@b.c`.
  final calls = <String>[];

  /// When set, the next call throws this error once.
  AccountError? failWith;

  /// The language of the last registration.
  String? language;

  /// When set, calls wait for it.
  Completer<void>? hold;

  /// Whether `register` waits for a confirmation link.
  bool requireConfirmation = false;

  @override
  AccountUser? get current => _current;

  @override
  Stream<AccountUser?> get changes => _changes.stream;

  /// Pushes a sign-in change as the server would.
  void emit(AccountUser? user) {
    _current = user;
    _changes.add(user);
  }

  Future<void> _call(String call) async {
    calls.add(call);
    await hold?.future;
    final error = failWith;
    failWith = null;
    if (error != null) throw AccountException(error);
  }

  AccountUser _user(String email) =>
      AccountUser(id: 'u1', email: email.trim(), emailConfirmed: true);

  @override
  Future<AccountUser?> register({
    required String email,
    required String password,
    String? language,
  }) async {
    this.language = language;
    await _call('register $email');
    if (requireConfirmation) return null;
    return _current = _user(email);
  }

  @override
  Future<AccountUser> signIn({
    required String email,
    required String password,
  }) async {
    await _call('signIn $email');
    return _current = _user(email);
  }

  /// Whether the server offers Google.
  bool google = false;

  @override
  Future<bool> googleAvailable() async {
    await _call('googleAvailable');
    return google;
  }

  @override
  Future<void> signInWithGoogle() => _call('signInWithGoogle');

  @override
  Future<void> signOut() async {
    await _call('signOut');
    _current = null;
  }

  @override
  Future<void> sendPasswordReset(String email) =>
      _call('sendPasswordReset $email');

  @override
  Future<AccountUser> resetPassword({
    required String email,
    required String code,
    required String password,
  }) async {
    await _call('resetPassword $email $code');
    return _current = _user(email);
  }

  @override
  Future<void> resendConfirmation(String email) =>
      _call('resendConfirmation $email');

  @override
  Future<void> deleteAccount() async {
    await _call('deleteAccount');
    _current = null;
  }

  /// Closes the change stream.
  Future<void> dispose() => _changes.close();
}
