import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/genetics/inbreeding_calculator.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/inbreeding_presentation.dart';
import 'package:birdbreeder/shared/widgets/hash_image.dart';
import 'package:birdbreeder/shared/widgets/image_lightbox.dart';

/// Compact row for a bird inside a cage group.
///
/// A small photo (or a neutral stand-in) with the color variety as a little
/// box on its corner, the sex glyph and ring number, and species and color
/// as words. Age and at most one status chip (for sale, sold) sit on the
/// right. Actions live in the profile, which a tap opens. Deceased birds are
/// dimmed.
class BirdRow extends StatelessWidget {
  const BirdRow({
    required this.bird,
    required this.isLast,
    super.key,
    this.onTap,
    this.showCage = false,
    this.inbreeding,
  });

  final Bird bird;
  final bool isLast;
  final VoidCallback? onTap;

  /// Whether to include the cage / aviary name in the subtitle. Used in the
  /// ungrouped (flat) view where the cage isn't shown in a group header.
  final bool showCage;

  /// Inbreeding of an offspring with the partner being chosen, shown as a
  /// colored chip while picking a mate.
  final InbreedingResult? inbreeding;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Opacity(
        opacity: bird.diedAt != null ? 0.55 : 1,
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 9, 14, 9),
          decoration: BoxDecoration(
            border: Border(
              bottom: isLast
                  ? BorderSide.none
                  : BorderSide(color: cs.outlineVariant),
            ),
          ),
          child: Row(
            children: [
              _Leading(bird: bird),
              const SizedBox(width: 12),
              Expanded(child: _Main(bird: bird, showCage: showCage)),
              const SizedBox(width: 8),
              _Trailing(bird: bird, inbreeding: inbreeding),
            ],
          ),
        ),
      ),
    );
  }
}

class _Main extends StatelessWidget {
  const _Main({required this.bird, required this.showCage});

