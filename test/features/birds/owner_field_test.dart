import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/keeping_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/purchase_and_sale/sale_section.dart';
import 'package:birdbreeder/features/birds/presentation/create/new_bird_form.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/services/authentication/i_authentication_service.dart';
import 'package:birdbreeder/services/authentication/local_authentication_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/cubits/currency_cubit/currency_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../export/seeded_resources.dart';

/// Who a bird belongs to, when it is entered and when it is edited.
void main() {
  final link = find.text(t.bird.owner.belongs_to_other);
  final hint = find.text(t.bird.owner.hidden_hint);
  late BirdCubit form;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    s1
      ..registerSingleton<SharedPreferences>(
        await SharedPreferences.getInstance(),
      )
      ..registerSingleton<IAuthenticationService>(LocalAuthenticationService());
    registerSeededResources(
      exportTestResources(
        broods: [
          Brood(
            id: 'brood',
            start: DateTime(2026, 3),
            end: null,
            notes: null,
            cage: null,
            breedingPair: 'pair',
          ),
        ],
        eggs: [
          for (final (id, number, ring) in [('a', 1, 'DE-1'), ('b', 2, null)])
            Egg(
              id: id,
              broodId: 'brood',
              number: number,
              laidAt: DateTime(2026, 3),
              hatchedAt: DateTime(2026, 3, 20),
              status: EggStatus.hatched,
              ringnumber: ring,
            ),
        ],
        contacts: [
          Contact.create().copyWith(id: 'me', lastName: 'Ich', isAppUser: true),
          Contact.create().copyWith(id: 'other', lastName: 'Nachbar'),
        ],
      ),
    );
  });
  tearDown(s1.reset);

  Future<void> pump(
    WidgetTester tester,
    Widget Function(Bird bird) body, {
    Bird? bird,
  }) async {
    tester.view
      ..physicalSize = const Size(800, 2400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    form = BirdCubit(s1<BirdBreederCubit>(), initialBird: bird);
    addTearDown(form.close);
    await tester.pumpWidget(
      TranslationProvider(
        child: MultiBlocProvider(
          providers: [
            BlocProvider.value(value: s1<BirdBreederCubit>()),
            BlocProvider.value(value: form),
            BlocProvider(create: (_) => CurrencyCubit()),
          ],
          child: MaterialApp(
            home: Scaffold(
              body: BlocBuilder<BirdCubit, BirdState>(
                builder: (context, state) => body(state.bird),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> pickOther(WidgetTester tester, String current) async {
    await tester.tap(find.text(current));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nachbar').last);
    await tester.pumpAndSettle();
  }

  for (final (name, origin) in [
    ('home-bred', t.bird.create.origin.own),
    ('bought', t.bird.create.origin.bought),
    ('other', t.bird.create.origin.other),
  ]) {
    testWidgets('a new $name bird is mine unless said otherwise',
        (tester) async {
      await pump(tester, (bird) => NewBirdForm(bird: bird));
      await tester.tap(find.text(origin));
      await tester.pumpAndSettle();
      expect(form.state.bird.ownerId, 'me');
      expect(find.text('Ich'), findsNothing);
      expect(form.homeBred, origin == t.bird.create.origin.own);

      await tester.tap(link);
      await tester.pumpAndSettle();
      expect(find.text(t.common.owner), findsOneWidget);
      expect(hint, findsNothing);

      await pickOther(tester, 'Ich');
      expect(form.state.bird.ownerId, 'other');
      expect(hint, findsOneWidget);
    });
  }

  testWidgets('the fields show only what the picked egg fills in',
      (tester) async {
    await pump(tester, (bird) => NewBirdForm(bird: bird));
    final ring = find.widgetWithText(TextField, 'DE-1');
    Future<void> tap(String text) async {
      await tester.tap(find.text(text));
      await tester.pumpAndSettle();
    }

    await tap(t.home.hatches.egg(Number: 1));
    expect(ring, findsOneWidget);
    await tap(t.home.hatches.egg(Number: 2));
    expect(ring, findsNothing);

    await tap(t.home.hatches.egg(Number: 1));
    await tap(t.bird.create.pick_parents);
    expect(ring, findsOneWidget);
    await tap(t.bird.create.origin.bought);
    expect(ring, findsNothing);
    expect(form.state.bird.broodId, isNull);
  });

  testWidgets('the owner can be changed when editing', (tester) async {
    await pump(
      tester,
      (bird) => SingleChildScrollView(child: KeepingSection(bird)),
      bird: const Bird(id: 'b', ownerId: 'me'),
    );
    if (find.text('Ich').evaluate().isEmpty) {
      await tester.tap(find.text(t.bird.sections.keeping.title));
      await tester.pumpAndSettle();
    }
    expect(link, findsNothing);
    expect(find.text(t.common.owner), findsOneWidget);
    await pickOther(tester, 'Ich');
    expect(form.state.bird.ownerId, 'other');
    expect(hint, findsOneWidget);
  });

  testWidgets('clearing the buyer keeps the owner', (tester) async {
    await pump(
      tester,
      (bird) => SingleChildScrollView(child: SaleSection(bird)),
      bird: const Bird(
        id: 'b',
        ownerId: 'me',
        soldToId: 'other',
        saleStatus: SaleStatus.sold,
      ),
    );
    if (find.text('Nachbar').evaluate().isEmpty) {
      await tester.tap(find.text(t.bird.sections.sale.title));
      await tester.pumpAndSettle();
    }
    final field = find.ancestor(
      of: find.text('Nachbar'),
      matching: find.byType(InputDecorator),
    );
    await tester.tap(
      find.descendant(of: field, matching: find.byType(IconButton)),
    );
    await tester.pumpAndSettle();
    expect(form.state.bird.soldToId, isNull);
    expect(form.state.bird.ownerId, 'me');
  });
}
