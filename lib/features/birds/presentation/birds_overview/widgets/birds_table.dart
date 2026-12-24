import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/utils/natural_compare.dart';
import 'package:birdbreeder/shared/widgets/filter_bar.dart';
import 'package:flutter/services.dart';

/// One column of [BirdsTable]: its header, share of the width, cell text and
/// sort order.
typedef _Column = ({
  String label,
  int flex,
  BirdFilterDimension? filter,
  String Function(Bird bird) text,
  int Function(Bird a, Bird b) compare,
});

/// The birds as a wide, sortable table, for tablets and the web (B-45).
///
/// Rows are built lazily, so large flocks scroll smoothly. Tapping a header
/// sorts by that column, tapping it again reverses the order; until then
/// the order of [birds] is kept.
///
/// Columns with a filter have a button for it next to their name; it is
/// highlighted while the filter is set.
///
/// The checkboxes select birds for actions on several at once. As in a file
/// manager, Ctrl-click (⌘-click) on a row toggles it and Shift-click selects
/// the range from the last row picked.
class BirdsTable extends StatefulWidget {
  /// Shows [birds] and reports taps on a row to [onTap].
  const BirdsTable({
    required this.birds,
    required this.onTap,
    required this.selected,
    required this.onSelectionChanged,
    super.key,
    this.filters = const {},
  });

  /// The birds, already filtered and searched.
  final List<Bird> birds;

  /// The filters offered in the header of the matching columns.
  final Map<BirdFilterDimension, FilterEntry> filters;

  /// Called with the bird of a tapped row.
  final ValueChanged<Bird> onTap;

  /// Ids of the selected birds.
  final Set<String> selected;

  /// Called with the new selection.
  final ValueChanged<Set<String>> onSelectionChanged;

  @override
  State<BirdsTable> createState() => _BirdsTableState();
}

class _BirdsTableState extends State<BirdsTable> {
  /// The name of the column sorted by; which columns there are can change.
  String? _sortColumn;
  bool _ascending = true;

  /// The row a Shift-click range starts from.
  String? _anchor;

  static int _text(String? a, String? b) {
    if (a == null || a.isEmpty) return b == null || b.isEmpty ? 0 : 1;
    if (b == null || b.isEmpty) return -1;
    return naturalCompare(a, b);
  }

  static int _date(DateTime? a, DateTime? b) {
    if (a == null) return b == null ? 0 : 1;
    if (b == null) return -1;
    return a.compareTo(b);
  }

  /// Below this width the parents are left out, so ring numbers fit.
  static const _parentsFrom = 1100.0;

  /// What the owner column needs on top of that.
  static const _ownerWidth = 200.0;

  List<_Column> _columns(BuildContext context, double width) {
    // Otherwise it would only repeat the user's own name.
    final showOwner =
        widget.filters[BirdFilterDimension.owner]?.isActive ?? false;
    final showParents = width >= _parentsFrom + (showOwner ? _ownerWidth : 0);
    final tr = context.tr;
    String ring(String? id) => id == null
        ? ''
        : widget.birds.findById(id)?.ringNumber ??
            context
                .read<BirdBreederCubit>()
                .state
                .birdBreederResources
                .birds
                .findById(id)
                ?.ringNumber ??
            '';
    final contacts =
        context.read<BirdBreederCubit>().state.birdBreederResources.contacts;
    final names = {for (final c in contacts) c.id: c.fullName};
    // A bird without an owner belongs to the user, unless it is only known
    // from a bird passport.
    String owner(Bird b) => switch (b.ownerId) {
          final id? => names[id] ?? '',
          null => b.isExternal ? '' : contacts.appUser?.fullName ?? '',
        };
    String status(Bird b) => [
          if (b.diedAt != null) '† ${b.diedAt.toDateFormat(context)}',
          if (b.saleStatus != SaleStatus.notForSale)
            b.saleStatus.getDisplayName(context),
        ].join(' · ');
    return [
      (
        label: tr.common.ringnumber,
        flex: showParents ? 9 : 10,
        filter: null,
        text: (b) => b.ringNumber ?? '',
        compare: (a, b) => _text(a.ringNumber, b.ringNumber),
      ),
      (
        label: tr.common.gender,
        flex: 8,
        filter: BirdFilterDimension.sex,
        text: (b) => b.sex.symbol,
        compare: (a, b) => a.sex.index.compareTo(b.sex.index),
      ),
      (
        label: tr.common.species,
        flex: 8,
        filter: BirdFilterDimension.species,
        text: (b) => b.speciesResolved?.name ?? '',
        compare: (a, b) =>
            _text(a.speciesResolved?.name, b.speciesResolved?.name),
      ),
      (
        label: tr.common.color,
        flex: 7,
        filter: BirdFilterDimension.color,
        text: (b) => b.colorResolved?.name ?? '',
        compare: (a, b) => _text(a.colorResolved?.name, b.colorResolved?.name),
      ),
      (
        label: tr.common.hatched,
        flex: 7,
        filter: null,
        text: (b) => b.effectiveBornAt.toDateFormat(context),
        compare: (a, b) => _date(a.effectiveBornAt, b.effectiveBornAt),
      ),
      (
        label: tr.common.cage,
        flex: 8,
        filter: BirdFilterDimension.cage,
        text: (b) => b.cageResolved?.name ?? '',
        compare: (a, b) => _text(a.cageResolved?.name, b.cageResolved?.name),
      ),
      if (showParents)
        (
          label: tr.common.father,
          flex: 9,
          filter: null,
          text: (b) => ring(b.fatherId),
          compare: (a, b) => _text(ring(a.fatherId), ring(b.fatherId)),
        ),
      if (showParents)
        (
          label: tr.common.mother,
          flex: 9,
          filter: null,
          text: (b) => ring(b.motherId),
          compare: (a, b) => _text(ring(a.motherId), ring(b.motherId)),
        ),
      (
        label: tr.birds.table.status,
        flex: 8,
        filter: BirdFilterDimension.more,
        text: status,
        compare: (a, b) => _text(status(a), status(b)),
      ),
      if (showOwner)
        (
          label: tr.common.owner,
          flex: 8,
          filter: BirdFilterDimension.owner,
          text: owner,
          compare: (a, b) => _text(owner(a), owner(b)),
        ),
    ];
  }

