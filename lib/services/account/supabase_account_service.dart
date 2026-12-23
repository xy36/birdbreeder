import 'dart:async';
import 'dart:developer' as developer;

import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/account/sign_in_redirect.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Where the server functions run: Frankfurt, like the database (B-14).
///
/// Without it Supabase picks a region near the caller.
const _functionRegion = 'eu-central-1';

/// [AccountService] backed by Supabase Auth and the `account-delete` function.
class SupabaseAccountService implements AccountService {
  /// Creates the service on top of the given Supabase client.
  ///
  /// [recoveryClient] creates a second Auth client that shares nothing with
  /// the app's session; without it, [resetPassword] is not available.
  /// [providers] asks the server which ways to sign in are switched on.
  SupabaseAccountService(
    this._client, {
    GoTrueClient Function()? recoveryClient,
    Future<Set<String>> Function()? providers,
  })  : _recoveryClient = recoveryClient,
        _providers = providers;

  final SupabaseClient _client;
  final GoTrueClient Function()? _recoveryClient;
  final Future<Set<String>> Function()? _providers;

  /// Signed in with a code whose password the server did not take yet. The
  /// code works only once, so the next attempt goes on from here.
  ({String email, String code, GoTrueClient client})? _verified;

  GoTrueClient get _auth => _client.auth;

  @override
  AccountUser? get current => _toAccount(_auth.currentUser);

  @override
  Stream<AccountUser?> get changes => _auth.onAuthStateChange
      // For example a sign-in with Google that was cancelled there; the
      // account stays as it was.
      .handleError(_logStreamError)
      .map((change) => _toAccount(change.session?.user))
      .distinct();

  @override
  Future<AccountUser?> register({
    required String email,
    required String password,
    String? language,
  }) =>
      _guard(() async {
        final response = await _auth.signUp(
          email: email.trim(),
          password: password,
          data: {if (language != null) 'locale': language},
        );
        // Without a session the server waits for the confirmation link.
        if (response.session == null) return null;
        return _toAccount(response.user);
      });

  @override
  Future<AccountUser> signIn({
    required String email,
    required String password,
  }) =>
      _guard(() async {
        final response = await _auth.signInWithPassword(
          email: email.trim(),
          password: password,
        );
        final account = _toAccount(response.user);
        if (account == null) {
          throw const AccountException(AccountError.unknown, 'no user');
        }
        return account;
      });

  @override
  Future<bool> googleAvailable() => _guard(
        () async => (await _providers?.call() ?? const {}).contains('google'),
      );

  @override
  Future<void> signInWithGoogle() => _guard(() async {
        final opened = await _auth.signInWithOAuth(
          OAuthProvider.google,
          redirectTo: AppPlatform.isWeb
              ? webSignInReturn(Uri.base).toString()
              : appSignInReturn,
          // Without this Google silently takes the last account used.
          queryParams: {'prompt': 'select_account'},
        );
        if (!opened) {
          throw const AccountException(AccountError.unknown, 'no browser');
        }
      });

  static void _logStreamError(Object error, StackTrace stackTrace) =>
      developer.log(
        'Auth state error',
        name: 'birdbreeder.account',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );

  @override
  Future<void> signOut() => _guard(_endSession);

  /// Ends the session on this device.
  ///
  /// The SDK forgets it first and then tells the server; without a
  /// connection that last call fails, but the device is signed out.
  Future<void> _endSession() async {
    try {
      await _auth.signOut();
    } on Exception catch (error) {
      if (_auth.currentSession != null) rethrow;
      developer.log(
        'Signed out without telling the server',
        name: 'birdbreeder.account',
        error: error,
      );
    }
  }

  @override
  Future<void> sendPasswordReset(String email) =>
      _guard(() => _auth.resetPasswordForEmail(email.trim()));

  /// The code signs in a separate client first: signing in the app itself
  /// would open it before the new password is set.
  @override
  Future<AccountUser> resetPassword({
    required String email,
    required String code,
    required String password,
  }) =>
      _guard(() async {
        final address = email.trim();
        final client = await _verify(address, code.trim());
        try {
          await client.updateUser(UserAttributes(password: password));
        } on AuthException catch (error) {
          // The new password is the old one: nothing to change.
          if (error.code != 'same_password') rethrow;
        }
        final user = await signIn(email: address, password: password);
        _verified = null;
        return user;
      });

  Future<GoTrueClient> _verify(String email, String code) async {
    final verified = _verified;
    if (verified != null && verified.email == email && verified.code == code) {
      return verified.client;
    }
    final create = _recoveryClient;
    if (create == null) {
      throw const AccountException(AccountError.unknown, 'no recovery client');
    }
    final client = create();
    await client.verifyOTP(email: email, token: code, type: OtpType.recovery);
    _verified = (email: email, code: code, client: client);
    return client;
  }

  @override
  Future<void> resendConfirmation(String email) => _guard(
        () => _auth.resend(type: OtpType.signup, email: email.trim()),
      );

  @override
  Future<void> deleteAccount() => _guard(() async {
        if (_auth.currentSession == null) {
          throw const AccountException(AccountError.notSignedIn);
        }
        await _client.functions.invoke(
          'account-delete',
          region: _functionRegion,
        );
        // The server already removed the user, so only the local session is
        // left to clear.
        await _endSession();
      });

  static AccountUser? _toAccount(User? user) {
    if (user == null) return null;
    return AccountUser(
      id: user.id,
      email: user.email ?? '',
      emailConfirmed: user.emailConfirmedAt != null,
    );
  }

  static Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on AccountException {
      rethrow;
    } on AuthRetryableFetchException catch (error) {
      throw AccountException(AccountError.network, error.message);
    } on AuthException catch (error) {
      throw AccountException(mapAuthError(error), error.message);
    } on FunctionException catch (error) {
      final error0 = error.status == 401
          ? AccountError.notSignedIn
          : error.status == 429
              ? AccountError.rateLimited
              : AccountError.unknown;
      throw AccountException(error0, '${error.status} ${error.details}');
    } on Exception catch (error, stackTrace) {
      developer.log(
        'Account call failed',
        name: 'birdbreeder.account',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
      throw AccountException(AccountError.network, error.toString());
    }
  }

  /// Maps a Supabase Auth error to an [AccountError].
  static AccountError mapAuthError(AuthException error) => switch (error.code) {
        'invalid_credentials' => AccountError.invalidCredentials,
        'email_not_confirmed' => AccountError.emailNotConfirmed,
        'user_already_exists' || 'email_exists' => AccountError.emailTaken,
        'otp_expired' => AccountError.invalidCode,
        'weak_password' => AccountError.weakPassword,
        'email_address_invalid' ||
        'validation_failed' =>
          AccountError.invalidEmail,
        'over_request_rate_limit' ||
        'over_email_send_rate_limit' =>
          AccountError.rateLimited,
        _ => AccountError.unknown,
      };
}
