import 'package:flutter/widgets.dart';

/// Tells the pages of the shell how the navigation around them is built.
class MenuLayout extends InheritedWidget {
  /// Describes the navigation around [child].
  const MenuLayout({required this.direct, required super.child, super.key});

  /// Whether the pages of the "More" hub are destinations of their own, as
  /// in the browser beside the rail.
  final bool direct;

  /// Whether the shell around [context] links the pages directly.
  static bool isDirect(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MenuLayout>()?.direct ?? false;

  @override
  bool updateShouldNotify(MenuLayout oldWidget) => direct != oldWidget.direct;
}
