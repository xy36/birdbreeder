import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Keyboard shortcuts of one page, live while the page is on screen (B-45).
///
/// The keys are read from the hardware keyboard directly, so they work
/// without a focused widget, which is the normal state of a page in the
/// browser. They are ignored while a text field has the focus, while
/// another route covers the page and while the page sits in a hidden tab.
class PageShortcuts extends StatefulWidget {
  /// Runs the callback of the first activator in [bindings] that accepts a
  /// key press.
  const PageShortcuts({required this.bindings, required this.child, super.key});

  /// The shortcuts and what they do.
  final Map<ShortcutActivator, VoidCallback> bindings;

  /// The page.
  final Widget child;

  @override
  State<PageShortcuts> createState() => _PageShortcutsState();
}

class _PageShortcutsState extends State<PageShortcuts> {
  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_handle);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handle);
    super.dispose();
  }

  bool get _onScreen =>
      mounted &&
      (ModalRoute.of(context)?.isCurrent ?? true) &&
      TickerMode.valuesOf(context).enabled;

  static bool get _typing {
    final focused = FocusManager.instance.primaryFocus?.context;
    return focused != null &&
        (focused.widget is EditableText ||
            focused.findAncestorWidgetOfExactType<EditableText>() != null);
  }

  bool _handle(KeyEvent event) {
    if (event is! KeyDownEvent || !_onScreen || _typing) return false;
    for (final MapEntry(key: activator, value: action)
        in widget.bindings.entries) {
      if (activator.accepts(event, HardwareKeyboard.instance)) {
        action();
        return true;
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
