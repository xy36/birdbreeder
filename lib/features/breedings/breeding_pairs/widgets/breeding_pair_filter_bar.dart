import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/breedings/breeding_pairs/cubit/breeding_pairs_filter_cubit.dart';
import 'package:birdbreeder/features/breedings/breeding_pairs/widgets/breeding_pair_filter_dimension_sheet.dart';
import 'package:birdbreeder/models/breeding/breeding_pair_filter.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/widgets/filter_bar.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';

/// The filters of the breeding pairs overview.
class BreedingPairFilterBar extends StatelessWidget {
  /// Creates the bar; [visibleCount] counts the pairs a filter leaves.
  const BreedingPairFilterBar({required this.visibleCount, super.key});

  /// How many pairs of the chosen year a filter leaves.
  final int Function(BreedingPairFilter filter) visibleCount;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BreedingPairsFilterCubit>();

    Future<void> open(
      BuildContext context,
      BreedingPairFilterDimension dimension,
    ) async {
      final applied = await openSheet<BreedingPairFilter?>(
        context,
        BreedingPairFilterDimensionSheet(
          dimension: dimension,
          initial: cubit.state,
          countFor: visibleCount,
        ),
        anchored: true,
      );
      if (applied != null && !cubit.isClosed) cubit.applyFilter(applied);
    }

    return FilterBar(
      bloc: cubit,
      onReset: cubit.resetFilter,
      resultLabel: (context) => context.tr.breeding_pairs.filter
          .show_results(Count: visibleCount(cubit.state)),
      entries: (context) {
        final filter = cubit.state;
        final resources =
            context.read<BirdBreederCubit>().state.birdBreederResources;
        final all = context.tr.common.filter.all;
        return [
          FilterEntry(
            label: context.tr.common.species,
            values: [
              for (final species in resources.species)
                if (filter.speciesIds.contains(species.id)) species.name ?? '-',
            ],
            inactiveValue: all,
            onOpen: (context) =>
                open(context, BreedingPairFilterDimension.species),
            onClear: () =>
                cubit.applyFilter(cubit.state.copyWith(speciesIds: const [])),
          ),
          FilterEntry(
            label: context.tr.common.color,
            values: [
              for (final color in resources.colors)
                if (filter.colorIds.contains(color.id)) color.name ?? '-',
            ],
            inactiveValue: all,
            onOpen: (context) =>
                open(context, BreedingPairFilterDimension.color),
            onClear: () =>
                cubit.applyFilter(cubit.state.copyWith(colorIds: const [])),
          ),
        ];
      },
    );
  }
}
