import 'package:birdbreeder/features/dashboard/domain/yearly_report.dart';
import 'package:birdbreeder/features/foreign_birds/cubit/foreign_birds_cubit.dart';
import 'package:birdbreeder/features/foreign_birds/foreign_birds.dart';
import 'package:birdbreeder/features/foreign_birds/foreign_birds_offers.dart';
import 'package:birdbreeder/features/foreign_birds/foreign_birds_page.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../fixtures/test_repositories.dart';

/// Birds of other owners, taken over as sold, over a real database.
void main() {
  final tr = t.foreign_birds;
  late local_db.AppDatabase db;
  late BirdBreederCubit records;
  late String me;
  late String neighbour;

  BirdBreederResources resources() => records.state.birdBreederResources;
  Bird bird(String ring) =>
      records.birds.firstWhere((b) => b.ringNumber == ring);
  ForeignBirds foreign() => ForeignBirds.from(resources());
  List<String?> rings(List<Bird> birds) =>
      [for (final bird in birds) bird.ringNumber];

  Future<void> prepare() async {
    SharedPreferences.setMockInitialValues({});
    s1.registerSingleton<SharedPreferences>(
      await SharedPreferences.getInstance(),
    );
    db = local_db.AppDatabase.forTesting(NativeDatabase.memory());
    final repositories = TestRepositories(db);
    records = BirdBreederCubit(
      repositories.pairs,
      repositories.birds,
      repositories.contacts,
      repositories.colors,
      repositories.cages,
      repositories.species,
      repositories.broods,
      repositories.eggs,
      repositories.finances,
      repositories.financeCategories,
      repositories.images,
      repositories.health,
    );
    s1.registerSingleton<BirdBreederCubit>(records);
    Future<String> contact(String name, {bool isMe = false}) async =>
        (await repositories.contacts.create(
          Contact.create().copyWith(lastName: name, isAppUser: isMe),
        ))
            .asValue!
            .value
            .id;
    me = await contact('Ich', isMe: true);
    neighbour = await contact('Nachbar');
    Future<String> add(String ring, Bird Function(Bird) change) async =>
        (await repositories.birds
                .create(change(Bird.create().copyWith(ringNumber: ring))))
            .asValue!
            .value
            .id;
    final theirs = await add(
      'BRED',
      (b) => b.copyWith(
        ownerId: neighbour,
        breederId: me,
        cageId: 'cage',
        hatchedAt: DateTime(2023, 5),
      ),
    );
    await add(
      'STRANGER',
      (b) => b.copyWith(ownerId: neighbour, breederId: neighbour),
    );
    await add('UNKNOWN', (b) => b.copyWith(ownerId: neighbour));
    await add('CHILD', (b) => b.copyWith(ownerId: me, fatherId: theirs));
    await add('NO-OWNER', (b) => b);
    await add(
      'DEAD',
      (b) => b.copyWith(
        ownerId: neighbour,
        breederId: me,
        diedAt: DateTime(2024),
      ),
    );
    await add(
      'ANCESTOR',
      (b) => b.copyWith(ownerId: neighbour, isExternal: true),
    );
    await add(
      'SOLD',
      (b) => b.copyWith(
        ownerId: neighbour,
        saleStatus: SaleStatus.sold,
      ),
    );
    await add('GONE-CONTACT', (b) => b.copyWith(ownerId: 'deleted'));
    await records.initialLoad();
  }

  Future<void> cleanUp() async {
    await records.close();
    await db.close();
  }

  tearDown(s1.reset);

  test('offers living unsold birds and suggests those the user bred', () async {
    await prepare();
    addTearDown(cleanUp);
    expect(rings(foreign().bred), ['BRED']);
    expect(rings(foreign().others), ['STRANGER', 'UNKNOWN']);
    expect(
      ForeignBirds.from(resources(), onlyIds: {bird('UNKNOWN').id}).count,
      1,
    );
    final cubit = ForeignBirdsCubit(records, backup: () async {});
    addTearDown(cubit.close);
    expect(rings(cubit.chosen(foreign())), ['BRED']);
  });

  test('records the sale, keeps pedigrees and can be undone', () async {
    await prepare();
    addTearDown(cleanUp);
    var backups = 0;
    final cubit = ForeignBirdsCubit(records, backup: () async => backups++);
    addTearDown(cubit.close);
    final before = bird('BRED');

    await cubit.takeOver(cubit.chosen(foreign()));
    expect(backups, 1);
    expect(cubit.state.status, ForeignBirdsStatus.done);
    await records.reloadBirds();
    final sold = bird('BRED');
    expect(sold.saleStatus, SaleStatus.sold);
    expect(sold.soldToId, neighbour);
    expect(sold.ownerId, me);
    expect(sold.cageId, isNull);
    expect(sold.soldAt, isNull);
    expect(bird('CHILD').fatherId, sold.id);
    expect(bird('STRANGER').ownerId, neighbour);
    expect(bird('DEAD').saleStatus, SaleStatus.notForSale);

    await cubit.undo();
    await records.reloadBirds();
    final restored = bird('BRED');
    expect(restored.ownerId, before.ownerId);
    expect(restored.cageId, before.cageId);
    expect(restored.soldToId, isNull);
    expect(restored.saleStatus, SaleStatus.notForSale);
    expect(cubit.state.status, ForeignBirdsStatus.choosing);
  });

  test('changes nothing when the backup fails', () async {
    await prepare();
    addTearDown(cleanUp);
    final cubit =
        ForeignBirdsCubit(records, backup: () => throw Exception('full'));
    addTearDown(cubit.close);
    await cubit.takeOver(cubit.chosen(foreign()));
    expect(cubit.state.status, ForeignBirdsStatus.backupFailed);
    expect(bird('BRED').ownerId, neighbour);
  });

  test('a sale without a date counts in no year', () async {
    await prepare();
    addTearDown(cleanUp);
    final now = DateTime.now();
    final kept = YearlyReport.from(resources(), now: now).stock(now.year);
    await records.updateBirds([ForeignBirds.asSold(bird('BRED'), me: me)]);
    final report = YearlyReport.from(resources(), now: now);
    expect(report.stock(now.year).sold, kept.sold);
    expect(report.stock(now.year).stockAtEnd, kept.stockAtEnd);
    expect(report.stock(2023).bred, 1);
    expect(report.stock(2023).sold, 0);
  });

  Widget app(Widget body) => TranslationProvider(
        child: BlocProvider.value(
          value: records,
          child: MaterialApp(home: body),
        ),
      );

  testWidgets('choosing, confirming and undoing on the page', (tester) async {
    await tester.runAsync(prepare);
    final cubit = ForeignBirdsCubit(records, backup: () async {});
    await tester.pumpWidget(
      app(
        BlocProvider.value(value: cubit, child: const ForeignBirdsView()),
      ),
    );
    expect(find.text(tr.action(count: 1, Count: 1)), findsOneWidget);
    await tester.tap(find.textContaining('UNKNOWN'));
    await tester.pump();
    await tester.tap(find.text(tr.action(count: 2, Count: 2)));
    await tester.pumpAndSettle();
    expect(find.text(tr.confirm_title(count: 2, Count: 2)), findsOneWidget);

    Future<void> tapAndWrite(String label) async {
      await tester.tap(find.text(label));
      // The writes need real time between the frames.
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
      }
    }

    await tapAndWrite(tr.confirm);
    await tester.pumpAndSettle();
    expect(find.text(tr.done(count: 2, Count: 2)), findsOneWidget);
    expect(bird('UNKNOWN').isSoldTo(neighbour), isTrue);
    expect(bird('STRANGER').isSoldTo(neighbour), isFalse);

    await tapAndWrite(tr.undo);
    await tester.pumpAndSettle();
    expect(find.text(tr.action(count: 2, Count: 2)), findsOneWidget);
    await tester.runAsync(() async {
      await cubit.close();
      await cleanUp();
    });
  });

  testWidgets('the start page offers it until hidden', (tester) async {
    await tester.runAsync(prepare);
    await tester.pumpWidget(app(const Scaffold(body: ForeignBirdsHomeCard())));
    expect(find.text(tr.offer_title(count: 3, Count: 3)), findsOneWidget);
    await tester.tap(find.text(tr.offer_hide));
    await tester.pumpAndSettle();
    expect(find.text(tr.offer_title(count: 3, Count: 3)), findsNothing);

    await tester.pumpWidget(app(const Scaffold(body: ForeignBirdsHomeCard())));
    expect(find.text(tr.offer_action), findsNothing);
    await tester.pumpWidget(
      app(const Scaffold(body: ForeignBirdsAccountSection())),
    );
    expect(find.text(tr.offer_title(count: 3, Count: 3)), findsOneWidget);
    await tester.pumpWidget(
      app(
        Scaffold(body: ForeignBirdsImportCard(ids: {bird('UNKNOWN').id})),
      ),
    );
    expect(find.text(tr.offer_title(count: 1, Count: 1)), findsOneWidget);
    await tester.runAsync(cleanUp);
  });
}

extension on Bird {
  bool isSoldTo(String contact) =>
      saleStatus == SaleStatus.sold && soldToId == contact;
}
