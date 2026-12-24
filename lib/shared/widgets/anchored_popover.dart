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
  final navigator = Navigator.of(context, rootNavigator: true);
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
      delegate: _PopoverLayout(anchor, width, maxHeight),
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

class _PopoverLayout extends SingleChildLayoutDelegate {
  _PopoverLayout(this.anchor, this.width, this.maxHeight);

  static const double _margin = 8;
  static const double _gap = 4;

  final Rect anchor;
  final double width;
  final double maxHeight;

  double _below(Size size) => size.height - anchor.bottom - _gap - _margin;

  double get _above => anchor.top - _gap - _margin;

  bool _opensBelow(Size size) =>
      _below(size) >= min(maxHeight, 320) || _below(size) >= _above;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final size = constraints.biggest;
    final room = _opensBelow(size) ? _below(size) : _above;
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
        _opensBelow(size)
            ? anchor.bottom + _gap
            : anchor.top - _gap - childSize.height,
      );

  @override
  bool shouldRelayout(_PopoverLayout oldDelegate) =>
      anchor != oldDelegate.anchor ||
      width != oldDelegate.width ||
      maxHeight != oldDelegate.maxHeight;
}
