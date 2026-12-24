import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/cubit/birds_filter_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/bird_filter_sheet/bird_filter_dimension_sheet.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/widgets/filter_bar.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';

/// The filters of the birds overview.
class BirdFilterBar extends StatelessWidget {
  /// Creates the bar.
  const BirdFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BirdsFilterCubit>();
    return FilterBar(
      bloc: cubit,
      onReset: cubit.resetFilter,
      resultLabel: _resultLabel,
      entries: (context) => entriesOf(context).values.toList(),
    );
  }

  /// Only the button with the overview, for the table, whose header holds the
  /// single filters.
  static Widget overviewButton(BuildContext context) {
    final cubit = context.read<BirdsFilterCubit>();
    return FilterOverviewButton(
      bloc: cubit,
      onReset: cubit.resetFilter,
      resultLabel: _resultLabel,
      entries: (context) => entriesOf(context).values.toList(),
    );
  }

  static String _resultLabel(BuildContext context) =>
      context.tr.birds.filter.show_results(
        Count: _count(context, context.read<BirdsFilterCubit>().state),
      );

  static int _count(BuildContext context, BirdFilter filter) => context
      .read<BirdsFilterCubit>()
      .filterBirdsWith(filter, context.read<BirdBreederCubit>().birds)
      .length;

  /// All filters as they are set now, for this bar and the table's header.
  static Map<BirdFilterDimension, FilterEntry> entriesOf(
    BuildContext context,
  ) {
    final cubit = context.read<BirdsFilterCubit>();

    Future<void> open(
      BuildContext context,
      BirdFilterDimension dimension,
    ) async {
      final applied = await openSheet<BirdFilter?>(
        context,
        BirdFilterDimensionSheet(
          dimension: dimension,
          initial: cubit.state,
          defaultFilter: cubit.defaultFilter,
          countFor: (filter) => _count(context, filter),
        ),
        anchored: true,
      );
      if (applied != null && !cubit.isClosed) cubit.applyFilter(applied);
    }

    return {
      for (final dimension in BirdFilterDimension.values)
        dimension: _entry(context, cubit, dimension, open),
    };
  }

  static FilterEntry _entry(
    BuildContext context,
    BirdsFilterCubit cubit,
    BirdFilterDimension dimension,
    void Function(BuildContext, BirdFilterDimension) onOpen,
  ) {
    final all = context.tr.common.filter.all;
    final label = dimension.labelOf(context);
    final values = [
      if (cubit.isActive(dimension)) ..._valuesOf(context, dimension, cubit),
    ];
    return FilterEntry(
      label: label,
      values: values,
      chipLabel:
          values.length == 1 && values.first == all ? '$label: $all' : null,
      inactiveValue: switch (dimension) {
        BirdFilterDimension.owner
            when cubit.defaultFilter.ownerIds.isNotEmpty =>
          context.tr.birds.filter.my_birds,
        BirdFilterDimension.more => context.tr.common.filter.none,
        _ => all,
      },
      onOpen: (context) => onOpen(context, dimension),
      onClear: () => cubit.clear(dimension),
    );
  }

  static List<String> _valuesOf(
    BuildContext context,
    BirdFilterDimension dimension,
    BirdsFilterCubit cubit,
  ) {
    final filter = cubit.state;
    final resources =
        context.read<BirdBreederCubit>().state.birdBreederResources;
    final names = switch (dimension) {
      BirdFilterDimension.species => [
          for (final species in resources.species)
            if (filter.speciesIds.contains(species.id)) species.name ?? '-',
        ],
      BirdFilterDimension.color => [
          for (final color in resources.colors)
            if (filter.colorIds.contains(color.id)) color.name ?? '-',
        ],
      BirdFilterDimension.sex => [
          for (final sex in Sex.values)
            if (filter.sexes.contains(sex)) sex.getDisplayName(context),
        ],
      BirdFilterDimension.cage => [
          for (final cage in resources.cages)
            if (filter.cageIds.contains(cage.id)) cage.name ?? '-',
        ],
      BirdFilterDimension.owner => [
          for (final contact in resources.contacts)
            if (filter.ownerIds.contains(contact.id))
              if (contact.fullName.isNotEmpty)
                contact.fullName
              else
                contact.number ?? '-',
        ],
      BirdFilterDimension.more => [
          ..._saleStatus(context, filter, cubit.defaultFilter),
          if (filter.showDeceased) context.tr.birds.filter.show_deceased,
          if (filter.showExternal) context.tr.birds.filter.show_external,
          if (filter.endangeredOnly) context.tr.birds.filter.endangered_only,
          if (filter.reportableOnly) context.tr.birds.filter.reportable_only,
        ],
    };
    // Nothing chosen shows everything, e.g. the birds of every owner.
    return names.isEmpty ? [context.tr.common.filter.all] : names;
  }

  /// What the user added to the default sale status, or, if they only took
  /// some away, what is left.
  static List<String> _saleStatus(
    BuildContext context,
    BirdFilter filter,
    BirdFilter defaultFilter,
  ) {
    final chosen = filter.saleStatus.toSet();
    final usual = defaultFilter.saleStatus.toSet();
    if (chosen.length == usual.length && chosen.containsAll(usual)) return [];
    final added = chosen.difference(usual);
    return [
      for (final status in added.isEmpty ? chosen : added)
        status.getDisplayName(context),
    ];
  }
}
