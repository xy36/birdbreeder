import 'dart:math' as math;

import 'package:birdbreeder/common_imports.dart';

/// One column of a [YearColumns] chart.
typedef YearColumn = ({int year, double value, String label, Color color});

/// A column per year, growing up from a shared baseline, or down from it for
/// negative values.
///
/// Each column carries its value above (or below) its end and its year
/// under the chart; a zero stays unlabelled so empty years read as quiet. Hovering or long-pressing a column shows the year with
/// its value, and screen readers read the same pair.
class YearColumns extends StatelessWidget {
  /// Creates a chart of [columns], oldest year first.
  const YearColumns({required this.columns, this.height = 150, super.key});

  /// The years shown, oldest first.
  final List<YearColumn> columns;

  /// Height of the plot, without the year labels.
  final double height;

  /// Room kept for the value label at a column's end.
  static const double _labelRoom = 18;

  @override
  Widget build(BuildContext context) {
    final top = columns.map((c) => c.value).fold<double>(0, math.max);
    final bottom = columns.map((c) => -c.value).fold<double>(0, math.max);
    final range = top + bottom;
    final aboveRoom = top > 0 ? _labelRoom : 0.0;
    final belowRoom = bottom > 0 ? _labelRoom : 0.0;
    final plot = height - aboveRoom - belowRoom;
    final scale = range == 0 ? 0.0 : plot / range;
    final up = range == 0 ? height : aboveRoom + top * scale;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final column in columns)
          Expanded(
            child: _Column(
              column: column,
              up: up,
              down: height - up,
              barHeight: column.value.abs() * scale,
            ),
          ),
      ],
    );
  }
}

/// A year's slot: the bar above or below the baseline, then the year.
class _Column extends StatelessWidget {
  const _Column({
    required this.column,
    required this.up,
    required this.down,
    required this.barHeight,
  });

  final YearColumn column;
  final double up;
  final double down;
  final double barHeight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final negative = column.value < 0;
    final valueStyle = theme.textTheme.labelSmall?.copyWith(
      color: cs.onSurface,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final value = Text(
      column.value == 0 ? '' : column.label,
      maxLines: 1,
      overflow: TextOverflow.fade,
      softWrap: false,
      style: valueStyle,
    );
    final bar = LayoutBuilder(
      builder: (context, constraints) => Container(
        width: math.min(24, constraints.maxWidth * 0.6),
        height: math.max(barHeight, column.value == 0 ? 0 : 2),
        decoration: BoxDecoration(
          color: column.color,
          borderRadius: negative
              ? const BorderRadius.vertical(bottom: Radius.circular(4))
              : const BorderRadius.vertical(top: Radius.circular(4)),
        ),
      ),
    );
    return Semantics(
      label: '${column.year}: ${column.label}',
      excludeSemantics: true,
      child: Tooltip(
        message: '${column.year}: ${column.label}',
        child: Column(
          children: [
            SizedBox(
              height: up,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!negative) ...[value, bar],
                ],
              ),
            ),
            Container(height: 1, color: cs.outline),
            SizedBox(
              height: down,
              child: Column(
                children: [
                  if (negative) ...[bar, value],
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "'${(column.year % 100).toString().padLeft(2, '0')}",
              style: theme.textTheme.labelSmall?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
