import 'package:birdbreeder/shared/widgets/quick_return_header.dart';
import 'package:flutter/material.dart';

/// A scroll view whose [header] slides away while the content scrolls down
/// and returns on the first scroll up, so long lists get the whole screen.
///
/// The header usually holds the page's app bar together with its filters and
/// summary, and the page's `Scaffold` then has no `appBar` of its own.
///
/// ```dart
/// FloatingHeaderScrollView(
///   header: Column(children: [SharedAppBarWithDrawer(title: 'Birds'), bar]),
///   slivers: [SliverList.builder(itemBuilder: ..., itemCount: n)],
/// )
/// ```
///
/// Built on [QuickReturnHeader] rather than Flutter's `SliverFloatingHeader`:
/// the latter decides its snap from the scroll direction at the moment
/// scrolling stops, which the overscroll bounce at either end reverses, so
/// the header popped back after every scroll to the end of a list.
class FloatingHeaderScrollView extends StatefulWidget {
  /// Creates a scroll view with a floating [header] above [slivers].
  const FloatingHeaderScrollView({
    required this.header,
    required this.slivers,
    this.controller,
    this.physics = const AlwaysScrollableScrollPhysics(
      parent: BouncingScrollPhysics(),
    ),
    super.key,
  });

  /// Everything above the content: app bar, filters, summary.
  final Widget header;

  /// The page content below the header.
  final List<Widget> slivers;

  /// Optional controller of the underlying [CustomScrollView].
  final ScrollController? controller;

  /// Physics of the underlying [CustomScrollView].
  final ScrollPhysics physics;

  @override
  State<FloatingHeaderScrollView> createState() =>
      _FloatingHeaderScrollViewState();
}

class _FloatingHeaderScrollViewState extends State<FloatingHeaderScrollView> {
  final _visibleHeader = ValueNotifier<double>(0);

  @override
  void dispose() {
    _visibleHeader.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color =
        theme.appBarTheme.backgroundColor ?? theme.colorScheme.surface;
    // The scroll view starts below the status bar, so content never shows
    // behind the system icons once the header is gone.
    return ColoredBox(
      color: color,
      child: SafeArea(
        bottom: false,
        child: QuickReturnHeader(
          visibleHeight: _visibleHeader,
          header: Material(color: color, child: widget.header),
          bodyBuilder: (context, headerHeight) => CustomScrollView(
            controller: widget.controller,
            physics: widget.physics,
            slivers: [
              SliverToBoxAdapter(child: SizedBox(height: headerHeight)),
              ...widget.slivers,
            ],
          ),
        ),
      ),
    );
  }
}
