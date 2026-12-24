import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/layout/desktop_overlays.dart';
import 'package:birdbreeder/shared/widgets/adaptive_sheet.dart';
import 'package:birdbreeder/shared/widgets/bottom_sheet/bottom_sheet_footer.dart';
import 'package:birdbreeder/shared/widgets/bottom_sheet/bottom_sheet_header.dart';
import 'package:birdbreeder/shared/widgets/named_field.dart';
import 'package:birdbreeder/theme/app_colors.dart';

/// A single filter dimension surfaced from the inline filter bar.
enum BirdFilterDimension { species, sex, color, owner, more }

/// A focused, single-dimension filter selector shown as a checkbox list
/// (matching the finances category filter).
///
/// Opened from the inline filter bar; returns the edited [BirdFilter] on apply.
/// The apply button shows a live count of matching birds so the effect of the
/// selection is visible before committing.
class BirdFilterDimensionSheet extends StatefulWidget {
  const BirdFilterDimensionSheet({
    required this.dimension,
    required this.initial,
    required this.defaultFilter,
    required this.countFor,
    super.key,
  });

  final BirdFilterDimension dimension;
  final BirdFilter initial;
  final BirdFilter defaultFilter;

  /// Returns the number of birds matching a given filter.
  final int Function(BirdFilter filter) countFor;

  @override
  State<BirdFilterDimensionSheet> createState() =>
      _BirdFilterDimensionSheetState();
}

class _BirdFilterDimensionSheetState extends State<BirdFilterDimensionSheet> {
  late BirdFilter f;
  String _query = '';

  @override
  void initState() {
    super.initState();
    f = widget.initial;
  }

  String get _title => switch (widget.dimension) {
        BirdFilterDimension.species => context.tr.common.species,
        BirdFilterDimension.sex => context.tr.common.sex.name,
        BirdFilterDimension.color => context.tr.common.color,
        BirdFilterDimension.owner => context.tr.common.owner,
        BirdFilterDimension.more => context.tr.birds.filter.more_title,
      };

