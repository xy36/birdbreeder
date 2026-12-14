import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/sync/link_sync_cubit.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/shared/icons.dart';

/// Switches on the sync for this device: uploads the Bestand or takes over
/// the account's (Kapitel 03, B-17).
@RoutePage()
class SyncLinkPage extends StatelessWidget {
  /// Creates the page.
  const SyncLinkPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => LinkSyncCubit(
          linker: s1<SyncLinker>(),
          userId: s1<AccountService>().current?.id ?? '',
          onLinked: () => s1<SyncCubit>().syncNow(),
        )..load(),
        child: SyncLinkView(hasBackup: s1<SyncLinker>().backup != null),
      );
}

/// The page body, separate so tests can provide the cubit.
class SyncLinkView extends StatelessWidget {
  /// Creates the view; [hasBackup] says whether a backup precedes changes.
  const SyncLinkView({required this.hasBackup, super.key});

  /// Whether the platform saves a backup first (not on the web).
  final bool hasBackup;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.online.link;
    final state = context.watch<LinkSyncCubit>().state;
    final cubit = context.read<LinkSyncCubit>();
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(tr.title)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: switch (state) {
              LinkSyncLoading() => const [
                  Center(child: CircularProgressIndicator()),
                ],
              LinkSyncReady(:final plan) => [
                  Icon(
                    AppIcons.cloudSync,
                    size: 48,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    switch (plan) {
                      LinkUpload(:final activeBirds, :final records) =>
                        tr.upload_body(Birds: activeBirds, Records: records),
                      LinkAdopt(localRecords: 0) => tr.adopt_body_empty,
                      LinkAdopt(:final localRecords) =>
                        tr.adopt_body(Records: localRecords),
                    },
                  ),
                  const SizedBox(height: 12),
                  if (plan is LinkUpload ||
                      plan is LinkAdopt && plan.localRecords > 0)
                    Text(
                      hasBackup ? tr.backup_note : tr.no_backup_warning,
                      style: hasBackup
                          ? theme.textTheme.bodySmall
                          : TextStyle(
                              color: theme.colorScheme.error,
                            ),
                    ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: cubit.confirm,
                    child: Text(
                      plan is LinkAdopt ? tr.confirm_adopt : tr.confirm_upload,
                    ),
                  ),
                ],
              LinkSyncOverLimit(:final activeBirds, :final limit) => [
                  Icon(
                    AppIcons.warning,
                    size: 48,
                    color: theme.colorScheme.error,
                  ),
                  const SizedBox(height: 16),
                  Text(tr.over_limit(Birds: activeBirds, Limit: limit)),
                ],
              LinkSyncWorking(:final adopting, :final sent, :final total) => [
                  LinearProgressIndicator(
                    value: adopting || total == 0 ? null : sent / total,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    adopting
                        ? tr.adopting
                        : tr.uploading(Sent: sent, Total: total),
                  ),
                ],
              LinkSyncDone(:final pending) => [
                  Icon(
                    AppIcons.cloudDone,
                    size: 48,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(pending ? tr.done_pending : tr.done),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    child: Text(tr.close),
                  ),
                ],
              LinkSyncFailed() => [
                  Text(
                    tr.failed,
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                  const SizedBox(height: 24),
                  FilledButton(onPressed: cubit.load, child: Text(tr.retry)),
                ],
            },
          ),
        ),
      ),
    );
  }
}
