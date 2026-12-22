import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/account/online/duplicates_row.dart';
import 'package:birdbreeder/features/account/online/leave_account.dart';
import 'package:birdbreeder/features/account/online/online_account_cubit.dart';
import 'package:birdbreeder/features/account/online/online_account_listener.dart';
import 'package:birdbreeder/features/account/online/password_reset_page.dart';
import 'package:birdbreeder/features/account/online/plan_usage_row.dart';
import 'package:birdbreeder/features/account/online/sync_status_row.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/backup/cubit/backup_cubit.dart';
import 'package:birdbreeder/features/backup/restore_and_restart.dart';
import 'package:birdbreeder/features/sync/duplicates_cubit.dart';
import 'package:birdbreeder/features/transfer/contact_account_widgets.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/server/client_version.dart';
import 'package:birdbreeder/services/sync/plan_usage.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:flutter/foundation.dart';

/// The "Online account" block of the account page.
///
/// Renders nothing in builds without a server, so local-only users never see
/// it (B-13).
class OnlineAccountSection extends StatelessWidget {
  /// Creates the section.
  const OnlineAccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    if (!s1.isRegistered<AccountService>()) return const SizedBox.shrink();
    return BlocProvider(
      create: (_) => OnlineAccountCubit(
        s1<AccountService>(),
        leave: leaveAccount(),
        restart: restartApp,
        finalSync: finalSync(),
      ),
      child: OnlineAccountListener(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            AccountSectionLabel(
              icon: AppIcons.cloud,
              label: context.tr.account.online.section,
            ),
            const OnlineAccountCard(),
          ],
        ),
      ),
    );
  }
}

