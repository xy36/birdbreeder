import 'package:birdbreeder/services/platform/tabs/active_tab.dart';

/// Every native app runs alone on its device.
Future<TabClaim> claimActiveTab() async => TabClaim.active;

/// Nothing to take over outside the browser.
void takeOverActiveTab() {}
