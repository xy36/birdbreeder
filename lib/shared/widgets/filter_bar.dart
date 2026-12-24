import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/layout/desktop_overlays.dart';
import 'package:birdbreeder/shared/widgets/app_filter_chip.dart';
import 'package:birdbreeder/shared/widgets/scroll_edge_fade.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';

/// One thing a list can be filtered by, such as the species.
class FilterEntry {
  /// Creates an entry; it is active as soon as it has [values].
  const FilterEntry({
    required this.label,
    required this.values,
    required this.inactiveValue,
    required this.onOpen,
    required this.onClear,
    this.chipLabel,
  });

  /// What is filtered by.
  final String label;

  /// The names of what is chosen; empty while the filter is not set.
  final List<String> values;

  /// What the overview shows while the filter is not set, such as "All".
  final String inactiveValue;

  /// Opens the choice, on a computer at the widget of the given context.
  final void Function(BuildContext context) onOpen;

  /// Takes back only this filter.
  final VoidCallback onClear;

  /// Shown on the chip while set, where the value alone says too little.
  final String? chipLabel;

  /// Whether this filter is set.
  bool get isActive => values.isNotEmpty;

  /// The first chosen value and how many more there are.
  String get shortValue => values.length > 1
      ? '${values.first} +${values.length - 1}'
      : values.first;
}

/// The filters of a list in a row that scrolls sideways.
///
/// The button at the start stays in place and opens an overview of all
/// filters. Filters that are set come first and show their value, so what
/// hides entries is visible without scrolling.
class FilterBar extends StatefulWidget {
  /// Creates a bar that follows the filter in [bloc].
  const FilterBar({
    required this.bloc,
    required this.entries,
    required this.onReset,
    required this.resultLabel,
    super.key,
  });

  /// Holds the filter; the overview stays open while it changes.
  final BlocBase<Object?> bloc;

  /// The filters as they are set now.
  final List<FilterEntry> Function(BuildContext context) entries;

  /// Takes back all filters.
  final VoidCallback onReset;

  /// Names how many entries are left, for the button closing the overview.
  final String Function(BuildContext context) resultLabel;

  @override
  State<FilterBar> createState() => _FilterBarState();
}

