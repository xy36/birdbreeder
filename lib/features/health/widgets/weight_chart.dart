import 'dart:math' as math;

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/health/domain/bird_health.dart';
import 'package:intl/intl.dart';

/// The bird's weight over time as a line, oldest weighing on the left.
///
/// Spacing follows the real dates, so a long gap between two weighings
/// shows as one. The value range is padded so small changes stay visible
/// without exaggerating them.
class WeightChart extends StatelessWidget {
  /// Draws [points], which must hold at least two weighings in time order.
  const WeightChart({required this.points, super.key});

  /// The weighings, oldest first.
  final List<WeightPoint> points;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final grams = NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: 1,
    );
    final dates = DateFormat.MMMd(locale);
    final range = _ValueRange.of(points);
    final labelStyle = theme.textTheme.labelSmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    String label(double g) => context.tr.health.grams(Value: grams.format(g));
    return Semantics(
      label: context.tr.health.chart_semantics(
        From: label(points.first.grams),
        To: label(points.last.grams),
        Count: points.length,
      ),
      excludeSemantics: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: _chartHeight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(label(range.max), style: labelStyle),
                Text(label(range.min), style: labelStyle),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: _chartHeight,
                  child: CustomPaint(
                    painter: _WeightPainter(
                      points: points,
                      range: range,
                      line: theme.colorScheme.primary,
                      grid: theme.colorScheme.outlineVariant,
                      dotFill: theme.colorScheme.surface,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(dates.format(points.first.date), style: labelStyle),
                    Text(dates.format(points.last.date), style: labelStyle),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

const double _chartHeight = 140;

/// The value span the chart shows: the weighings plus a margin.
class _ValueRange {
  const _ValueRange(this.min, this.max);

  factory _ValueRange.of(List<WeightPoint> points) {
    final values = points.map((p) => p.grams);
    final low = values.reduce(math.min);
    final high = values.reduce(math.max);
    // A flat line still gets a band of a few grams around it.
    final margin = math.max((high - low) * 0.15, 1);
    return _ValueRange(math.max(0, low - margin), high + margin);
  }

  final double min;
  final double max;
}

class _WeightPainter extends CustomPainter {
  _WeightPainter({
    required this.points,
    required this.range,
    required this.line,
    required this.grid,
    required this.dotFill,
  });

  final List<WeightPoint> points;
  final _ValueRange range;
  final Color line;
  final Color grid;
  final Color dotFill;

  @override
  void paint(Canvas canvas, Size size) {
    const inset = 6.0;
    final start = points.first.date.millisecondsSinceEpoch.toDouble();
    final span = math.max(
      points.last.date.millisecondsSinceEpoch - start,
      1,
    );
    final width = size.width - inset * 2;
    final height = size.height - inset * 2;

    Offset at(WeightPoint p) => Offset(
          inset + (p.date.millisecondsSinceEpoch - start) / span * width,
          inset +
              (1 - (p.grams - range.min) / (range.max - range.min)) * height,
        );

    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1;
    for (final y in [inset, inset + height / 2, inset + height]) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final offsets = points.map(at).toList();
    final path = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (final o in offsets.skip(1)) {
      path.lineTo(o.dx, o.dy);
    }
    final area = Path.from(path)
      ..lineTo(offsets.last.dx, inset + height)
      ..lineTo(offsets.first.dx, inset + height)
      ..close();
    canvas
      ..drawPath(area, Paint()..color = line.withValues(alpha: 0.12))
      ..drawPath(
        path,
        Paint()
          ..color = line
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeJoin = StrokeJoin.round,
      );
    for (final o in offsets) {
      canvas
        ..drawCircle(o, 4.5, Paint()..color = line)
        ..drawCircle(o, 2.5, Paint()..color = dotFill);
    }
  }

  @override
  bool shouldRepaint(_WeightPainter old) =>
      old.points != points || old.line != line || old.grid != grid;
}
