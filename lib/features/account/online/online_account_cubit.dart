import 'dart:async';
import 'dart:developer' as developer;

import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'online_account_cubit.freezed.dart';

/// What the online-account card and the sign-in page show.
@freezed
abstract class OnlineAccountState with _$OnlineAccountState {
  /// Creates the state.
  const factory OnlineAccountState({
    AccountUser? user,
    @Default(false) bool busy,

    /// Whether the page offers to sign in with Google.
    @Default(false) bool googleAvailable,

    /// The address that waits for its confirmation link to be opened.
    String? unconfirmedEmail,
  }) = _OnlineAccountState;
}

/// One-off messages for the UI, shown by the `OnlineAccountListener` widget.
@freezed
sealed class OnlineAccountEvent with _$OnlineAccountEvent {
  /// A call failed with [error].
  const factory OnlineAccountEvent.failed(AccountError error) =
      OnlineAccountFailed;

  /// The account was created; the user must confirm [email] first.
  const factory OnlineAccountEvent.confirmationSent(String email) =
      OnlineAccountConfirmationSent;

  /// A code for setting a new password went to [email].
  const factory OnlineAccountEvent.passwordResetSent(String email) =
      OnlineAccountPasswordResetSent;

  /// The new password is set and the user signed in with it.
  const factory OnlineAccountEvent.passwordChanged() =
      OnlineAccountPasswordChanged;

  /// The user is signed in.
  const factory OnlineAccountEvent.signedIn() = OnlineAccountSignedIn;

  /// The user is signed out.
  const factory OnlineAccountEvent.signedOut() = OnlineAccountSignedOut;

  /// The account and its server data are gone.
  const factory OnlineAccountEvent.deleted() = OnlineAccountDeleted;
}

/// Separates this device from the account before signing out: with
/// [removeData] it empties the device (B-98), else the data stays.
typedef LeaveAccount = Future<void> Function({required bool removeData});

/// What only exists on this device and is lost when it is emptied.
typedef UnsyncedData = ({int changes, int photos});

/// Syncs a last time and tells what still did not reach the server.
typedef FinalSync = Future<UnsyncedData> Function();