/// Sign-in entry when signed out; account actions when signed in.
class OnlineAccountCard extends StatelessWidget {
  /// Creates the card; needs an [OnlineAccountCubit] above it.
  const OnlineAccountCard({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.online;
    final state = context.watch<OnlineAccountCubit>().state;
    final user = state.user;
    if (user == null) {
      return AccountCard(
        child: AccountRow(
          badge: const AccountIconBadge(icon: AppIcons.onlineAccount),
          title: tr.sign_in_title,
          subtitle: Text(tr.sign_in_subtitle),
          trailing: const Icon(AppIcons.chevronRight),
          onTap: () => context.router.push(OnlineSignInRoute()),
        ),
      );
    }
    return AccountCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AccountRow(
            badge: const AccountIconBadge(icon: AppIcons.onlineAccount),
            title: tr.signed_in_as(Email: user.email),
            subtitle: user.emailConfirmed
                ? null
                : Text(
                    tr.email_unconfirmed,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
            trailing: state.busy
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : null,
            showDivider: true,
          ),
          if (s1.isRegistered<SyncCubit>())
            SyncStatusRow(
              sync: s1<SyncCubit>(),
              onTurnOn: () => context.router.push(const SyncLinkRoute()),
              storeUrl: s1.isRegistered<ClientVersion>()
                  ? s1<ClientVersion>().storeUrl
                  : null,
            ),
          if (s1.isRegistered<PlanUsageCubit>())
            PlanUsageRow(
              usage: s1<PlanUsageCubit>(),
              sync: s1<SyncCubit>(),
            ),
          if (s1.isRegistered<DuplicatesCubit>())
            DuplicatesRow(
              duplicates: s1<DuplicatesCubit>(),
              sync: s1<SyncCubit>(),
            ),
          if (!user.emailConfirmed)
            AccountRow(
              badge: const AccountIconBadge(icon: AppIcons.email),
              title: tr.resend_confirmation,
              onTap: state.busy
                  ? null
                  : () => context
                      .read<OnlineAccountCubit>()
                      .resendConfirmation(user.email),
              showDivider: true,
            ),
          AccountRow(
            badge: const AccountIconBadge(icon: AppIcons.bestands),
            title: tr.bestands,
            subtitle: Text(
              _showsShared ? tr.bestands_shared : tr.bestands_own,
            ),
            trailing: const Icon(AppIcons.chevronRight),
            onTap: () => context.router.push(const SharedBestandsRoute()),
            showDivider: true,
          ),
          // Transfers and the contact code belong to the own Bestand.
          if (!_showsShared) ...[
            AccountRow(
              badge: const AccountIconBadge(icon: AppIcons.transfers),
              title: tr.my_transfers,
              trailing: const Icon(AppIcons.chevronRight),
              onTap: () => context.router.push(const MyTransfersRoute()),
              showDivider: true,
            ),
            AccountRow(
              badge: const AccountIconBadge(icon: AppIcons.contactCode),
              title: tr.contact_code,
              subtitle: Text(tr.contact_code_subtitle),
              onTap: () => showMyContactCode(context),
              showDivider: true,
            ),
            AccountRow(
              badge: const AccountIconBadge(icon: AppIcons.transferAccept),
              title: tr.accept_transfer,
              trailing: const Icon(AppIcons.chevronRight),
              onTap: () => context.router.push(AcceptTransferRoute()),
              showDivider: true,
            ),
          ],
          AccountRow(
            badge: const AccountIconBadge(icon: AppIcons.password),
            title: tr.change_password,
            trailing: const Icon(AppIcons.chevronRight),
            onTap: state.busy ? null : () => _changePassword(context, user),
            showDivider: true,
          ),
          AccountRow(
            badge: const AccountIconBadge(icon: AppIcons.signOut),
            title: tr.sign_out,
            onTap: state.busy ? null : () => _confirmSignOut(context),
            showDivider: true,
          ),
          AccountRow(
            badge: const AccountIconBadge(icon: AppIcons.export),
            title: tr.export,
            subtitle: Text(tr.export_subtitle),
            onTap: () => _export(context),
            showDivider: true,
          ),
          AccountRow(
            badge: AccountIconBadge(
              icon: AppIcons.deleteOutline,
              foreground: Theme.of(context).colorScheme.error,
            ),
            title: tr.delete,
            onTap: state.busy ? null : () => _confirmDelete(context),
          ),
        ],
      ),
    );
  }

  /// Whether a shared Bestand is shown instead of the own one (B-91).
  static bool get _showsShared =>
      s1.isRegistered<ActiveBestand>() && s1<ActiveBestand>().isShared;

  /// Uses the code by mail like a forgotten password, so an open app alone
  /// is not enough to take over the account.
  void _changePassword(BuildContext context, AccountUser user) {
    final cubit = context.read<OnlineAccountCubit>();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: PasswordResetPage(email: user.email),
        ),
      ),
    );
  }

  Future<void> _confirmSignOut(BuildContext context) async {
    final tr = context.tr;
    // Signing out separates the Bestand that is open; that must be the own
    // one, so a shared Bestand is never kept as local data by mistake.
    if (_showsShared) {
      final switchNow = await _confirm(
        context,
        title: tr.account.online.switch_first_title,
        body: tr.account.online.switch_first_body,
        action: tr.account.online.switch_first_action,
      );
      if (switchNow) await switchBestand(null);
      return;
    }
    final cubit = context.read<OnlineAccountCubit>();
    final user = cubit.state.user;
    if (user != null && isLinkedTo(user.id)) {
      final confirmed = await _confirm(
        context,
        title: tr.account.online.sign_out_title,
        body: tr.account.online.sign_out_linked_body,
        action: tr.account.online.sign_out,
      );
      if (!confirmed) return;
      await cubit.signOut(
        removeData: true,
        confirmLoss: (lost) async =>
            context.mounted &&
            await _confirm(
              context,
              title: tr.account.online.sign_out_loss_title,
              body: tr.account.online.sign_out_loss_body(
                Changes: lost.changes,
                Photos: lost.photos,
              ),
              action: tr.account.online.sign_out_anyway,
              destructive: true,
            ),
      );
      return;
    }
    final confirmed = await _confirm(
      context,
      title: tr.account.online.sign_out_title,
      body: tr.account.online.sign_out_body,
      action: tr.account.online.sign_out,
    );
    if (confirmed) await cubit.signOut();
  }

  /// Hands all local data, photos included, to the user: the share sheet on
  /// devices, a download in the browser. Results arrive through the
  /// backup listener of the account page.
  static Future<void> _export(BuildContext context) {
    final backup = context.read<BackupCubit>();
    return kIsWeb ? backup.downloadBrowserBackup() : backup.shareExportBundle();
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final tr = context.tr;
    if (_showsShared) {
      final switchNow = await _confirm(
        context,
        title: tr.account.online.switch_first_title,
        body: tr.account.online.switch_first_delete_body,
        action: tr.account.online.switch_first_action,
      );
      if (switchNow) await switchBestand(null);
      return;
    }
    final cubit = context.read<OnlineAccountCubit>();
    final confirmed = await _confirm(
      context,
      title: tr.account.online.delete_title,
      body: tr.account.online.delete_body,
      action: tr.account.online.delete_confirm,
      destructive: true,
    );
    if (!confirmed) return;
    final user = cubit.state.user;
    await cubit.deleteAccount(
      removeData: user != null && isLinkedTo(user.id),
    );
  }

  static Future<bool> _confirm(
    BuildContext context, {
    required String title,
    required String body,
    required String action,
    bool destructive = false,
  }) async {
    final scheme = Theme.of(context).colorScheme;
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.tr.common.cancel),
          ),
          FilledButton(
            style: destructive
                ? FilledButton.styleFrom(
                    backgroundColor: scheme.error,
                    foregroundColor: scheme.onError,
                  )
                : null,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(action),
          ),
        ],
      ),
    );
    return result ?? false;
  }
}
