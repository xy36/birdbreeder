import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/backup/restore_and_restart.dart';
import 'package:birdbreeder/features/bestands/shared_bestands_cubit.dart';
import 'package:birdbreeder/features/transfer/contact_account_widgets.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/transfer/transfer_links.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:birdbreeder/services/workspace/shared_bestand_loader.dart';
import 'package:birdbreeder/services/workspace/shared_bestand_service.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/theme/app_surfaces.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/services.dart';

/// The account's Bestände: switch, join by code, invite and members.
@RoutePage()
class SharedBestandsPage extends StatelessWidget {
  /// Creates the page.
  const SharedBestandsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final resources =
        context.read<BirdBreederCubit>().state.birdBreederResources;
    return BlocProvider(
      create: (_) => SharedBestandsCubit(
        service: s1<SharedBestandService>(),
        loader: s1<SharedBestandLoader>(),
        userId: s1<AccountService>().current?.id ?? '',
        activeId: s1<ActiveBestand>().sharedId,
        switchTo: switchBestand,
        shareName: () => s1<TransferService>().myContactCode(
          ownProfile(resources),
        ),
      )..load(),
      child: const SharedBestandsView(),
    );
  }
}

/// The page's content, separate from [SharedBestandsPage] so tests can
/// provide the cubit.
class SharedBestandsView extends StatelessWidget {
  /// Creates the view.
  const SharedBestandsView({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bestands;
    final state = context.watch<SharedBestandsCubit>().state;
    return BlocPresentationListener<SharedBestandsCubit, SharedBestandsEvent>(
      listener: _report,
      child: Scaffold(
        appBar: AppBar(title: Text(tr.title)),
        body: state.loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (state.busy) const LinearProgressIndicator(),
                  Text(tr.intro, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  if (state.error != null)
                    Text(
                      bestandErrorText(context, state.error!),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    )
                  else ...[
                    const _BestandList(),
                    const SizedBox(height: 24),
                    const _MembersSection(),
                  ],
                ],
              ),
      ),
    );
  }

  static void _report(BuildContext context, SharedBestandsEvent event) {
    final tr = context.tr.bestands;
    switch (event) {
      case SharedBestandsRemoved():
        context.snackSuccess(tr.removed);
      case SharedBestandsLeft():
        context.snackInfo(tr.left);
      case SharedBestandsFailed(:final error):
        context.snackError(bestandErrorText(context, error));
    }
  }
}

/// The text for [error].
String bestandErrorText(BuildContext context, SharedBestandError error) {
  final tr = context.tr.bestands.errors;
  return switch (error) {
    SharedBestandError.unknownCode => tr.unknown_code,
    SharedBestandError.notOpen => tr.not_open,
    SharedBestandError.own => tr.own,
    SharedBestandError.notOwner => tr.not_owner,
    SharedBestandError.rateLimited => tr.rate_limited,
    SharedBestandError.network => tr.network,
    SharedBestandError.unknown => tr.unknown,
  };
}

class _BestandList extends StatelessWidget {
  const _BestandList();

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bestands;
    final state = context.watch<SharedBestandsCubit>().state;
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _BestandTile(
            title: tr.own,
            subtitle: tr.members_count(
              n: state.own?.memberCount ?? 1,
              Count: state.own?.memberCount ?? 1,
            ),
            active: state.activeId == null,
            onOpen: () => context.read<SharedBestandsCubit>().open(null),
          ),
          for (final bestand in state.joined)
            _BestandTile(
              title: tr.of_owner(Name: bestand.ownerName ?? tr.someone),
              subtitle: tr.members_count(
                n: bestand.memberCount,
                Count: bestand.memberCount,
              ),
              active: state.activeId == bestand.id,
              onOpen: () =>
                  context.read<SharedBestandsCubit>().open(bestand.id),
              onLeave: () => _confirmLeave(context, bestand),
            ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(AppIcons.bestandJoin),
            title: Text(tr.join),
            onTap: state.busy ? null : () => _join(context),
          ),
        ],
      ),
    );
  }

  static Future<void> _join(BuildContext context) async {
    final cubit = context.read<SharedBestandsCubit>();
    final code = await showDialog<String>(
      context: context,
      builder: (_) => const _JoinDialog(),
    );
    if (code != null && code.trim().isNotEmpty) await cubit.join(code);
  }

  static Future<void> _confirmLeave(
    BuildContext context,
    BestandSummary bestand,
  ) async {
    final tr = context.tr;
    final cubit = context.read<SharedBestandsCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(tr.bestands.leave_title),
        content: Text(tr.bestands.leave_body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(tr.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(tr.bestands.leave),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await cubit.leave(bestand.id);
  }
}

class _BestandTile extends StatelessWidget {
  const _BestandTile({
    required this.title,
    required this.subtitle,
    required this.active,
    required this.onOpen,
    this.onLeave,
  });

  final String title;
  final String subtitle;
  final bool active;
  final VoidCallback onOpen;
  final VoidCallback? onLeave;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bestands;
    final busy = context.watch<SharedBestandsCubit>().state.busy;
    final leave = onLeave;
    return ListTile(
      leading: Icon(active ? AppIcons.bestandActive : AppIcons.bestands),
      title: Text(title),
      subtitle: Text(active ? '$subtitle · ${tr.shown}' : subtitle),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!active)
            TextButton(
              onPressed: busy ? null : onOpen,
              child: Text(tr.open),
            ),
          if (leave != null)
            IconButton(
              tooltip: tr.leave,
              icon: const Icon(AppIcons.bestandLeave),
              onPressed: busy ? null : leave,
            ),
        ],
      ),
    );
  }
}

