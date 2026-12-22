import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/online/online_account_cubit.dart';
import 'package:birdbreeder/features/account/online/online_sign_in_page.dart';
import 'package:bloc_presentation/bloc_presentation.dart';

/// Sets a new password with a code sent by mail, then signs in.
///
/// A code rather than a link: it works in the app and in every browser, no
/// matter on which device the mail is read. Uses the sign-in page's
/// [OnlineAccountCubit], whose listener shows the messages, and pops with
/// `true` once the password is set.
class PasswordResetPage extends StatefulWidget {
  /// Creates the page, starting with [email] if it was typed already.
  const PasswordResetPage({this.email = '', super.key});

  /// The address the user typed on the sign-in page.
  final String email;

  @override
  State<PasswordResetPage> createState() => _PasswordResetPageState();
}

class _PasswordResetPageState extends State<PasswordResetPage> {
  final _formKey = GlobalKey<FormState>();
  late final _email = TextEditingController(text: widget.email);
  final _code = TextEditingController();
  final _password = TextEditingController();
  final _repeat = TextEditingController();

  /// The address the last code went to; `null` until one was requested.
  String? _sentTo;

  @override
  void dispose() {
    _email.dispose();
    _code.dispose();
    _password.dispose();
    _repeat.dispose();
    super.dispose();
  }

  void _request() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<OnlineAccountCubit>().sendPasswordReset(_email.text);
  }

  void _submit(String email) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<OnlineAccountCubit>().resetPassword(
          email,
          // Copied codes may carry spaces.
          _code.text.replaceAll(RegExp(r'\s'), ''),
          _password.text,
        );
  }

  void _onEvent(BuildContext context, OnlineAccountEvent event) {
    switch (event) {
      case OnlineAccountPasswordResetSent(:final email):
        _code.clear();
        setState(() => _sentTo = email);
      case OnlineAccountPasswordChanged():
        Navigator.of(context).pop(true);
      default:
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.online;
    final busy = context.select((OnlineAccountCubit c) => c.state.busy);
    final sentTo = _sentTo;
    return BlocPresentationListener<OnlineAccountCubit, OnlineAccountEvent>(
      listener: _onEvent,
      child: Scaffold(
        appBar: AppBar(title: Text(tr.reset.title)),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Form(
              key: _formKey,
              child: AutofillGroup(
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    if (sentTo == null)
                      ..._requestFields()
                    else
                      ..._passwordFields(sentTo),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: busy
                          ? null
                          : sentTo == null
                              ? _request
                              : () => _submit(sentTo),
                      child: busy
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              sentTo == null
                                  ? tr.reset.request
                                  : tr.reset.submit,
                            ),
                    ),
                    if (sentTo != null) ...[
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed:
                            busy ? null : () => setState(() => _sentTo = null),
                        child: Text(tr.reset.resend),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _requestFields() {
    final tr = context.tr.account.online;
    return [
      Text(tr.reset.intro),
      const SizedBox(height: 16),
      TextFormField(
        key: const ValueKey('email'),
        controller: _email,
        decoration: InputDecoration(labelText: tr.email),
        keyboardType: TextInputType.emailAddress,
        autocorrect: false,
        autofillHints: const [AutofillHints.email],
        textInputAction: TextInputAction.done,
        onFieldSubmitted: (_) => _request(),
        validator: (value) => looksLikeEmail(value) ? null : tr.email_invalid,
      ),
    ];
  }

  List<Widget> _passwordFields(String email) {
    final tr = context.tr.account.online;
    return [
      Text(tr.reset.sent(Email: email)),
      const SizedBox(height: 16),
      TextFormField(
        key: const ValueKey('code'),
        controller: _code,
        decoration: InputDecoration(labelText: tr.reset.code),
        keyboardType: TextInputType.number,
        autocorrect: false,
        autofillHints: const [AutofillHints.oneTimeCode],
        textInputAction: TextInputAction.next,
        validator: (value) =>
            (value?.trim() ?? '').isEmpty ? tr.reset.code_missing : null,
      ),
      const SizedBox(height: 16),
      TextFormField(
        controller: _password,
        decoration: InputDecoration(labelText: tr.reset.new_password),
        obscureText: true,
        autocorrect: false,
        enableSuggestions: false,
        autofillHints: const [AutofillHints.newPassword],
        textInputAction: TextInputAction.next,
        validator: (value) => (value ?? '').length < minimumPasswordLength
            ? tr.password_too_short
            : null,
      ),
      const SizedBox(height: 16),
      TextFormField(
        controller: _repeat,
        decoration: InputDecoration(labelText: tr.password_repeat),
        obscureText: true,
        autocorrect: false,
        enableSuggestions: false,
        textInputAction: TextInputAction.done,
        onFieldSubmitted: (_) => _submit(email),
        validator: (value) =>
            value == _password.text ? null : tr.passwords_differ,
      ),
    ];
  }
}
