import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/breedings/breeding_pairs/cubit/breeding_pairs_filter_cubit.dart';
import 'package:birdbreeder/models/breeding/breeding_pair_filter.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/widgets/filter_bar.dart';
import 'package:birdbreeder/shared/widgets/filter_choice_sheet.dart';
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
      BuildContext context, {
      required String title,
      required List<FilterOption<String>> options,
      required List<String> initial,
      required BreedingPairFilter Function(List<String> ids) filterWith,
    }) async {
      final chosen = await openSheet<Set<String>>(
        context,
        FilterChoiceSheet<String>(
          title: title,
          options: options,
          initial: initial,
          resultLabel: (chosen) => context.tr.breeding_pairs.filter
              .show_results(Count: visibleCount(filterWith(chosen.toList()))),
        ),
        anchored: true,
      );
      if (chosen != null && !cubit.isClosed) {
        cubit.applyFilter(filterWith(chosen.toList()));
      }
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
            onOpen: (context) => open(
              context,
              title: context.tr.common.species,
              options: [
                for (final species in resources.species)
                  FilterOption(value: species.id, label: species.name ?? '-'),
              ],
              initial: cubit.state.speciesIds,
              filterWith: (ids) => cubit.state.copyWith(speciesIds: ids),
            ),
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
            onOpen: (context) => open(
              context,
              title: context.tr.common.color,
              options: [
                for (final color in resources.colors)
                  FilterOption(
                    value: color.id,
                    label: color.name ?? '-',
                    leading: switch (_parseHex(color.hex)) {
                      final parsed? => FilterColorDot(parsed),
                      null => null,
                    },
                  ),
              ],
              initial: cubit.state.colorIds,
              filterWith: (ids) => cubit.state.copyWith(colorIds: ids),
            ),
            onClear: () =>
                cubit.applyFilter(cubit.state.copyWith(colorIds: const [])),
          ),
        ];
      },
    );
  }

  static Color? _parseHex(String? hex) {
    final digits = hex?.replaceAll('#', '').trim() ?? '';
    final value = int.tryParse(
      digits.length == 6 ? 'ff$digits' : digits,
      radix: 16,
    );
    return value == null ? null : Color(value);
  }
}
