import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/finances/cubit/finances_filter_cubit.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:birdbreeder/models/finance/finance_filter.dart';
import 'package:birdbreeder/shared/widgets/filter_bar.dart';
import 'package:birdbreeder/shared/widgets/filter_choice_sheet.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';
import 'package:birdbreeder/theme/app_colors.dart';

/// The filters of the bookings list.
class FinanceFilterBar extends StatelessWidget {
  /// Creates the bar for the bookings [inPeriod].
  const FinanceFilterBar({
    required this.inPeriod,
    required this.categories,
    super.key,
  });

  /// All bookings of the chosen period.
  final List<Finance> inPeriod;

  /// All categories there are.
  final List<FinanceCategory> categories;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FinancesFilterCubit>();
    String results(BuildContext context, FinanceFilter filter) =>
        context.tr.finances.view.show_results(
          Count: cubit.filterFinancesWith(filter, inPeriod).length,
        );

    return FilterBar(
      bloc: cubit,
      onReset: cubit.clearFilter,
      resultLabel: (context) => results(context, cubit.state),
      entries: (context) => [
        FilterEntry(
          label: context.tr.finances.kind.name,
          values: [
            for (final kind in FinanceCategoryKind.values)
              if (cubit.state.kinds.contains(kind)) _kindName(context, kind),
          ],
          inactiveValue: context.tr.common.filter.all,
          onOpen: (context) async {
            final chosen = await openSheet<Set<FinanceCategoryKind>>(
              context,
              FilterChoiceSheet<FinanceCategoryKind>(
                title: context.tr.finances.kind.name,
                options: [
                  for (final kind in FinanceCategoryKind.values)
                    FilterOption(
                      value: kind,
                      label: _kindName(context, kind),
                      leading: FilterColorDot(_kindColor(context, kind)),
                    ),
                ],
                initial: cubit.state.kinds,
                resultLabel: (chosen) =>
                    results(context, cubit.withKinds(chosen, categories)),
              ),
              anchored: true,
            );
            if (chosen != null && !cubit.isClosed) {
              cubit.applyFilter(cubit.withKinds(chosen, categories));
            }
          },
          onClear: () =>
              cubit.applyFilter(cubit.state.copyWith(kinds: const [])),
        ),
        FilterEntry(
          label: context.tr.finances.categories.category,
          values: [
            for (final category in _sorted(categories))
              if (cubit.state.categoryIds.contains(category.id)) category.name,
          ],
          inactiveValue: context.tr.common.filter.all,
          onOpen: (context) async {
            final kinds = cubit.state.kinds;
            final chosen = await openSheet<Set<String>>(
              context,
              FilterChoiceSheet<String>(
                title: context.tr.finances.categories.category,
                options: [
                  for (final category in _sorted(categories))
                    if (kinds.isEmpty || kinds.contains(category.kind))
                      FilterOption(
                        value: category.id,
                        label: category.name,
                        leading:
                            FilterColorDot(_kindColor(context, category.kind)),
                      ),
                ],
                initial: cubit.state.categoryIds,
                resultLabel: (chosen) => results(
                  context,
                  cubit.state.copyWith(categoryIds: chosen.toList()),
                ),
              ),
              anchored: true,
            );
            if (chosen != null && !cubit.isClosed) {
              cubit.applyFilter(
                cubit.state.copyWith(categoryIds: chosen.toList()),
              );
            }
          },
          onClear: () =>
              cubit.applyFilter(cubit.state.copyWith(categoryIds: const [])),
        ),
      ],
    );
  }

  static List<FinanceCategory> _sorted(List<FinanceCategory> categories) =>
      [...categories]..sort((a, b) {
          final byKind = a.kind.index.compareTo(b.kind.index);
          return byKind != 0
              ? byKind
              : a.name.toLowerCase().compareTo(b.name.toLowerCase());
        });

  static String _kindName(BuildContext context, FinanceCategoryKind kind) =>
      switch (kind) {
        FinanceCategoryKind.income => context.tr.finances.kind.income,
        FinanceCategoryKind.expense => context.tr.finances.kind.expense,
      };

  static Color _kindColor(BuildContext context, FinanceCategoryKind kind) =>
      switch (kind) {
        FinanceCategoryKind.income => context.appColors.income,
        FinanceCategoryKind.expense => context.appColors.expense,
      };
}
