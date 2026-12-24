import 'package:birdbreeder/shared/layout/desktop_overlays.dart';
import 'package:flutter/material.dart';

/// Content of a sheet that can be dragged higher on phones and tablets, and
/// that takes the height it needs in a dialog on a computer.
///
/// Let the scrolling part be flexible rather than expanded, with
/// `shrinkWrap: usesDesktopOverlays(context)`, or the dialog is always as
/// high as possible.
class AdaptiveSheet extends StatefulWidget {
  /// Builds the content around the scroll controller it must use.
  const AdaptiveSheet({
    required this.builder,
    super.key,
    this.initialChildSize = 0.5,
    this.minChildSize = 0.25,
    this.maxChildSize = 1,
    this.shouldCloseOnMinExtent = true,
  });

  /// The content.
  final ScrollableWidgetBuilder builder;

  /// See [DraggableScrollableSheet.initialChildSize].
  final double initialChildSize;

  /// See [DraggableScrollableSheet.minChildSize].
  final double minChildSize;

  /// See [DraggableScrollableSheet.maxChildSize].
  final double maxChildSize;

  /// See [DraggableScrollableSheet.shouldCloseOnMinExtent].
  final bool shouldCloseOnMinExtent;

  @override
  State<AdaptiveSheet> createState() => _AdaptiveSheetState();
}

class _AdaptiveSheetState extends State<AdaptiveSheet> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (usesDesktopOverlays(context)) {
      return widget.builder(context, _controller);
    }
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: widget.initialChildSize,
      minChildSize: widget.minChildSize,
      maxChildSize: widget.maxChildSize,
      shouldCloseOnMinExtent: widget.shouldCloseOnMinExtent,
      builder: widget.builder,
    );
  }
}
