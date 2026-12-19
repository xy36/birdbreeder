import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';
import 'package:birdbreeder/shared/widgets/hash_image.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';
import 'package:birdbreeder/theme/app_colors.dart';

/// How much a pedigree card shows, chosen from the zoom level so the tree
/// stays readable whether it is zoomed far out or close in.
enum PedigreeDetail {
  /// Zoomed far out: only the ring number, in large type.
  compact,

  /// The usual card: ring, species, color and life dates.
  normal,

  /// Zoomed in: additionally the bird's photo.
  full;

  /// The detail level for a viewport [scale].
  static PedigreeDetail forScale(double scale) => switch (scale) {
        < 0.6 => compact,
        >= 1.5 => full,
        _ => normal,
      };
}

/// Card for one bird in the pedigree.
class PedigreeNodeCard extends StatelessWidget {
  /// Creates the card; [onTap] selects the bird.
  const PedigreeNodeCard({
    required this.bird,
    required this.onTap,
    this.detail = PedigreeDetail.normal,
    this.focal = false,
    this.commonAncestor = false,
    this.selected = false,
    this.dimmed = false,
    super.key,
  });

  final Bird bird;
  final VoidCallback onTap;
  final PedigreeDetail detail;
  final bool focal;
  final bool commonAncestor;
  final bool selected;

  /// Whether the card lies off the highlighted lines and is shown faded.
  final bool dimmed;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final warn = context.appColors.statusWarning;
    final border = selected
        ? Border.all(color: cs.primary, width: 3)
        : commonAncestor
            ? Border.all(color: warn, width: 2)
            : focal
                ? Border.all(color: cs.primary, width: 2)
                : Border(
                    left:
                        BorderSide(color: bird.sex.colorOf(context), width: 3),
                  );
    final foreground = focal ? cs.onPrimaryContainer : cs.onSurface;

    return AnimatedOpacity(
      opacity: dimmed ? 0.3 : 1,
      duration: const Duration(milliseconds: 150),
      child: Semantics(
        button: true,
        selected: selected,
        label: bird.ringNumber,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            decoration: BoxDecoration(
              color: focal ? cs.primaryContainer : cs.surface,
              borderRadius: BorderRadius.circular(10),
              border: border,
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: cs.primary.withValues(alpha: 0.35),
                        blurRadius: 12,
                      ),
                    ]
                  : null,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
            child: switch (detail) {
              PedigreeDetail.compact => _CompactContent(
                  bird: bird,
                  color: foreground,
                ),
              PedigreeDetail.normal => _NormalContent(
                  bird: bird,
                  focal: focal,
                  commonAncestor: commonAncestor,
                ),
              PedigreeDetail.full => Row(
                  spacing: 8,
                  children: [
                    _Photo(bird: bird),
                    Expanded(
                      child: _NormalContent(
                        bird: bird,
                        focal: focal,
                        commonAncestor: commonAncestor,
                      ),
                    ),
                  ],
                ),
            },
          ),
        ),
      ),
    );
  }
}

/// Ring number only, large enough to read when the tree is zoomed far out.
class _CompactContent extends StatelessWidget {
  const _CompactContent({required this.bird, required this.color});

  final Bird bird;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            bird.ringNumber ?? '—',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}

/// Square photo of the bird, or a placeholder when it has none.
class _Photo extends StatelessWidget {
  const _Photo({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final images = bird.imagesResolved;
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox.square(
        dimension: 52,
        child: images.isEmpty
            ? ColoredBox(
                color: cs.surfaceContainerHighest,
                child: Icon(
                  AppIcons.birdAvatar,
                  size: 24,
                  color: cs.onSurfaceVariant,
                ),
              )
            : HashImage(hash: images.first.hash, thumbnail: true),
      ),
    );
  }
}

/// Ring with status marks, species, color and life dates.
class _NormalContent extends StatelessWidget {
  const _NormalContent({
    required this.bird,
    required this.focal,
    required this.commonAncestor,
  });

