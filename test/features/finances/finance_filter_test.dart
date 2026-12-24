import 'package:birdbreeder/features/finances/cubit/finances_filter_cubit.dart';
import 'package:birdbreeder/features/finances/widgets/finance_filter_bar.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

final FinanceCategory _feed = FinanceCategory.create(
  name: 'Futter',
  color: '#808080',
  kind: FinanceCategoryKind.expense,
).copyWith(id: 'feed');
final FinanceCategory _sales = FinanceCategory.create(
  name: 'Verkauf',
  color: '#808080',
  kind: FinanceCategoryKind.income,
).copyWith(id: 'sales');
final List<FinanceCategory> _categories = [_feed, _sales];

/// Kinds and categories of the bookings must never contradict each other,
/// which would leave an empty list.
void main() {
  late FinancesFilterCubit cubit;

  setUp(() => cubit = FinancesFilterCubit());
  tearDown(() => cubit.close());

  test('choosing a kind drops categories of the other', () {
    cubit
      ..toggleCategory(_feed)
      ..toggleCategory(_sales)
      ..applyFilter(cubit.withKinds({FinanceCategoryKind.income}, _categories));
    expect(cubit.state.categoryIds, ['sales']);
  });

  test('choosing a category of a hidden kind shows all kinds', () {
    cubit
      ..applyFilter(cubit.withKinds({FinanceCategoryKind.income}, _categories))
      ..toggleCategory(_feed);
    expect(cubit.state.kinds, isEmpty);
    cubit.toggleCategory(_feed);
    expect(cubit.isFiltered, isFalse);
  });

  test('all kinds together are no filter', () {
    cubit.applyFilter(
      cubit.withKinds(FinanceCategoryKind.values.toSet(), _categories),
    );
    expect(cubit.isFiltered, isFalse);
  });

  testWidgets('the category list follows the chosen kind', (tester) async {
    tester.view
      ..physicalSize = const Size(360, 800)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      TranslationProvider(
        child: BlocProvider.value(
          value: cubit,
          child: MaterialApp(
            home: Scaffold(
              body: FinanceFilterBar(
                inPeriod: const [],
                categories: _categories,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text(t.finances.kind.name));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.finances.kind.income));
    await tester.tap(find.text(t.finances.view.show_results(Count: 0)));
    await tester.pumpAndSettle();
    expect(cubit.state.kinds, [FinanceCategoryKind.income]);
    expect(find.text(t.finances.kind.income), findsOneWidget);

    await tester.tap(find.text(t.finances.categories.category));
    await tester.pumpAndSettle();
    expect(find.text('Verkauf'), findsOneWidget);
    expect(find.text('Futter'), findsNothing);
  });
}
