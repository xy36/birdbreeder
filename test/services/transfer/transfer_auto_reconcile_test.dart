import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/transfer/transfer_auto_reconcile.dart';
import 'package:birdbreeder/services/transfer/transfer_reconciler.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../features/bird_passport/passport_test_buyer.dart';
import '../account/fake_account_service.dart';
import 'fake_transfer_service.dart';

const _seller =
    AccountUser(id: 'u1', email: 'seller@example.org', emailConfirmed: true);

void main() {
  late PassportTestBuyer seller;
  late FakeTransferService server;
  late TransferReconciler reconciler;
  late String birdId;
  late DateTime now;
  TransferAutoReconcile? trigger;

  setUp(() async {
    seller = PassportTestBuyer();
    server = FakeTransferService();
    now = DateTime.utc(2026, 12, 14, 10);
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
    server.outgoingTransfers = [testTransfer(birdId: birdId, price: 80)];
  });
  tearDown(() async {
    await trigger?.dispose();
    trigger = null;
    await seller.database.close();
  });

  TransferAutoReconcile startWith(FakeAccountService account) =>
      trigger = TransferAutoReconcile(
        account: account,
        reconciler: reconciler,
        clock: () => now,
      )..start(followLifecycle: false);

  Future<SaleStatus> saleStatus() async =>
      (await seller.repositories.birds.getById(birdId))
          .asValue!
          .value
          .saleStatus;

  test('a signed-in start marks the accepted bird sold', () async {
    startWith(FakeAccountService(user: _seller));
    await pumpEventQueue();

    expect(await saleStatus(), SaleStatus.sold);
    expect(server.calls, ['outgoing', 'ack t1']);
  });

  test('without an account nothing reaches the server', () async {
    startWith(FakeAccountService());
    await pumpEventQueue();

    expect(server.calls, isEmpty);
    expect(await saleStatus(), isNot(SaleStatus.sold));
  });

  test('signing in later applies what was accepted meanwhile', () async {
    final account = FakeAccountService();
    startWith(account);
    await pumpEventQueue();

    account.emit(_seller);
    await pumpEventQueue();

    expect(await saleStatus(), SaleStatus.sold);
  });

  test('the session echoed after subscribing does not run again', () async {
    final account = FakeAccountService(user: _seller);
    startWith(account);
    await pumpEventQueue();

    account.emit(_seller);
    await pumpEventQueue();

    expect(server.calls.where((c) => c == 'outgoing'), hasLength(1));
  });

  test('resuming runs again only after the minimum gap', () async {
    final auto = startWith(FakeAccountService(user: _seller));
    await pumpEventQueue();

    now = now.add(const Duration(seconds: 30));
    expect(await auto.onResumed(), 0);
    expect(server.calls.where((c) => c == 'outgoing'), hasLength(1));

    server.outgoingTransfers = [
      ...server.outgoingTransfers,
      testTransfer(id: 't2', birdId: birdId),
    ];
    now = now.add(const Duration(minutes: 1));
    expect(await auto.onResumed(), 1);
  });

  test('an offline start is logged and the next trigger retries', () async {
    server.failWith = TransferError.network;
    final auto = startWith(FakeAccountService(user: _seller));
    await pumpEventQueue();
    expect(await saleStatus(), isNot(SaleStatus.sold));

    now = now.add(const Duration(minutes: 2));
    expect(await auto.onResumed(), 1);
    expect(await saleStatus(), SaleStatus.sold);
  });

  test('concurrent runs share one pass and book once', () async {
    server.outgoingTransfers = [
      testTransfer(
        birdId: birdId,
        price: 80,
        options: {
          'seller': sellerActionsJson(
            (markSold: true, incomeCategoryId: 'cat', incomeTitle: 'Verkauf'),
          ),
        },
      ),
    ];

    final results = await Future.wait([reconciler.run(), reconciler.run()]);

    expect(results, [1, 1]);
    expect(server.calls.where((c) => c == 'outgoing'), hasLength(1));
    final bookings =
        (await seller.repositories.finances.getAll()).asValue!.value;
    expect(bookings, hasLength(1));
  });

  test('dispose stops following sign-ins', () async {
    final account = FakeAccountService();
    await startWith(account).dispose();
    trigger = null;

    account.emit(_seller);
    await pumpEventQueue();

    expect(server.calls, isEmpty);
  });
}
