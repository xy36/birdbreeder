import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/transfer/contact_link_cubit.dart';
import 'package:birdbreeder/features/transfer/transfer_texts.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/transfer/transfer_links.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/theme/app_surfaces.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/services.dart';

/// The own breeder's name and number, from the contact marked as app user.
BuyerProfile ownProfile(BirdBreederResources resources) {
  final me = resources.contacts.where((c) => c.isAppUser).firstOrNull;
  final name = [me?.firstName, me?.lastName]
      .whereType<String>()
      .map((p) => p.trim())
      .where((p) => p.isNotEmpty)
      .join(' ');
  return (name: name, breederNumber: me?.number);
}

/// Shows the signed-in account's contact code, to pass on to other breeders.
Future<void> showMyContactCode(BuildContext context) {
  final profile =
      ownProfile(context.read<BirdBreederCubit>().state.birdBreederResources);
  return showDialog<void>(
    context: context,
    builder: (_) => BlocProvider(
      create: (_) => ContactCodeCubit(s1<TransferService>(), profile)..load(),
      child: const MyContactCodeDialog(),
    ),
  );
}

/// The dialog of [showMyContactCode]; needs a [ContactCodeCubit] above it.
class MyContactCodeDialog extends StatelessWidget {
  /// Creates the dialog.
  const MyContactCodeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.contacts.account;
    final state = context.watch<ContactCodeCubit>().state;
    final code = state.code;
    final error = state.error;
    return AlertDialog(
      title: Text(tr.my_code),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (code != null)
            SelectableText(
              formatTransferCode(code),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
            )
          else if (error != null)
            Text(
              transferErrorText(context.tr, error),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            )
          else
            const Padding(
              padding: EdgeInsets.all(8),
              child: CircularProgressIndicator(),
            ),
          const SizedBox(height: 16),
          Text(tr.my_code_hint),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.tr.common.close),
        ),
        if (code != null)
          FilledButton.icon(
            icon: const Icon(AppIcons.copyCode),
            label: Text(tr.copy),
            onPressed: () async {
              await Clipboard.setData(
                ClipboardData(text: formatTransferCode(code)),
              );
              if (context.mounted) context.snackInfo(tr.copied);
            },
          ),
      ],
    );
  }
}

/// The "App account" card of a contact: link it by contact code or remove
/// the link (issue #134). The page above it adds the section label.
class ContactAccountSection extends StatelessWidget {
  /// Creates the card for [contact].
  const ContactAccountSection({required this.contact, super.key});

  /// The contact to link.
  final Contact contact;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) =>
            ContactLinkCubit(s1<TransferService>(), contact.id)..load(),
        child: ContactAccountCard(
          onLinked: (name, breederNumber) =>
              _fillGaps(context, name, breederNumber),
        ),
      );

  /// Fills a name and breeder number the contact still lacks from what the
  /// linked account shares, and saves it.
  Future<void> _fillGaps(
    BuildContext context,
    String name,
    String? breederNumber,
  ) async {
    final hasName = contact.firstName?.trim().isNotEmpty == true ||
        contact.lastName?.trim().isNotEmpty == true;
    final hasNumber = contact.number?.trim().isNotEmpty == true;
    final parts = name.trim().split(RegExp(r'\s+'))
      ..removeWhere((part) => part.isEmpty);
    final fillName = !hasName && parts.isNotEmpty;
    final fillNumber = !hasNumber && (breederNumber ?? '').isNotEmpty;
    if (!fillName && !fillNumber) return;
    final last = fillName ? parts.removeLast() : null;
    await context.read<BirdBreederCubit>().updateContact(
          contact.copyWith(
            firstName: fillName
                ? (parts.isEmpty ? null : parts.join(' '))
                : contact.firstName,
            lastName: fillName ? last : contact.lastName,
            number: fillNumber ? breederNumber : contact.number,
          ),
        );
  }
}

/// The card of [ContactAccountSection]; needs a [ContactLinkCubit] above it.
class ContactAccountCard extends StatelessWidget {
  /// Creates the card; [onLinked] receives what the linked account shares.
  const ContactAccountCard({required this.onLinked, super.key});

  /// Called after a successful link.
  final Future<void> Function(String name, String? breederNumber) onLinked;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.contacts.account;
    final state = context.watch<ContactLinkCubit>().state;
    final linked = state.linked;
    return BlocPresentationListener<ContactLinkCubit, ContactLinkEvent>(
      listener: (context, event) async {
        switch (event) {
          case ContactLinkLinked(:final name, :final breederNumber):
            context.snackSuccess(tr.linked_done);
            await onLinked(name, breederNumber);
          case ContactLinkUnlinked():
            context.snackInfo(tr.unlinked_done);
          case ContactLinkFailed(:final error):
            context.snackError(transferErrorText(context.tr, error));
        }
      },
      child: Container(
        decoration: AppSurfaces.card(context),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          leading: Icon(
            linked == true ? AppIcons.contactLinked : AppIcons.contactUnlink,
          ),
          title: Text(linked == true ? tr.linked : tr.not_linked),
          subtitle: Text(linked == true ? tr.linked_hint : tr.not_linked_hint),
          trailing: linked == null || state.busy
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : linked
                  ? TextButton(
                      onPressed: () => _confirmUnlink(context),
                      child: Text(tr.unlink),
                    )
                  : FilledButton.tonal(
                      onPressed: () => _askCode(context),
                      child: Text(tr.link),
                    ),
        ),
      ),
    );
  }

  Future<void> _askCode(BuildContext context) async {
    final cubit = context.read<ContactLinkCubit>();
    final code = await showDialog<String>(
      context: context,
      builder: (_) => const _CodeDialog(),
    );
    if (code != null && code.trim().isNotEmpty) await cubit.link(code);
  }

  Future<void> _confirmUnlink(BuildContext context) async {
    final tr = context.tr;
    final cubit = context.read<ContactLinkCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(tr.contacts.account.unlink_title),
        content: Text(tr.contacts.account.unlink_body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(tr.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(tr.contacts.account.unlink),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await cubit.unlink();
  }
}

class _CodeDialog extends StatefulWidget {
  const _CodeDialog();

  @override
  State<_CodeDialog> createState() => _CodeDialogState();
}

class _CodeDialogState extends State<_CodeDialog> {
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _submit() => Navigator.of(context).pop(_code.text);

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.contacts.account;
    return AlertDialog(
      title: Text(tr.link_title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(tr.link_body),
          const SizedBox(height: 16),
          TextField(
            controller: _code,
            autofocus: true,
            textCapitalization: TextCapitalization.characters,
            autocorrect: false,
            decoration: InputDecoration(
              labelText: tr.code_label,
              hintText: 'ABCDE-FGHJK',
            ),
            onSubmitted: (_) => _submit(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.tr.common.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(tr.link)),
      ],
    );
  }
}
