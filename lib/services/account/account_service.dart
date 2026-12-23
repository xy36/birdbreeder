import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_service.freezed.dart';

/// The signed-in online account, separate from the local breeder profile.
///
/// An account only adds features (transfers by link, later sync); the local
/// data never depends on it (B-13).
@freezed
abstract class AccountUser with _$AccountUser {
  /// Creates an account snapshot.
  const factory AccountUser({
    required String id,
    required String email,
    required bool emailConfirmed,
  }) = _AccountUser;
}

/// Why an account call failed, mapped from the server's error codes so the UI
/// can show a message the user understands.
enum AccountError {
  /// Email or password is wrong.
  invalidCredentials,

  /// The address has not been confirmed yet.
  emailNotConfirmed,

  /// An account with this address already exists.
  emailTaken,

  /// The code from the password mail is wrong or too old.
  invalidCode,

  /// The password does not meet the server's rules.
  weakPassword,

  /// The address is not a valid email address.
  invalidEmail,

  /// Too many attempts; try again later.
  rateLimited,

  /// The server could not be reached.
  network,

  /// The call needs a signed-in account.
  notSignedIn,

  /// Anything else; the details are logged.
  unknown,
}

/// A failed account call.
class AccountException implements Exception {
  /// Creates an exception for [error], keeping the server's [message].
  const AccountException(this.error, [this.message]);

  /// What went wrong.
  final AccountError error;

  /// The server's own message, for logs only.
  final String? message;

  @override
  String toString() => 'AccountException($error, $message)';
}

/// Registers, signs in and deletes the online account.
///
/// Every method throws [AccountException] on failure.
abstract class AccountService {
  /// The account signed in on this device, or `null`.
  AccountUser? get current;

  /// Emits the signed-in account whenever it changes, `null` once signed out.
  Stream<AccountUser?> get changes;

  /// Creates an account. Returns `null` when the server first wants the
  /// address confirmed; the user signs in after clicking the link.
  ///
  /// The server writes its mails in the [language] code given here.
  Future<AccountUser?> register({
    required String email,
    required String password,
    String? language,
  });

  /// Signs in with [email] and [password].
  Future<AccountUser> signIn({
    required String email,
    required String password,
  });

  /// Whether the server lets users sign in with Google.
  Future<bool> googleAvailable();

  /// Opens Google's sign-in page, in the browser in place of the app (B-105).
  ///
  /// Returns once the page is open. The account arrives through [changes]
  /// or, in the browser, with the next start of the app.
  Future<void> signInWithGoogle();

  /// Signs out on this device. Local data stays untouched.
  Future<void> signOut();

  /// Sends a code to [email] that [resetPassword] accepts. Succeeds for
  /// unknown addresses too, so it does not reveal who has an account.
  Future<void> sendPasswordReset(String email);

  /// Sets a new [password] for [email] with the [code] from the mail and
  /// signs in with it.
  Future<AccountUser> resetPassword({
    required String email,
    required String code,
    required String password,
  });

  /// Sends the confirmation mail for [email] again.
  Future<void> resendConfirmation(String email);

  /// Deletes the account and all of its server data, then signs out.
  ///
  /// Local data on the device stays. A store subscription must still be
  /// cancelled in the store.
  Future<void> deleteAccount();
}
