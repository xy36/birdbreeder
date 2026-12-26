import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/online/online_account_cubit.dart';
import 'package:birdbreeder/features/account/online/online_account_listener.dart';
import 'package:birdbreeder/features/account/online/password_reset_page.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/widgets/legal_links.dart';

/// Minimum password length the app asks for; the server enforces its own.
const minimumPasswordLength = 8;

final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

/// Whether [value] looks like an email address.
bool looksLikeEmail(String? value) =>
    _emailPattern.hasMatch(value?.trim() ?? '');

/// Sign in to or register the online account (package 3.3, B-96).
@RoutePage()
class OnlineSignInPage extends StatelessWidget {
  /// Creates the page.
  const OnlineSignInPage({
    this.onSignedIn,
    this.register = false,
    super.key,
  });

  /// Whether the page opens on creating an account.
  final bool register;

  /// Runs after signing in; closes the page if null.
  final VoidCallback? onSignedIn;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) =>
            OnlineAccountCubit(s1<AccountService>())..loadProviders(),
        child: Builder(
          builder: (context) => OnlineAccountListener(
            onSignedIn: onSignedIn ?? () => context.router.maybePop(),
            child: OnlineSignInView(
              register: register,
              onSignedIn: onSignedIn ?? () => context.router.maybePop(),
            ),
          ),
        ),
      );
}

/// The two forms, separate from [OnlineSignInPage] so tests can provide the
/// cubit.
class OnlineSignInView extends StatelessWidget {
  /// Creates the view.
  const OnlineSignInView({
    this.register = false,
    this.onSignedIn,
    super.key,
  });

  /// Runs after a new password was set, which signs in as well.
  final VoidCallback? onSignedIn;

  /// Whether the view opens on creating an account.
  final bool register;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.online;
    return DefaultTabController(
      length: 2,
      initialIndex: register ? 1 : 0,
      child: Scaffold(
        appBar: AppBar(
          title: Text(tr.page_title),
          bottom: TabBar(
            tabs: [Tab(text: tr.tab_sign_in), Tab(text: tr.tab_register)],
          ),
        ),
        body: TabBarView(
          children: [
            _AccountForm(register: false, onSignedIn: onSignedIn),
            const _AccountForm(register: true),
          ],
        ),
      ),
    );
  }
}

class _AccountForm extends StatefulWidget {
  const _AccountForm({required this.register, this.onSignedIn});

  final bool register;
  final VoidCallback? onSignedIn;

  @override
  State<_AccountForm> createState() => _AccountFormState();
}

class _AccountFormState extends State<_AccountForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _repeat = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _repeat.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) =>
      looksLikeEmail(value) ? null : context.tr.account.online.email_invalid;

  String? _validatePassword(String? value) {
    final password = value ?? '';
    if (widget.register && password.length < minimumPasswordLength) {
      return context.tr.account.online.password_too_short;
    }
    return password.isEmpty ? context.tr.account.online.password : null;
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final cubit = context.read<OnlineAccountCubit>();
    if (widget.register) {
      cubit.register(
        _email.text,
        _password.text,
        language: LocaleSettings.currentLocale.languageCode,
      );
    } else {
      cubit.signIn(_email.text, _password.text);
    }
  }

  Future<void> _forgotPassword() async {
    final cubit = context.read<OnlineAccountCubit>();
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: PasswordResetPage(email: _email.text.trim()),
        ),
      ),
    );
    if (mounted && (changed ?? false)) widget.onSignedIn?.call();
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.online;
    final busy = context.select((OnlineAccountCubit c) => c.state.busy);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Form(
          key: _formKey,
          child: AutofillGroup(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const _GoogleSignIn(),
                TextFormField(
                  controller: _email,
                  decoration: InputDecoration(labelText: tr.email),
                  keyboardType: TextInputType.emailAddress,
                  autocorrect: false,
                  autofillHints: const [AutofillHints.email],
                  textInputAction: TextInputAction.next,
                  validator: _validateEmail,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _password,
                  decoration: InputDecoration(labelText: tr.password),
                  obscureText: true,
                  autocorrect: false,
                  enableSuggestions: false,
                  autofillHints: [
                    if (widget.register)
                      AutofillHints.newPassword
                    else
                      AutofillHints.password,
                  ],
                  textInputAction: widget.register
                      ? TextInputAction.next
                      : TextInputAction.done,
                  onFieldSubmitted: widget.register ? null : (_) => _submit(),
                  validator: _validatePassword,
                ),
                if (widget.register) ...[
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _repeat,
                    decoration: InputDecoration(labelText: tr.password_repeat),
                    obscureText: true,
                    autocorrect: false,
                    enableSuggestions: false,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    validator: (value) =>
                        value == _password.text ? null : tr.passwords_differ,
                  ),
                ],
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: busy ? null : _submit,
                  child: busy
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          widget.register
                              ? tr.submit_register
                              : tr.submit_sign_in,
                        ),
                ),
                const _UnconfirmedHint(),
                const SizedBox(height: 12),
                if (widget.register)
                  Text(
                    tr.register_hint,
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  )
                else
                  TextButton(
                    onPressed: busy ? null : _forgotPassword,
                    child: Text(tr.forgot_password),
                  ),
                const LegalLinks(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Signs in or registers with Google, where the server offers it.
class _GoogleSignIn extends StatelessWidget {
  const _GoogleSignIn();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<OnlineAccountCubit>().state;
    if (!state.googleAvailable) return const SizedBox.shrink();
    final tr = context.tr.account.online;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          onPressed: state.busy
              ? null
              : context.read<OnlineAccountCubit>().signInWithGoogle,
          icon: Image.asset(
            'assets/branding/google_g.png',
            width: 20,
            height: 20,
            excludeFromSemantics: true,
          ),
          label: Text(tr.continue_with_google),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            spacing: 12,
            children: [
              const Expanded(child: Divider()),
              Text(
                tr.or_with_email,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const Expanded(child: Divider()),
            ],
          ),
        ),
      ],
    );
  }
}

/// Offers the confirmation mail again while an address waits for it; the
/// message that it is missing disappears after a few seconds.
class _UnconfirmedHint extends StatelessWidget {
  const _UnconfirmedHint();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<OnlineAccountCubit>().state;
    final email = state.unconfirmedEmail;
    if (email == null) return const SizedBox.shrink();
    final tr = context.tr.account.online;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        children: [
          Text(tr.confirm_first(Email: email), textAlign: TextAlign.center),
          TextButton(
            onPressed: state.busy
                ? null
                : () => context
                    .read<OnlineAccountCubit>()
                    .resendConfirmation(email),
            child: Text(tr.resend_confirmation),
          ),
        ],
      ),
    );
  }
}