  void _sortBy(String column) => setState(() {
        if (_sortColumn == column) {
          _ascending = !_ascending;
        } else {
          _sortColumn = column;
          _ascending = true;
        }
      });

  void _toggle(Bird bird) {
    _anchor = bird.id;
    final selected = {...widget.selected};
    if (!selected.remove(bird.id)) selected.add(bird.id);
    widget.onSelectionChanged(selected);
  }

  void _selectRange(List<Bird> sorted, Bird bird) {
    final from = sorted.indexWhere((b) => b.id == _anchor);
    final to = sorted.indexOf(bird);
    if (from < 0) return _toggle(bird);
    final (start, end) = from < to ? (from, to) : (to, from);
    widget.onSelectionChanged({
      ...widget.selected,
      for (final b in sorted.sublist(start, end + 1)) b.id,
    });
  }

  void _onRowTap(List<Bird> sorted, Bird bird) {
    final keys = HardwareKeyboard.instance;
    if (keys.isShiftPressed) {
      _selectRange(sorted, bird);
    } else if (keys.isControlPressed || keys.isMetaPressed) {
      _toggle(bird);
    } else {
      widget.onTap(bird);
    }
  }

  void _toggleAll(List<Bird> sorted) {
    final all = sorted.every((b) => widget.selected.contains(b.id));
    widget.onSelectionChanged(all ? {} : {for (final b in sorted) b.id});
  }

  @override
  Widget build(BuildContext context) => SliverLayoutBuilder(
        builder: (context, constraints) => _table(
          context,
          _columns(context, constraints.crossAxisExtent),
        ),
      );

  Widget _table(BuildContext context, List<_Column> columns) {
    final sorted = [...widget.birds];
    final sortColumn = columns.where((c) => c.label == _sortColumn).firstOrNull;
    if (sortColumn != null) {
      final compare = sortColumn.compare;
      sorted.sort((a, b) => _ascending ? compare(a, b) : compare(b, a));
    }
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: _HeaderRow(
            columns: columns,
            filters: widget.filters,
            sortColumn: _sortColumn,
            ascending: _ascending,
            onSort: _sortBy,
            allSelected: switch (sorted
                .where(
                  (b) => widget.selected.contains(b.id),
                )
                .length) {
              0 => false,
              final n when n == sorted.length => true,
              _ => null,
            },
            onToggleAll: () => _toggleAll(sorted),
          ),
        ),
        SliverList.builder(
          itemCount: sorted.length,
          itemBuilder: (context, i) => _BirdTableRow(
            bird: sorted[i],
            columns: columns,
            selected: widget.selected.contains(sorted[i].id),
            onTap: () => _onRowTap(sorted, sorted[i]),
            onToggle: () => HardwareKeyboard.instance.isShiftPressed
                ? _selectRange(sorted, sorted[i])
                : _toggle(sorted[i]),
          ),
        ),
      ],
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({
    required this.columns,
    required this.filters,
    required this.sortColumn,
    required this.ascending,
    required this.onSort,
    required this.allSelected,
    required this.onToggleAll,
  });

  final List<_Column> columns;
  final Map<BirdFilterDimension, FilterEntry> filters;
  final String? sortColumn;
  final bool ascending;
  final ValueChanged<String> onSort;

  /// `null` while only some rows are selected.
  final bool? allSelected;
  final VoidCallback onToggleAll;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelMedium?.copyWith(
      fontWeight: FontWeight.w700,
      color: theme.colorScheme.onSurfaceVariant,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          _CheckboxCell(
            value: allSelected,
            tristate: true,
            label: context.tr.birds.table.select_all,
            onChanged: onToggleAll,
          ),
          for (final column in columns)
            Expanded(
              flex: column.flex,
              child: _HeaderCell(
                label: column.label,
                style: style,
                ascending: sortColumn == column.label ? ascending : null,
                onSort: () => onSort(column.label),
                filter: filters[column.filter],
              ),
            ),
        ],
      ),
    );
  }
}

