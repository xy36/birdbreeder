import 'package:birdbreeder/features/dashboard/dashboard_page.dart';
import 'package:birdbreeder/features/dashboard/widgets/year_columns.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/cubits/currency_cubit/currency_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../export/seeded_resources.dart';

void main() {
  final year = DateTime.now().year;

  setUpAll(
    () => registerSeededResources(
      exportTestResources(
        birds: [
          Bird(id: 'a', hatchedAt: DateTime(year - 1, 5)),
          Bird(id: 'b', boughtAt: DateTime(year, 2)),
        ],
        financeCategories: const [
          FinanceCategory(
            id: 'food',
            name: 'Futter',
            color: 'ffff0000',
            kind: FinanceCategoryKind.expense,
          ),
        ],
        finances: [
          Finance(
            id: 'f',
            categoryId: 'food',
            amount: 80,
            title: 'Futter',
            date: DateTime(year, 1, 10),
          ),
        ],
      ),
    ),
  );
  tearDownAll(s1.reset);

  testWidgets('shows breeding, stock and finances by year', (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 2000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      TranslationProvider(
        child: MultiBlocProvider(
          providers: [
            BlocProvider.value(value: s1<BirdBreederCubit>()),
            BlocProvider(create: (_) => CurrencyCubit()),
          ],
          child: const MaterialApp(home: DashboardPage()),
        ),
      ),
    );
    await tester.pump();

    final tr = t.dashboard;
    expect(find.text(tr.breeding), findsOneWidget);
    expect(find.text(tr.stock), findsOneWidget);
    expect(find.text(tr.money), findsOneWidget);
    expect(find.byType(YearColumns), findsNWidgets(3));
    expect(find.text(tr.no_rows), findsOneWidget);
    final balance = find.byWidgetPredicate(
      (widget) =>
          widget is Semantics &&
          (widget.properties.label ?? '').startsWith('$year: ') &&
          widget.properties.label!.contains('80'),
    );
    expect(balance, findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
