import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/sync/duplicates_cubit.dart';
import 'package:birdbreeder/services/sync/sync_cleanup.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';

/// Points at records two devices created twice, once a sync found some
/// (B-16c); shows nothing otherwise.
class DuplicatesRow extends StatefulWidget {
  /// Creates the row; it looks again after each sync of [sync].
  const DuplicatesRow({
    required this.duplicates,
    required this.sync,
    super.key,
  });

  /// The duplicates found.
  final DuplicatesCubit duplicates;

  /// The device's sync.
  final SyncCubit sync;

  @override
  State<DuplicatesRow> createState() => _DuplicatesRowState();
}

class _DuplicatesRowState extends State<DuplicatesRow> {
  @override
  void initState() {
    super.initState();
    unawaited(widget.duplicates.refresh());
  }

  @override
  Widget build(BuildContext context) => BlocListener<SyncCubit, SyncState>(
        bloc: widget.sync,
        listenWhen: (previous, current) => current is SyncIdle,
        listener: (context, state) => unawaited(widget.duplicates.refresh()),
        child: BlocBuilder<DuplicatesCubit, List<DuplicateGroup>>(
          bloc: widget.duplicates,
          builder: (context, groups) {
            if (groups.isEmpty) return const SizedBox.shrink();
            final tr = context.tr.account.online.duplicates;
            return AccountRow(
              badge: AccountIconBadge(
                icon: AppIcons.merge,
                foreground: Theme.of(context).colorScheme.tertiary,
              ),
              title: tr.row_title(Count: groups.length),
              subtitle: Text(tr.row_subtitle),
              trailing: const Icon(AppIcons.chevronRight),
              onTap: () => context.router.push(const DuplicatesRoute()),
              showDivider: true,
            );
          },
        ),
      );
}
