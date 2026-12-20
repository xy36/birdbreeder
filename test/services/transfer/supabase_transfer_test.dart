@Tags(['supabase'])
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/account/supabase_account_service.dart';
import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:birdbreeder/services/transfer/supabase_transfer_service.dart';
import 'package:birdbreeder/services/transfer/transfer_reconciler.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../features/bird_passport/passport_test_buyer.dart';

/// Acceptance of package 3.5: two accounts without sync hand over a bird
/// with its ancestors and photos by code, against the local Supabase.
///
/// Run with `SUPABASE_URL=… SUPABASE_ANON_KEY=… flutter test --tags supabase`.
final String? _url = Platform.environment['SUPABASE_URL'];
final String? _anonKey = Platform.environment['SUPABASE_ANON_KEY'];

/// A signed-in account with its own local Bestand.
Future<SupabaseTransferService> _account() async {
  final client = SupabaseClient(
    _url!,
    _anonKey!,
    authOptions: const AuthClientOptions(
      autoRefreshToken: false,
      authFlowType: AuthFlowType.implicit,
    ),
  );
  await SupabaseAccountService(client).register(
    email: 'transfer-${const Uuid().v4()}@example.com',
    password: 'long-enough-password',
  );
  final workspace = const Uuid().v7();
  return SupabaseTransferService(client, () async => workspace);
}

Matcher _fails(TransferError error) => throwsA(
      isA<TransferException>().having((e) => e.error, 'error', error),
    );

void main() {
  final skip = _url == null || _anonKey == null
      ? 'needs SUPABASE_URL and SUPABASE_ANON_KEY'
      : null;

  test(
    'a seller hands a bird with ancestors and photos to a buyer',
    () async {
      final sellerServer = await _account();
      final buyerServer = await _account();
      final seller = PassportTestBuyer();
      final buyer = PassportTestBuyer();
      addTearDown(seller.database.close);
      addTearDown(buyer.database.close);
      final birdId = (await seller.repositories.birds.create(
        Bird.create().copyWith(ringNumber: 'R-b'),
      ))
          .asValue!
          .value
          .id;

      // Seller: create the transfer and upload the package.
      final created = await sellerServer.create(
        birdId: birdId,
        package: await sellerFile(),
        preview: {'ring_number': 'R-b'},
        price: 45,
        currency: 'EUR',
        previewPhoto: Uint8List.fromList([0xff, 0xd8, 0xff, 0xd9]),
        options: {
          'seller': sellerActionsJson(
            (markSold: true, incomeCategoryId: null, incomeTitle: ''),
          ),
        },
      );
      expect(created.status, TransferStatus.open);
      await expectLater(
        sellerServer.accept(created.code),
        _fails(TransferError.ownTransfer),
      );

      // Buyer: accept with a typed code, download and import.
      final accepted = await buyerServer.accept(
        '${created.code.substring(0, 5)}-${created.code.substring(5)}'
            .toLowerCase(),
        profile: (name: 'Karl Käufer', breederNumber: 'K-7'),
      );
      expect(accepted.status, TransferStatus.accepted);
      final bird = await buyer.import(await buyerServer.download(accepted));
      final records = await buyer.resources();
      expect(bird.ringNumber, 'R-b');
      expect(records.birds, hasLength(15));
      expect(
        records.birds.where((b) => b.isExternal),
        hasLength(14),
      );
      expect(
        records.birdImages.where((i) => i.birdId == bird.id),
        hasLength(2),
      );
      expect(buyer.photos, hasLength(2));
      expect((await buyerServer.received()).single.id, created.id);

      // Seller: the acceptance marks the bird sold to the buyer.
      final reconciler = TransferReconciler(
        transfers: sellerServer,
        birds: seller.repositories.birds,
        contacts: seller.repositories.contacts,
        finances: seller.repositories.finances,
      );
      expect(await reconciler.run(), 1);
      final sold =
          (await seller.repositories.birds.getById(birdId)).asValue!.value;
      expect(sold.saleStatus, SaleStatus.sold);
      expect(sold.finalPrice, 45);
      expect(sold.soldToId, isNotNull);
      expect((await sellerServer.outgoing()).single.sellerAckAt, isNotNull);
      expect(await reconciler.run(), 0);
    },
    skip: skip,
  );

  test(
    'a linked contact receives the next transfer directly',
    () async {
      final sellerServer = await _account();
      final buyerServer = await _account();
      final strangerServer = await _account();
      await sellerServer
          .myContactCode((name: 'Anna Ast', breederNumber: 'A-1'));
      final buyerCode = await buyerServer
          .myContactCode((name: 'Ben Berg', breederNumber: null));

      await expectLater(
        buyerServer.linkContact('c-me', buyerCode),
        _fails(TransferError.ownTransfer),
      );
      // Linking works before the account has a Bestand on the server.
      final shared = await sellerServer.linkContact('c-ben', buyerCode);
      expect(shared, (name: 'Ben Berg', breederNumber: null));
      expect(await sellerServer.linkedContacts(), {'c-ben'});
      await expectLater(
        sellerServer.create(
          birdId: 'bird-1',
          package: await sellerFile(),
          preview: const {},
          toContactId: 'c-nobody',
        ),
        _fails(TransferError.notLinked),
      );

      final direct = await sellerServer.create(
        birdId: 'bird-1',
        package: await sellerFile(),
        preview: const {},
        toContactId: 'c-ben',
      );
      expect(direct.toContact, 'c-ben');
      expect(await strangerServer.incoming(), isEmpty);
      await expectLater(
        strangerServer.accept(direct.code),
        _fails(TransferError.unknownCode),
      );
      final incoming = (await buyerServer.incoming()).single;
      expect(incoming.fromName, 'Anna Ast');
      expect(incoming.fromBreederNumber, 'A-1');
      await buyerServer.accept(incoming.code);
      expect(await buyerServer.incoming(), isEmpty);

      await sellerServer.unlinkContact('c-ben');
      expect(await sellerServer.linkedContacts(), isEmpty);
      await sellerServer.linkContactFromTransfer('c-buyer', direct.id);
      expect(await sellerServer.linkedContacts(), {'c-buyer'});
    },
    skip: skip,
  );

  test(
    'unknown and withdrawn codes are refused',
    () async {
      final sellerServer = await _account();
      final buyerServer = await _account();
      await expectLater(
        buyerServer.accept('ABCDEFGHJK'),
        _fails(TransferError.unknownCode),
      );

      final created = await sellerServer.create(
        birdId: 'bird-1',
        package: await sellerFile(),
        preview: const {},
      );
      await sellerServer.revoke(created.id);
      await expectLater(
        buyerServer.accept(created.code),
        _fails(TransferError.notOpen),
      );
    },
    skip: skip,
  );
}
