import 'dart:developer' as developer;
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:birdbreeder/services/platform/install/install_way.dart';
import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

/// The dialog `flutter_bootstrap.js` kept.
@JS('birdbreederInstallPrompt')
external JSObject? _prompt;

/// Safari's own sign that the page runs as an installed app.
@JS('navigator.standalone')
external JSBoolean? get _standalone;

/// How the app can be installed; null once it runs installed.
ValueListenable<InstallWay?> get installWay => _way;

final ValueNotifier<InstallWay?> _way = _watch();

ValueNotifier<InstallWay?> _watch() {
  final way = ValueNotifier(_current());
  web.window
    ..addEventListener(
      'birdbreeder-install-prompt',
      ((web.Event _) {
        way.value = _current();
      }).toJS,
    )
    ..addEventListener(
      'appinstalled',
      ((web.Event _) {
        _prompt = null;
        way.value = null;
      }).toJS,
    );
  return way;
}

InstallWay? _current() {
  final installed = (_standalone?.toDart ?? false) ||
      web.window.matchMedia('(display-mode: standalone)').matches;
  if (installed) return null;
  if (_prompt != null) return InstallWay.prompt;
  final navigator = web.window.navigator;
  return InstallWay.guess(
    userAgent: navigator.userAgent,
    touchPoints: navigator.maxTouchPoints,
  );
}

/// Opens the browser's install dialog.
///
/// The browser allows it once per offer and only right after a tap. If it is
/// dismissed, [installWay] falls back to the steps in the browser's menu.
Future<void> promptInstall() async {
  final prompt = _prompt;
  if (prompt == null) return;
  _prompt = null;
  try {
    await prompt.callMethod<JSPromise>('prompt'.toJS).toDart;
  } on Object catch (error) {
    developer.log(
      'The install dialog did not open',
      name: 'birdbreeder.install',
      level: 900,
      error: error,
    );
  }
  if (_way.value != null) _way.value = _current();
}
