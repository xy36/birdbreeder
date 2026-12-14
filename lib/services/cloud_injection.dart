import 'dart:developer' as developer;

import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/account/supabase_account_service.dart';
import 'package:birdbreeder/services/server/server_config.dart';
import 'package:birdbreeder/services/transfer/supabase_transfer_service.dart';
import 'package:birdbreeder/services/transfer/transfer_auto_reconcile.dart';
import 'package:birdbreeder/services/transfer/transfer_reconciler.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

bool _supabaseInitialized = false;

/// Registers the optional online services next to the local ones.
///
/// Additive by design (B-13): without a configured server, or when the server
/// SDK fails to start, nothing is registered and the app stays local-only.
/// Features check `GetIt.isRegistered<AccountService>()` before they show.
Future<void> registerCloud(GetIt locator, ServerConfig config) async {
  if (!config.isConfigured || locator.isRegistered<AccountService>()) return;
  try {
    // A backup restore resets the locator and registers again; the SDK itself
    // may only be initialised once per process.
    if (!_supabaseInitialized) {
      await Supabase.initialize(
        url: config.url,
        publishableKey: config.publishableKey,
      );
      _supabaseInitialized = true;
    }
    final client = Supabase.instance.client;
    locator
      ..registerSingleton<AccountService>(SupabaseAccountService(client))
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
        TransferAutoReconcile(
          account: locator<AccountService>(),
          reconciler: locator<TransferReconciler>(),
        )..start(),
        // A backup restore resets the locator; the old trigger must stop
        // before it writes into the replaced database.
        dispose: (trigger) => trigger.dispose(),
      );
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
