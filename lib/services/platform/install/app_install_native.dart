import 'package:birdbreeder/services/platform/install/install_way.dart';
import 'package:flutter/foundation.dart';

/// How the app can be installed; always null in the native apps.
ValueListenable<InstallWay?> get installWay => _none;

final _none = ValueNotifier<InstallWay?>(null);

/// Opens the browser's install dialog; does nothing in the native apps.
Future<void> promptInstall() async {}
