import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/services/sync/plan_usage.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:intl/intl.dart';

/// Shows the plan, the active birds against its limit, and the grace period
/// or pause when the Bestand is over it (B-08).
class PlanUsageRow extends StatefulWidget {
  /// Creates the row; it refreshes [usage] when shown and after each sync
  /// of [sync].
  const PlanUsageRow({required this.usage, required this.sync, super.key});

  /// The account's plan usage.
  final PlanUsageCubit usage;

  /// The device's sync, whose finished rounds change the usage.
  final SyncCubit sync;

  @override
  State<PlanUsageRow> createState() => _PlanUsageRowState();
}

class _PlanUsageRowState extends State<PlanUsageRow> {
  @override
  void initState() {
    super.initState();
    unawaited(widget.usage.refresh());
  }

  @override
  Widget build(BuildContext context) => BlocListener<SyncCubit, SyncState>(
        bloc: widget.sync,
        listenWhen: (previous, current) =>
            current is SyncIdle || current is SyncPaused,
        listener: (context, state) => unawaited(widget.usage.refresh()),
        child: BlocBuilder<PlanUsageCubit, PlanUsage?>(
          bloc: widget.usage,
          builder: (context, state) =>
              state == null ? const SizedBox.shrink() : _Row(usage: state),
        ),
      );
}

class _Row extends StatelessWidget {
  const _Row({required this.usage});

  final PlanUsage usage;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.online.plan;
    final error = Theme.of(context).colorScheme.error;
    final max = usage.maxActiveBirds;
    final count = max == null
        ? tr.active_unlimited(Count: usage.activeBirds)
        : tr.active_of(Count: usage.activeBirds, Max: max);
    final graceEndsAt = usage.graceEndsAt;
    final warning = usage.paused
        ? tr.paused
        : usage.overLimit && graceEndsAt != null
            ? tr.over_limit(
                Date: DateFormat.yMMMd(
                  Localizations.localeOf(context).toLanguageTag(),
                ).format(graceEndsAt.toLocal()),
              )
            : null;
    return AccountRow(
      badge: AccountIconBadge(
        icon: warning == null ? AppIcons.planUsage : AppIcons.warning,
        foreground: warning == null ? null : error,
      ),
      title: tr.title(Plan: _planName(context, usage.plan)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(count),
          if (warning != null) Text(warning, style: TextStyle(color: error)),
        ],
      ),
      showDivider: true,
    );
  }

  static String _planName(BuildContext context, String plan) {
    final names = context.tr.account.online.plan.names;
    return switch (plan) {
      'sync_s' => names.s,
      'sync_m' => names.m,
      'sync_l' => names.l,
      'internal' => names.internal,
      _ => names.free,
    };
  }
}
