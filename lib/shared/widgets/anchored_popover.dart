import 'dart:math';

import 'package:flutter/material.dart';

/// Opens [builder] right below the widget of [context], or above it where
/// there is more room.
///
/// For computers: the choice appears where the user clicked. A click outside
/// or Escape closes it, and the focus returns to where it was.
Future<T?> showAnchoredPopover<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  double? width,
  double minWidth = 280,
  double maxHeight = 420,
}) {
  final navigator = Navigator.of(context);
  final box = context.findRenderObject()! as RenderBox;
  final origin = box.localToGlobal(
    Offset.zero,
    ancestor: navigator.context.findRenderObject(),
  );
  return navigator.push(
    _PopoverRoute<T>(
      anchor: origin & box.size,
      width: width ?? max(box.size.width, minWidth),
      maxHeight: maxHeight,
      builder: builder,
      themes: InheritedTheme.capture(from: context, to: navigator.context),
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    ),
  );
}

class _PopoverRoute<T> extends PopupRoute<T> {
  _PopoverRoute({
    required this.anchor,
    required this.width,
    required this.maxHeight,
    required this.builder,
    required this.themes,
    required this.barrierLabel,
  });

  final Rect anchor;
  final double width;
  final double maxHeight;
  final WidgetBuilder builder;
  final CapturedThemes themes;
  final _TopEdge _top = _TopEdge();

  @override
  final String barrierLabel;

  @override
  Color? get barrierColor => null;

  @override
  bool get barrierDismissible => true;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 120);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return CustomSingleChildLayout(
      delegate: _PopoverLayout(anchor, width, maxHeight, _top),
      child: themes.wrap(
        Builder(
          builder: (context) => Material(
            elevation: 8,
            clipBehavior: Clip.antiAlias,
            color: Theme.of(context).colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            child: builder(context),
          ),
        ),
      ),
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) =>
      FadeTransition(opacity: animation, child: child);
}

/// The highest top edge so far of a popover above its anchor.
///
/// It stays there when the content shrinks, or a search field would jump
/// while its results get fewer.
class _TopEdge {
  double? value;
}

class _PopoverLayout extends SingleChildLayoutDelegate {
  _PopoverLayout(this.anchor, this.width, this.maxHeight, this.top);

  static const double _margin = 8;
  static const double _gap = 4;

  /// Room below that suffices to open there.
  static const double _enough = 240;

  /// Room without which the popover covers its anchor instead.
  static const double _least = 160;

  final Rect anchor;
  final double width;
  final double maxHeight;
  final _TopEdge top;

  double _below(Size size) => size.height - anchor.bottom - _gap - _margin;

  double get _above => anchor.top - _gap - _margin;

  bool _opensBelow(Size size) =>
      _below(size) >= min(maxHeight, _enough) || _below(size) >= _above;

  bool _covers(Size size) => max(_below(size), _above) < _least;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final size = constraints.biggest;
    final room = _covers(size)
        ? size.height - 2 * _margin
        : _opensBelow(size)
            ? _below(size)
            : _above;
    return BoxConstraints(
      minWidth: min(width, size.width - 2 * _margin),
      maxWidth: min(width, size.width - 2 * _margin),
      maxHeight: max(0, min(maxHeight, room)),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) => Offset(
        anchor.left.clamp(
          _margin,
          max(_margin, size.width - childSize.width - _margin),
        ),
        _covers(size)
            ? (size.height - childSize.height) / 2
            : _opensBelow(size)
                ? anchor.bottom + _gap
                : _pinnedTop(anchor.top - _gap - childSize.height),
      );

  double _pinnedTop(double y) => top.value = min(top.value ?? y, y);

  @override
  bool shouldRelayout(_PopoverLayout oldDelegate) =>
      anchor != oldDelegate.anchor ||
      width != oldDelegate.width ||
      maxHeight != oldDelegate.maxHeight;
}
