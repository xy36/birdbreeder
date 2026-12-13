import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _bucket = 'transfers';

/// [TransferService] on top of the transfer RPCs and the `transfers` bucket.
class SupabaseTransferService implements TransferService {
  /// Creates the service; [localWorkspaceId] links the local Bestand when the
  /// account has none on the server yet.
  SupabaseTransferService(this._client, this.localWorkspaceId);

  final SupabaseClient _client;

  /// The id of the local Bestand.
  final Future<String> Function() localWorkspaceId;

  @override
  Future<ServerTransfer> create({
    required String birdId,
    required Uint8List package,
    required Map<String, dynamic> preview,
    Map<String, dynamic> options = const {},
    double? price,
    String? currency,
    Uint8List? previewPhoto,
  }) =>
      _guard(() async {
        await _client.rpc<dynamic>(
          'ensure_my_workspace',
          params: {'ws': await localWorkspaceId()},
        );
        final transfer = _transfer(
          await _client.rpc<dynamic>(
            'create_transfer',
            params: {
              'bird_id': birdId,
              'options': options,
              'price': price,
              'currency': currency,
              'preview': preview,
            },
          ),
        );
        try {
          await _upload(transfer.packagePath, package, 'application/zip');
          if (previewPhoto != null) {
            await _upload(transfer.previewPath, previewPhoto, 'image/jpeg');
          }
        } on Object {
          // A code without a package would only disappoint the buyer.
          await _client.rpc<dynamic>(
            'revoke_transfer',
            params: {'id': transfer.id},
          );
          rethrow;
        }
        return transfer;
      });

  Future<void> _upload(String path, Uint8List bytes, String type) =>
      _client.storage.from(_bucket).uploadBinary(
            path,
            bytes,
            fileOptions: FileOptions(contentType: type, upsert: true),
          );

  @override
  Future<List<ServerTransfer>> outgoing() => _guard(
        () async => _list(await _client.rpc<dynamic>('list_my_transfers')),
      );

  @override
  Future<List<ServerTransfer>> received() => _guard(
        () async =>
            _list(await _client.rpc<dynamic>('list_received_transfers')),
      );

  @override
  Future<void> revoke(String id) => _guard(
        () => _client.rpc<dynamic>('revoke_transfer', params: {'id': id}),
      );

  @override
  Future<ServerTransfer> accept(String code, {BuyerProfile? profile}) => _guard(
        () async => _transfer(
          await _client.rpc<dynamic>(
            'accept_transfer',
            params: {
              'code': code.trim(),
              'buyer_profile': profile == null
                  ? null
                  : {
                      'name': profile.name,
                      'breeder_number': profile.breederNumber,
                    },
            },
          ),
        ),
      );

  @override
  Future<Uint8List> download(ServerTransfer transfer) => _guard(
        () => _client.storage.from(_bucket).download(transfer.packagePath),
      );

  @override
  Future<void> acknowledge(String id) => _guard(
        () => _client.rpc<dynamic>('ack_transfer', params: {'id': id}),
      );

  static ServerTransfer _transfer(Object? json) =>
      ServerTransfer.fromJson(Map<String, dynamic>.from(json! as Map));

  static List<ServerTransfer> _list(Object? json) => [
        for (final item in json! as List) _transfer(item),
      ];

  static Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on TransferException {
      rethrow;
    } on PostgrestException catch (error) {
      throw TransferException(mapServerError(error), error.message);
    } on StorageException catch (error) {
      final status = error.statusCode;
      throw TransferException(
        status == '401' || status == '403'
            ? TransferError.notSignedIn
            : TransferError.unknown,
        error.message,
      );
    } on Exception catch (error, stackTrace) {
      developer.log(
        'Transfer call failed',
        name: 'birdbreeder.transfer',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
      throw TransferException(TransferError.network, error.toString());
    }
  }

  /// Maps an RPC error to a [TransferError] by the hint the server sets.
  static TransferError mapServerError(PostgrestException error) =>
      switch (error.hint) {
        'rate_limited' => TransferError.rateLimited,
        'too_many_open' => TransferError.tooManyOpen,
        'unknown' => TransferError.unknownCode,
        'own' => TransferError.ownTransfer,
        'not_open' => TransferError.notOpen,
        _ when error.code == '42501' || error.code == 'PGRST301' =>
          TransferError.notSignedIn,
        _ => TransferError.unknown,
      };
}
