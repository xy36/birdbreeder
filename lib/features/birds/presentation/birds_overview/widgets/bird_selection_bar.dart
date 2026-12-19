import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/utils/natural_compare.dart';

/// Actions on the birds selected in the table, in place of the search bar.
///
/// Moving and deleting run here; exporting goes to [onExport], which knows
/// the page's export settings.
class BirdSelectionBar extends StatelessWidget {
  const BirdSelectionBar({
    required this.birds,
    required this.onExport,
    required this.onClear,
    super.key,
  });

  /// The most birds the comparison shows side by side.
  static const maxCompared = 6;

  /// The selected birds.
  final List<Bird> birds;

  /// Exports [birds].
  final VoidCallback onExport;

  /// Empties the selection; also called after moving or deleting.
  final VoidCallback onClear;

  Future<void> _moveToCage(BuildContext context) async {
    final tr = context.tr.birds.selection;
    final cubit = context.read<BirdBreederCubit>();
    final picked = await showDialog<({Cage? cage})>(
      context: context,
      builder: (_) => _CagePickerDialog(
        cages: cubit.state.birdBreederResources.cages,
      ),
    );
    if (picked == null) return;
    for (final bird in birds) {
      await cubit.updateBird(bird.copyWith(cageId: picked.cage?.id));
    }
    if (context.mounted) {
      context.snackSuccess(tr.moved(n: birds.length, N: birds.length));
    }
    onClear();
  }

  Future<void> _delete(BuildContext context) async {
    final tr = context.tr.birds.selection;
    final cubit = context.read<BirdBreederCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(tr.delete_title(n: birds.length, N: birds.length)),
        content: Text(tr.delete_body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.tr.common.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(tr.delete),
          ),
        ],
      ),
    );
    if (!(confirmed ?? false)) return;
    for (final bird in birds) {
      await cubit.deleteBird(bird);
    }
    if (context.mounted) {
      context.snackSuccess(tr.deleted(n: birds.length, N: birds.length));
    }
    onClear();
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.birds.selection;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 28, 16, 14),
      child: Material(
        color: scheme.inverseSurface,
        elevation: 6,
        shadowColor: scheme.shadow,
        borderRadius: BorderRadius.circular(28),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: IconTheme(
            data: IconThemeData(color: scheme.onInverseSurface),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: tr.clear,
                  icon: const Icon(AppIcons.close),
                  color: scheme.onInverseSurface,
                  onPressed: onClear,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Text(
                    tr.count(n: birds.length, N: birds.length),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: scheme.onInverseSurface,
                        ),
                  ),
                ),
                _BarButton(
                  icon: AppIcons.cage,
                  label: tr.move_to_cage,
                  onPressed: () => unawaited(_moveToCage(context)),
                ),
                if (birds.length >= 2 && birds.length <= maxCompared)
                  _BarButton(
                    icon: AppIcons.compare,
                    label: tr.compare,
                    onPressed: () => unawaited(
                      context.router.push(
                        BirdCompareRoute(
                          birdIds: [for (final b in birds) b.id],
                        ),
                      ),
                    ),
                  ),
                _BarButton(
                  icon: AppIcons.export,
                  label: tr.export,
                  onPressed: onExport,
                ),
                _BarButton(
                  icon: AppIcons.delete,
                  label: tr.delete,
                  onPressed: () => unawaited(_delete(context)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BarButton extends StatelessWidget {
  const _BarButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onInverseSurface;
    return TextButton.icon(
      style: TextButton.styleFrom(foregroundColor: color),
      icon: Icon(icon, size: 18),
      label: Text(label),
      onPressed: onPressed,
    );
  }
}

/// Picks a cage, or none; pops `(cage: …)` so that "no cage" differs from
/// a dismissed dialog.
class _CagePickerDialog extends StatelessWidget {
  const _CagePickerDialog({required this.cages});

  final List<Cage> cages;

  @override
  Widget build(BuildContext context) {
    final sorted = [...cages]
      ..sort((a, b) => naturalCompare(a.name ?? '', b.name ?? ''));
    return SimpleDialog(
      title: Text(context.tr.birds.selection.pick_cage),
      children: [
        for (final cage in sorted)
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop((cage: cage)),
            child: Text(cage.name ?? '—'),
          ),
        SimpleDialogOption(
          onPressed: () => Navigator.of(context).pop((cage: null)),
          child: Text(context.tr.birds.overview.no_cage),
        ),
      ],
    );
  }
}
