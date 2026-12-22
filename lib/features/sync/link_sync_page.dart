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
  const SyncLinkView({
    required this.hasBackup,
    this.title,
    this.onDone,
    this.onFailed,
    super.key,
  });

  /// The page title; the one for switching on the sync if null.
  final String? title;

  /// Runs when the user closes the finished page; pops it if null.
  final VoidCallback? onDone;

  /// A way out after a failure, next to trying again.
  final ({String label, VoidCallback run})? onFailed;

  /// Whether the platform saves a backup first (not on the web).
  final bool hasBackup;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.online.link;
    final state = context.watch<LinkSyncCubit>().state;
    final cubit = context.read<LinkSyncCubit>();
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(title ?? tr.title)),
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
                      LinkUpload(overwrites: true) => tr.overwrite_body,
                      LinkUpload(:final activeBirds, :final records) =>
                        tr.upload_body(Birds: activeBirds, Records: records),
                      LinkAdopt(localRecords: 0) => tr.adopt_body_empty,
                      LinkAdopt(:final localRecords) =>
                        tr.adopt_body(Records: localRecords),
                    },
                  ),
                  if (plan is LinkUpload)
                    _LimitNote(
                      activeBirds: plan.activeBirds,
                      limit: plan.birdLimit,
                    ),
                  const SizedBox(height: 12),
                  if (plan is LinkUpload)
                    Text(
                      hasBackup ? tr.backup_note : tr.no_backup_warning,
                      style: hasBackup
                          ? theme.textTheme.bodySmall
                          : TextStyle(
                              color: theme.colorScheme.error,
                            ),
                    ),
                  const SizedBox(height: 24),
                  ...switch (plan) {
                    LinkAdopt(:final localRecords) when localRecords > 0 => [
                        FilledButton(
                          onPressed: cubit.previewMerge,
                          child: Text(tr.merge_offer),
                        ),
                        const SizedBox(height: 12),
                        _DiscardButton(
                          records: localRecords,
                          hasBackup: hasBackup,
                        ),
                      ],
                    LinkAdopt() => [
                        FilledButton(
                          onPressed: cubit.confirm,
                          child: Text(tr.confirm_adopt),
                        ),
                      ],
                    LinkUpload(:final overwrites) => [
                        FilledButton(
                          onPressed: cubit.confirm,
                          child: Text(
                            overwrites
                                ? tr.confirm_overwrite
                                : tr.confirm_upload,
                          ),
                        ),
                        if (overwrites) ...[
                          const SizedBox(height: 12),
                          OutlinedButton(
                            onPressed: cubit.keepAccount,
                            child: Text(tr.keep_account),
                          ),
                        ],
                      ],
                  },
                ],
              LinkSyncMergePreview(:final preview) => [
                  _MergePreview(preview: preview, hasBackup: hasBackup),
                ],
              LinkSyncWorking(
                :final adopting,
                :final merging,
                :final sent,
                :final total,
              ) =>
                [
                  LinearProgressIndicator(
                    value:
                        adopting || merging || total == 0 ? null : sent / total,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    merging
                        ? tr.merging
                        : adopting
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
                    onPressed: onDone ?? () => Navigator.of(context).maybePop(),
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
                  if (onFailed case (:final label, :final run)) ...[
                    const SizedBox(height: 12),
                    TextButton(onPressed: run, child: Text(label)),
                  ],
                ],
            },
          ),
        ),
      ),
    );
  }
}

/// Takes the account's Bestand instead of this device's records, after a
/// confirmation: a backup that was just restored would be gone.
class _DiscardButton extends StatelessWidget {
  const _DiscardButton({required this.records, required this.hasBackup});

  final int records;
  final bool hasBackup;

  @override
  Widget build(BuildContext context) => TextButton(
        onPressed: () => _ask(context),
        style: TextButton.styleFrom(
          foregroundColor: Theme.of(context).colorScheme.error,
        ),
        child: Text(context.tr.account.online.link.discard_local),
      );

  Future<void> _ask(BuildContext context) async {
    final cubit = context.read<LinkSyncCubit>();
    final tr = context.tr.account.online.link;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(tr.discard_title),
        content: Text(
          '${tr.discard_body(Records: records)} '
          '${hasBackup ? tr.backup_note : tr.no_backup_warning}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(false),
            child: Text(tr.back),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialog).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialog).colorScheme.error,
              foregroundColor: Theme.of(dialog).colorScheme.onError,
            ),
            child: Text(tr.discard_local),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await cubit.confirm();
  }
}

/// What merging would add and match, with the button to run it (#132).
class _MergePreview extends StatelessWidget {
  const _MergePreview({required this.preview, required this.hasBackup});

  final MergePreview preview;
  final bool hasBackup;

  static int _sum(int a, int b) => a + b;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.online.link;
    final cubit = context.read<LinkSyncCubit>();
    final theme = Theme.of(context);
    final added = preview.counts.added.values.fold<int>(0, _sum);
    final matched = preview.counts.matched.values.fold<int>(0, _sum);
    final differing = preview.counts.differing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(AppIcons.cloudSync, size: 48, color: theme.colorScheme.primary),
        const SizedBox(height: 16),
        Text(tr.merge_added(n: added, N: added)),
        const SizedBox(height: 8),
        Text(tr.merge_matched(n: matched, N: matched)),
        if (differing > 0) ...[
          const SizedBox(height: 8),
          Text(tr.merge_differing(n: differing, N: differing)),
        ],
        _LimitNote(
          activeBirds: preview.activeBirds,
          limit: preview.birdLimit,
        ),
        const SizedBox(height: 12),
        Text(
          hasBackup ? tr.backup_note : tr.merge_no_backup,
          style: hasBackup
              ? theme.textTheme.bodySmall
              : TextStyle(color: theme.colorScheme.error),
        ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: cubit.confirmMerge,
          child: Text(tr.confirm_merge),
        ),
        const SizedBox(height: 12),
        TextButton(onPressed: cubit.load, child: Text(tr.back)),
      ],
    );
  }
}

/// Says what a Bestand over the plan's limit means; empty within it (B-96).
class _LimitNote extends StatelessWidget {
  const _LimitNote({required this.activeBirds, required this.limit});

  final int activeBirds;
  final int? limit;

  @override
  Widget build(BuildContext context) {
    final max = limit;
    if (max == null || activeBirds <= max) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Text(
        context.tr.account.online.link
            .over_limit(Birds: activeBirds, Limit: max),
      ),
    );
  }
}
