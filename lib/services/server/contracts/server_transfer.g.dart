// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_transfer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServerTransfer _$ServerTransferFromJson(Map<String, dynamic> json) =>
    _ServerTransfer(
      id: json['id'] as String,
      code: json['code'] as String,
      birdId: json['bird_id'] as String,
      status: $enumDecode(_$TransferStatusEnumMap, json['status']),
      expiresAt: DateTime.parse(json['expires_at'] as String),
      packagePath: json['package_path'] as String,
      previewPath: json['preview_path'] as String,
      options:
          json['options'] as Map<String, dynamic>? ?? const <String, dynamic>{},
      preview:
          json['preview'] as Map<String, dynamic>? ?? const <String, dynamic>{},
      price: (json['price'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
      buyerProfile: json['buyer_profile'] as Map<String, dynamic>?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      acceptedAt: json['accepted_at'] == null
          ? null
          : DateTime.parse(json['accepted_at'] as String),
      sellerAckAt: json['seller_ack_at'] == null
          ? null
          : DateTime.parse(json['seller_ack_at'] as String),
      toContact: json['to_contact'] as String?,
      fromName: json['from_name'] as String?,
      fromBreederNumber: json['from_breeder_number'] as String?,
    );

Map<String, dynamic> _$ServerTransferToJson(_ServerTransfer instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'bird_id': instance.birdId,
      'status': _$TransferStatusEnumMap[instance.status]!,
      'expires_at': instance.expiresAt.toIso8601String(),
      'package_path': instance.packagePath,
      'preview_path': instance.previewPath,
      'options': instance.options,
      'preview': instance.preview,
      'price': instance.price,
      'currency': instance.currency,
      'buyer_profile': instance.buyerProfile,
      'created_at': instance.createdAt?.toIso8601String(),
      'accepted_at': instance.acceptedAt?.toIso8601String(),
      'seller_ack_at': instance.sellerAckAt?.toIso8601String(),
      'to_contact': instance.toContact,
      'from_name': instance.fromName,
      'from_breeder_number': instance.fromBreederNumber,
    };

const _$TransferStatusEnumMap = {
  TransferStatus.open: 'open',
  TransferStatus.accepted: 'accepted',
  TransferStatus.revoked: 'revoked',
  TransferStatus.expired: 'expired',
};
