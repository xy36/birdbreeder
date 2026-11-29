import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/theme/app_colors.dart';

/// Two generations of ancestors at a glance, with the way into the full
/// pedigree.
///
/// The parent pickers above only show the parents; this adds the
/// grandparents so gaps in the lineage stand out, and links to the
/// [PedigreeRoute] for every generation, descendants and inbreeding.
class PedigreePreview extends StatelessWidget {
  const PedigreePreview({required this.bird, super.key});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    // Rebuild when a parent or grandparent is edited elsewhere.
    context.watch<BirdBreederCubit>();
    final father = bird.fatherResolved;
    final mother = bird.motherResolved;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.tr.pedigree.col_grandparents,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _Lineage(
                label: context.tr.pedigree.via_father,
                parent: father,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _Lineage(
                label: context.tr.pedigree.via_mother,
                parent: mother,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => context.router.push(PedigreeRoute(bird: bird)),
          icon: const Icon(AppIcons.pedigree),
          label: Text(context.tr.bird.sections.parent.full_pedigree),
        ),
      ],
    );
  }
}

/// The two parents of [parent], or two unknown slots when it is not set.
class _Lineage extends StatelessWidget {
  const _Lineage({required this.label, required this.parent});

  /// Which side of the family this column shows.
  final String label;
  final Bird? parent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 4),
        _AncestorChip(bird: parent?.fatherResolved, sex: Sex.male),
        const SizedBox(height: 6),
        _AncestorChip(bird: parent?.motherResolved, sex: Sex.female),
      ],
    );
  }
}

class _AncestorChip extends StatelessWidget {
  const _AncestorChip({required this.bird, required this.sex});

  final Bird? bird;
  final Sex sex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.appColors;
    final ring = bird?.ringNumber;
    final known = bird != null;
    final label =
        (ring?.isNotEmpty ?? false) ? ring! : context.tr.pedigree.unknown;
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: known ? scheme.surfaceContainerLow : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(
            sex.iconData,
            size: 16,
            color: sex == Sex.male ? colors.sexMale : colors.sexFemale,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: known ? FontWeight.w600 : FontWeight.w400,
                color: known ? scheme.onSurface : scheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
