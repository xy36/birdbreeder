import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/named_field.dart';
import 'package:birdbreeder/shared/widgets/page_shortcuts.dart';
import 'package:flutter/services.dart';

/// The search-and-add capsule at the bottom of every list page.
///
/// One light capsule holds the search field and the round add button, so
/// the two read as one control. Above it the list fades into the page
/// background instead of being cut off, which is why the widget spans the
/// full width and is placed flush with the bottom: in a [Scaffold] via
/// [BottomSearchBar.location], in a [Stack] with `Positioned(bottom: 0)`.
///
/// With a keyboard, `/` or Ctrl+K (⌘K) jumps into the search and `N` adds an
/// entry; Escape leaves the search again.
class BottomSearchBar extends StatefulWidget {
  const BottomSearchBar({
    required this.onAdd,
    required this.onSearch,
    super.key,
    this.hint,
    this.addTooltip,
  });

  final void Function(String query) onSearch;
  final VoidCallback onAdd;

  /// What is searched, e.g. "Vögel suchen"; defaults to "Suchen".
  final String? hint;

  /// Screen-reader label of the add button; defaults to "Hinzufügen".
  final String? addTooltip;

  /// Places the bar centered and flush with the bottom of the body, without
  /// the margin floating action buttons usually keep.
  static const FloatingActionButtonLocation location = _BottomFlushLocation();

  /// Space a list needs below its last item so it can scroll clear of the
  /// capsule.
  static const double listPadding = 104;

  @override
  State<BottomSearchBar> createState() => _BottomSearchBarState();
}

class _BottomSearchBarState extends State<BottomSearchBar> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 100),
      () => widget.onSearch(value.trim()),
    );
  }

  void _clear() {
    _controller.clear();
    _onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isLight = scheme.brightness == Brightness.light;
    return PageShortcuts(
      bindings: {
        const CharacterActivator('/'): _focus.requestFocus,
        const SingleActivator(LogicalKeyboardKey.keyK, control: true):
            _focus.requestFocus,
        const SingleActivator(LogicalKeyboardKey.keyK, meta: true):
            _focus.requestFocus,
        const CharacterActivator('n'): widget.onAdd,
        const CharacterActivator('N'): widget.onAdd,
      },
      child: _capsule(theme, scheme, isLight: isLight),
    );
  }

  Widget _capsule(
    ThemeData theme,
    ColorScheme scheme, {
    required bool isLight,
  }) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [scheme.surface.withValues(alpha: 0), scheme.surface],
          stops: const [0, 0.55],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 28, 16, 14),
        child: Container(
          height: 56,
          padding: const EdgeInsets.only(left: 18, right: 6),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(28),
            border: isLight ? null : Border.all(color: scheme.outlineVariant),
            boxShadow: isLight
                ? const [
                    BoxShadow(
                      color: Color(0x141f2a24),
                      blurRadius: 2,
                      offset: Offset(0, 1),
                    ),
                    BoxShadow(
                      color: Color(0x291f2a24),
                      blurRadius: 26,
                      offset: Offset(0, 10),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              Icon(AppIcons.search, size: 22, color: scheme.onSurfaceVariant),
              const SizedBox(width: 10),
              Expanded(
                child: CallbackShortcuts(
                  bindings: {
                    const SingleActivator(LogicalKeyboardKey.escape):
                        _focus.unfocus,
                  },
                  child: NamedField(
                    label: widget.hint ?? context.tr.common.search,
                    child: TextField(
                      controller: _controller,
                      focusNode: _focus,
                      onChanged: _onChanged,
                      onTapOutside: (_) => FocusScope.of(context).unfocus(),
                      textInputAction: TextInputAction.search,
                      style: theme.textTheme.bodyLarge,
                      decoration: InputDecoration(
                        hint: NameHint(widget.hint ?? context.tr.common.search),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ),
              ),
              if (_controller.text.isNotEmpty)
                IconButton(
                  tooltip:
                      MaterialLocalizations.of(context).deleteButtonTooltip,
                  icon: const Icon(AppIcons.clear, size: 20),
                  color: scheme.onSurfaceVariant,
                  onPressed: _clear,
                ),
              Container(
                width: 1,
                height: 28,
                margin: const EdgeInsets.symmetric(horizontal: 6),
                color: scheme.outlineVariant,
              ),
              _AddButton(
                onPressed: widget.onAdd,
                tooltip: widget.addTooltip ?? context.tr.common.add,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The round primary button inside the capsule, with a soft glow.
class _AddButton extends StatelessWidget {
  const _AddButton({required this.onPressed, required this.tooltip});

  final VoidCallback onPressed;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: scheme.primary.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: scheme.primary,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: Icon(AppIcons.add, color: scheme.onPrimary),
          ),
        ),
      ),
    );
  }
}

class _BottomFlushLocation extends FloatingActionButtonLocation {
  const _BottomFlushLocation();

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry geometry) => Offset(
        (geometry.scaffoldSize.width -
                geometry.floatingActionButtonSize.width) /
            2,
        geometry.contentBottom - geometry.floatingActionButtonSize.height,
      );
}
