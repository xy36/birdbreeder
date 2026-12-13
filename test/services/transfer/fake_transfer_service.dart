import 'dart:typed_data';

import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';

/// A transfer for tests.
ServerTransfer testTransfer({
  String id = 't1',
  String birdId = 'b1',
  TransferStatus status = TransferStatus.accepted,
  double? price,
  Map<String, dynamic> options = const {},
  Map<String, dynamic>? buyerProfile,
  DateTime? sellerAckAt,
}) =>
    ServerTransfer(
      id: id,
      code: 'ABCDEFGHJK',
      birdId: birdId,
      status: status,
      expiresAt: DateTime.utc(2026, 12, 20),
      packagePath: '$id/package.bbpass.zip',
      previewPath: '$id/preview.jpg',
      options: options,
      preview: const {'ring_number': 'DE 1'},
      price: price,
      buyerProfile: buyerProfile,
      acceptedAt:
          status == TransferStatus.accepted ? DateTime.utc(2026, 12, 14) : null,
      sellerAckAt: sellerAckAt,
    );

/// An in-memory transfer service that records calls.
class FakeTransferService implements TransferService {
  /// The seller's transfers.
  List<ServerTransfer> outgoingTransfers = [];

  /// The buyer's received transfers.
  List<ServerTransfer> receivedTransfers = [];

  /// Calls in order.
  final calls = <String>[];

  /// When set, the next call throws this error once.
  TransferError? failWith;

  /// Package bytes `download` returns.
  Uint8List package = Uint8List.fromList([1, 2, 3]);

  void _call(String call) {
    calls.add(call);
    final error = failWith;
    failWith = null;
    if (error != null) throw TransferException(error);
  }

  @override
  Future<ServerTransfer> create({
    required String birdId,
    required Uint8List package,
    required Map<String, dynamic> preview,
    Map<String, dynamic> options = const {},
    double? price,
    String? currency,
    Uint8List? previewPhoto,
  }) async {
    _call('create $birdId');
    return testTransfer(birdId: birdId, status: TransferStatus.open);
  }

  @override
  Future<List<ServerTransfer>> outgoing() async {
    _call('outgoing');
    return outgoingTransfers;
  }

  @override
  Future<List<ServerTransfer>> received() async {
    _call('received');
    return receivedTransfers;
  }

  @override
  Future<void> revoke(String id) async => _call('revoke $id');

  @override
  Future<ServerTransfer> accept(String code, {BuyerProfile? profile}) async {
    _call('accept $code ${profile?.name}');
    return testTransfer();
  }

  @override
  Future<Uint8List> download(ServerTransfer transfer) async {
    _call('download ${transfer.id}');
    return package;
  }

  @override
  Future<void> acknowledge(String id) async {
    _call('ack $id');
    final handled = DateTime.utc(2026, 12, 15);
    outgoingTransfers = [
      for (final t in outgoingTransfers)
        if (t.id == id) t.copyWith(sellerAckAt: handled) else t,
    ];
  }
}
