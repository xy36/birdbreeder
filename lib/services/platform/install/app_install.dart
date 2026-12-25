/// Installing the web app as an app of its own on the device.
///
/// The native apps are installed already, so their version offers nothing.
library;

export 'app_install_native.dart'
    if (dart.library.js_interop) 'app_install_web.dart';
