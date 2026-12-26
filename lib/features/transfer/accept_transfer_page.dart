import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/transfer/my_transfers_page.dart';
import 'package:birdbreeder/features/transfer/transfers_cubit.dart';
import 'package:birdbreeder/features/transfer/transfers_listener.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:birdbreeder/services/transfer/transfer_links.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';

export 'package:birdbreeder/services/transfer/transfer_links.dart'
    show normalizeTransferCode;

/// Enter or scan a transfer code, accept it and open the import preview.
///
/// Opened from a link or QR code (package 3.7) the [code] is filled in; the
/// buyer still confirms, because accepting shares their details (B-38c).
@RoutePage()
class AcceptTransferPage extends StatelessWidget {
  /// Creates the page.
  const AcceptTransferPage({@QueryParam('code') this.code, super.key});

  /// A code from a link, already checked.
  final String? code;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => createTransfersCubit(),
        child: TransfersListener(child: AcceptTransferView(code: code)),
      );
}

/// The form, separate from [AcceptTransferPage] so tests can provide the
/// cubit.
class AcceptTransferView extends StatefulWidget {
  /// Creates the view; [profile], [signedIn] and [canScan] replace the real
  /// values in tests.
  const AcceptTransferView({
    this.code,
    this.profile,
    this.signedIn,
    this.canScan,
    super.key,
  });

  /// The code to fill in.
  final String? code;

  /// What the buyer shares with the seller (B-38c).
  final BuyerProfile? Function()? profile;

  /// Whether an account is signed in; read from the account service if null.
  final bool? signedIn;

  /// Whether the camera scanner is offered; phones only if null.
  final bool? canScan;

  @override
  State<AcceptTransferView> createState() => _AcceptTransferViewState();
}

class _AcceptTransferViewState extends State<AcceptTransferView> {
  final _formKey = GlobalKey<FormState>();
  late final _code = TextEditingController(
    text: widget.code == null ? '' : formatTransferCode(widget.code!),
  );

  /// Off until the buyer chooses it: sharing the name is voluntary.
  bool _shareProfile = false;

  bool get _signedIn =>
      widget.signedIn ??
      (s1.isRegistered<AccountService>() &&
          s1<AccountService>().current != null);

  bool get _canScan =>
      widget.canScan ?? (AppPlatform.isAndroid || AppPlatform.isIOS);

  Future<void> _signIn() async {
    await context.router.push(OnlineSignInRoute());
    if (mounted) setState(() {});
  }

  Future<void> _scan() async {
    final code = await context.router.push<String>(
      const TransferCodeScannerRoute(),
    );
    if (code == null || !mounted) return;
    setState(() => _code.text = formatTransferCode(code));
  }

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  /// The own breeder's name and number (B-38c), if the profile has a name.
  BuyerProfile? _profile() {
    final custom = widget.profile;
    if (custom != null) return custom();
    final me = context
        .read<BirdBreederCubit>()
        .state
        .birdBreederResources
        .contacts
        .appUser;
    final name = [me?.firstName, me?.lastName]
        .whereType<String>()
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .join(' ');
    if (name.isEmpty) return null;
    final number = me?.number?.trim();
    return (
      name: name,
      breederNumber: number == null || number.isEmpty ? null : number,
    );
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<TransfersCubit>().accept(
          normalizeTransferCode(_code.text),
          profile: _shareProfile ? _profile() : null,
        );
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.transfer.accept;
    final busy = context.select((TransfersCubit c) => c.state.busy);
    return Scaffold(
      appBar: AppBar(title: Text(tr.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                if (!_signedIn) ...[
                  _SignInHint(
                    text: tr.sign_in_hint,
                    action: tr.sign_in,
                    onSignIn: _signIn,
                  ),
                  const SizedBox(height: 16),
                ],
                TextFormField(
                  controller: _code,
                  decoration: InputDecoration(
                    labelText: tr.code,
                    hintText: tr.code_hint,
                  ),
                  textCapitalization: TextCapitalization.characters,
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  validator: (value) =>
                      isTransferCode(value ?? '') ? null : tr.code_invalid,
                ),
                if (_canScan) ...[
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: busy ? null : _scan,
                    icon: const Icon(AppIcons.qrScan),
                    label: Text(tr.scan),
                  ),
                ],
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(tr.share_profile),
                  value: _shareProfile,
                  onChanged: (value) => setState(() => _shareProfile = value),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: busy || !_signedIn ? null : _submit,
                  child: busy
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(tr.action),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Explains that accepting needs an account and offers to sign in.
class _SignInHint extends StatelessWidget {
  const _SignInHint({
    required this.text,
    required this.action,
    required this.onSignIn,
  });

  final String text;
  final String action;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text),
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                onPressed: onSignIn,
                icon: const Icon(AppIcons.onlineAccount),
                label: Text(action),
              ),
            ],
          ),
        ),
      );
}
