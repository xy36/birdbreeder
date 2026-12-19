import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/features/birds/presentation/compare/bird_compare_page.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/hash_image.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';

/// What the user can do with the bird selected in the pedigree.
class PedigreeSelectionActions {
  /// Creates the callbacks.
  const PedigreeSelectionActions({
    required this.onCenter,
    required this.onOpenProfile,
    required this.onSelect,
    required this.onClose,
  });

  /// Makes the selected bird the middle of the tree.
  final VoidCallback onCenter;
  final VoidCallback onOpenProfile;

  /// Selects another bird, e.g. a parent shown in the panel.
  final ValueChanged<Bird> onSelect;
  final VoidCallback onClose;
}

/// Side panel next to the pedigree on wide screens with everything about
/// the selected bird.
class PedigreeDetailPanel extends StatelessWidget {
  /// Creates the panel for [bird]; [isFocal] hides the center action.
  const PedigreeDetailPanel({
    required this.bird,
    required this.isFocal,
    required this.actions,
    super.key,
  });

  final Bird bird;
  final bool isFocal;
  final PedigreeSelectionActions actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rows = BirdComparePage.rows(context, [bird])
        .where((row) => row.values.single.isNotEmpty);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _Photo(bird: bird, size: 160),
        const SizedBox(height: 12),
        Text(
          bird.ringNumber ?? '—',
          style: theme.textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        _Actions(isFocal: isFocal, actions: actions),
        const SizedBox(height: 8),
        _Parents(bird: bird, onSelect: actions.onSelect),
        const Divider(height: 24),
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 120,
                  child: Text(
                    row.label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    row.values.single,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Small card at the bottom of the pedigree on narrow screens; "Details"
/// opens the full panel as a sheet.
class PedigreeSelectionCard extends StatelessWidget {
  /// Creates the card for [bird].
  const PedigreeSelectionCard({
    required this.bird,
    required this.isFocal,
    required this.actions,
    super.key,
  });

  final Bird bird;
  final bool isFocal;
  final PedigreeSelectionActions actions;

  Future<void> _showDetails(BuildContext context) => openSheet<void>(
        context,
        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.75,
          child: PedigreeDetailPanel(
            bird: bird,
            isFocal: isFocal,
            actions: PedigreeSelectionActions(
              onCenter: () {
                Navigator.of(context).pop();
                actions.onCenter();
              },
              onOpenProfile: () {
                Navigator.of(context).pop();
                actions.onOpenProfile();
              },
              onSelect: (parent) {
                Navigator.of(context).pop();
                actions.onSelect(parent);
              },
              onClose: () => Navigator.of(context).pop(),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final summary = [
      bird.speciesResolved?.name,
      bird.colorResolved?.name,
    ].nonNulls.join(' · ');
    return Material(
      color: theme.colorScheme.surfaceContainer,
      elevation: 6,
      shadowColor: theme.colorScheme.shadow,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _Photo(bird: bird, size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bird.ringNumber ?? '—',
                          style: theme.textTheme.titleMedium,
                        ),
                        if (summary.isNotEmpty)
                          Text(
                            summary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: context.tr.common.close,
                    icon: const Icon(AppIcons.close),
                    onPressed: actions.onClose,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                children: [
                  if (!isFocal)
                    FilledButton.tonalIcon(
                      onPressed: actions.onCenter,
                      icon: const Icon(AppIcons.centerHere, size: 18),
                      label: Text(context.tr.pedigree.center_here),
                    ),
                  TextButton(
                    onPressed: actions.onOpenProfile,
                    child: Text(context.tr.pedigree.open_profile),
                  ),
                  TextButton(
                    onPressed: () => _showDetails(context),
                    child: Text(context.tr.pedigree.details),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.isFocal, required this.actions});

  final bool isFocal;
  final PedigreeSelectionActions actions;

  @override
  Widget build(BuildContext context) {
    final p = context.tr.pedigree;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [
        if (!isFocal)
          FilledButton.tonalIcon(
            onPressed: actions.onCenter,
            icon: const Icon(AppIcons.centerHere, size: 18),
            label: Text(p.center_here),
          ),
        OutlinedButton(
          onPressed: actions.onOpenProfile,
          child: Text(p.open_profile),
        ),
      ],
    );
  }
}

/// Father and mother as chips that select them in the tree.
class _Parents extends StatelessWidget {
  const _Parents({required this.bird, required this.onSelect});

  final Bird bird;
  final ValueChanged<Bird> onSelect;

  @override
  Widget build(BuildContext context) {
    final common = context.tr.common;
    final parents = [
      if (bird.fatherResolved case final father?) (common.father, father),
      if (bird.motherResolved case final mother?) (common.mother, mother),
    ];
    if (parents.isEmpty) return const SizedBox.shrink();
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      children: [
        for (final (label, parent) in parents)
          ActionChip(
            avatar: Icon(
              parent.sex.iconData,
              size: 16,
              color: parent.sex.colorOf(context),
            ),
            label: Text('$label: ${parent.ringNumber ?? '—'}'),
            onPressed: () => onSelect(parent),
          ),
      ],
    );
  }
}

/// Photo of the bird, or a placeholder when it has none.
class _Photo extends StatelessWidget {
  const _Photo({required this.bird, required this.size});

  final Bird bird;
  final double size;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final images = bird.imagesResolved;
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size / 8),
        child: SizedBox.square(
          dimension: size,
          child: images.isEmpty
              ? ColoredBox(
                  color: cs.surfaceContainerHighest,
                  child: Icon(
                    AppIcons.birdAvatar,
                    size: size / 2.5,
                    color: cs.onSurfaceVariant,
                  ),
                )
              : HashImage(hash: images.first.hash, thumbnail: true),
        ),
      ),
    );
  }
}
