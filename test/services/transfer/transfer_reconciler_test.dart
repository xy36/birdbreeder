import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:birdbreeder/services/transfer/transfer_reconciler.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../features/bird_passport/passport_test_buyer.dart';
import 'fake_transfer_service.dart';

void main() {
  late PassportTestBuyer seller;
  late FakeTransferService server;
  late TransferReconciler reconciler;
  late String birdId;

  Future<List<T>> all<T>(ICrudRepository<T> repository) async =>
      (await repository.getAll()).asValue!.value;

  setUp(() async {
    seller = PassportTestBuyer();
    server = FakeTransferService();
    final repos = seller.repositories;
    reconciler = TransferReconciler(
      transfers: server,
      birds: repos.birds,
      contacts: repos.contacts,
      finances: repos.finances,
    );
    birdId = (await repos.birds.create(
      Bird.create().copyWith(ringNumber: 'DE 1'),
    ))
        .asValue!
        .value
        .id;
  });
  tearDown(() => seller.database.close());

  Map<String, dynamic> actions({bool markSold = true, String? category}) => {
        'seller': sellerActionsJson(
          (
            markSold: markSold,
            incomeCategoryId: category,
            incomeTitle: 'Verkauf DE 1',
          ),
        ),
      };

  test('an accepted transfer marks the bird sold to the buyer', () async {
    server.outgoingTransfers = [
      testTransfer(
        birdId: birdId,
        price: 80,
        options: actions(),
        buyerProfile: {'name': 'Karl Käufer', 'breeder_number': 'K-7'},
      ),
    ];

    expect(await reconciler.run(), 1);

    final bird =
        (await seller.repositories.birds.getById(birdId)).asValue!.value;
    final buyer = (await all(seller.repositories.contacts)).single;
    expect(bird.saleStatus, SaleStatus.sold);
    expect(bird.soldAt?.isAtSameMomentAs(DateTime.utc(2026, 12, 14)), isTrue);
    expect(bird.finalPrice, 80);
    expect(bird.soldToId, buyer.id);
    expect(buyer.lastName, 'Käufer');
    expect(buyer.number, 'K-7');
    expect(server.calls, ['outgoing', 'link ${buyer.id} from t1', 'ack t1']);
    expect(server.links, {buyer.id});
  });

  test('a direct transfer goes to the linked contact, without a new one',
      () async {
    final linked = (await seller.repositories.contacts.create(
      Contact.create().copyWith(firstName: 'Ben', lastName: 'Berg'),
    ))
        .asValue!
        .value;
    server.outgoingTransfers = [
      testTransfer(
        birdId: birdId,
        options: actions(),
        toContact: linked.id,
        buyerProfile: {'name': 'Benjamin B.', 'breeder_number': 'B-9'},
      ),
    ];

    expect(await reconciler.run(), 1);

    final bird =
        (await seller.repositories.birds.getById(birdId)).asValue!.value;
    expect(bird.soldToId, linked.id);
    expect(await all(seller.repositories.contacts), hasLength(1));
    expect(server.calls, ['outgoing', 'ack t1']);
  });

  test('a failed link does not stop the hand-over', () async {
    server
      ..outgoingTransfers = [
        testTransfer(
          birdId: birdId,
          options: actions(),
          buyerProfile: {'name': 'Karl Käufer'},
        ),
      ]
      ..failLink = true;

    expect(await reconciler.run(), 1);
    expect(server.calls.last, 'ack t1');
  });

  test('a buyer who is already a contact is matched by breeder number',
      () async {
    final known = (await seller.repositories.contacts.create(
      Contact.create().copyWith(firstName: 'K.', number: 'K-7'),
    ))
        .asValue!
        .value;
    server.outgoingTransfers = [
      testTransfer(
        birdId: birdId,
        options: actions(),
        buyerProfile: {'name': 'Karl Käufer', 'breeder_number': 'K-7'},
      ),
    ];

    await reconciler.run();

    final bird =
        (await seller.repositories.birds.getById(birdId)).asValue!.value;
    expect(bird.soldToId, known.id);
    expect(await all(seller.repositories.contacts), hasLength(1));
  });

  test("without the buyer's consent no contact is created", () async {
    server.outgoingTransfers = [
      testTransfer(birdId: birdId, options: actions()),
    ];

    await reconciler.run();

    final bird =
        (await seller.repositories.birds.getById(birdId)).asValue!.value;
    expect(bird.saleStatus, SaleStatus.sold);
    expect(bird.soldToId, isNull);
    expect(await all(seller.repositories.contacts), isEmpty);
  });

  test('books the income once, even when run again before the ack', () async {
    server.outgoingTransfers = [
      testTransfer(birdId: birdId, price: 80, options: actions(category: 'c1')),
    ];
    await reconciler.run();
    // The ack was lost: the server still lists the transfer as pending.
    server.outgoingTransfers = [
      testTransfer(birdId: birdId, price: 80, options: actions(category: 'c1')),
    ];
    await reconciler.run();

    final finances = await all<Finance>(seller.repositories.finances);
    expect(finances, hasLength(1));
    expect(finances.single.amount, 80);
    expect(finances.single.title, 'Verkauf DE 1');
  });

  test('leaves the bird alone when the seller did not want it marked',
      () async {
    server.outgoingTransfers = [
      testTransfer(birdId: birdId, options: actions(markSold: false)),
    ];

    await reconciler.run();

    final bird =
        (await seller.repositories.birds.getById(birdId)).asValue!.value;
    expect(bird.saleStatus, isNot(SaleStatus.sold));
    expect(server.calls.last, 'ack t1');
  });

  test('skips transfers that are open or already handled', () async {
    server.outgoingTransfers = [
      testTransfer(id: 'open', birdId: birdId, status: TransferStatus.open),
      testTransfer(
        id: 'done',
        birdId: birdId,
        sellerAckAt: DateTime.utc(2026, 12, 15),
      ),
    ];

    expect(await reconciler.run(), 0);
    expect(server.calls, ['outgoing']);
  });

  test('a deleted bird is still acknowledged', () async {
    server.outgoingTransfers = [testTransfer(birdId: 'gone')];

    expect(await reconciler.run(), 1);
    expect(server.calls, ['outgoing', 'ack t1']);
  });
}
