import 'package:flutter/foundation.dart';

/// Which platform the app runs on, readable in the browser too.
///
/// `Platform` from `dart:io` throws on the web, so code shared with the web
/// app asks here instead. It follows Flutter's [defaultTargetPlatform], which
/// widget tests can pin with `debugDefaultTargetPlatformOverride`.
abstract final class AppPlatform {
  /// Whether the app runs in a browser.
  static bool get isWeb => kIsWeb;

  /// Whether the app runs natively on iOS.
  static bool get isIOS =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  /// Whether the app runs natively on Android.
  static bool get isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
}
