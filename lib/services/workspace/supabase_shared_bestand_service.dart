import 'dart:developer' as developer;

import 'package:birdbreeder/services/workspace/shared_bestand_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// [SharedBestandService] on top of the Bestand RPCs.
class SupabaseSharedBestandService implements SharedBestandService {
  /// Creates the service on [_client].
  SupabaseSharedBestandService(this._client);

  final SupabaseClient _client;

  @override
  Future<List<BestandSummary>> mine() => _guard(() async {
        final answer = await _client.rpc<dynamic>('list_my_workspaces');
        return [
          for (final item in answer as List)
            BestandSummary.fromServer(Map<String, dynamic>.from(item as Map)),
        ];
      });

  @override
  Future<BestandInvite> invite(String id) => _guard(() async {
        final answer = Map<String, dynamic>.from(
          await _client.rpc<dynamic>(
            'create_workspace_invite',
            params: {'ws': id},
          ) as Map,
        );
        return (
          code: answer['code'] as String,
          expiresAt: DateTime.parse(answer['expires_at'] as String),
        );
      });

  @override
  Future<void> revokeInvite(String id) => _guard(
        () => _client.rpc<dynamic>(
          'revoke_workspace_invite',
          params: {'ws': id},
        ),
      );

  @override
  Future<BestandSummary> join(String code) => _guard(() async {
        final answer = await _client.rpc<dynamic>(
          'accept_workspace_invite',
          params: {'code': code},
        );
        return BestandSummary.fromServer(
          Map<String, dynamic>.from(answer as Map),
        );
      });

  @override
  Future<List<BestandMember>> members(String id) => _guard(() async {
        final answer = await _client.rpc<dynamic>(
          'list_workspace_members',
          params: {'ws': id},
        );
        return [
          for (final item in answer as List)
            BestandMember.fromServer(Map<String, dynamic>.from(item as Map)),
        ];
      });

  @override
  Future<void> remove(String id, String userId) => _guard(
        () => _client.rpc<dynamic>(
          'remove_workspace_member',
          params: {'ws': id, 'member': userId},
        ),
      );

  @override
  Future<void> leave(String id) => _guard(
        () => _client.rpc<dynamic>('leave_workspace', params: {'ws': id}),
      );

  static Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on PostgrestException catch (error) {
      throw SharedBestandException(mapServerError(error), error.message);
    } on Exception catch (error, stackTrace) {
      developer.log(
        'Bestand call failed',
        name: 'birdbreeder.bestand',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
      throw SharedBestandException(
        SharedBestandError.network,
        error.toString(),
      );
    }
  }

  /// Maps an RPC error to a [SharedBestandError] by the hint the server sets.
  static SharedBestandError mapServerError(PostgrestException error) =>
      switch (error.hint) {
        'unknown' => SharedBestandError.unknownCode,
        'not_open' => SharedBestandError.notOpen,
        'own' => SharedBestandError.own,
        'not_owner' => SharedBestandError.notOwner,
        'rate_limited' => SharedBestandError.rateLimited,
        _ => SharedBestandError.unknown,
      };
}