  void _clearDimension() {
    setState(() {
      f = switch (widget.dimension) {
        BirdFilterDimension.species =>
          f.copyWith(speciesIds: const [], speciesName: null),
        BirdFilterDimension.color =>
          f.copyWith(colorIds: const [], colorName: null),
        BirdFilterDimension.owner =>
          f.copyWith(ownerIds: widget.defaultFilter.ownerIds),
        BirdFilterDimension.sex => f.copyWith(sexes: const []),
        BirdFilterDimension.more => f.copyWith(
            saleStatus: widget.defaultFilter.saleStatus,
            showDeceased: widget.defaultFilter.showDeceased,
            showExternal: widget.defaultFilter.showExternal,
            endangeredOnly: widget.defaultFilter.endangeredOnly,
            reportableOnly: widget.defaultFilter.reportableOnly,
          ),
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final rows = _rows(context);
    final showSearch = rows.length > 10;
    final query = _query.trim().toLowerCase();
    final filtered = query.isEmpty
        ? rows
        : rows.where((r) => r.label.toLowerCase().contains(query)).toList();

    return AdaptiveSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      builder: (context, scrollController) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BottomSheetHeader(title: _title),
          if (showSearch)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: NamedField(
                label: context.tr.common.search,
                child: TextField(
                  decoration: InputDecoration(
                    isDense: true,
                    hint: NameHint(context.tr.common.search),
                    prefixIcon: const Icon(AppIcons.search, size: 18),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
            ),
          Flexible(
            child: filtered.isEmpty
                ? Center(
                    child: Text(
                      context.tr.birds.overview.empty,
                      style: TextStyle(color: cs.onSurfaceVariant),
                    ),
                  )
                : ListView.builder(
                    controller: scrollController,
                    shrinkWrap: usesDesktopOverlays(context),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final row = filtered[i];
                      return CheckboxListTile(
                        value: row.selected,
                        onChanged: (v) =>
                            setState(() => row.onChanged(v ?? false)),
                        title: Text(row.label),
                        secondary: row.secondary,
                        controlAffinity: ListTileControlAffinity.trailing,
                        dense: true,
                      );
                    },
                  ),
          ),
          BottomSheetFooter(
            secondaryButtonLabel: context.tr.common.reset,
            onSecondaryButton: _clearDimension,
            primaryButtonLabel:
                context.tr.birds.filter.show_results(Count: widget.countFor(f)),
            onPrimaryButton: () => Navigator.pop(context, f),
          ),
        ],
      ),
    );
  }

  List<_FilterRow> _rows(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final r = context.read<BirdBreederCubit>().state.birdBreederResources;

    switch (widget.dimension) {
      case BirdFilterDimension.species:
        return [
          for (final s in r.species)
            _FilterRow(
              label: s.name ?? '-',
              selected: f.speciesIds.contains(s.id),
              onChanged: (v) => f = f.copyWith(
                speciesIds: _toggle(f.speciesIds, s.id, v),
                speciesName: null,
              ),
            ),
        ];
      case BirdFilterDimension.color:
        return [
          for (final c in r.colors)
            _FilterRow(
              label: c.name ?? '-',
              selected: f.colorIds.contains(c.id),
              secondary: _swatch(cs, c.hex),
              onChanged: (v) => f = f.copyWith(
                colorIds: _toggle(f.colorIds, c.id, v),
                colorName: null,
              ),
            ),
        ];
      case BirdFilterDimension.owner:
        return [
          for (final c in r.contacts)
            _FilterRow(
              label: c.fullName.isNotEmpty ? c.fullName : c.number ?? '-',
              selected: f.ownerIds.contains(c.id),
              onChanged: (v) =>
                  f = f.copyWith(ownerIds: _toggle(f.ownerIds, c.id, v)),
            ),
        ];
      case BirdFilterDimension.sex:
        return [
          for (final s in Sex.values)
            _FilterRow(
              label: s.getDisplayName(context),
              selected: f.sexes.contains(s),
              secondary: s.getIcon(context, size: 20),
              onChanged: (v) => f = f.copyWith(sexes: _toggle(f.sexes, s, v)),
            ),
        ];
      case BirdFilterDimension.more:
        return [
          for (final s in SaleStatus.values)
            _FilterRow(
              label: s.getDisplayName(context),
              selected: f.saleStatus.contains(s),
              onChanged: (v) =>
                  f = f.copyWith(saleStatus: _toggle(f.saleStatus, s, v)),
            ),
          _FilterRow(
            label: context.tr.birds.filter.show_deceased,
            selected: f.showDeceased,
            secondary:
                Icon(AppIcons.lifeStageDeceased, size: 20, color: cs.error),
            onChanged: (v) => f = f.copyWith(showDeceased: v),
          ),
          _FilterRow(
            label: context.tr.birds.filter.show_external,
            selected: f.showExternal,
            secondary: const Icon(AppIcons.birdExternal, size: 20),
            onChanged: (v) => f = f.copyWith(showExternal: v),
          ),
          _FilterRow(
            label: context.tr.birds.filter.endangered_only,
            selected: f.endangeredOnly,
            secondary: Icon(
              AppIcons.warning,
              size: 20,
              color: context.appColors.statusWarning,
            ),
            onChanged: (v) => f = f.copyWith(endangeredOnly: v),
          ),
          _FilterRow(
            label: context.tr.birds.filter.reportable_only,
            selected: f.reportableOnly,
            secondary: Icon(
              AppIcons.description,
              size: 20,
              color: context.appColors.statusWarning,
            ),
            onChanged: (v) => f = f.copyWith(reportableOnly: v),
          ),
        ];
    }
  }

  static List<T> _toggle<T>(List<T> source, T value, bool selected) {
    final set = {...source};
    if (selected) {
      set.add(value);
    } else {
      set.remove(value);
    }
    return set.toList();
  }

  Widget? _swatch(ColorScheme cs, String? hex) {
    if (hex == null || hex.isEmpty) return null;
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: _parseHex(hex),
        shape: BoxShape.circle,
        border: Border.all(color: cs.outline, width: 0.5),
      ),
    );
  }
}

class _FilterRow {
  const _FilterRow({
    required this.label,
    required this.selected,
    required this.onChanged,
    this.secondary,
  });

  final String label;
  final bool selected;
  final void Function(bool selected) onChanged;
  final Widget? secondary;
}

Color _parseHex(String hex) {
  var value = hex.replaceAll('#', '').trim();
  if (value.length == 6) value = 'ff$value';
  final parsed = int.tryParse(value, radix: 16);
  return parsed == null ? Colors.transparent : Color(parsed);
}
