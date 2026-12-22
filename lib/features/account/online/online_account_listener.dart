import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/online/online_account_cubit.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:bloc_presentation/bloc_presentation.dart';

/// The message shown for [error].
String accountErrorText(Translations tr, AccountError error) {
  final errors = tr.account.online.errors;
  return switch (error) {
    AccountError.invalidCredentials => errors.invalid_credentials,
    AccountError.emailNotConfirmed => errors.email_not_confirmed,
    AccountError.emailTaken => errors.email_taken,
    AccountError.invalidCode => errors.invalid_code,
    AccountError.weakPassword => errors.weak_password,
    AccountError.invalidEmail => errors.invalid_email,
    AccountError.rateLimited => errors.rate_limited,
    AccountError.network => errors.network,
    AccountError.notSignedIn => errors.not_signed_in,
    AccountError.unknown => errors.unknown,
  };
}

/// Shows the outcome of account calls as snack bars.
class OnlineAccountListener
    extends BlocPresentationListener<OnlineAccountCubit, OnlineAccountEvent> {
  /// Creates the listener; [onSignedIn] runs after a successful sign-in.
  OnlineAccountListener({super.key, super.child, VoidCallback? onSignedIn})
      : super(
          listener: (context, event) {
            final tr = context.tr;
            final events = tr.account.online.events;
            switch (event) {
              case OnlineAccountFailed(:final error):
                context.snackError(accountErrorText(tr, error));
              case OnlineAccountConfirmationSent(:final email):
                context.snackInfo(events.confirmation_sent(Email: email));
              case OnlineAccountPasswordResetSent():
                context.snackInfo(events.password_reset_sent);
              case OnlineAccountPasswordChanged():
                context.snackSuccess(events.password_changed);
              case OnlineAccountSignedIn():
                context.snackSuccess(events.signed_in);
                onSignedIn?.call();
              case OnlineAccountSignedOut():
                context.snackSuccess(events.signed_out);
              case OnlineAccountDeleted():
                context.snackSuccess(events.deleted);
            }
          },
        );
}
