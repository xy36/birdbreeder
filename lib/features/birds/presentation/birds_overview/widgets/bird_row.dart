import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/models/bird/bird_actions.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/hash_image.dart';
import 'package:birdbreeder/shared/widgets/image_lightbox.dart';

/// Ultra-compact, single-line row for a bird inside a cage group.
///
/// Layout mirrors the "Grouped by Cage" overview: the bird's photo (or a
/// stand-in), the sex glyph and the ring number in a monospace font with an
/// optional life-stage marker, a subtitle pairing the colour swatch with
/// colour and species, an optional sale price and the bird's age. Deceased
/// birds are dimmed.
class BirdRow extends StatelessWidget {
  const BirdRow({
    required this.bird,
    required this.isLast,
    super.key,
    this.onTap,
    this.showCage = false,
  });

  final Bird bird;
  final bool isLast;
  final VoidCallback? onTap;

  /// Whether to include the cage / aviary name in the subtitle. Used in the
  /// ungrouped (flat) view where the cage isn't shown in a group header.
  final bool showCage;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDeceased = bird.diedAt != null;
    final isForSale =
        bird.saleStatus == SaleStatus.listed && bird.askingPrice != null;

    return InkWell(
      onTap: onTap,
      child: Opacity(
        opacity: isDeceased ? 0.55 : 1,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
              const SizedBox(width: 10),
              Expanded(child: _main(context)),
              if (bird.isSold) ...[
                const SizedBox(width: 8),
                _SoldTag(price: bird.finalPrice),
              ] else if (isForSale) ...[
                const SizedBox(width: 8),
                _PriceTag(price: bird.askingPrice!),
              ],
              const SizedBox(width: 8),
              _AgeLabel(bird: bird),
              BirdActions.buildMenu(context, bird),
            ],
          ),
        ),
      ),
    );
  }

  Widget _main(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ring = bird.ringNumber ?? '—';
    final color = bird.colorResolved;
    final species = bird.speciesResolved?.name;
    final cage = bird.cageResolved;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            if (showCage && cage != null) ...[
              // cage icon
              Icon(
                switch (cage.type) {
                  CageType.aviary => AppIcons.cageAviary,
                  CageType.breedingBox => AppIcons.cageBreedingBox,
                  CageType.quarantine => AppIcons.cageQuarantine,
                  null => AppIcons.cageAviary,
                },
                size: 11,
                color: cs.onSurfaceVariant,
              ),
              Text(
                cage.name ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
              ),
              const SizedBox(width: 4),
            ],
            _SexGlyph(sex: bird.sex),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                ring,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 13,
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
        const SizedBox(height: 1),
        Row(
          children: [
            if (color?.hex != null && color!.hex!.isNotEmpty) ...[
              _Swatch(hex: color.hex!),
              const SizedBox(width: 4),
            ],
            Flexible(
              child: Text(
                [
                  color?.name,
                  species,
                ].whereType<String>().join(' · '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Side length of the leading slot, shared by the photo and its stand-in so
/// rows line up whether or not the bird has a picture.
const double _leadingSize = 32;

const double _leadingRadius = 6;

/// Leading element of a bird row: the first photo if the bird has one,
/// otherwise a neutral stand-in.
///
/// Carries no sex information — that lives next to the ring number, in one
/// place, whether or not the bird has a picture.
class _Leading extends StatelessWidget {
  const _Leading({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final images = bird.imagesResolved;
    if (images.isEmpty) return _PhotoPlaceholder(bird: bird);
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

/// Stand-in for the photo slot when a bird has no images.
///
/// Matches the photo's footprint exactly — same size, same corner radius — so
/// rows line up whether or not there is a picture.
///
/// Neutral on purpose: the sex already sits next to the ring number, so the
/// tile only adds the color variety as a small dot instead of tinting the
/// whole slot, which made long lists look patchy.
class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hex = bird.colorResolved?.hex;
    final variety = hex == null ? null : _parseHex(hex);
    return SizedBox(
      width: _leadingSize,
      height: _leadingSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: cs.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(_leadingRadius),
              ),
              child: Icon(
                AppIcons.birdAvatar,
                size: 18,
                color: cs.onSurfaceVariant,
              ),
            ),
          ),
          if (variety != null)
            Positioned(
              right: -3,
              bottom: -3,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: variety,
                  shape: BoxShape.circle,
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
          fontSize: 12,
          fontWeight: FontWeight.w700,
          height: 1,
          color: sex.colorOf(context),
        ),
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.hex});

  final String hex;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: _parseHex(hex),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
    );
  }
}

class _PriceTag extends StatelessWidget {
  const _PriceTag({required this.price});

  final double price;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(AppIcons.sell, size: 11, color: cs.primary),
        const SizedBox(width: 3),
        Text(
          context.money.format(price, decimals: false),
          style: TextStyle(
            fontFeatures: const [FontFeature.tabularFigures()],
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: cs.primary,
          ),
        ),
      ],
    );
  }
}

/// Muted "sold" marker shown in the row for birds with `saleStatus == sold`.
///
/// Mirrors [_PriceTag] but reads as a completed/past state (muted colours)
/// rather than the active green "for sale" tag. Shows the final price when set.
class _SoldTag extends StatelessWidget {
  const _SoldTag({this.price});

  final double? price;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sold = context.tr.common.sale_status.sold;
    final label = price != null
        ? '$sold · ${context.money.format(price!, decimals: false)}'
        : sold;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(AppIcons.sold, size: 11, color: cs.onSurfaceVariant),
          const SizedBox(width: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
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
