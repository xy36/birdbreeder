import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/bird_selection_bar.dart';
import 'package:birdbreeder/features/birds/presentation/compare/bird_compare_page.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../export/seeded_resources.dart';

const _father = Bird(id: 'f', ringNumber: 'DE-1', sex: Sex.male);
const _a = Bird(id: 'a', ringNumber: 'DE-2', fatherId: 'f', notes: 'ruhig');
const _b = Bird(id: 'b', ringNumber: 'DE-3', fatherId: 'f', notes: 'scheu');

Widget _app(Widget child) => TranslationProvider(
      child: BlocProvider.value(
        value: s1<BirdBreederCubit>(),
        child: MaterialApp(home: Scaffold(body: child)),
      ),
    );

void main() {
  setUp(
    () => registerSeededResources(
      exportTestResources(birds: const [_father, _a, _b]),
    ),
  );
  tearDown(s1.reset);

  testWidgets('shows the birds side by side and marks differing rows',
      (tester) async {
    tester.view
      ..physicalSize = const Size(1200, 1600)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(const BirdComparePage(birdIds: ['a', 'b'])),
    );

    expect(find.text('DE-2'), findsOneWidget);
    expect(find.text('DE-3'), findsOneWidget);
    expect(find.text('DE-1'), findsNWidgets(2));
    expect(find.text('ruhig'), findsOneWidget);

    final rows = BirdComparePage.rows(
      tester.element(find.byType(BirdComparePage)),
      const [_a, _b],
    );
    final differing = {
      for (final row in rows)
        if (row.values.toSet().length > 1) row.label,
    };
    expect(differing, {t.common.notes});
  });

  testWidgets('offers the comparison for two to six birds', (tester) async {
    Future<void> pump(int count) => tester.pumpWidget(
          _app(
            BirdSelectionBar(
              birds: [
                for (var i = 0; i < count; i++) Bird(id: '$i'),
              ],
              onExport: () {},
              onClear: () {},
            ),
          ),
        );
    tester.view
      ..physicalSize = const Size(1400, 400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pump(1);
    expect(find.text(t.birds.selection.compare), findsNothing);
    await pump(2);
    expect(find.text(t.birds.selection.compare), findsOneWidget);
    await pump(BirdSelectionBar.maxCompared + 1);
    expect(find.text(t.birds.selection.compare), findsNothing);
  });
}
