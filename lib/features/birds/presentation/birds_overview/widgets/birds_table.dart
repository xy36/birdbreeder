import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/utils/natural_compare.dart';
import 'package:flutter/services.dart';

/// One column of [BirdsTable]: its header, share of the width, cell text and
/// sort order.
typedef _Column = ({
  String label,
  int flex,
  String Function(Bird bird) text,
  int Function(Bird a, Bird b) compare,
});

/// The birds as a wide, sortable table, for tablets and the web (B-45).
///
/// Rows are built lazily, so large flocks scroll smoothly. Tapping a header
/// sorts by that column, tapping it again reverses the order; until then
/// the order of [birds] is kept.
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
  });

  /// The birds, already filtered and searched.
  final List<Bird> birds;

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
  int? _sortColumn;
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

  List<_Column> _columns(BuildContext context) {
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
    String status(Bird b) => [
          if (b.diedAt != null) '† ${b.diedAt.toDateFormat(context)}',
          if (b.saleStatus != SaleStatus.notForSale)
            b.saleStatus.getDisplayName(context),
        ].join(' · ');
    return [
      (
        label: tr.common.ringnumber,
        flex: 3,
        text: (b) => b.ringNumber ?? '',
        compare: (a, b) => _text(a.ringNumber, b.ringNumber),
      ),
      (
        label: tr.common.gender,
        flex: 2,
        text: (b) => b.sex.symbol,
        compare: (a, b) => a.sex.index.compareTo(b.sex.index),
      ),
      (
        label: tr.common.species,
        flex: 3,
        text: (b) => b.speciesResolved?.name ?? '',
        compare: (a, b) =>
            _text(a.speciesResolved?.name, b.speciesResolved?.name),
      ),
      (
        label: tr.common.color,
        flex: 3,
        text: (b) => b.colorResolved?.name ?? '',
        compare: (a, b) => _text(a.colorResolved?.name, b.colorResolved?.name),
      ),
      (
        label: tr.common.hatched,
        flex: 2,
        text: (b) => b.effectiveBornAt.toDateFormat(context),
        compare: (a, b) => _date(a.effectiveBornAt, b.effectiveBornAt),
      ),
      (
        label: tr.common.cage,
        flex: 3,
        text: (b) => b.cageResolved?.name ?? '',
        compare: (a, b) => _text(a.cageResolved?.name, b.cageResolved?.name),
      ),
      (
        label: tr.common.father,
        flex: 3,
        text: (b) => ring(b.fatherId),
        compare: (a, b) => _text(ring(a.fatherId), ring(b.fatherId)),
      ),
      (
        label: tr.common.mother,
        flex: 3,
        text: (b) => ring(b.motherId),
        compare: (a, b) => _text(ring(a.motherId), ring(b.motherId)),
      ),
      (
        label: tr.birds.table.status,
        flex: 3,
        text: status,
        compare: (a, b) => _text(status(a), status(b)),
      ),
    ];
  }

  void _sortBy(int column) => setState(() {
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
  Widget build(BuildContext context) {
    final columns = _columns(context);
    final sorted = [...widget.birds];
    if (_sortColumn case final column?) {
      final compare = columns[column].compare;
      sorted.sort((a, b) => _ascending ? compare(a, b) : compare(b, a));
    }
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: _HeaderRow(
            columns: columns,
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
    required this.sortColumn,
    required this.ascending,
    required this.onSort,
    required this.allSelected,
    required this.onToggleAll,
  });

  final List<_Column> columns;
  final int? sortColumn;
  final bool ascending;
  final ValueChanged<int> onSort;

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
          for (final (i, column) in columns.indexed)
            Expanded(
              flex: column.flex,
              child: Semantics(
                button: true,
                child: InkWell(
                  onTap: () => onSort(i),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            column.label,
                            style: style,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (sortColumn == i)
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
        ],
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
                      horizontal: 12,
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
