/// Picks the cloud-folder backend of the platform the app is built for.
///
/// The browser has no cloud folder, and the Android backend's native code
/// does not compile there, so the web build gets a stub;
/// `CloudBackupManager.isSupported` keeps it from ever being called.
library;

export 'platform_cloud_backup_target_native.dart'
    if (dart.library.js_interop) 'platform_cloud_backup_target_web.dart';
