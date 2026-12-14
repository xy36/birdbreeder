import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/sync/duplicates_cubit.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/sync_cleanup.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:intl/intl.dart';

/// Lists records that two devices created twice and merges them (B-16c).
@RoutePage()
class DuplicatesPage extends StatelessWidget {
  /// Creates the page.
  const DuplicatesPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider.value(
        value: s1<DuplicatesCubit>(),
        child: const DuplicatesView(),
      );
}

/// The page body, separate so tests can provide the cubit.
class DuplicatesView extends StatelessWidget {
  /// Creates the view; needs a [DuplicatesCubit] above it.
  const DuplicatesView({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.online.duplicates;
    final groups = context.watch<DuplicatesCubit>().state;
    return Scaffold(
      appBar: AppBar(title: Text(tr.title)),
      body: groups.isEmpty
          ? Center(child: Text(tr.none))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(tr.intro),
                const SizedBox(height: 12),
                for (final group in groups) _GroupCard(group: group),
              ],
            ),
    );
  }
}

class _GroupCard extends StatelessWidget {
  const _GroupCard({required this.group});

  final DuplicateGroup group;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.online.duplicates;
    final kinds = tr.kinds;
    final kind = switch (group.kind) {
      DuplicateKind.bird => kinds.bird,
      DuplicateKind.contact => kinds.contact,
      DuplicateKind.species => kinds.species,
      DuplicateKind.color => kinds.color,
    };
    final date = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                kind,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            for (final entry in group.entries)
              ListTile(
                leading: const Icon(AppIcons.merge),
                title: Text(entry.name.isEmpty ? '–' : entry.name),
                subtitle: entry.created == null
                    ? null
                    : Text(
                        tr.created(Date: date.format(entry.created!.toLocal())),
                      ),
                trailing: TextButton(
                  onPressed: () => unawaited(_confirm(context, entry)),
                  child: Text(tr.keep),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirm(BuildContext context, DuplicateEntry entry) async {
    final tr = context.tr.account.online.duplicates;
    final cubit = context.read<DuplicatesCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(tr.confirm_title),
        content: Text(tr.confirm_body(Count: group.entries.length - 1)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.tr.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(tr.merge),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await cubit.keep(group, entry.id);
  }
}
