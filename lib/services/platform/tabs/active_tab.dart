/// Keeps the web app active in one browser tab at a time.
///
/// The native apps run once per device, so there every claim succeeds.
library;

export 'active_tab_native.dart'
    if (dart.library.js_interop) 'active_tab_web.dart';

/// What `claimActiveTab` found when the page started.
enum TabClaim {
  /// This tab runs the app.
  active,

  /// Another tab runs the app already.
  inUse,

  /// This tab ran the app until another tab took it over.
  yielded,
}
