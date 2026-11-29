import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/theme/app_colors.dart';
import 'package:birdbreeder/theme/app_surfaces.dart';

/// One cage of the cage list: what it is, who sits in it and how full it is.
///
/// Shows the birds by sex and ring number instead of only a count, and a
/// running brood with its day, so the list answers "where is what?" without
/// opening every cage.
class CageCard extends StatelessWidget {
  const CageCard({
    required this.cage,
    required this.birds,
    required this.onTap,
    super.key,
    this.broodDay,
  });

  final Cage cage;

  /// The living own birds currently in the cage.
  final List<Bird> birds;

  /// Day of the brood running in this cage, if any.
  final int? broodDay;

  final VoidCallback onTap;

  /// How many bird chips are shown before the rest collapse into "+n".
  static const _maxChips = 6;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final occupied = birds.length;
    final rawCapacity = cage.capacity ?? 0;
    final capacity = rawCapacity > occupied ? rawCapacity : occupied;
    final ratio = capacity == 0 ? 0.0 : occupied / capacity;
    final full = capacity > 0 && occupied >= capacity;
    final hidden = occupied - _maxChips;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: AppSurfaces.card(context),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _TypeBadge(type: cage.type),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        cage.name ?? '—',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _StatusChip(
                      cage: cage,
                      broodDay: broodDay,
                      empty: occupied == 0,
                    ),
                  ],
                ),
                if (birds.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final bird in birds.take(_maxChips))
                        _BirdChip(bird: bird),
                      if (hidden > 0) _MoreChip(count: hidden),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(3),
                        child: LinearProgressIndicator(
                          value: ratio.clamp(0.0, 1.0),
                          minHeight: 6,
                          backgroundColor: scheme.surfaceContainerHigh,
                          color: full
                              ? context.appColors.expense
                              : broodDay != null
                                  ? scheme.tertiary
                                  : scheme.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      context.tr.cages.places_occupied(
                        Occupied: occupied,
                        Capacity: capacity,
                      ),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    if (rawCapacity == 0 && occupied > 0) ...[
                      const SizedBox(width: 6),
                      Tooltip(
                        message: context.tr.cages.capacity_missing_hint,
                        child: Icon(
                          AppIcons.warning,
                          size: 16,
                          color: context.appColors.expense,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.type});

  final CageType? type;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (icon, background, foreground) = switch (type) {
      CageType.breedingBox => (
          AppIcons.cageBreedingBox,
          scheme.tertiaryContainer,
          scheme.onTertiaryContainer,
        ),
      CageType.quarantine => (
          AppIcons.cageQuarantine,
          scheme.errorContainer,
          scheme.onErrorContainer,
        ),
      CageType.aviary || null => (
          AppIcons.cageAviary,
          scheme.secondaryContainer,
          scheme.onSecondaryContainer,
        ),
    };
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 20, color: foreground),
    );
  }
}

/// The most useful single fact about the cage: a running brood, that it is
/// free, or otherwise its type.
class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.cage,
    required this.broodDay,
    required this.empty,
  });

  final Cage cage;
  final int? broodDay;
  final bool empty;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tr = context.tr.cages;
    final day = broodDay;
    final (label, background, foreground) = day != null
        ? (
            tr.brood_day(Day: day),
            scheme.tertiaryContainer,
            scheme.onTertiaryContainer,
          )
        : empty
            ? (tr.free_label, scheme.surfaceContainerHigh, scheme.onSurface)
            : (
                cage.type?.getDisplayName(context) ?? tr.occupied_label,
                scheme.secondaryContainer,
                scheme.onSecondaryContainer,
              );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _BirdChip extends StatelessWidget {
  const _BirdChip({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ring = bird.ringNumber;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(bird.sex.iconData, size: 14, color: bird.sex.colorOf(context)),
          const SizedBox(width: 4),
          Text(
            (ring?.isNotEmpty ?? false) ? ring! : context.tr.pedigree.unknown,
            style: theme.textTheme.labelMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _MoreChip extends StatelessWidget {
  const _MoreChip({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Text(
        '+$count',
        style: theme.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
