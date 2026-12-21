import 'package:birdbreeder/shared/layout/breakpoints.dart';
import 'package:flutter/material.dart';

/// Shows [start] and [end] side by side once there is room, and stacked
/// (first [start], then [end]) on narrow screens.
///
/// Detail pages hand their cards in the order a phone shows them, split into
/// the two halves they should occupy on a tablet or in the browser.
class AdaptiveColumns extends StatelessWidget {
  /// Creates the two columns.
  const AdaptiveColumns({
    required this.start,
    required this.end,
    this.spacing = 12,
    this.columnGap,
    this.breakpoint = defaultBreakpoint,
    super.key,
  });

  /// Narrowest width that shows two columns: each stays about as wide as a
  /// phone.
  static const double defaultBreakpoint = Breakpoints.twoColumns;

  final List<Widget> start;
  final List<Widget> end;
  final double spacing;

  /// Gap between the two columns; [spacing] when not given.
  final double? columnGap;
  final double breakpoint;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          Widget column(List<Widget> children) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: spacing,
                children: children,
              );
          if (constraints.maxWidth < breakpoint || end.isEmpty) {
            return column([...start, ...end]);
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: columnGap ?? spacing,
            children: [
              Expanded(child: column(start)),
              Expanded(child: column(end)),
            ],
          );
        },
      );
}
