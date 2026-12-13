import 'dart:typed_data';

import 'package:birdbreeder/services/server/contracts/server_transfer.dart';

/// Why a transfer call failed.
enum TransferError {
  /// Too many transfers or attempts in a short time.
  rateLimited,

  /// The seller already has 50 open transfers.
  tooManyOpen,

  /// No transfer has this code.
  unknownCode,

  /// The seller tried to accept their own transfer.
  ownTransfer,

  /// The transfer was revoked, expired or taken by someone else.
  notOpen,

  /// The call needs a signed-in account.
  notSignedIn,

  /// The server could not be reached.
  network,

  /// Anything else; the details are logged.
  unknown,
}

/// A failed transfer call.
class TransferException implements Exception {
  /// Creates an exception for [error], keeping the server's [message].
  const TransferException(this.error, [this.message]);

  /// What went wrong.
  final TransferError error;

  /// The server's own message, for logs only.
  final String? message;

  @override
  String toString() => 'TransferException($error, $message)';
}

/// What the buyer shares with the seller when accepting (B-38c).
typedef BuyerProfile = ({String name, String? breederNumber});

/// Hands birds over by link: the server keeps code, status and files, the
/// package itself is built and read in Dart (B-39a).
///
/// Every method throws [TransferException] on failure.
abstract class TransferService {
  /// Creates a transfer for [birdId] and uploads [package] and the optional
  /// [previewPhoto] (JPEG). [options] may carry the seller's own choices
  /// under `seller`; the buyer never acts on them.
  Future<ServerTransfer> create({
    required String birdId,
    required Uint8List package,
    required Map<String, dynamic> preview,
    Map<String, dynamic> options = const {},
    double? price,
    String? currency,
    Uint8List? previewPhoto,
  });

  /// The seller's open and accepted transfers, newest first.
  Future<List<ServerTransfer>> outgoing();

  /// Transfers this account accepted in the app, newest first.
  Future<List<ServerTransfer>> received();

  /// Withdraws an open transfer.
  Future<void> revoke(String id);

  /// Takes the transfer with [code], sharing [profile] if given.
  Future<ServerTransfer> accept(String code, {BuyerProfile? profile});

  /// The package of an accepted (or own) transfer.
  Future<Uint8List> download(ServerTransfer transfer);

  /// Tells the server the seller's app has handled the acceptance (B-38a).
  Future<void> acknowledge(String id);
}
