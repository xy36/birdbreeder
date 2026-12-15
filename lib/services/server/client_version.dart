import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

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
  static Future<ClientVersion> load() async {
    final info = await PackageInfo.fromPlatform();
    return ClientVersion(version: info.version, platform: currentPlatform());
  }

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

  /// The request headers that carry the version, empty in the browser.
  ///
  /// Supabase's API gateway does not list custom headers in its CORS
  /// answer, so the browser would block every request that carries them.
  /// The web app needs no version check: a reload always loads the newest
  /// deployment, and the update banner asks for it (B-82).
  Map<String, String> get headers => platform == 'web'
      ? const {}
      : {
          'x-birdbreeder-version': version,
          'x-birdbreeder-platform': platform,
        };
}
