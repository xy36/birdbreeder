import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/ressourcen_center/cages/cubit/cages_filter_cubit.dart';
import 'package:birdbreeder/features/ressourcen_center/cages/cubit/cages_filter_state.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/filter_bar.dart';
import 'package:birdbreeder/shared/widgets/filter_choice_sheet.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';

/// The filters of the cages list.
class CageFilterBar extends StatelessWidget {
  /// Creates the bar; [countFor] counts the cages a filter leaves.
  const CageFilterBar({required this.countFor, super.key});

  /// How many cages a filter leaves.
  final int Function(CagesFilterState filter) countFor;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CagesFilterCubit>();
    String results(BuildContext context, CagesFilterState filter) =>
        context.tr.cages.filters.show_results(Count: countFor(filter));

    return FilterBar(
      bloc: cubit,
      onReset: cubit.reset,
      resultLabel: (context) => results(context, cubit.state),
      entries: (context) => [
        FilterEntry(
          label: context.tr.finances.kind.name,
          values: [
            for (final type in CageType.values)
              if (cubit.state.types.contains(type))
                type.getDisplayName(context),
          ],
          inactiveValue: context.tr.common.filter.all,
          onOpen: (context) async {
            final chosen = await openSheet<Set<CageType>>(
              context,
              FilterChoiceSheet<CageType>(
                title: context.tr.finances.kind.name,
                options: [
                  for (final type in CageType.values)
                    FilterOption(
                      value: type,
                      label: type.getDisplayName(context),
                      leading: Icon(_typeIcon(type), size: 20),
                    ),
                ],
                initial: cubit.state.types,
                resultLabel: (chosen) => results(
                  context,
                  cubit.state.copyWith(types: chosen.toList()),
                ),
              ),
              anchored: true,
            );
            if (chosen != null && !cubit.isClosed) {
              cubit.setTypes(chosen.toList());
            }
          },
          onClear: () => cubit.setTypes(const []),
        ),
        FilterEntry(
          label: context.tr.cages.occupancy,
          values: [
            for (final use in CageUse.values)
              if (cubit.state.uses.contains(use)) _useName(context, use),
          ],
          inactiveValue: context.tr.common.filter.all,
          onOpen: (context) async {
            final chosen = await openSheet<Set<CageUse>>(
              context,
              FilterChoiceSheet<CageUse>(
                title: context.tr.cages.occupancy,
                options: [
                  for (final use in CageUse.values)
                    FilterOption(value: use, label: _useName(context, use)),
                ],
                initial: cubit.state.uses,
                resultLabel: (chosen) => results(
                  context,
                  cubit.state.copyWith(uses: chosen.toList()),
                ),
              ),
              anchored: true,
            );
            if (chosen != null && !cubit.isClosed) {
              cubit.setUses(chosen.toList());
            }
          },
          onClear: () => cubit.setUses(const []),
        ),
      ],
    );
  }

  static IconData _typeIcon(CageType type) => switch (type) {
        CageType.aviary => AppIcons.cageAviary,
        CageType.breedingBox => AppIcons.cageBreedingBox,
        CageType.quarantine => AppIcons.cageQuarantine,
      };

  static String _useName(BuildContext context, CageUse use) => switch (use) {
        CageUse.empty => context.tr.cages.filters.empty,
        CageUse.occupied => context.tr.cages.filters.occupied,
        CageUse.breeding => context.tr.cages.filters.breeding,
      };
}
