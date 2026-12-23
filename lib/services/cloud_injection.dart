import 'dart:async';
import 'dart:developer' as developer;

import 'package:birdbreeder/features/backup/restore_and_restart.dart';
import 'package:birdbreeder/features/sync/duplicates_cubit.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/account/sign_in_redirect.dart';
import 'package:birdbreeder/services/account/supabase_account_service.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/database/app_database.dart'
    show AppDatabase;
import 'package:birdbreeder/services/images/device_local_images.dart';
import 'package:birdbreeder/services/server/client_version.dart';
import 'package:birdbreeder/services/server/server_config.dart';
import 'package:birdbreeder/services/sync/bird_limit.dart';
import 'package:birdbreeder/services/sync/image_sync.dart';
import 'package:birdbreeder/services/sync/image_sync_hub.dart';
import 'package:birdbreeder/services/sync/plan_usage.dart';
import 'package:birdbreeder/services/sync/supabase_remote_images.dart';
import 'package:birdbreeder/services/sync/supabase_sync_server_info.dart';
import 'package:birdbreeder/services/sync/sync_cleanup.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:birdbreeder/services/transfer/supabase_transfer_service.dart';
import 'package:birdbreeder/services/transfer/transfer_auto_reconcile.dart';
import 'package:birdbreeder/services/transfer/transfer_reconciler.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:birdbreeder/services/workspace/shared_bestand_loader.dart';
import 'package:birdbreeder/services/workspace/shared_bestand_service.dart';
import 'package:birdbreeder/services/workspace/supabase_shared_bestand_service.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

bool _supabaseInitialized = false;

