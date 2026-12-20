import 'package:freezed_annotation/freezed_annotation.dart';

part 'server_transfer.freezed.dart';
part 'server_transfer.g.dart';

/// Where a transfer stands on the server.
enum TransferStatus {
  /// Waiting for the buyer.
  open,

  /// A buyer took it.
  accepted,

  /// The seller withdrew it.
  revoked,

  /// Nobody took it within seven days.
  expired,
}

/// A transfer as the RPCs `create_transfer`, `accept_transfer`,
/// `list_my_transfers`, `list_received_transfers` and
/// `list_incoming_transfers` return it.
@freezed
abstract class ServerTransfer with _$ServerTransfer {
  /// Creates a transfer snapshot.
  // Freezed copies this to the generated class, where it belongs.
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory ServerTransfer({
    required String id,
    required String code,
    required String birdId,
    required TransferStatus status,
    required DateTime expiresAt,
    required String packagePath,
    required String previewPath,
    @Default(<String, dynamic>{}) Map<String, dynamic> options,
    @Default(<String, dynamic>{}) Map<String, dynamic> preview,
    double? price,
    String? currency,
    Map<String, dynamic>? buyerProfile,
    DateTime? createdAt,
    DateTime? acceptedAt,
    DateTime? sellerAckAt,

    /// The linked contact a direct transfer goes to.
    String? toContact,

    /// Name and breeder number the seller shares, on incoming transfers.
    String? fromName,
    String? fromBreederNumber,
  }) = _ServerTransfer;

  /// Reads the JSON the server returns.
  factory ServerTransfer.fromJson(Map<String, dynamic> json) =>
      _$ServerTransferFromJson(json);
}
