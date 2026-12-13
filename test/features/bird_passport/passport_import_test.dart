import 'package:birdbreeder/features/bird_passport/data/passport_codec.dart';
import 'package:birdbreeder/features/bird_passport/data/passport_importer.dart';
import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_import_plan.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:flutter_test/flutter_test.dart';

import 'passport_fixtures.dart';
import 'passport_test_buyer.dart';

void main() {
  late PassportTestBuyer buyer;

  setUp(() => buyer = PassportTestBuyer());
  tearDown(() => buyer.database.close());

  test(
      'a bird with three generations arrives with photos and health; '
      'the pedigree is complete', () async {
    final file = await sellerFile();

    final bird = await buyer.import(file);
    final records = await buyer.resources();
    final byId = {for (final b in records.birds) b.id: b};

    expect(records.birds, hasLength(15));
    expect(bird.isExternal, isFalse);
    expect(bird.originBirdId, 'b');

    // Walk the pedigree on the buyer's side: 2 + 4 + 8 ancestors.
    var generation = [bird];
    for (final expected in [2, 4, 8]) {
      generation = [
        for (final child in generation) ...[
          byId[child.fatherId]!,
          byId[child.motherId]!,
        ],
      ];
      expect(generation, hasLength(expected));
      expect(generation.every((b) => b.isExternal), isTrue);
    }
    expect(byId[bird.fatherId]!.ringNumber, 'R-bf');
    expect(byId[bird.fatherId]!.originBreeder, 'Hans Alt');

    final photos = records.birdImages.where((i) => i.birdId == bird.id);
    expect(photos, hasLength(2));
    expect(buyer.photos, hasLength(2));
    expect(
      records.healthRecords.where((h) => h.birdId == bird.id),
      hasLength(2),
    );
    expect(records.species.single.name, 'Kanarie');
    expect(records.colors.single.name, 'Rot');
  });

  test('the seller becomes a contact, breeder and seller of the bird',
      () async {
    final bird = await buyer.import(
      await sellerFile(price: const PassportPrice(amount: 45)),
      own: 'me',
    );
    final seller = (await buyer.resources()).contacts.single;

    expect(seller.firstName, 'Erika');
    expect(seller.lastName, 'Muster');
    expect(seller.number, 'Z-42');
    expect(bird.boughtFromId, seller.id);
    expect(bird.breederId, seller.id);
    expect(bird.ownerId, 'me');
    expect(bird.boughtPrice, 45);
    expect(bird.notes, isNull);
  });

  test('an expense is booked only when the buyer asks for it', () async {
    final file = await sellerFile(price: const PassportPrice(amount: 45));

    final bird = await buyer.import(
      file,
      choices: const PassportImportChoices(
        seller: NoSellerContact(),
        expenseCategoryId: 'cat-birds',
        expenseTitle: 'Kauf R-b',
      ),
    );
    final finance = (await buyer.resources()).finances.single;

    expect(finance.amount, 45);
    expect(finance.categoryId, 'cat-birds');
    expect(finance.birdId, bird.id);
    expect((await buyer.resources()).contacts, isEmpty);
  });

  test('ancestors already imported are reused, not doubled', () async {
    await buyer.import(await sellerFile());

    // A sibling from the same parents arrives in a second passport.
    final seller = sellerResources();
    final sibling = seller.birds.first.copyWith(id: 'b2', ringNumber: 'R-b2');
    final second = await sellerFile(
      resources: seller.copyWith(birds: [sibling, ...seller.birds.skip(1)]),
    );
    final bird = await buyer.import(second);
    final records = await buyer.resources();

    expect(records.birds, hasLength(16));
    final father = records.birds.firstWhere((b) => b.originBirdId == 'bf');
    expect(bird.fatherId, father.id);
    expect(records.species, hasLength(1));
  });

  test('a bird the buyer has as an ancestor is taken over', () async {
    await buyer.import(await sellerFile());

    // The buyer now buys the father itself.
    final seller = sellerResources();
    final father = seller.birds.firstWhere((b) => b.id == 'bf');
    final file = await sellerFile(
      resources: seller.copyWith(
        birds: [father, ...seller.birds.where((b) => b.id != 'bf')],
      ),
    );
    final plan = PassportImportPlan.of(
      PassportCodec.decode(file),
      await buyer.resources(),
    );
    expect(plan.takesOverAncestor, isTrue);

    final bird = await buyer.importer.run(
      plan,
      const PassportImportChoices(seller: NoSellerContact()),
      ownContactId: 'me',
    );
    final records = await buyer.resources();

    expect(records.birds, hasLength(15));
    expect(bird.isExternal, isFalse);
    expect(bird.ownerId, 'me');
  });

  test('importing the same bird twice is recognised', () async {
    final file = await sellerFile();
    await buyer.import(file);

    final plan = PassportImportPlan.of(
      PassportCodec.decode(file),
      await buyer.resources(),
    );

    expect(plan.isAlreadyImported, isTrue);
  });

  test('a ring number the buyer already has is offered as a link', () async {
    await buyer.repositories.species.create(Species.create(name: 'kanarie'));
    final mine = (await buyer.repositories.birds.create(
      const Bird(id: '', ringNumber: 'r-bf'),
    ))
        .asValue!
        .value;

    final plan = PassportImportPlan.of(
      PassportCodec.decode(await sellerFile()),
      await buyer.resources(),
    );
    final bird = await buyer.importer.run(
      plan,
      const PassportImportChoices(seller: NoSellerContact(), linked: {'bf'}),
      ownContactId: null,
    );

    expect(plan.suggested['bf']?.id, mine.id);
    expect(plan.species['Kanarie'], isNotNull);
    expect(bird.fatherId, mine.id);
    expect((await buyer.resources()).birds, hasLength(15));
  });

  test('a failed write leaves nothing half imported', () async {
    final plan = PassportImportPlan.of(
      PassportCodec.decode(
        await sellerFile(price: const PassportPrice(amount: 1)),
      ),
      await buyer.resources(),
    );
    // The expense is the last write; make it fail.
    await buyer.database.customStatement('DROP TABLE finances');

    await expectLater(
      buyer.importer.run(
        plan,
        const PassportImportChoices(
          seller: NewSellerContact(),
          expenseCategoryId: 'cat',
        ),
        ownContactId: null,
      ),
      throwsA(isA<PassportImportException>()),
    );

    expect(await buyer.all(buyer.repositories.birds), isEmpty);
    expect(await buyer.all(buyer.repositories.contacts), isEmpty);
    expect(await buyer.all(buyer.repositories.species), isEmpty);
  });
}
