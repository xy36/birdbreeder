import 'dart:typed_data';

import 'package:birdbreeder/services/sync/image_sync.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Photo files in the Supabase bucket `bird-images`.
class SupabaseRemoteImages implements RemoteImages {
  /// Creates the store on [client].
  SupabaseRemoteImages(this.client);

  /// The signed-in client.
  final SupabaseClient client;

  static const _bucket = 'bird-images';

  @override
  Future<void> upload(String workspaceId, String path, Uint8List bytes) async {
    try {
      await client.storage.from(_bucket).uploadBinary(
            '$workspaceId/$path',
            bytes,
            fileOptions: const FileOptions(contentType: 'image/jpeg'),
          );
    } on StorageException catch (error) {
      // Files are named after their content: one already there is this one.
      if (error.statusCode == '409' || error.error == 'Duplicate') return;
      rethrow;
    }
  }

  @override
  Future<Uint8List?> download(String workspaceId, String path) async {
    try {
      return await client.storage.from(_bucket).download('$workspaceId/$path');
    } on StorageException catch (error) {
      if (error.statusCode == '404' || error.statusCode == '400') return null;
      rethrow;
    }
  }
}