  final Bird bird;
  final bool focal;
  final bool commonAncestor;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final foreground = focal ? cs.onPrimaryContainer : cs.onSurface;
    final muted = focal
        ? cs.onPrimaryContainer.withValues(alpha: 0.85)
        : cs.onSurfaceVariant;
    final dates = pedigreeLifeDates(context, bird);
    final small = TextStyle(fontSize: 9, color: muted);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: BirdTag(
                bird: bird,
                style: TextStyle(fontSize: 11, color: foreground),
              ),
            ),
            _StatusMarks(bird: bird, commonAncestor: commonAncestor),
          ],
        ),
        const SizedBox(height: 3),
        for (final line in [
          bird.speciesResolved?.name ?? '—',
          bird.colorResolved?.name ?? '—',
        ])
          Text(
            line,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: small,
          ),
        if (dates != null) ...[
          const SizedBox(height: 3),
          Text(
            dates,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: small.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ],
    );
  }
}

/// Small marks for inbreeding, external, not owned and deceased birds.
class _StatusMarks extends StatelessWidget {
  const _StatusMarks({required this.bird, required this.commonAncestor});

  final Bird bird;
  final bool commonAncestor;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final p = context.tr.pedigree;
    Widget mark(String message, Widget child) => Padding(
          padding: const EdgeInsets.only(left: 3),
          child: Tooltip(message: message, child: child),
        );
    Widget icon(IconData data, Color color) =>
        Icon(data, size: 13, color: color);
    final breeder = bird.originBreeder;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (commonAncestor)
          mark(
            p.common_ancestor,
            icon(AppIcons.warning, context.appColors.statusWarning),
          ),
        if (bird.isExternal)
          mark(
            breeder == null ? p.external : p.external_from(Breeder: breeder),
            icon(AppIcons.birdExternal, cs.onSurfaceVariant),
          )
        else if (!bird.isOwn)
          mark(p.not_own, icon(AppIcons.sell, cs.onSurfaceVariant)),
        if (bird.diedAt != null)
          mark(
            p.deceased,
            Text(
              '†',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: context.appColors.statusError,
              ),
            ),
          ),
      ],
    );
  }
}

/// Compact birth/death line for a card, e.g. "* 12.03.24  † 28.05.25".
///
/// Returns null when neither date is known. Uses genealogy symbols (`*` born,
/// `†` died) so no translation is needed.
String? pedigreeLifeDates(BuildContext context, Bird bird) {
  final born = bird.effectiveBornAt;
  final died = bird.diedAt;
  if (born == null && died == null) return null;
  final format = MaterialLocalizations.of(context).formatShortDate;
  return [
    if (born != null) '* ${format(born)}',
    if (died != null) '† ${format(died)}',
  ].join('  ');
}

/// Empty slot for a missing parent; tapping it lets the user pick one.
class PedigreeUnknownCard extends StatelessWidget {
  /// Creates the slot for the father ([assignSide] 0) or mother (1) of
  /// [assignChild]; without a child the slot cannot be filled.
  const PedigreeUnknownCard({
    this.assignChild,
    this.assignSide,
    this.dimmed = false,
    super.key,
  });

  final Bird? assignChild;
  final int? assignSide;
  final bool dimmed;

  Future<void> _assign(BuildContext context) async {
    final child = assignChild;
    final side = assignSide;
    if (child == null || side == null) return;
    final cubit = context.read<BirdBreederCubit>();
    final picked = await onPickBird(
      context,
      birdFilter: BirdFilter(
        sexes: [if (side == 0) Sex.male else Sex.female, Sex.unknown],
        speciesIds: [
          if (child.speciesId case final species?) species,
        ],
        saleStatus: SaleStatus.values,
        showDeceased: true,
        showExternal: true,
      ),
    );
    if (picked == null) return;
    await cubit.updateBird(
      side == 0
          ? child.copyWith(fatherId: picked.id)
          : child.copyWith(motherId: picked.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final p = context.tr.pedigree;
    final canAssign = assignChild != null;
    final label =
        canAssign ? (assignSide == 0 ? p.add_father : p.add_mother) : p.unknown;

    return AnimatedOpacity(
      opacity: dimmed ? 0.3 : 1,
      duration: const Duration(milliseconds: 150),
      child: InkWell(
        onTap: canAssign ? () => _assign(context) : null,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          decoration: BoxDecoration(
            color: cs.surfaceContainerLow,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: canAssign ? cs.primary : cs.outlineVariant,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
          child: Row(
            children: [
              Icon(
                canAssign ? AppIcons.add : AppIcons.sexUnknown,
                size: 13,
                color: cs.onSurfaceVariant,
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontStyle: canAssign ? FontStyle.normal : FontStyle.italic,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
