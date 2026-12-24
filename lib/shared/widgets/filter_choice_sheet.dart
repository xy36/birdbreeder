import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/layout/desktop_overlays.dart';
import 'package:birdbreeder/shared/widgets/adaptive_sheet.dart';
import 'package:birdbreeder/shared/widgets/bottom_sheet/bottom_sheet_footer.dart';
import 'package:birdbreeder/shared/widgets/bottom_sheet/bottom_sheet_header.dart';
import 'package:birdbreeder/shared/widgets/named_field.dart';

/// One value a list can be filtered by.
class FilterOption<T> {
  /// Creates an option, optionally with an icon or color in front.
  const FilterOption({required this.value, required this.label, this.leading});

  /// What is chosen.
  final T value;

  /// Its name.
  final String label;

  /// Shown in front of the name.
  final Widget? leading;
}

/// Chooses the values of one filter from a list with checkboxes.
///
/// Pops with the chosen values once applied. The button names how many
/// entries the choice leaves before it is applied.
class FilterChoiceSheet<T> extends StatefulWidget {
  /// Creates the sheet with [initial] chosen.
  const FilterChoiceSheet({
    required this.title,
    required this.options,
    required this.initial,
    required this.resultLabel,
    super.key,
  });

  /// What is filtered by.
  final String title;

  /// Everything there is to choose from.
  final List<FilterOption<T>> options;

  /// What is chosen at first.
  final Iterable<T> initial;

  /// Names how many entries a choice leaves.
  final String Function(Set<T> chosen) resultLabel;

  @override
  State<FilterChoiceSheet<T>> createState() => _FilterChoiceSheetState<T>();
}

class _FilterChoiceSheetState<T> extends State<FilterChoiceSheet<T>> {
  late final Set<T> _chosen = {...widget.initial};
  String _query = '';

  /// From this many options on there is a search field.
  static const _searchFrom = 11;

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final visible = [
      for (final option in widget.options)
        if (option.label.toLowerCase().contains(query)) option,
    ];
    return AdaptiveSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      builder: (context, scrollController) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BottomSheetHeader(title: widget.title),
          if (widget.options.length >= _searchFrom)
            _SearchField(onChanged: (v) => setState(() => _query = v)),
          Flexible(
            child: visible.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(context.tr.common.filter.no_options),
                  )
                : ListView.builder(
                    controller: scrollController,
                    shrinkWrap: usesDesktopOverlays(context),
                    itemCount: visible.length,
                    itemBuilder: (_, index) => _tile(visible[index]),
                  ),
          ),
          BottomSheetFooter(
            secondaryButtonLabel: context.tr.common.reset,
            onSecondaryButton: () => setState(_chosen.clear),
            primaryButtonLabel: widget.resultLabel(_chosen),
            onPrimaryButton: () => Navigator.pop(context, _chosen),
          ),
        ],
      ),
    );
  }

  Widget _tile(FilterOption<T> option) => CheckboxListTile(
        value: _chosen.contains(option.value),
        onChanged: (checked) => setState(
          () => checked ?? false
              ? _chosen.add(option.value)
              : _chosen.remove(option.value),
        ),
        title: Text(option.label),
        secondary: option.leading,
        controlAffinity: ListTileControlAffinity.trailing,
        dense: true,
      );
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final label = context.tr.common.search;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: NamedField(
        label: label,
        child: TextField(
          decoration: InputDecoration(
            isDense: true,
            hint: NameHint(label),
            prefixIcon: const Icon(AppIcons.search, size: 18),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

/// A round color sample in front of an option.
class FilterColorDot extends StatelessWidget {
  /// Shows [color].
  const FilterColorDot(this.color, {super.key});

  /// The color shown.
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: Theme.of(context).colorScheme.outline,
            width: 0.5,
          ),
        ),
      );
}