  final Bird bird;
  final bool showCage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final cage = bird.cageResolved;
    final details = [
      bird.speciesResolved?.name,
      bird.colorResolved?.name,
      if (showCage) cage?.name,
    ].whereType<String>().where((part) => part.isNotEmpty).join(' · ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            _SexGlyph(sex: bird.sex),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                bird.ringNumber ?? '—',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                  color: cs.onSurface,
                ),
              ),
            ),
            if (bird.diedAt != null) ...[
              const SizedBox(width: 6),
              Text(
                '†',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: cs.error,
                ),
              ),
            ],
          ],
        ),
        if (details.isNotEmpty) ...[
          const SizedBox(height: 2),
          Row(
            children: [
              if (showCage && cage != null) ...[
                Icon(
                  switch (cage.type) {
                    CageType.breedingBox => AppIcons.cageBreedingBox,
                    CageType.quarantine => AppIcons.cageQuarantine,
                    CageType.aviary || null => AppIcons.cageAviary,
                  },
                  size: 12,
                  color: cs.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  details,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: cs.onSurfaceVariant),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Age on top, and below it the one sale fact worth seeing in a list.
class _Trailing extends StatelessWidget {
  const _Trailing({required this.bird, this.inbreeding});

  final Bird bird;
  final InbreedingResult? inbreeding;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final money = context.money;
    final listed =
        bird.saleStatus == SaleStatus.listed && bird.askingPrice != null;
    final soldFor = bird.finalPrice;
    final chip = bird.isSold
        ? (
            [
              context.tr.common.sale_status.sold,
              if (soldFor != null) money.format(soldFor, decimals: false),
            ].join(' · '),
            cs.surfaceContainerHigh,
            cs.onSurfaceVariant,
          )
        : listed
            ? (
                money.format(bird.askingPrice!, decimals: false),
                cs.secondaryContainer,
                cs.onSecondaryContainer,
              )
            : null;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _AgeLabel(bird: bird),
        if (inbreeding case final result? when result.hasInbreeding) ...[
          const SizedBox(height: 4),
          _InbreedingChip(result: result),
        ] else if (chip != null) ...[
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: chip.$2,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              chip.$1,
              style: TextStyle(
                fontFeatures: const [FontFeature.tabularFigures()],
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: chip.$3,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// "F 12.5 %" in the color of its severity, so a risky mate stands out in
/// the list before it is chosen.
class _InbreedingChip extends StatelessWidget {
  const _InbreedingChip({required this.result});

  final InbreedingResult result;

  @override
  Widget build(BuildContext context) {
    final color = result.severity.colorOf(context);
    final percent = formatInbreedingPercent(result.percent);
    return Semantics(
      label: context.tr.inbreeding.banner_label(Percent: percent),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: color.withValues(alpha: 0.5)),
        ),
        child: Text(
          '${context.tr.inbreeding.coefficient_short} $percent',
          style: TextStyle(
            fontFeatures: const [FontFeature.tabularFigures()],
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ),
    );
  }
}

/// Side length of the leading slot, shared by the photo and its stand-in so
/// rows line up whether or not the bird has a picture.
const double _leadingSize = 36;

const double _leadingRadius = 8;

/// The bird's picture with its color variety as a small box on the corner.
class _Leading extends StatelessWidget {
  const _Leading({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hex = bird.colorResolved?.hex;
    final variety = hex == null || hex.isEmpty ? null : _parseHex(hex);
    return SizedBox(
      width: _leadingSize,
      height: _leadingSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: _Picture(bird: bird)),
          if (variety != null)
            Positioned(
              right: -4,
              bottom: -4,
              child: Container(
                width: 15,
                height: 15,
                decoration: BoxDecoration(
                  color: variety,
                  borderRadius: BorderRadius.circular(4),
                  border:
                      Border.all(color: cs.surfaceContainerLowest, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The first photo if the bird has one, otherwise a neutral stand-in.
class _Picture extends StatelessWidget {
  const _Picture({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final images = bird.imagesResolved;
    if (images.isEmpty) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: cs.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(_leadingRadius),
        ),
        child: Icon(AppIcons.birdAvatar, size: 18, color: cs.onSurfaceVariant),
      );
    }
    return GestureDetector(
      onTap: () => unawaited(
        ImageLightbox.show(
          context,
          hashes: [for (final i in images) i.hash],
          initialIndex: 0,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_leadingRadius),
        child: SizedBox(
          width: _leadingSize,
          height: _leadingSize,
          child: HashImage(hash: images.first.hash),
        ),
      ),
    );
  }
}

/// The sex as a typographic glyph, sized to sit on the ring number's baseline.
///
/// A glyph rather than a Material icon: it is the narrowest option in a row
/// whose ring number already truncates, and it shares the text baseline
/// instead of floating beside it.
class _SexGlyph extends StatelessWidget {
  const _SexGlyph({required this.sex});

  final Sex sex;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: sex.getDisplayName(context),
      child: Text(
        sex.symbol,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          height: 1,
          color: sex.colorOf(context),
        ),
      ),
    );
  }
}

class _AgeLabel extends StatelessWidget {
  const _AgeLabel({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final born = bird.effectiveBornAt;
    if (born == null) return const SizedBox.shrink();
    return Text(
      _ageString(context, born),
      style: TextStyle(
        fontFeatures: const [FontFeature.tabularFigures()],
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }

  String _ageString(BuildContext context, DateTime born) {
    final now = bird.diedAt ?? DateTime.now();
    var months = (now.year - born.year) * 12 + (now.month - born.month);
    final years = months ~/ 12;
    months = months % 12;
    final prefix = bird.diedAt != null ? '† ' : '';

    final age = context.tr.birds.age;
    final text = switch ((years, months)) {
      (<= 0, <= 0) => age.days(
          count: now.difference(born).inDays,
          Count: now.difference(born).inDays,
        ),
      (> 0, > 0) => age.years_months(Years: years, Months: months),
      (> 0, _) => age.years(Count: years),
      _ => age.months(Count: months),
    };
    return '$prefix$text';
  }
}

Color _parseHex(String hex) {
  var value = hex.replaceAll('#', '').trim();
  if (value.length == 6) value = 'ff$value';
  final parsed = int.tryParse(value, radix: 16);
  return parsed == null ? Colors.transparent : Color(parsed);
}
