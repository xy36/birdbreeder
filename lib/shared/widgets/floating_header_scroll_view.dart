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
class FloatingHeaderScrollView extends StatelessWidget {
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
        child: CustomScrollView(
          controller: controller,
          physics: physics,
          slivers: [
            SliverFloatingHeader(
              snapMode: FloatingHeaderSnapMode.scroll,
              child: Material(color: color, child: header),
            ),
            ...slivers,
          ],
        ),
      ),
    );
  }
}
