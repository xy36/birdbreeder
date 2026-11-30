import 'package:birdbreeder/shared/icons.dart';
import 'package:flutter/widgets.dart';

/// Draws a [DuotoneIconData]: the fill in a quarter of the icon color
/// behind the full-strength outline.
///
/// Size and color follow the ambient [IconTheme], like [Icon], so it can
/// stand in for an `Icon` in navigation destinations.
class DuotoneIcon extends StatelessWidget {
  /// Creates a duotone icon for [icon].
  const DuotoneIcon(this.icon, {super.key, this.semanticLabel});

  /// The two glyph layers to draw.
  final DuotoneIconData icon;

  /// Read by screen readers instead of the glyph.
  final String? semanticLabel;

  static const double _fillOpacity = 0.25;

  @override
  Widget build(BuildContext context) {
    final color = IconTheme.of(context).color;
    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(
        child: Stack(
          children: [
            Icon(icon.fill, color: color?.withValues(alpha: _fillOpacity)),
            Icon(icon.outline),
          ],
        ),
      ),
    );
  }
}
