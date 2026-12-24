import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';

/// The one filter chip used by every list's filter bar.
///
/// Selected chips are filled with [accentColor] (the primary color by
/// default); unselected ones are outlined. An optional [count] badge and a
/// [dropdown] arrow cover the variants the lists need, so all of them share
/// the same height, spacing and type.
class AppFilterChip extends StatelessWidget {
  const AppFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
    this.icon,
    this.count,
    this.dropdown = false,
    this.accentColor,
    this.emphasized = false,
    this.onClear,
    this.clearLabel,
    this.semanticLabel,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;

  /// Shown as a small badge after the label.
  final int? count;

  /// Adds a chevron, for chips that open a picker.
  final bool dropdown;

  /// Fill of the selected chip and text of the unselected one, e.g. the
  /// income or expense color.
  final Color? accentColor;

  /// Outlines an unselected chip in the accent, e.g. the current year.
  final bool emphasized;

  /// Adds a cross that takes the choice back without opening it.
  final VoidCallback? onClear;

  /// What the cross does, for screen readers and as its tooltip.
  final String? clearLabel;

  /// Read out instead of [label], where that is shortened.
  final String? semanticLabel;

  /// Longer labels are cut off, so one chip never fills a phone's width.
  static const _maxLabelWidth = 180.0;

  /// Height of every chip, large enough to tap comfortably.
  static const height = 36.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final accent = accentColor ?? scheme.primary;
    final foreground = selected
        ? (accentColor == null ? scheme.onPrimary : _onColor(accent))
        : (accentColor ?? (emphasized ? accent : scheme.onSurfaceVariant));
    final border = selected
        ? BorderSide.none
        : BorderSide(color: emphasized ? accent : scheme.outlineVariant);
    final textStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
      fontWeight: FontWeight.w600,
      color: foreground,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    final content = Semantics(
      button: true,
      selected: selected,
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      onTap: semanticLabel == null ? null : onTap,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: height,
          child: Padding(
            padding: EdgeInsets.only(
              left: 12,
              right: onClear != null ? 0 : (dropdown ? 6 : 12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 16, color: foreground),
                  const SizedBox(width: 6),
                ],
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: onClear == null
                        ? double.infinity
                        : MediaQuery.textScalerOf(context)
                            .scale(_maxLabelWidth),
                  ),
                  child: Text(
                    label,
                    style: textStyle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (count != null) ...[
                  const SizedBox(width: 6),
                  _CountBadge(
                    count: count!,
                    selected: selected,
                    style: textStyle,
                  ),
                ],
                if (dropdown)
                  Icon(AppIcons.expand, size: 18, color: foreground),
              ],
            ),
          ),
        ),
      ),
    );
    return Material(
      color: selected ? accent : scheme.surface,
      shape: StadiumBorder(side: border),
      clipBehavior: Clip.antiAlias,
      child: onClear == null
          ? content
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                content,
                _ClearButton(
                  onTap: onClear!,
                  label: clearLabel,
                  color: foreground,
                ),
              ],
            ),
    );
  }
}

class _ClearButton extends StatelessWidget {
  const _ClearButton({
    required this.onTap,
    required this.label,
    required this.color,
  });

  final VoidCallback onTap;
  final String? label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label ?? '',
      child: Semantics(
        button: true,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 38,
            height: AppFilterChip.height,
            child: Icon(AppIcons.close, size: 16, color: color),
          ),
        ),
      ),
    );
  }
}

/// Black or white, whichever reads better on [color].
Color _onColor(Color color) =>
    ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? Colors.white
        : Colors.black;

class _CountBadge extends StatelessWidget {
  const _CountBadge({
    required this.count,
    required this.selected,
    required this.style,
  });

  final int count;
  final bool selected;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: selected
            ? Colors.white.withValues(alpha: 0.22)
            : scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text('$count', style: style?.copyWith(fontSize: 11)),
    );
  }
}
