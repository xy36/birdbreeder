@Tags(['supabase'])
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:birdbreeder/services/account/supabase_account_service.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/image_sync.dart';
import 'package:birdbreeder/services/sync/supabase_remote_images.dart';
import 'package:birdbreeder/services/sync/supabase_sync_server_info.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

/// Acceptance of package 4.3 against the local Supabase: photos within the
/// plan's limit go into the bucket once, a further device gets the previews and fetches an original
/// on demand, and another account cannot read them.
///
/// Run with `SUPABASE_URL=… SUPABASE_ANON_KEY=… flutter test --tags supabase`.
final String? _url = Platform.environment['SUPABASE_URL'];
final String? _anonKey = Platform.environment['SUPABASE_ANON_KEY'];

Future<(SupabaseClient, String)> _account() async {
  final client = SupabaseClient(
    _url!,
    _anonKey!,
    authOptions: const AuthClientOptions(
      autoRefreshToken: false,
      authFlowType: AuthFlowType.implicit,
    ),
  );
  final user = await SupabaseAccountService(client).register(
    email: 'images-${const Uuid().v4()}@example.com',
    password: 'long-enough-password',
  );
  return (client, user!.id);
}

/// One device's photo files in memory.
class _Files implements LocalImages {
  final originals = <String, Uint8List>{};
  final previews = <String, Uint8List>{};

  @override
  Future<Uint8List?> original(String hash) async => originals[hash];

  @override
  Future<Uint8List?> preview(String hash) async =>
      previews[hash] ?? originals[hash];

  @override
  Future<bool> hasPreview(String hash) async => previews.containsKey(hash);

  @override
  Future<bool> putOriginal(String hash, Uint8List bytes) async {
    if (sha256.convert(bytes).toString() != hash) return false;
    originals[hash] = bytes;
    return true;
  }

  @override
  Future<void> putPreview(String hash, Uint8List bytes) async =>
      previews[hash] = bytes;
}

/// A device signed in as [client] with its own database and files.
class _Device {
  _Device(this.client, SharedPreferences prefs)
      : db = AppDatabase.forTesting(NativeDatabase.memory()) {
    workspace = WorkspaceService(db);
    final link = SyncLink(prefs);
    linker = SyncLinker(
      database: db,
      workspace: workspace,
      link: link,
      server: SupabaseSyncServerInfo(client),
      engineFor: (ws) => SyncEngine(
        db: db,
        transport: SupabaseRpcTransport(
          baseUrl: _url!,
          anonKey: _anonKey!,
          accessToken: () async => client.auth.currentSession!.accessToken,
        ),
        workspaceId: ws,
        deviceId: link.deviceId(),
      ),
    );
  }

  final SupabaseClient client;
  final AppDatabase db;
  final files = _Files();
  late final WorkspaceService workspace;
  late final SyncLinker linker;

  Future<ImageSync> images() async => ImageSync(
        database: db,
        remote: SupabaseRemoteImages(client),
        local: files,
        workspaceId: await workspace.id(),
        imageLimit: () async =>
            (await linker.server.myBestand())?.maxImagesPerBird,
      );
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final skip = _url == null || _anonKey == null
      ? 'needs SUPABASE_URL and SUPABASE_ANON_KEY'
      : null;

  Future<_Device> device(SupabaseClient client) async {
    SharedPreferences.setMockInitialValues({});
    final d = _Device(client, await SharedPreferences.getInstance());
    addTearDown(d.db.close);
    return d;
  }

  test(
    'photos sync once, previews first, originals on demand',
    () async {
      final (client, userId) = await _account();
      final phone = await device(client);
      final ws = await phone.workspace.id();
      await phone.db.customStatement(
        'INSERT INTO contacts (id, first_name, is_app_user, workspace_id) '
        'VALUES (?, ?, 1, ?)',
        ['me', 'Anna', ws],
      );
      await phone.db.customStatement(
        'INSERT INTO birds (id, ringnumber, owner, workspace_id) '
        'VALUES (?, ?, ?, ?)',
        ['b1', 'DE-1', 'me', ws],
      );
      final hashes = <String>[];
      for (final (position, name) in ['front', 'side'].indexed) {
        final bytes = Uint8List.fromList(utf8.encode('photo $name'));
        final hash = sha256.convert(bytes).toString();
        hashes.add(hash);
        phone.files.originals[hash] = bytes;
        await phone.db.customStatement(
          'INSERT INTO bird_images (id, bird, hash, position, workspace_id) '
          'VALUES (?, ?, ?, ?, ?)',
          ['i$position', 'b1', hash, position, ws],
        );
      }
      await phone.linker.upload(userId);

      // The free plan syncs one photo per bird (B-23): the cover goes up,
      // the second photo stays on the phone.
      final phoneImages = await phone.images();
      expect((await phoneImages.run()).uploaded, 1);
      expect((await phoneImages.run()).uploaded, 0);
      expect(await phoneImages.localOnly(), {hashes[1]});

      final tablet = await device(client);
      await tablet.linker.adopt(userId);
      final tabletImages = await tablet.images();
      final pulled = await tabletImages.run();
      expect(pulled.downloaded, 1);
      expect(tablet.files.previews.keys, [hashes.first]);
      expect(tablet.files.originals, isEmpty);

      final original = await tabletImages.original(hashes.first);
      expect(original, phone.files.originals[hashes.first]);

      final (stranger, _) = await _account();
      expect(
        await SupabaseRemoteImages(stranger).download(ws, '${hashes[0]}.jpg'),
        isNull,
      );
    },
    skip: skip,
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