/// A column's name, which sorts, and the button for its filter.
class _HeaderCell extends StatelessWidget {
  const _HeaderCell({
    required this.label,
    required this.style,
    required this.ascending,
    required this.onSort,
    required this.filter,
  });

  final String label;
  final TextStyle? style;

  /// The order if the table is sorted by this column, else null.
  final bool? ascending;
  final VoidCallback onSort;
  final FilterEntry? filter;

  @override
  Widget build(BuildContext context) {
    final filter = this.filter;
    return Row(
      children: [
        Flexible(
          child: Semantics(
            button: true,
            child: InkWell(
              onTap: onSort,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  8,
                  10,
                  filter == null ? 8 : 6,
                  10,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        label,
                        style: style,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (ascending case final ascending?)
                      Icon(
                        ascending ? AppIcons.arrowUp : AppIcons.arrowDown,
                        size: 14,
                        color: style?.color,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (filter != null) _HeaderFilterButton(filter),
      ],
    );
  }
}

/// Opens a column's filter; says what it is set to in its tooltip.
class _HeaderFilterButton extends StatelessWidget {
  const _HeaderFilterButton(this.filter);

  final FilterEntry filter;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final active = filter.isActive;
    final value = active ? filter.values.join(', ') : filter.inactiveValue;
    return Builder(
      builder: (button) => IconButton(
        onPressed: () => filter.onOpen(button),
        tooltip:
            context.tr.common.filter.column(Name: filter.label, Value: value),
        isSelected: active,
        iconSize: 16,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(width: 28, height: 28),
        style: IconButton.styleFrom(
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          backgroundColor: active ? scheme.primary : null,
          foregroundColor: active ? scheme.onPrimary : scheme.onSurfaceVariant,
        ),
        icon: const Icon(AppIcons.filter),
      ),
    );
  }
}

class _BirdTableRow extends StatelessWidget {
  const _BirdTableRow({
    required this.bird,
    required this.columns,
    required this.selected,
    required this.onTap,
    required this.onToggle,
  });

  final Bird bird;
  final List<_Column> columns;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = bird.diedAt != null || bird.isExternal;
    final style = theme.textTheme.bodyMedium?.copyWith(
      color: muted
          ? theme.colorScheme.onSurfaceVariant
          : theme.colorScheme.onSurface,
    );
    return Material(
      color: selected
          ? theme.colorScheme.secondaryContainer
          : theme.colorScheme.surface,
      child: InkWell(
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
          ),
          child: Row(
            children: [
              _CheckboxCell(
                value: selected,
                label: context.tr.birds.table
                    .select_bird(Ring: bird.ringNumber ?? ''),
                onChanged: onToggle,
              ),
              for (final (i, column) in columns.indexed)
                Expanded(
                  flex: column.flex,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            column.text(bird),
                            style: i == 1
                                ? style?.copyWith(
                                    color: bird.sex.colorOf(context),
                                    fontWeight: FontWeight.w700,
                                  )
                                : style,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (i == 0 && bird.isExternal) ...[
                          const SizedBox(width: 4),
                          Icon(
                            AppIcons.birdExternal,
                            size: 14,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The fixed-width checkbox in front of every row and the header.
class _CheckboxCell extends StatelessWidget {
  const _CheckboxCell({
    required this.value,
    required this.label,
    required this.onChanged,
    this.tristate = false,
  });

  final bool? value;
  final String label;
  final VoidCallback onChanged;
  final bool tristate;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      child: Semantics(
        label: label,
        child: Checkbox(
          value: value,
          tristate: tristate,
          onChanged: (_) => onChanged(),
        ),
      ),
    );
  }
}
