import 'package:birdbreeder/features/birds/presentation/birds_overview/cubit/birds_filter_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/bird_filter_bar.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/birds_roster_summary.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../export/seeded_resources.dart';

final _birds = [
  const Bird(id: '1', ownerId: 'me', speciesId: 'c', sex: Sex.male),
  const Bird(id: '2', ownerId: 'me', speciesId: 'c', sex: Sex.female),
  const Bird(id: '3', ownerId: 'me', speciesId: 'b', sex: Sex.male),
  Bird(id: 'dead', ownerId: 'me', diedAt: DateTime(2026)),
  const Bird(id: 'other', ownerId: 'you'),
];

/// What the bird list's filter bar shows, and what taking a filter back
/// keeps (issue #251).
void main() {
  late BirdsFilterCubit cubit;

  setUp(() {
    registerSeededResources(
      exportTestResources(
        birds: _birds,
        species: [
          Species.create(name: 'Kanarienvogel').copyWith(id: 'c'),
          Species.create(name: 'Wellensittich').copyWith(id: 'b'),
        ],
        colors: [BirdColor.create(name: 'Gelb').copyWith(id: 'y')],
      ),
    );
    cubit = BirdsFilterCubit(currentUserContactId: 'me');
  });
  tearDown(() async {
    await cubit.close();
    await s1.reset();
  });

  group('the filter', () {
    test('ignores the sorting and keeps it when reset', () {
      cubit.setSort(BirdSort.ring, true);
      expect(cubit.isFiltered, isFalse);

      cubit
        ..applyFilter(cubit.state.copyWith(sexes: [Sex.male]))
        ..resetFilter();
      expect(cubit.isFiltered, isFalse);
      expect(cubit.state.sort, BirdSort.ring);
      expect(cubit.state.sortAscending, isTrue);
    });

    test('does not mind the order values were chosen in', () {
      cubit.applyFilter(
        cubit.state.copyWith(
          saleStatus: cubit.state.saleStatus.reversed.toList(),
        ),
      );
      expect(cubit.isFiltered, isFalse);
    });

    test('takes back one dimension alone', () {
      cubit
        ..applyFilter(
          cubit.state.copyWith(sexes: [Sex.male], speciesIds: ['c']),
        )
        ..clear(BirdFilterDimension.sex);
      expect(cubit.state.sexes, isEmpty);
      expect(cubit.state.speciesIds, ['c']);
    });

    test('never shows more birds than it counts without it', () {
      expect(cubit.unfilteredCount(_birds), 3);
      cubit.applyFilter(cubit.state.copyWith(showDeceased: true));
      expect(cubit.filterBirds(_birds), hasLength(4));
      expect(cubit.unfilteredCount(_birds), 4);
    });
  });

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(360, 800),
    double textScale = 1,
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      TranslationProvider(
        child: MultiBlocProvider(
          providers: [
            BlocProvider.value(value: s1<BirdBreederCubit>()),
            BlocProvider.value(value: cubit),
          ],
          child: MaterialApp(
            home: Scaffold(
              body: BlocBuilder<BirdsFilterCubit, BirdFilter>(
                builder: (_, __) => Column(
                  children: [
                    const BirdFilterBar(),
                    BirdsRosterSummary(
                      total: cubit.filterBirds(_birds).length,
                      cageCount: 1,
                      forSale: 0,
                      unfilteredTotal: cubit.isFiltered
                          ? cubit.unfilteredCount(_birds)
                          : null,
                      onResetFilter: cubit.resetFilter,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  void filterByColorAndSex() => cubit.applyFilter(
        cubit.state.copyWith(sexes: [Sex.male], speciesIds: ['c', 'b']),
      );

  for (final scale in [1.0, 2.0]) {
    testWidgets('fits a small phone at text size $scale', (tester) async {
      await pump(tester, textScale: scale);
      filterByColorAndSex();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      final reset = tester.getRect(find.text(t.common.reset));
      expect(reset.left, greaterThan(0));
      expect(reset.right, lessThanOrEqualTo(360));
    });
  }

  testWidgets('shows values first, and the cross removes just that one',
      (tester) async {
    await pump(tester);
    cubit.applyFilter(cubit.state.copyWith(colorIds: ['y']));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text('Gelb')).dx,
      lessThan(tester.getTopLeft(find.text(t.common.species)).dx),
    );
    expect(
      find.text(t.birds.overview.filtered_of(Total: 3)),
      findsOneWidget,
    );

    filterByColorAndSex();
    await tester.pumpAndSettle();
    expect(find.text('Kanarienvogel +1'), findsOneWidget);
    await tester.tap(
      find.byTooltip(t.common.filter.remove(Name: t.common.species)),
    );
    await tester.pumpAndSettle();
    expect(cubit.state.speciesIds, isEmpty);
    expect(cubit.state.sexes, [Sex.male]);

    await tester.tap(find.text(t.common.reset));
    await tester.pumpAndSettle();
    expect(cubit.isFiltered, isFalse);
    expect(find.text(t.common.reset), findsNothing);
  });

  testWidgets('says so when the birds of all owners are shown', (tester) async {
    await pump(tester);
    cubit.applyFilter(cubit.state.copyWith(ownerIds: const []));
    await tester.pumpAndSettle();
    expect(
      find.text('${t.common.owner}: ${t.common.filter.all}'),
      findsOneWidget,
    );
  });

  testWidgets('the overview follows the filter while it is open',
      (tester) async {
    await pump(tester);
    filterByColorAndSex();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.common.filter.active(Count: 2)));
    await tester.pumpAndSettle();
    expect(find.text('Kanarienvogel, Wellensittich'), findsOneWidget);
    expect(find.text(t.birds.filter.my_birds), findsOneWidget);
    expect(find.text(t.birds.filter.show_results(Count: 2)), findsOneWidget);

    await tester.tap(
      find.byTooltip(t.common.filter.remove(Name: t.common.sex.name)).last,
    );
    await tester.pumpAndSettle();
    expect(find.text(t.birds.filter.show_results(Count: 3)), findsOneWidget);

    await tester.tap(find.text(t.birds.filter.show_results(Count: 3)));
    await tester.pumpAndSettle();
    expect(find.text(t.common.filter.title), findsNothing);
  });

  testWidgets('screen readers hear the filter and its value', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);
    filterByColorAndSex();
    await tester.pumpAndSettle();
    expect(
      find.bySemanticsLabel(
        '${t.common.species}: Kanarienvogel, Wellensittich',
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });
}
