import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/breedings/stats/domain/breeding_stats.dart';
import 'package:intl/intl.dart';

/// Fertility, hatching and rearing rate of a [BreedingTally] side by side,
/// each as a percentage over a thin bar.
class TallyRates extends StatelessWidget {
  /// Creates the three rates of [tally].
  const TallyRates({required this.tally, super.key});

  /// The results the rates are taken from.
  final BreedingTally tally;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.stats.rate;
    return Row(
      children: [
        Expanded(child: _Rate(label: tr.fertility, rate: tally.fertilityRate)),
        const SizedBox(width: 12),
        Expanded(child: _Rate(label: tr.hatch, rate: tally.hatchRate)),
        const SizedBox(width: 12),
        Expanded(child: _Rate(label: tr.rearing, rate: tally.rearingRate)),
      ],
    );
  }
}

/// One rate: label, value and a bar filled to the share. A dash stands in
/// while no egg has reached this step's outcome.
class _Rate extends StatelessWidget {
  const _Rate({required this.label, required this.rate});

  final String label;
  final double? rate;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final rate = this.rate;
    final text = rate == null
        ? '–'
        : NumberFormat.percentPattern(
            Localizations.localeOf(context).toString(),
          ).format(rate);
    return Semantics(
      label: '$label $text',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 2),
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: rate ?? 0,
              minHeight: 4,
              color: cs.primary,
              backgroundColor: cs.surfaceContainerHighest,
            ),
          ),
        ],
      ),
    );
  }
}