class _FilterBarState extends State<FilterBar> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// A filter just set moves to the front, so the front has to be in view.
  void _showFront() {
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BlocBase<Object?>, Object?>(
      bloc: widget.bloc,
      listener: (_, __) => _showFront(),
      builder: (context, _) {
        final entries = widget.entries(context);
        final active = entries.where((e) => e.isActive).toList();
        return SizedBox(
          height: 48,
          child: Row(
            children: [
              const SizedBox(width: 12),
              FilterOverviewButton(
                bloc: widget.bloc,
                entries: widget.entries,
                onReset: widget.onReset,
                resultLabel: widget.resultLabel,
              ),
              Expanded(
                child: ScrollEdgeFade(
                  child: ListView(
                    controller: _scroll,
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    children: [
                      for (final entry in [
                        ...active,
                        ...entries.where((e) => !e.isActive),
                      ])
                        Padding(
                          key: ValueKey(entry.label),
                          padding: const EdgeInsets.only(right: 8),
                          child: Center(child: _FilterChip(entry)),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Shows how many filters are set and opens an overview of all of them.
///
/// Stands alone where the single filters are elsewhere, such as in the
/// header of a table.
class FilterOverviewButton extends StatelessWidget {
  /// Creates a button that follows the filter in [bloc].
  const FilterOverviewButton({
    required this.bloc,
    required this.entries,
    required this.onReset,
    required this.resultLabel,
    super.key,
  });

  /// Holds the filter; the overview stays open while it changes.
  final BlocBase<Object?> bloc;

  /// The filters as they are set now.
  final List<FilterEntry> Function(BuildContext context) entries;

  /// Takes back all filters.
  final VoidCallback onReset;

  /// Names how many entries are left, for the button closing the overview.
  final String Function(BuildContext context) resultLabel;

  void _open(BuildContext button) {
    openSheet<void>(
      button,
      BlocBuilder<BlocBase<Object?>, Object?>(
        bloc: bloc,
        builder: (context, _) => _FilterOverview(
          entries: entries(context),
          onReset: onReset,
          resultLabel: resultLabel(context),
        ),
      ),
      anchored: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BlocBase<Object?>, Object?>(
      bloc: bloc,
      builder: (context, _) => _FilterButton(
        count: entries(context).where((e) => e.isActive).length,
        onTap: () => _open(context),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip(this.entry);

  final FilterEntry entry;

  @override
  Widget build(BuildContext context) {
    final active = entry.isActive;
    return Builder(
      builder: (chip) => AppFilterChip(
        label: active ? entry.chipLabel ?? entry.shortValue : entry.label,
        semanticLabel:
            active ? '${entry.label}: ${entry.values.join(', ')}' : null,
        selected: active,
        dropdown: !active,
        onTap: () => entry.onOpen(chip),
        onClear: active ? entry.onClear : null,
        clearLabel: context.tr.common.filter.remove(Name: entry.label),
      ),
    );
  }
}

/// Opens the overview and shows how many filters are set.
class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.count, required this.onTap});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tr = context.tr.common.filter;
    final active = count > 0;
    return Tooltip(
      message: active ? tr.active(Count: count) : tr.title,
      child: Badge(
        isLabelVisible: active,
        label: ExcludeSemantics(child: Text('$count')),
        backgroundColor: scheme.primary,
        textColor: scheme.onPrimary,
        child: Material(
          color: active ? scheme.primaryContainer : scheme.surface,
          shape: StadiumBorder(
            side: active
                ? BorderSide.none
                : BorderSide(color: scheme.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox(
              width: 44,
              height: AppFilterChip.height,
              child: Icon(
                AppIcons.filter,
                size: 20,
                color: active
                    ? scheme.onPrimaryContainer
                    : scheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// All filters at once, with what each is set to.
class _FilterOverview extends StatelessWidget {
  const _FilterOverview({
    required this.entries,
    required this.onReset,
    required this.resultLabel,
  });

  final List<FilterEntry> entries;
  final VoidCallback onReset;
  final String resultLabel;

  @override
  Widget build(BuildContext context) {
    final active = entries.any((e) => e.isActive);
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 8, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    context.tr.common.filter.title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                TextButton(
                  onPressed: active ? onReset : null,
                  child: Text(context.tr.common.reset),
                ),
              ],
            ),
          ),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: entries.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, index) => _OverviewRow(entries[index]),
            ),
          ),
          // A click beside it closes the small window on a computer.
          if (!usesDesktopOverlays(context))
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(resultLabel),
              ),
            )
          else
            const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _OverviewRow extends StatelessWidget {
  const _OverviewRow(this.entry);

  final FilterEntry entry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final active = entry.isActive;
    return Row(
      children: [
        Expanded(
          child: Builder(
            builder: (row) => InkWell(
              onTap: () => entry.onOpen(row),
              child: Semantics(
                button: true,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 4, 8),
                    child: Row(
                      spacing: 12,
                      children: [
                        Text(entry.label),
                        Expanded(
                          child: Text(
                            active
                                ? entry.values.join(', ')
                                : entry.inactiveValue,
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              color: active
                                  ? scheme.primary
                                  : scheme.onSurfaceVariant,
                              fontWeight: active ? FontWeight.w600 : null,
                            ),
                          ),
                        ),
                        if (!active)
                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: Icon(
                              AppIcons.chevronRight,
                              size: 18,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (active)
          IconButton(
            icon: const Icon(AppIcons.close, size: 18),
            tooltip: context.tr.common.filter.remove(Name: entry.label),
            onPressed: entry.onClear,
          ),
      ],
    );
  }
}

/// Takes back all filters of a list, right where it says how many entries
/// are left.
class FilterResetButton extends StatelessWidget {
  /// Creates the button.
  const FilterResetButton({required this.onPressed, super.key});

  /// Takes back all filters.
  final VoidCallback onPressed;

  /// Whether the text is so large that the button needs a line of its own.
  static bool needsOwnLine(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(10) > 13;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 8),
      ),
      child: Text(context.tr.common.reset),
    );
  }
}