/// Drives registration, sign-in, sign-out and deletion of the online account.
class OnlineAccountCubit extends Cubit<OnlineAccountState>
    with BlocPresentationMixin<OnlineAccountState, OnlineAccountEvent> {
  /// Creates the cubit and follows the account service's sign-in state.
  ///
  /// [restart] starts the app afresh once the data left the device, so no
  /// screen keeps showing what was removed. [providerRetries] are the waits
  /// before [loadProviders] asks again.
  OnlineAccountCubit(
    this._service, {
    LeaveAccount? leave,
    Future<void> Function()? restart,
    FinalSync? finalSync,
    List<Duration> providerRetries = const [
      Duration(seconds: 1),
      Duration(seconds: 4),
      Duration(seconds: 15),
    ],
  })  : _providerRetries = providerRetries,
        _leave = leave,
        _finalSync = finalSync,
        _restart = restart,
        super(OnlineAccountState(user: _service.current)) {
    _subscription = _service.changes.listen(_onAccount);
  }

  final AccountService _service;
  final LeaveAccount? _leave;
  final FinalSync? _finalSync;
  final List<Duration> _providerRetries;
  final Future<void> Function()? _restart;
  late final StreamSubscription<AccountUser?> _subscription;

  /// Google's page is open; the account arrives through the service.
  bool _awaitsGoogle = false;

  void _onAccount(AccountUser? user) {
    emit(state.copyWith(user: user));
    if (user == null || !_awaitsGoogle) return;
    _awaitsGoogle = false;
    emitPresentation(const OnlineAccountEvent.signedIn());
  }

  /// Finds out whether the page can offer to sign in with Google.
  ///
  /// Not on iOS: there Apple also asks for "Sign in with Apple", which
  /// comes with the developer account. Without an answer the page shows only
  /// email and password and asks again a few times: one lost request must
  /// not hide the only way in for someone who signed up with Google.
  Future<void> loadProviders() async {
    if (AppPlatform.isIOS) return;
    for (final wait in [Duration.zero, ..._providerRetries]) {
      await Future<void>.delayed(wait);
      if (isClosed) return;
      try {
        final available = await _service.googleAvailable();
        if (!isClosed) emit(state.copyWith(googleAvailable: available));
        return;
      } on AccountException catch (error) {
        developer.log(
          'No answer on the ways to sign in',
          name: 'birdbreeder.account',
          error: error,
        );
      }
    }
  }

  /// Opens Google's sign-in page.
  Future<void> signInWithGoogle() => _run(() async {
        _awaitsGoogle = true;
        await _service.signInWithGoogle();
      });

  /// Creates an account for [email], with mails in [language].
  Future<void> register(
    String email,
    String password, {
    String? language,
  }) =>
      _run(() async {
        final user = await _service.register(
          email: email,
          password: password,
          language: language,
        );
        if (user == null) {
          emit(state.copyWith(unconfirmedEmail: email.trim()));
          emitPresentation(OnlineAccountEvent.confirmationSent(email.trim()));
          return;
        }
        emit(state.copyWith(user: user));
        emitPresentation(const OnlineAccountEvent.signedIn());
      });

  /// Signs in with [email] and [password].
  Future<void> signIn(String email, String password) => _run(() async {
        final AccountUser user;
        try {
          user = await _service.signIn(email: email, password: password);
        } on AccountException catch (error) {
          final unconfirmed = error.error == AccountError.emailNotConfirmed;
          emit(
            state.copyWith(
              unconfirmedEmail: unconfirmed ? email.trim() : null,
            ),
          );
          rethrow;
        }
        emit(state.copyWith(user: user, unconfirmedEmail: null));
        emitPresentation(const OnlineAccountEvent.signedIn());
      });

  /// Sends a code for setting a new password to [email].
  Future<void> sendPasswordReset(String email) => _run(() async {
        await _service.sendPasswordReset(email);
        emitPresentation(OnlineAccountEvent.passwordResetSent(email.trim()));
      });

  /// Sets a new [password] with the [code] from the mail and signs in.
  Future<void> resetPassword(String email, String code, String password) =>
      _run(() async {
        final user = await _service.resetPassword(
          email: email,
          code: code,
          password: password,
        );
        emit(state.copyWith(user: user));
        emitPresentation(const OnlineAccountEvent.passwordChanged());
      });

  /// Sends the confirmation mail for [email] again.
  Future<void> resendConfirmation(String email) => _run(() async {
        await _service.resendConfirmation(email);
        emitPresentation(OnlineAccountEvent.confirmationSent(email.trim()));
      });

  /// Signs out on this device. With [removeData] the data leaves the device
  /// after a last sync (B-98); if something did not reach the server,
  /// [confirmLoss] decides. Otherwise the data stays, for a device whose
  /// Bestand never reached the account.
  Future<void> signOut({
    bool removeData = false,
    Future<bool> Function(UnsyncedData lost)? confirmLoss,
  }) =>
      _run(() async {
        if (removeData) {
          final lost = await _finalSync?.call();
          if (lost != null &&
              lost.changes + lost.photos > 0 &&
              !(await confirmLoss?.call(lost) ?? false)) {
            return;
          }
        }
        await _leave?.call(removeData: removeData);
        await _service.signOut();
        final restart = _restart;
        if (removeData && restart != null) return restart();
        emit(state.copyWith(user: null));
        emitPresentation(const OnlineAccountEvent.signedOut());
      });

  /// Deletes the account with all of its server data and, with
  /// [removeData], the copy on this device (B-98).
  Future<void> deleteAccount({bool removeData = false}) => _run(() async {
        await _service.deleteAccount();
        await _leave?.call(removeData: removeData);
        final restart = _restart;
        if (removeData && restart != null) return restart();
        emit(state.copyWith(user: null));
        emitPresentation(const OnlineAccountEvent.deleted());
      });

  /// Signing in replaces the screen this cubit belongs to, often before the
  /// call returns; what is left to report has no one to show it then.
  @override
  void emit(OnlineAccountState state) {
    if (!isClosed) super.emit(state);
  }

  @override
  void emitPresentation(OnlineAccountEvent event) {
    if (!isClosed) super.emitPresentation(event);
  }

  Future<void> _run(Future<void> Function() call) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true));
    try {
      await call();
    } on AccountException catch (error) {
      emitPresentation(OnlineAccountEvent.failed(error.error));
    } on Object catch (error, stackTrace) {
      developer.log(
        'Account action failed',
        name: 'birdbreeder.account',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
      emitPresentation(const OnlineAccountEvent.failed(AccountError.unknown));
    } finally {
      emit(state.copyWith(busy: false));
    }
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
