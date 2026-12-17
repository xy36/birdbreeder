import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/online/online_sign_in_page.dart';
import 'package:birdbreeder/features/account/widgets/restore_sheet.dart';
import 'package:birdbreeder/features/backup/cubit/backup_list_cubit.dart';
import 'package:birdbreeder/features/backup/cubit/backup_list_listener.dart';
import 'package:birdbreeder/features/sync/link_sync_page.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

/// First-run screen shown when no contact is flagged as the app user.
///
/// Lets the user either create a single app-user contact or restore an existing
/// backup. Once a contact with `isAppUser = true` exists, the app shell gate
/// swaps to the router automatically.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BackupListCubit(),
      child: BackupListListener(child: const _OnboardingForm()),
    );
  }
}

class _OnboardingForm extends StatefulWidget {
  const _OnboardingForm();

  @override
  State<_OnboardingForm> createState() => _OnboardingFormState();
}

class _OnboardingFormState extends State<_OnboardingForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _numberCtrl = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _numberCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    if (_formKey.currentState?.validate() != true) return;

    setState(() => _saving = true);

    final firstName = _firstNameCtrl.text.trim();
    final contact = Contact.create().copyWith(
      isAppUser: true,
      firstName: firstName.isEmpty ? null : firstName.capitalizeFirst,
      lastName: _lastNameCtrl.text.trim().capitalizeFirst,
      number: _numberCtrl.text.trim(),
    );

    final created = await s1.get<BirdBreederCubit>().addContact(contact);

    if (created == null && mounted) {
      setState(() => _saving = false);
    }
  }

  /// Opens the restore sheet (cloud + local + file). On success the app restarts
  /// and the gate re-evaluates the restored data. Enables ongoing cloud backup
  /// when the restore came from a cloud snapshot.
  Future<void> _restoreBackup() async {
    if (_saving) return;
    await RestoreSheet.show(
      context,
      context.read<BackupListCubit>(),
      autoEnableCloudOnRestore: true,
    );
  }

  /// Whether an account is signed in, asking for one if not.
  ///
  /// A session survives a reload, so the web app may already be signed in
  /// when the user comes back to onboarding before taking the Bestand over.
  Future<bool> _ensureSignedIn(NavigatorState navigator) async {
    if (s1.isRegistered<AccountService>() &&
        s1<AccountService>().current != null) {
      return true;
    }
    final signedIn = await navigator.push<bool>(
      MaterialPageRoute(
        builder: (context) => OnlineSignInPage(
          onSignedIn: () => Navigator.of(context).pop(true),
        ),
      ),
    );
    return signedIn ?? false;
  }

  /// Signs in to the online account (B-26). An account with a Bestand
  /// loads it, and the app opens as soon as its own breeder has arrived;
  /// an account without one first needs the own breeder created here.
  Future<void> _signInWithAccount() async {
    if (_saving) return;
    final navigator = Navigator.of(context);
    if (!await _ensureSignedIn(navigator) || !mounted) return;
    final LinkPlan plan;
    try {
      plan = await s1<SyncLinker>().plan();
    } on Object {
      if (mounted) context.snackError(context.tr.account.online.link.failed);
      return;
    }
    if (!mounted) return;
    if (plan is LinkAdopt) {
      await navigator.push(
        MaterialPageRoute<void>(builder: (_) => const SyncLinkPage()),
      );
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        content: Text(dialogContext.tr.onboarding.account_without_bestand),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(dialogContext.tr.common.ok),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.onboarding;
    // The browser keeps no backup files, so restoring one is native only.
    final canRestore = !AppPlatform.isWeb;
    final canSignIn = s1.isRegistered<SyncLinker>();

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    AppIcons.accountCircleOutlined,
                    size: 72,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    tr.title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tr.subtitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 32),
                  TextFormField(
                    controller: _firstNameCtrl,
                    textCapitalization: TextCapitalization.words,
                    autofillHints: const [AutofillHints.givenName],
                    decoration: InputDecoration(
                      labelText: tr.first_name,
                      prefixIcon: const Icon(AppIcons.firstname),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _lastNameCtrl,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    textCapitalization: TextCapitalization.words,
                    autofillHints: const [AutofillHints.familyName],
                    decoration: InputDecoration(
                      labelText: tr.last_name,
                      prefixIcon: const Icon(AppIcons.lastname),
                    ),
                    validator: FormBuilderValidators.required(
                      errorText: tr.last_name_required,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _numberCtrl,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: InputDecoration(
                      labelText: tr.breeder_number,
                      prefixIcon: const Icon(AppIcons.breederNumber),
                    ),
                    validator: FormBuilderValidators.required(
                      errorText: tr.breeder_number_required,
                    ),
                  ),
                  const SizedBox(height: 32),
                  FilledButton.icon(
                    onPressed: _saving ? null : _save,
                    icon: _saving
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(AppIcons.accept),
                    label: Text(tr.save),
                  ),
                  if (canRestore || canSignIn) ...[
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            tr.or,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                  ],
                  if (canRestore) ...[
                    const SizedBox(height: 24),
                    OutlinedButton.icon(
                      onPressed: _saving ? null : _restoreBackup,
                      icon: const Icon(AppIcons.restore),
                      label: Text(tr.restore_backup),
                    ),
                  ],
                  if (canSignIn) ...[
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _saving ? null : _signInWithAccount,
                      icon: const Icon(AppIcons.onlineAccount),
                      label: Text(tr.sign_in_with_account),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
