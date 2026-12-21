import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/bird_color_extension.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/extensions/breeding_pairs_extension.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';

/// How a bird is named wherever it appears in a line of text: the sex glyph,
/// a dot in the plumage color and the ring number.
///
/// The color is shown because breeders tell their birds apart by it at a
/// glance; the dot is left out when the bird has no color with a hex value.
/// [style] is the surrounding text style, which the tag scales with.
class BirdTag extends StatelessWidget {
  /// Creates a tag for [bird]; [sex] stands in when the bird is unknown,
  /// as for the parents of a pair that could not be resolved.
  const BirdTag({
    required this.bird,
    this.sex,
    this.style,
    this.unknownLabel,
    super.key,
  });

  final Bird? bird;
  final Sex? sex;
  final TextStyle? style;

  /// Shown instead of a dash when there is no ring number, such as
  /// "unknown" for a missing ancestor.
  final String? unknownLabel;

  @override
  Widget build(BuildContext context) {
    final base = style ?? DefaultTextStyle.of(context).style;
    final fontSize = base.fontSize ?? 14;
    final sex = bird?.sex ?? this.sex ?? Sex.unknown;
    final color = bird?.colorResolved;
    final dot = color?.swatch;
    final ring = bird?.ringNumber;
    final hasRing = ring?.isNotEmpty ?? false;
    final ringText = hasRing ? ring! : unknownLabel ?? '—';
    return Semantics(
      label: [sex.getDisplayName(context), color?.name, ringText]
          .whereType<String>()
          .where((part) => part.isNotEmpty)
          .join(', '),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // A fixed width, as ♂ is wider than ♀: the ring numbers of a
          // stacked pair then start in the same column.
          SizedBox(
            width: fontSize * _glyphWidth,
            child: Text(
              sex.symbol,
              textAlign: TextAlign.center,
              style: base.copyWith(
                color: sex.colorOf(context),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(width: fontSize * _glyphGap),
          if (dot != null) ...[
            _ColorDot(color: dot, size: fontSize * _dotSize),
            SizedBox(width: fontSize * _dotGap),
          ],
          // A ring number is the bird's identity: where room is short it
          // shrinks rather than losing its last digits to an ellipsis.
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                ringText,
                maxLines: 1,
                softWrap: false,
                style: hasRing
                    ? BirdTag.ringNumberStyle(context, base)
                        .copyWith(fontWeight: FontWeight.w600)
                    : base,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// The style a ring number is set in, on top of [base].
  ///
  /// Tabular figures keep the digits of stacked numbers in line. The body
  /// font is used even inside a serif heading, and never a generic
  /// `monospace`: the browser build has no such font loaded and fell back
  /// to one with wide, uneven digits.
  static TextStyle ringNumberStyle(BuildContext context, TextStyle base) =>
      base.copyWith(
        fontFamily: Theme.of(context).textTheme.bodyMedium?.fontFamily,
        fontFamilyFallback:
            Theme.of(context).textTheme.bodyMedium?.fontFamilyFallback,
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  /// How far the ring number of [bird] sits from the tag's start at
  /// [fontSize], so a line below can begin in the same column.
  static double ringIndent(Bird? bird, double fontSize) =>
      fontSize * (_glyphWidth + _glyphGap) +
      (bird?.colorResolved?.swatch == null
          ? 0
          : fontSize * (_dotSize + _dotGap));

  static const _glyphWidth = 0.9;
  static const _glyphGap = 0.3;
  static const _dotSize = 0.6;
  static const _dotGap = 0.35;
}

/// Father and mother of [pair] as two [BirdTag]s, one above the other.
///
/// The sex glyphs already say the two form a pair, so no joining sign is
/// needed; stacking keeps both ring numbers aligned and whole on any width,
/// as on the pair cards of the breeding section.
class PairTag extends StatelessWidget {
  /// Creates the tag; a pair that cannot be resolved reads as a dash.
  const PairTag({required this.pair, this.style, super.key});

  final BreedingPair? pair;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final pair = this.pair;
    final base = style ?? DefaultTextStyle.of(context).style;
    if (pair == null) return Text('—', style: base);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        BirdTag(bird: pair.fatherResolved, sex: Sex.male, style: base),
        BirdTag(bird: pair.motherResolved, sex: Sex.female, style: base),
      ],
    );
  }
}

class _ColorDot extends StatelessWidget {
  const _ColorDot({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        // Keeps white and pale yellow visible on the cream surfaces.
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.5),
          width: 0.5,
        ),
      ),
    );
  }
}