/// Registers the optional online services next to the local ones.
///
/// Additive by design (B-13): without a configured server, or when the server
/// SDK fails to start, nothing is registered and the app stays local-only.
/// Features check `GetIt.isRegistered<AccountService>()` before they show.
///
/// [version] is sent with every request; it is read from the installed app
/// when not given.
Future<void> registerCloud(
  GetIt locator,
  ServerConfig config, {
  ClientVersion? version,
}) async {
  if (!config.isConfigured || locator.isRegistered<AccountService>()) return;
  try {
    final clientVersion =
        version ?? await ClientVersion.load(locator<SharedPreferences>());
    // A backup restore resets the locator and registers again; the SDK itself
    // may only be initialised once per process.
    if (!_supabaseInitialized) {
      await Supabase.initialize(
        url: config.url,
        publishableKey: config.publishableKey,
        headers: clientVersion.headers,
      );
      _supabaseInitialized = true;
    }
    final client = Supabase.instance.client;
    locator
      ..registerSingleton(clientVersion)
      ..registerSingleton<AccountService>(
        SupabaseAccountService(
          client,
          recoveryClient: () => GoTrueClient(
            url: '${config.url}/auth/v1',
            headers: {
              ...clientVersion.headers,
              'apikey': config.publishableKey,
            },
            autoRefreshToken: false,
            flowType: AuthFlowType.implicit,
          ),
          providers: () => fetchSignInProviders(
            config.url,
            {...clientVersion.headers, 'apikey': config.publishableKey},
          ),
        ),
      )
      ..registerSingleton<TransferService>(
        SupabaseTransferService(
          client,
          () => locator<WorkspaceService>().id(),
        ),
      )
      ..registerSingleton<TransferReconciler>(
        TransferReconciler(
          transfers: locator<TransferService>(),
          birds: locator<ICrudRepository<Bird>>(),
          contacts: locator<ICrudRepository<Contact>>(),
          finances: locator<ICrudRepository<Finance>>(),
        ),
      )
      ..registerSingleton<TransferAutoReconcile>(
        _autoReconcile(locator),
        // A backup restore resets the locator; the old trigger must stop
        // before it writes into the replaced database.
        dispose: (trigger) => trigger.dispose(),
      )
      ..registerSingleton(
        SyncLink(
          locator<SharedPreferences>(),
          sharedBestand: locator<ActiveBestand>().sharedId,
        ),
      )
      ..registerSingleton(
        BirdLimit(
          locator<SharedPreferences>(),
          locator<SyncLink>(),
          sharedBestand: locator<ActiveBestand>().sharedId,
        ),
      )
      ..registerSingleton(ImageSyncHub())
      ..registerSingleton(
        SyncCleanup(
          locator<AppDatabase>(),
          tracker: locator<SyncTracker>(),
        ),
      )
      ..registerSingleton(
        DuplicatesCubit(locator<SyncCleanup>()),
        dispose: (duplicates) => duplicates.close(),
      )
      ..registerSingleton<SyncCubit>(
        SyncCubit(
          account: locator<AccountService>(),
          tracker: locator<SyncTracker>(),
          connect: (user) => _connectSync(
            locator,
            config,
            client,
            clientVersion,
            user,
          ),
          afterSync: (engine) async {
            // Records first: a merged or trashed bird changes which photos
            // the photo sync moves.
            await locator<SyncCleanup>().run();
            await locator<PlanUsageCubit>().refresh();
            await _syncPhotos(locator, client, engine);
          },
          reload: (userId) => locator<SyncLinker>().reload(userId),
          onGone: () => _leaveGone(locator),
        ),
        // Stops before a backup restore replaces the database it writes to.
        dispose: (sync) => sync.close(),
      )
      ..registerSingleton(
        PlanUsageCubit(
          () => _planUsage(client, locator<ActiveBestand>().sharedId),
          limit: locator<BirdLimit>(),
        ),
        dispose: (usage) => usage.close(),
      );
    locator
      ..registerSingleton<SharedBestandService>(
        SupabaseSharedBestandService(client),
      )
      ..registerSingleton(
        SharedBestandLoader(
          prefs: locator<SharedPreferences>(),
          linkerFor: (database, workspace, link, id) => SyncLinker(
            database: database,
            workspace: workspace,
            link: link,
            server: SupabaseSyncServerInfo(client, sharedBestand: id),
            engineFor: (workspaceId) => SyncEngine(
              db: database,
              transport: _transport(config, client, clientVersion),
              workspaceId: workspaceId,
              deviceId: link.deviceId(),
            ),
          ),
        ),
      );
    locator.registerSingleton(
      SyncLinker(
        database: locator<AppDatabase>(),
        workspace: locator<WorkspaceService>(),
        link: locator<SyncLink>(),
        server: SupabaseSyncServerInfo(
          client,
          sharedBestand: locator<ActiveBestand>().sharedId,
        ),
        engineFor: (workspaceId) => SyncEngine(
          db: locator<AppDatabase>(),
          transport: _transport(config, client, clientVersion),
          workspaceId: workspaceId,
          deviceId: locator<SyncLink>().deviceId(),
        ),
        backup: kIsWeb ? null : BackupService.createSnapshot,
      ),
    );
    unawaited(locator<SyncCubit>().start());
  } on Object catch (error, stackTrace) {
    developer.log(
      'Server unavailable, staying local-only',
      name: 'birdbreeder.cloud',
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }
}

/// Opens the sync engine for [user] once this device is linked to the
/// account; linking itself is the first upload or download (package 4.2).
Future<SyncEngine?> _connectSync(
  GetIt locator,
  ServerConfig config,
  SupabaseClient client,
  ClientVersion version,
  AccountUser user,
) async {
  final link = locator<SyncLink>();
  if (link.linkedUser != user.id) return null;
  final engine = SyncEngine(
    db: locator<AppDatabase>(),
    transport: _transport(config, client, version),
    workspaceId: await locator<WorkspaceService>().id(),
    deviceId: link.deviceId(),
  );
  await engine.open();
  return engine;
}

/// Imports accepted transfers into the own Bestand; a shared Bestand gets
/// none, since transfers belong to the account's own Bestand (B-91).
TransferAutoReconcile _autoReconcile(GetIt locator) {
  final trigger = TransferAutoReconcile(
    account: locator<AccountService>(),
    reconciler: locator<TransferReconciler>(),
  );
  if (!locator<ActiveBestand>().isShared) trigger.start();
  return trigger;
}

/// Separates this device from a Bestand the server no longer serves it: the
/// own one stays as a Bestand of its own, a shared one is forgotten and the
/// app starts again on the own Bestand.
Future<void> _leaveGone(GetIt locator) async {
  final shared = locator<ActiveBestand>().sharedId;
  if (shared == null) return locator<SyncLinker>().detach();
  await locator<SharedBestandLoader>().forget(shared);
  // Outside the sync's own call chain, which the restart closes.
  unawaited(Future(restartApp));
}

SyncTransport _transport(
  ServerConfig config,
  SupabaseClient client,
  ClientVersion version,
) =>
    SupabaseRpcTransport(
      baseUrl: config.url,
      anonKey: config.publishableKey,
      accessToken: () async => client.auth.currentSession?.accessToken ?? '',
      headers: version.headers,
    );

/// Moves the photo files of [engine]'s Bestand after the records (4.3).
Future<void> _syncPhotos(
  GetIt locator,
  SupabaseClient client,
  SyncEngine engine,
) async {
  final hub = locator<ImageSyncHub>();
  final images = hub.active?.workspaceId == engine.workspaceId
      ? hub.active!
      : ImageSync(
          database: locator<AppDatabase>(),
          remote: SupabaseRemoteImages(client),
          local: const DeviceLocalImages(),
          workspaceId: engine.workspaceId,
          imageLimit: () async =>
              (await locator<SyncLinker>().server.myBestand())
                  ?.maxImagesPerBird,
        );
  hub.active = images;
  await images.run();
}

/// The plan usage of the Bestand shown, `null` without one.
Future<PlanUsage?> _planUsage(SupabaseClient client, String? shared) async {
  if (client.auth.currentSession == null) return null;
  final answer = await SupabaseSyncServerInfo.readBestand(client, shared);
  return answer is Map<String, dynamic>
      ? PlanUsage.fromWorkspace(answer)
      : null;
}
