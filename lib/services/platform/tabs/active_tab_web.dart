import 'dart:async';
import 'dart:developer' as developer;
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:birdbreeder/services/platform/tabs/active_tab.dart';
import 'package:web/web.dart' as web;

/// The Web Lock the active tab holds for as long as its page lives.
const _lockName = 'birdbreeder-active-tab';

/// The channel a tab uses to ask the active one to step back.
const _channelName = 'birdbreeder-tabs';

/// The only message sent on [_channelName].
const _takeOverMessage = 'take-over';

/// Marks, for one reload, a tab that gave the app to another tab.
const _yieldedKey = 'birdbreeder.tab_yielded';

bool _waitingForLock = false;

/// Tries to make this tab the one that runs the app (B-83).
///
/// Two tabs on one database would show each other's changes late, sync
/// twice and, after an update, run an old app on a migrated schema. The
/// active tab therefore holds a Web Lock until its page goes away. Browsers
/// without Web Locks run the app in every tab, as before.
Future<TabClaim> claimActiveTab() async {
  final session = web.window.sessionStorage;
  if (session.getItem(_yieldedKey) != null) {
    session.removeItem(_yieldedKey);
    return TabClaim.yielded;
  }
  if (!web.window.navigator.has('locks')) return TabClaim.active;
  final granted = Completer<bool>();
  web.window.navigator.locks.request(
    _lockName,
    web.LockOptions(ifAvailable: true),
    ((web.Lock? lock) {
      granted.complete(lock != null);
      // Held until the page unloads: this future never completes.
      return lock == null ? null : Completer<void>().future.toJS;
    }).toJS,
  );
  if (!await granted.future) return TabClaim.inUse;
  _stepBackWhenAsked();
  return TabClaim.active;
}

/// Asks the active tab to step back and reloads this one once it has.
///
/// Without an active tab, for example after it was closed, the reload
/// follows at once.
void takeOverActiveTab() {
  web.BroadcastChannel(_channelName)
    ..postMessage(_takeOverMessage.toJS)
    ..close();
  if (_waitingForLock || !web.window.navigator.has('locks')) return;
  _waitingForLock = true;
  web.window.navigator.locks.request(
    _lockName,
    ((web.Lock? lock) {
      // Released right away: the reloaded page claims it again.
      web.window.location.reload();
      return null;
    }).toJS,
  );
}

/// Reloads into the paused state when another tab takes over.
///
/// The reload ends this page, which frees the lock and closes the database
/// without leaving timers or queries behind.
void _stepBackWhenAsked() {
  web.BroadcastChannel(_channelName).onmessage = ((web.MessageEvent event) {
    if (event.data.dartify() != _takeOverMessage) return;
    developer.log('Another tab took over', name: 'birdbreeder.tabs');
    web.window.sessionStorage.setItem(_yieldedKey, '1');
    web.window.location.reload();
  }).toJS;
}
