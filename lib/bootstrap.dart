import 'dart:async';
import 'dart:developer';

import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/backup/cloud/cloud_backup_manager.dart';
import 'package:birdbreeder/services/fonts/bundled_fonts.dart';
import 'package:birdbreeder/services/images/image_reference_resolver.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/thumbnails.dart';
import 'package:birdbreeder/services/initialization_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/locale/locale_service.dart';
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:birdbreeder/services/platform/browser_data/browser_data.dart';
import 'package:birdbreeder/services/platform/tabs/active_tab.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/widgets/environment_banner.dart';
import 'package:birdbreeder/shared/widgets/tab_in_use_app.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class AppBlocObserver extends BlocObserver {
  Logger get logger => s1.get<LoggingService>().logger;

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    if (bloc is BirdBreederCubit) {
      logger.d(
        '[${bloc.runtimeType}] '
        '${_short(change.currentState)} \n→ ${_short(change.nextState)}',
      );
    }
    super.onChange(bloc, change);
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    logger.e(
      '[${bloc.runtimeType}] ERROR: $error',
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }
}

// Hilfsfunktion: kürzt lange States (Listen nur als Count)
String _short(Object? state) {
  if (state is BirdBreederState) {
    return state.short();
  }
  return state.toString();
}

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();
  BundledFonts.configure();

  // Before anything reads the stored data: another tab may own it, and a
  // scheduled reset must delete it while nothing holds it open.
  final claim = await claimActiveTab();
  if (claim == TabClaim.active) await resetBrowserDataIfScheduled();

  // Applies the persisted language choice, falling back to the device language
  // and keeping up with system language changes while the app runs.
  await LocaleService.applyPersisted();

  if (claim != TabClaim.active) {
    runApp(
      TranslationProvider(
        child: TabInUseApp(yielded: claim == TabClaim.yielded),
      ),
    );
    return;
  }

  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };

  // Initialize the application
  await InitializationService.initialize();

  // Initialize the Dependency Injection (local mode only)
  await initializeDependencyInjection();

  // Snapshots live in the documents folder, which the browser does not have;
  // there the clean-up runs on its own.
  if (AppPlatform.isWeb) {
    unawaited(_keepBrowserData());
    unawaited(_collectOrphanImages());
  } else {
    unawaited(_maybeAutoSnapshot());
  }
  unawaited(_backfillThumbnails());

  Bloc.observer = AppBlocObserver();

  runApp(
    EnvironmentBanner(
      child: TranslationProvider(child: await builder()),
    ),
  );
}

/// Asks the browser not to evict the database and photos.
Future<void> _keepBrowserData() async {
  final kept = await requestPersistentStorage();
  s1.get<LoggingService>().logger.i('Persistent browser storage: $kept');
}

/// Deletes photos no record references any more, in the browser.
///
/// The apps do this after the automatic snapshot, which also keeps the photos
/// of older snapshots; the browser keeps no snapshots.
Future<void> _collectOrphanImages() async {
  final logger = s1.get<LoggingService>().logger;
  try {
    final deleted = await ImageStore.gc(
      await ImageReferenceResolver.referencedHashesOnDevice(),
    );
    if (deleted > 0) logger.i('Deleted $deleted unused photos');
  } on Object catch (e, st) {
    logger.w('Photo clean-up failed: $e', error: e, stackTrace: st);
  }
}

/// Makes the list previews that older photos and restored backups lack.
Future<void> _backfillThumbnails() async {
  final logger = s1.get<LoggingService>().logger;
  try {
    final hashes = await ImageReferenceResolver.birdImageHashes();
    final made = await Thumbnails.backfill(hashes);
    if (made > 0) logger.i('Made $made photo previews');
  } on Object catch (e, st) {
    logger.w('Photo previews failed: $e', error: e, stackTrace: st);
  }
}

Future<void> _maybeAutoSnapshot() async {
  final logger = s1.get<LoggingService>().logger;
  try {
    if (await BackupService.shouldAutoSnapshot()) {
      final snapshot = await BackupService.createSnapshot();
      await BackupService.rotateSnapshots();
      if (await CloudBackupManager.isEnabled()) {
        await CloudBackupManager.syncSnapshot(snapshot);
      }
      // Safe point to reclaim orphaned image blobs (post-rotation, never
      // during restore). Blobs of the kept snapshots stay, so restoring one
      // still finds its photos.
      await ImageStore.gc({
        ...await ImageReferenceResolver.referencedHashesOnDevice(),
        ...await BackupService.imageHashesInSnapshots(),
      });
    }
  } on Object catch (e, st) {
    logger.w('Auto-snapshot failed: $e', error: e, stackTrace: st);
  }
}
