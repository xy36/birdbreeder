import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Reads the account's Bestand and plan limits from Supabase.
class SupabaseSyncServerInfo implements SyncServerInfo {
  /// Creates the reader on [client]; with [sharedBestand] it answers about
  /// that shared Bestand instead of the account's own (B-91).
  SupabaseSyncServerInfo(this.client, {this.sharedBestand});

  /// The signed-in client.
  final SupabaseClient client;

  /// The shared Bestand this device shows, `null` for the own one.
  final String? sharedBestand;

  @override
  Future<ServerBestand?> myBestand() async {
    final answer = await readBestand(client, sharedBestand);
    if (answer is! Map<String, dynamic>) return null;
    final limits = answer['limits'] as Map<String, dynamic>?;
    return (
      id: answer['id'] as String,
      maxActiveBirds: (limits?['max_active_birds'] as num?)?.toInt(),
      maxImagesPerBird: (limits?['max_images_per_bird'] as num?)?.toInt(),
    );
  }

  /// The server's view of the shared Bestand [shared], or of the own one.
  static Future<Object?> readBestand(SupabaseClient client, String? shared) =>
      shared == null
          ? client.rpc<dynamic>('get_my_workspace')
          : client.rpc<dynamic>('get_workspace', params: {'ws': shared});

  @override
  Future<int?> birdLimit() async {
    final limit = await client.rpc<dynamic>('my_bird_limit');
    return (limit as num?)?.toInt();
  }
}