class _JoinDialog extends StatefulWidget {
  const _JoinDialog();

  @override
  State<_JoinDialog> createState() => _JoinDialogState();
}

class _JoinDialogState extends State<_JoinDialog> {
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return AlertDialog(
      title: Text(tr.bestands.join),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(tr.bestands.join_body),
          const SizedBox(height: 12),
          TextField(
            controller: _code,
            autofocus: true,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(labelText: tr.bestands.code_label),
            onSubmitted: (value) => Navigator.pop(context, value),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(tr.common.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _code.text),
          child: Text(tr.bestands.join_action),
        ),
      ],
    );
  }
}

class _MembersSection extends StatelessWidget {
  const _MembersSection();

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bestands;
    final state = context.watch<SharedBestandsCubit>().state;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(tr.members_title, style: textTheme.titleMedium),
        const SizedBox(height: 8),
        if (state.own == null)
          Text(state.activeId == null ? tr.sync_first : tr.sync_first_shared)
        else ...[
          _Card(
            child: Column(
              children: [
                for (final member in state.members) _MemberTile(member: member),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const _InviteCard(),
        ],
      ],
    );
  }
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({required this.member});

  final BestandMember member;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bestands;
    final cubit = context.read<SharedBestandsCubit>();
    final roles = [
      if (member.isOwner) tr.role_owner else tr.role_member,
      if (member.isMe) tr.you,
      if (member.breederNumber case final number?) number,
    ];
    return ListTile(
      leading: const Icon(AppIcons.bestandMember),
      title: Text(member.name ?? tr.someone),
      subtitle: Text(roles.join(' · ')),
      trailing: member.isOwner
          ? null
          : IconButton(
              tooltip: tr.remove,
              icon: const Icon(AppIcons.bestandMemberRemove),
              onPressed: cubit.state.busy
                  ? null
                  : () => _confirmRemove(context, cubit),
            ),
    );
  }

  Future<void> _confirmRemove(
    BuildContext context,
    SharedBestandsCubit cubit,
  ) async {
    final tr = context.tr;
    final name = member.name ?? tr.bestands.someone;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(tr.bestands.remove_title(Name: name)),
        content: Text(tr.bestands.remove_body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(tr.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(tr.bestands.remove),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await cubit.remove(member.userId);
  }
}

class _InviteCard extends StatelessWidget {
  const _InviteCard();

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bestands;
    final state = context.watch<SharedBestandsCubit>().state;
    final cubit = context.read<SharedBestandsCubit>();
    final invite = state.invite;
    if (invite == null) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: FilledButton.tonalIcon(
          icon: const Icon(AppIcons.bestandInvite),
          label: Text(tr.invite),
          onPressed: state.busy ? null : cubit.invite,
        ),
      );
    }
    final code = formatTransferCode(invite.code);
    final until = MaterialLocalizations.of(context)
        .formatMediumDate(invite.expiresAt.toLocal());
    return Container(
      decoration: AppSurfaces.card(context),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(tr.invite_hint(Date: until)),
          const SizedBox(height: 12),
          Semantics(
            label: tr.code_label,
            value: code,
            child: SelectableText(
              code,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            alignment: WrapAlignment.center,
            children: [
              TextButton.icon(
                icon: const Icon(AppIcons.copyCode),
                label: Text(tr.copy),
                onPressed: () => _copy(context, code),
              ),
              TextButton(
                onPressed: state.busy ? null : cubit.revokeInvite,
                child: Text(tr.revoke),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Future<void> _copy(BuildContext context, String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (context.mounted) context.snackInfo(context.tr.bestands.copied);
  }
}

/// A lifted card whose list tiles still show their ink.
class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
        decoration: AppSurfaces.card(context),
        clipBehavior: Clip.antiAlias,
        child: Material(type: MaterialType.transparency, child: child),
      );
}
