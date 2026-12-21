import 'package:flutter/material.dart';

/// Fades out the edge of a horizontal list where more of it lies beyond.
///
/// A row of chips cut off at the screen edge does not show that it scrolls;
/// the fade does, and disappears once the row has been scrolled to that end.
class ScrollEdgeFade extends StatefulWidget {
  /// Fades the edges of [child], a horizontal scrollable.
  const ScrollEdgeFade({required this.child, this.extent = 32, super.key});

  /// The horizontal list.
  final Widget child;

  /// How wide the faded strip is.
  final double extent;

  @override
  State<ScrollEdgeFade> createState() => _ScrollEdgeFadeState();
}

class _ScrollEdgeFadeState extends State<ScrollEdgeFade> {
  var _fadeStart = false;
  var _fadeEnd = false;

  bool _update(ScrollMetrics metrics) {
    if (metrics.axis != Axis.horizontal) return false;
    final start = metrics.pixels > metrics.minScrollExtent + 1;
    final end = metrics.pixels < metrics.maxScrollExtent - 1;
    if (start != _fadeStart || end != _fadeEnd) {
      setState(() {
        _fadeStart = start;
        _fadeEnd = end;
      });
    }
    return false;
  }

  @override
  Widget build(BuildContext context) =>
      NotificationListener<ScrollMetricsNotification>(
        onNotification: (notification) => _update(notification.metrics),
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) => _update(notification.metrics),
          child: ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (bounds) {
              final edge = (widget.extent / bounds.width).clamp(0.0, 0.5);
              return LinearGradient(
                colors: [
                  if (_fadeStart) Colors.transparent else Colors.black,
                  Colors.black,
                  Colors.black,
                  if (_fadeEnd) Colors.transparent else Colors.black,
                ],
                stops: [0, edge, 1 - edge, 1],
              ).createShader(bounds);
            },
            child: widget.child,
          ),
        ),
      );
}
