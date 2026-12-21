import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/trash/trash_cubit.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/dialogs/delete_dialog.dart';
import 'package:birdbreeder/shared/widgets/empty_state.dart';

/// Deleted birds, pairs, broods and contacts, kept for 30 days (B-16b).
@RoutePage()
class TrashPage extends StatelessWidget {
  /// Creates the page.
  const TrashPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => TrashCubit(s1<TrashService>()),
        child: const TrashView(),
      );
}

/// The trash list, separate from [TrashPage] so tests can provide the cubit.
class TrashView extends StatelessWidget {
  /// Creates the view.
  const TrashView({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.trash;
    final entries = context.watch<TrashCubit>().state;
    return Scaffold(
      appBar: SharedAppBarWithDrawer(title: tr.title),
      body: switch (entries) {
        null => const Center(child: CircularProgressIndicator()),
        [] => EmptyState(
            icon: AppIcons.menuTrash,
            title: tr.empty_title,
            message: tr.empty_message,
          ),
        final entries => ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            itemCount: entries.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) => index == 0
                ? _Hint(text: tr.hint)
                : _TrashTile(entry: entries[index - 1]),
          ),
      },
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      );
}

class _TrashTile extends StatelessWidget {
  const _TrashTile({required this.entry});

  final TrashEntry entry;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.trash;
    final cubit = context.read<TrashCubit>();
    final days = TrashCubit.daysLeft(entry, DateTime.now());
    final details = [
      _kindLabel(context),
      if (entry.date != null) context.formatDate(entry.date),
      if (entry.dependents > 0)
        tr.dependents(count: entry.dependents, Count: entry.dependents),
      tr.days_left(count: days, Count: days),
    ].join(' · ');
    return Card(
      child: ListTile(
        leading: Icon(_kindIcon),
        title: Text(entry.name.isEmpty ? tr.unnamed : entry.name),
        subtitle: Text(details),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: tr.restore,
              icon: const Icon(AppIcons.restore),
              onPressed: () => _restore(context, cubit),
            ),
            IconButton(
              tooltip: tr.purge,
              icon: const Icon(AppIcons.delete),
              onPressed: () => DeleteDialog.show(
                context: context,
                title: tr.purge_title,
                content: tr.purge_message,
                onDelete: () => cubit.purge(entry),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _restore(BuildContext context, TrashCubit cubit) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = context.tr.trash.restored;
    if (!await cubit.restore(entry)) return;
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  IconData get _kindIcon => switch (entry.kind) {
        TrashKind.bird => AppIcons.menuBirds,
        TrashKind.breedingPair => AppIcons.menuBreedings,
        TrashKind.brood => AppIcons.eggStatusHatched,
        TrashKind.contact => AppIcons.menuContacts,
      };

  String _kindLabel(BuildContext context) {
    final kinds = context.tr.trash.kinds;
    return switch (entry.kind) {
      TrashKind.bird => kinds.bird,
      TrashKind.breedingPair => kinds.breeding_pair,
      TrashKind.brood => kinds.brood,
      TrashKind.contact => kinds.contact,
    };
  }
}
