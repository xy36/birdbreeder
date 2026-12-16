import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Reads the account's Bestand and plan limits from Supabase.
class SupabaseSyncServerInfo implements SyncServerInfo {
  /// Creates the reader on [client].
  SupabaseSyncServerInfo(this.client);

  /// The signed-in client.
  final SupabaseClient client;

  @override
  Future<ServerBestand?> myBestand() async {
    final answer = await client.rpc<dynamic>('get_my_workspace');
    if (answer is! Map<String, dynamic>) return null;
    final limits = answer['limits'] as Map<String, dynamic>?;
    return (
      id: answer['id'] as String,
      maxActiveBirds: (limits?['max_active_birds'] as num?)?.toInt(),
      maxImagesPerBird: (limits?['max_images_per_bird'] as num?)?.toInt(),
    );
  }

  @override
  Future<int?> birdLimit() async {
    final limit = await client.rpc<dynamic>('my_bird_limit');
    return (limit as num?)?.toInt();
  }
}
