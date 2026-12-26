import 'package:birdbreeder/features/birds/domain/bird_profile_facts.dart';
import 'package:birdbreeder/features/birds/presentation/profile/bird_offspring_list.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../export/seeded_resources.dart';

void main() {
  setUp(() => registerSeededResources(exportTestResources()));
  tearDown(s1.reset);

  List<Bird> birds(int count) => [
        for (var i = 1; i <= count; i++)
          Bird(id: '$i', ringNumber: 'DE-$i', bornAt: DateTime(2023)),
      ];

  Future<List<Bird>> pump(WidgetTester tester, List<Bird> offspring) async {
    final opened = <Bird>[];
    await tester.pumpWidget(
      TranslationProvider(
        child: BlocProvider.value(
          value: s1<BirdBreederCubit>(),
          child: MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: BirdOffspringList(
                  offspring: offspring,
                  onOpen: opened.add,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return opened;
  }

  final tr = t.bird.profile;

  testWidgets('shows five and the rest on request', (tester) async {
    final opened = await pump(tester, birds(11));
    expect(find.text('DE-5'), findsOneWidget);
    expect(find.text('DE-6'), findsNothing);
    expect(find.text('2023'), findsNWidgets(5));

    await tester.tap(find.text(tr.offspring_show_all(Count: 11)));
    await tester.pumpAndSettle();
    await tester.tap(find.text('DE-11'));
    expect(opened.single.id, '11');

    await tester.ensureVisible(find.text(tr.offspring_show_less));
    await tester.tap(find.text(tr.offspring_show_less));
    await tester.pumpAndSettle();
    expect(find.text('DE-6'), findsNothing);
  });

  testWidgets('does not hide a single bird', (tester) async {
    await pump(tester, birds(6));
    expect(find.text('DE-6'), findsOneWidget);
    expect(find.byType(TextButton), findsNothing);
  });

  test('the youngest come first, undated birds last', () {
    const father = Bird(id: 'f');
    Bird child(String ring, int? year) => Bird(
          id: ring,
          ringNumber: ring,
          fatherId: 'f',
          bornAt: year == null ? null : DateTime(year),
        );
    final facts = BirdProfileFacts.of(
      father,
      exportTestResources(
        birds: [
          father,
          child('x', null),
          child('a', 2021),
          child('c', 2023),
          child('b', 2023),
        ],
      ),
      now: DateTime(2026),
    );
    expect(facts.children.map((b) => b.id), ['b', 'c', 'a', 'x']);
  });
}
