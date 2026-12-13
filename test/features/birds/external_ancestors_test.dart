import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/cubit/birds_filter_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/bird_row.dart';
import 'package:birdbreeder/features/home/domain/home_summary.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/currency_cubit/currency_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../export/seeded_resources.dart';

/// Ancestors imported with a bird passport have no owner, like birds saved
/// before owners existed, but must not count as the user's own.
const _mine = Bird(id: 'mine', ownerId: 'me', ringNumber: 'DE-1');
const _ancestor = Bird(
  id: 'ancestor',
  ringNumber: 'DE-2',
  isExternal: true,
  originBreeder: 'Erika Muster',
);

void main() {
  group('bird list filter', () {
    late BirdsFilterCubit cubit;

    setUp(
      () => cubit = BirdsFilterCubit(
        currentUserContactId: 'me',
        resolveSpecies: (_) => null,
      ),
    );
    tearDown(() => cubit.close());

    test('hides external ancestors by default', () {
      expect(cubit.filterBirds([_mine, _ancestor]), [_mine]);
    });

    test('shows them when asked', () {
      final shown = cubit.filterBirdsWith(
        cubit.defaultFilter.copyWith(showExternal: true),
        [_mine, _ancestor],
      );
      expect(shown, [_mine, _ancestor]);
    });

    test('an explicit filter without the flag still hides them', () {
      final result = cubit.filterBirdsWith(
        const BirdFilter(saleStatus: []),
        [_mine, _ancestor],
      );
      expect(result, [_mine]);
    });
  });

  test('the home screen does not count external ancestors', () {
    final summary = HomeSummary.from(
      exportTestResources(birds: const [_mine, _ancestor]),
      appUserId: 'me',
      now: DateTime(2026, 12, 13),
    );
    expect(summary.birdsInStock, 1);
  });

  group('with resources', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      registerSeededResources(
        exportTestResources(
          birds: const [_mine, _ancestor],
          contacts: [
            Contact.create().copyWith(id: 'me', isAppUser: true),
          ],
        ),
      );
    });
    tearDown(s1.reset);

    test('an external ancestor is never an own, active bird', () {
      expect(_mine.isOwnAndAlive, isTrue);
      expect(
        _ancestor.copyWith(ownerId: 'me').isOwnAndAlive,
        isFalse,
      );
    });

    Future<void> pumpRow(WidgetTester tester, Bird bird) => tester.pumpWidget(
          TranslationProvider(
            child: BlocProvider(
              create: (_) => CurrencyCubit(),
              child: MaterialApp(
                home: Scaffold(body: BirdRow(bird: bird, isLast: true)),
              ),
            ),
          ),
        );

    testWidgets('the list row marks an external ancestor', (tester) async {
      await pumpRow(tester, _ancestor);
      expect(find.byIcon(AppIcons.birdExternal), findsOneWidget);
    });

    testWidgets('an own bird carries no marker', (tester) async {
      await pumpRow(tester, _mine);
      expect(find.byIcon(AppIcons.birdExternal), findsNothing);
    });
  });
}
