import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/features/transfer/my_transfers_page.dart';
import 'package:birdbreeder/features/transfer/transfers_cubit.dart';
import 'package:birdbreeder/features/transfer/transfers_listener.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';

/// Characters a transfer code may contain; the server never issues others.
final _codePattern = RegExp(r'^[A-HJKMNP-TV-Z2-9]{10}$');

/// [input] without spaces and dashes, upper case.
String normalizeTransferCode(String input) =>
    input.toUpperCase().replaceAll(RegExp(r'[\s-]'), '');

/// Enter a transfer code, accept it and open the import preview.
@RoutePage()
class AcceptTransferPage extends StatelessWidget {
  /// Creates the page.
  const AcceptTransferPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => createTransfersCubit(),
        child: TransfersListener(child: const AcceptTransferView()),
      );
}

/// The form, separate from [AcceptTransferPage] so tests can provide the
/// cubit.
class AcceptTransferView extends StatefulWidget {
  /// Creates the view; [profile] replaces the own breeder's details in tests.
  const AcceptTransferView({this.profile, super.key});

  /// What the buyer shares with the seller (B-38c).
  final BuyerProfile? Function()? profile;

  @override
  State<AcceptTransferView> createState() => _AcceptTransferViewState();
}

class _AcceptTransferViewState extends State<AcceptTransferView> {
  final _formKey = GlobalKey<FormState>();
  final _code = TextEditingController();
  bool _shareProfile = true;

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
                      _codePattern.hasMatch(normalizeTransferCode(value ?? ''))
                          ? null
                          : tr.code_invalid,
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(tr.share_profile),
                  value: _shareProfile,
                  onChanged: (value) => setState(() => _shareProfile = value),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: busy ? null : _submit,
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
