import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shows where the sync of this device stands, with "sync now".
class SyncStatusRow extends StatelessWidget {
  /// Creates the row for [sync].
  const SyncStatusRow({
    required this.sync,
    this.onTurnOn,
    this.storeUrl,
    this.onUpdate = _openStore,
    super.key,
  });

  /// The device's sync.
  final SyncCubit sync;

  /// Opens the page that links this device; offered while it is not linked.
  final VoidCallback? onTurnOn;

  /// Where to update the app once the server refuses this version; without
  /// it (web) the row asks to reload the page.
  final Uri? storeUrl;

  /// Opens [storeUrl].
  final void Function(Uri url) onUpdate;

  static void _openStore(Uri url) =>
      unawaited(launchUrl(url, mode: LaunchMode.externalApplication));

  /// The icon, the sentence and whether it is a problem, for [state];
  /// [web] says to reload the page instead of updating from a store.
  static (IconData, String, bool) describe(
    BuildContext context,
    SyncState state, {
    required bool web,
  }) {
    final tr = context.tr.account.online.sync;
    String time(DateTime at) => MaterialLocalizations.of(context)
        .formatTimeOfDay(TimeOfDay.fromDateTime(at.toLocal()));
    return switch (state) {
      SyncNotLinked(gone: true) => (AppIcons.warning, tr.gone, true),
      SyncOff() || SyncNotLinked() => (
          AppIcons.cloud,
          tr.not_linked,
          false,
        ),
      SyncSyncing() => (AppIcons.cloudSync, tr.syncing, false),
      SyncIdle(:final lastSync) => (
          AppIcons.cloudDone,
          lastSync == null ? tr.up_to_date : tr.synced_at(Time: time(lastSync)),
          false,
        ),
      SyncFailed(:final retryAt) => (
          AppIcons.warning,
          tr.failed(Time: time(retryAt)),
          true,
        ),
      SyncSignInRequired() => (
          AppIcons.warning,
          tr.sign_in_required,
          true,
        ),
      SyncPaused() => (AppIcons.cloudOff, tr.paused, true),
      SyncResyncRequired() => (
          AppIcons.warning,
          tr.resync_required,
          true,
        ),
      SyncOutdated() => (
          AppIcons.warning,
          web ? tr.outdated_web : tr.outdated,
          true,
        ),
    };
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<SyncCubit, SyncState>(
        bloc: sync,
        builder: (context, state) {
          final tr = context.tr.account.online.sync;
          final error = Theme.of(context).colorScheme.error;
          final (icon, text, failed) =
              describe(context, state, web: storeUrl == null);
          final canSync = state is! SyncOff &&
              state is! SyncNotLinked &&
              state is! SyncSyncing &&
              state is! SyncResyncRequired &&
              state is! SyncOutdated;
          return AccountRow(
            badge: AccountIconBadge(
              icon: icon,
              foreground: failed ? error : null,
            ),
            title: tr.title,
            subtitle: Text(
              text,
              style: failed ? TextStyle(color: error) : null,
            ),
            trailing: state is SyncNotLinked && onTurnOn != null
                ? TextButton(onPressed: onTurnOn, child: Text(tr.turn_on))
                : state is SyncResyncRequired
                    ? TextButton(
                        onPressed: sync.resync,
                        child: Text(tr.reload),
                      )
                    : state is SyncOutdated && storeUrl != null
                        ? TextButton(
                            onPressed: () => onUpdate(storeUrl!),
                            child: Text(tr.update),
                          )
                        : state is SyncSyncing
                            ? const SizedBox.square(
                                dimension: 20,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : canSync
                                ? IconButton(
                                    tooltip: tr.sync_now,
                                    icon: const Icon(AppIcons.refresh),
                                    onPressed: sync.syncNow,
                                  )
                                : null,
            showDivider: true,
          );
        },
      );
}
