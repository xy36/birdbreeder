@Tags(['supabase'])
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/account/supabase_account_service.dart';
import 'package:birdbreeder/services/database/app_database.dart'
    show AppDatabase;
import 'package:birdbreeder/services/sync/image_sync.dart';
import 'package:birdbreeder/services/sync/supabase_remote_images.dart';
import 'package:birdbreeder/services/sync/supabase_sync_server_info.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:birdbreeder/services/transfer/supabase_transfer_service.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../features/bird_passport/passport_test_buyer.dart';

/// Acceptance of package 4.6 against the local Supabase: the buyer imports a
/// transfer on the phone, and the synced tablet has the bird and its photo
/// right after the next sync round (B-39a).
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
    email: 'transfer-sync-${const Uuid().v4()}@example.com',
    password: 'long-enough-password',
  );
  return (client, user!.id);
}

/// One synced device of the buyer: the app's repositories and photo files.
class _Device {
  _Device(this.client, SharedPreferences prefs)
      : db = AppDatabase.forTesting(NativeDatabase.memory()) {
    tracker = SyncTracker(db);
    buyer = PassportTestBuyer(database: db, tracker: tracker);
    workspace = WorkspaceService(db);
    link = SyncLink(prefs);
    linker = SyncLinker(
      database: db,
      workspace: workspace,
      link: link,
      server: SupabaseSyncServerInfo(client),
      engineFor: engineFor,
    );
  }

  final SupabaseClient client;
  final AppDatabase db;
  late final SyncTracker tracker;
  late final PassportTestBuyer buyer;
  late final WorkspaceService workspace;
  late final SyncLink link;
  late final SyncLinker linker;
  late SyncEngine engine;

  SyncEngine engineFor(String workspaceId) => SyncEngine(
        db: db,
        transport: SupabaseRpcTransport(
          baseUrl: _url!,
          anonKey: _anonKey!,
          accessToken: () async => client.auth.currentSession!.accessToken,
        ),
        workspaceId: workspaceId,
        deviceId: link.deviceId(),
      );

  /// Starts recording local writes, as the sync does once linked.
  Future<void> startSync() async {
    engine = engineFor(await workspace.id());
    await engine.open();
    tracker.engine = engine;
  }

  /// One sync round: records, then the photo files.
  Future<ImageSyncResult> sync() async {
    await engine.push();
    await engine.pull();
    return ImageSync(
      database: db,
      remote: SupabaseRemoteImages(client),
      local: _BuyerFiles(buyer),
      workspaceId: await workspace.id(),
      imageLimit: () async =>
          (await linker.server.myBestand())?.maxImagesPerBird,
    ).run();
  }
}

/// The photo files a [PassportTestBuyer] stored on import.
class _BuyerFiles implements LocalImages {
  _BuyerFiles(this.buyer);

  final PassportTestBuyer buyer;

  @override
  Future<Uint8List?> original(String hash) async {
    final bytes = buyer.photos[hash];
    return bytes == null ? null : Uint8List.fromList(bytes);
  }

  @override
  Future<Uint8List?> preview(String hash) async {
    final bytes = buyer.previews[hash] ?? buyer.photos[hash];
    return bytes == null ? null : Uint8List.fromList(bytes);
  }

  @override
  Future<bool> hasPreview(String hash) async =>
      buyer.previews.containsKey(hash) || buyer.photos.containsKey(hash);

  @override
  Future<bool> putOriginal(String hash, Uint8List bytes) async {
    if (sha256.convert(bytes).toString() != hash) return false;
    buyer.photos[hash] = bytes;
    return true;
  }

  @override
  Future<void> putPreview(String hash, Uint8List bytes) async =>
      buyer.previews[hash] = bytes;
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
    "an accepted transfer reaches the buyer's other device",
    () async {
      // Seller without sync offers a bird with ancestors and two photos.
      final (sellerClient, _) = await _account();
      final seller = PassportTestBuyer();
      addTearDown(seller.database.close);
      final sellerTransfers = SupabaseTransferService(
        sellerClient,
        () async => const Uuid().v7(),
      );
      final birdId = (await seller.repositories.birds.create(
        Bird.create().copyWith(ringNumber: 'R-b'),
      ))
          .asValue!
          .value
          .id;
      final created = await sellerTransfers.create(
        birdId: birdId,
        package: await sellerFile(),
        preview: {'ring_number': 'R-b'},
        previewPhoto: Uint8List.fromList([0xff, 0xd8, 0xff, 0xd9]),
      );

      // Buyer: phone and tablet share one synced Bestand.
      final (client, userId) = await _account();
      final phone = await device(client);
      await phone.db.customStatement(
        'INSERT INTO contacts (id, first_name, is_app_user, workspace_id) '
        'VALUES (?, ?, 1, ?)',
        ['me', 'Karl', await phone.workspace.id()],
      );
      await phone.linker.upload(userId);
      await phone.startSync();
      final tablet = await device(client);
      await tablet.linker.adopt(userId);
      await tablet.startSync();

      // The phone accepts, imports and syncs once.
      final transfers = SupabaseTransferService(client, phone.workspace.id);
      final accepted = await transfers.accept(created.code);
      final bird = await phone.buyer.import(
        await transfers.download(accepted),
        own: 'me',
      );
      expect(await phone.engine.pending(), greaterThan(0));
      final sent = await phone.sync();
      expect(sent.uploaded, 1, reason: 'free plan: one photo per bird');
      expect(await phone.engine.pending(), 0);

      // One sync round later the tablet has everything.
      final received = await tablet.sync();
      final records = await tablet.buyer.resources();
      final arrived = records.birds.singleWhere((b) => b.id == bird.id);
      expect(arrived.ringNumber, 'R-b');
      expect(arrived.ownerId, 'me');
      expect(records.birds.where((b) => b.isExternal), hasLength(14));
      final photos =
          records.birdImages.where((i) => i.birdId == bird.id).toList();
      expect(photos, hasLength(2), reason: 'both photo records travel');
      expect(received.downloaded, 1);
      expect(tablet.buyer.previews.keys, [photos.first.hash]);
    },
    skip: skip,
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
