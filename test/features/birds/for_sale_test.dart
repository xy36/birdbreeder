import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/bird_cage_group.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/currency_cubit/currency_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../export/seeded_resources.dart';

/// A bird can be for sale without an asking price; the home screen counts
/// it, so the list has to as well.
const _birds = [
  Bird(
    id: 'priced',
    ringNumber: 'DE-1',
    saleStatus: SaleStatus.listed,
    askingPrice: 45,
  ),
  Bird(id: 'unpriced', ringNumber: 'DE-2', saleStatus: SaleStatus.listed),
  Bird(id: 'kept', ringNumber: 'DE-3'),
];

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    registerSeededResources(exportTestResources(birds: _birds));
  });
  tearDown(s1.reset);

  testWidgets('a bird for sale without a price is counted and marked',
      (tester) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: BlocProvider(
          create: (_) => CurrencyCubit(),
          child: const MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: BirdCageGroup(cage: null, cageName: '1', birds: _birds),
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.textContaining('45'), findsOneWidget);
    expect(find.text(t.common.is_for_sale), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
  });
}
