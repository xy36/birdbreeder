import 'package:birdbreeder/features/breedings/planner/breeding_planner_page.dart';
import 'package:birdbreeder/features/breedings/planner/cubit/breeding_planner_cubit.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../export/seeded_resources.dart';

const _grandfather = Bird(id: 'g', ringNumber: 'DE-01', sex: Sex.male);
const _brother = Bird(
  id: 'b',
  ringNumber: 'DE-02',
  sex: Sex.male,
  fatherId: 'g',
);
const _sister = Bird(
  id: 's',
  ringNumber: 'DE-03',
  sex: Sex.female,
  fatherId: 'g',
);
const _stranger = Bird(id: 'x', ringNumber: 'DE-04', sex: Sex.female);
const _unknown = Bird(id: 'u', ringNumber: 'DE-05');

void main() {
  group('BreedingPlannerCubit', () {
    test('tapping a male and a female plans a pair and moves on', () {
      final cubit = BreedingPlannerCubit()
        ..place(_brother)
        ..place(_sister);

      expect(cubit.state.drafts, const [
        PlannedPair(maleId: 'b', femaleId: 's'),
        PlannedPair(),
      ]);
      expect(cubit.state.focused, 1);
    });

    test('a bird of unknown sex is ignored', () {
      final cubit = BreedingPlannerCubit()..place(_unknown);

      expect(cubit.state.drafts, const [PlannedPair()]);
    });

    test('placing into a draft replaces the bird of the same sex', () {
      final cubit = BreedingPlannerCubit()
        ..place(_brother)
        ..place(_sister)
        ..place(_stranger, index: 0);

      expect(cubit.state.drafts.first.femaleId, 'x');
    });

    test('clearing and removing keep one empty draft at the end', () {
      final cubit = BreedingPlannerCubit()
        ..place(_brother)
        ..place(_sister)
        ..clearSlot(0, Sex.male);

      expect(cubit.state.drafts, const [
        PlannedPair(femaleId: 's'),
        PlannedPair(),
      ]);
      expect(cubit.state.focused, 0);

      cubit.remove(0);
      expect(cubit.state.drafts, const [PlannedPair()]);
    });
  });

  group('board', () {
    setUpAll(
      () => registerSeededResources(
        exportTestResources(
          birds: const [_grandfather, _brother, _sister, _stranger],
        ),
      ),
    );
    tearDownAll(s1.reset);

    testWidgets('shows the inbreeding of a planned pair at once',
        (tester) async {
      tester.view
        ..physicalSize = const Size(1400, 900)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        TranslationProvider(
          child: BlocProvider.value(
            value: s1<BirdBreederCubit>(),
            child: const MaterialApp(home: BreedingPlannerPage()),
          ),
        ),
      );

      await tester.tap(find.text('DE-02', findRichText: true).first);
      await tester.pump();
      // Half-siblings: each female shows her coefficient against the male.
      expect(find.text('12.5 %'), findsOneWidget);
      expect(find.text('0 %'), findsOneWidget);

      await tester.tap(find.text('DE-03', findRichText: true).first);
      await tester.pump();
      expect(find.textContaining('12.5 % ·'), findsOneWidget);
      expect(find.text(t.breeding_planner.create), findsOneWidget);
    });
  });
}
