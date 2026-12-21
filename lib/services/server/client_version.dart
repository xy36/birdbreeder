import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The App Store id of the iOS app, set at build time.
const appStoreId = String.fromEnvironment('BIRDBREEDER_APP_STORE_ID');

/// The app's version and platform, sent with every server request.
///
/// The server compares them with its minimum version (B-62) and answers
/// HTTP 426 to apps that are too old.
class ClientVersion {
  /// Creates the version [version] on [platform].
  const ClientVersion({required this.version, required this.platform});

  /// Reads the installed app's version.
  ///
  /// The browser asks the server for it, which fails offline; the version of
  /// the last start in [prefs] stands in then, so the app still knows its
  /// account and records changes for the next sync.
  static Future<ClientVersion> load(
    SharedPreferences prefs, {
    Future<PackageInfo> Function() read = PackageInfo.fromPlatform,
  }) async {
    var version = '';
    try {
      version = (await read()).version;
    } on Object catch (error) {
      developer.log(
        'App version unreadable, using the last known one',
        name: 'birdbreeder.cloud',
        error: error,
      );
    }
    if (version.isEmpty) {
      version = prefs.getString(_versionKey) ?? '';
    } else {
      await prefs.setString(_versionKey, version);
    }
    return ClientVersion(version: version, platform: currentPlatform());
  }

  static const _versionKey = 'last_app_version';

  /// The platform name the server's `min_version` uses.
  static String currentPlatform() => kIsWeb
      ? 'web'
      : switch (defaultTargetPlatform) {
          TargetPlatform.android => 'android',
          TargetPlatform.iOS => 'ios',
          TargetPlatform.macOS => 'macos',
          TargetPlatform.windows => 'windows',
          TargetPlatform.linux => 'linux',
          TargetPlatform.fuchsia => 'fuchsia',
        };

  /// Version such as `1.20.0`.
  final String version;

  /// Platform such as `android`, `ios` or `web`.
  final String platform;

  /// Where this app is updated: the store page on Android and iOS, `null`
  /// elsewhere (the web app updates by reloading).
  Uri? get storeUrl => switch (platform) {
        'android' => Uri.parse(
            'https://play.google.com/store/apps/details?id=com.xy36.birdbreeder',
          ),
        'ios' when appStoreId.isNotEmpty =>
          Uri.parse('https://apps.apple.com/app/id$appStoreId'),
        _ => null,
      };

  /// The request headers that carry the version.
  Map<String, String> get headers => {
        'x-birdbreeder-version': version,
        'x-birdbreeder-platform': platform,
      };
}
