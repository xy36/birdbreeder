import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Lays [header] over a scrolling body, slides it away while the body
/// scrolls down and brings it back on a scroll up.
///
/// This is the counterpart of `FloatingHeaderScrollView` for lists that are
/// not built from slivers, such as a `ScrollablePositionedList`. The body
/// scrolls underneath the header: [bodyBuilder] receives the header's full
/// height to use as top padding, and [visibleHeight] tells anything pinned
/// below the header (a sticky section title, an index rail) where the header
/// currently ends.
class QuickReturnHeader extends StatefulWidget {
  /// Creates a header that hides while [bodyBuilder]'s list scrolls down.
  const QuickReturnHeader({
    required this.header,
    required this.bodyBuilder,
    required this.visibleHeight,
    super.key,
  });

  /// Everything above the list: app bar, summary.
  final Widget header;

  /// Builds the scrolling body for a header of `headerHeight` pixels.
  final Widget Function(BuildContext context, double headerHeight) bodyBuilder;

  /// Receives how many pixels of the header are on screen, from 0 (hidden)
  /// to its full height.
  final ValueNotifier<double> visibleHeight;

  @override
  State<QuickReturnHeader> createState() => _QuickReturnHeaderState();
}

class _QuickReturnHeaderState extends State<QuickReturnHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _snap = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  )..addListener(_onSnapTick);

  double _height = 0;
  double _snapFrom = 0;
  double _snapTo = 0;

  /// Net distance the list moved since the current scroll started; its sign
  /// decides which way a half-shown header snaps. The net, not the last
  /// direction, because a finger often twitches back as it lifts.
  double _gestureDelta = 0;

  /// How far the list is scrolled from its start, as last reported.
  double _scrolled = 0;

  /// Whether the finger is still on the list in the current scroll.
  bool _dragging = false;

  @override
  void dispose() {
    _snap.dispose();
    super.dispose();
  }

  void _setVisible(double value) {
    widget.visibleHeight.value = clampDouble(value, 0, _height);
  }

  void _onSnapTick() {
    final t = Curves.easeInOut.transform(_snap.value);
    _setVisible(_snapFrom + (_snapTo - _snapFrom) * t);
  }

  void _onHeaderSize(Size size) {
    if (size.height == _height) return;
    final wasFull = widget.visibleHeight.value >= _height;
    setState(() => _height = size.height);
    if (wasFull) _setVisible(_height);
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical || _height == 0) {
      return false;
    }
    _scrolled = notification.metrics.extentBefore;
    if (notification is ScrollStartNotification) {
      _snap.stop();
      _gestureDelta = 0;
      _dragging = false;
    } else if (notification is ScrollUpdateNotification) {
      // The bounce at either end moves the list without the user asking;
      // reacting to it would pop the header back after every overscroll.
      if (notification.metrics.outOfRange) return false;
      final raw = notification.scrollDelta ?? 0;
      _gestureDelta += raw;
      if (notification.dragDetails != null) {
        _dragging = true;
      } else if (_dragging) {
        // The finger just lifted into a fling: settle the header now rather
        // than after the list has coasted to a stop.
        _dragging = false;
        _snapToEdge();
      }
      // Only the finger brings the header back. The spring that settles an
      // overscroll also moves the list up and would otherwise uncover it.
      final delta = raw < 0 && notification.dragDetails == null ? 0.0 : raw;
      // The header never uncovers more than the list has scrolled, or the
      // top of the list would show an empty gap.
      final visible = widget.visibleHeight.value - delta;
      _setVisible(
        visible < _height - _scrolled ? _height - _scrolled : visible,
      );
    } else if (notification is ScrollEndNotification) {
      _snapToEdge();
    }
    return false;
  }

  /// Finishes a half-shown header in the direction the user last scrolled.
  void _snapToEdge() {
    final visible = widget.visibleHeight.value;
    if (visible <= 0 || visible >= _height) return;
    final hide = _gestureDelta > 0 && _scrolled >= _height;
    _snapFrom = visible;
    _snapTo = hide ? 0 : _height;
    _snap.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Stack(
        children: [
          Positioned.fill(
            child: NotificationListener<ScrollNotification>(
              onNotification: _onScroll,
              child: widget.bodyBuilder(context, _height),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ValueListenableBuilder<double>(
              valueListenable: widget.visibleHeight,
              builder: (context, visible, child) => Transform.translate(
                offset: Offset(0, _height == 0 ? 0 : visible - _height),
                child: child,
              ),
              child: _SizeReporter(onSize: _onHeaderSize, child: widget.header),
            ),
          ),
        ],
      ),
    );
  }
}

/// Reports its child's size after each layout that changes it.
class _SizeReporter extends SingleChildRenderObjectWidget {
  const _SizeReporter({required this.onSize, super.child});

  final ValueChanged<Size> onSize;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderSizeReporter(onSize);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderSizeReporter renderObject,
  ) {
    renderObject.onSize = onSize;
  }
}

class _RenderSizeReporter extends RenderProxyBox {
  _RenderSizeReporter(this.onSize);

  ValueChanged<Size> onSize;
  Size? _reported;

  @override
  void performLayout() {
    super.performLayout();
    if (size == _reported) return;
    _reported = size;
    // Layout may not trigger a rebuild, so the report waits for the frame.
    final reported = size;
    WidgetsBinding.instance.addPostFrameCallback((_) => onSize(reported));
  }
}
