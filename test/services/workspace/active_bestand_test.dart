import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  test('the own Bestand keeps the database it always had', () {
    final active = ActiveBestand(prefs);
    expect(active.isShared, isFalse);
    expect(active.databaseName, 'birdbreeder');
  });

  test('a shared Bestand opens a database of its own', () async {
    final active = ActiveBestand(prefs);
    await active.select('ws-1');
    expect(active.sharedId, 'ws-1');
    expect(active.databaseName, 'birdbreeder-ws-1');
    await active.select(null);
    expect(active.isShared, isFalse);
  });

  test('a forgotten Bestand is deleted on a later start', () async {
    final active = ActiveBestand(prefs);
    await active.select('ws-1');
    await active.forget('ws-1');
    await active.forget('ws-2');
    expect(active.isShared, isFalse, reason: 'forgetting the shown one');

    final deleted = <String>[];
    await active.deleteForgotten((name) async => deleted.add(name));
    expect(deleted, ['birdbreeder-ws-1', 'birdbreeder-ws-2']);
    deleted.clear();
    await active.deleteForgotten((name) async => deleted.add(name));
    expect(deleted, isEmpty);
  });

  test('joining again keeps a forgotten Bestand', () async {
    final active = ActiveBestand(prefs);
    await active.forget('ws-1');
    await active.select('ws-1');
    await active.select(null);
    final deleted = <String>[];
    await active.deleteForgotten((name) async => deleted.add(name));
    expect(deleted, isEmpty);
  });

  test('a failed deletion is tried again', () async {
    final active = ActiveBestand(prefs);
    await active.forget('ws-1');
    await active.deleteForgotten((_) async => throw Exception('busy'));
    final deleted = <String>[];
    await active.deleteForgotten((name) async => deleted.add(name));
    expect(deleted, ['birdbreeder-ws-1']);
  });

  test('every Bestand remembers its own account link', () async {
    await SyncLink(prefs).setLinkedUser('me');
    await SyncLink(prefs, sharedBestand: 'ws-1').setLinkedUser('me-too');
    expect(SyncLink(prefs).linkedUser, 'me');
    expect(SyncLink(prefs, sharedBestand: 'ws-1').linkedUser, 'me-too');
    expect(SyncLink(prefs, sharedBestand: 'ws-2').linkedUser, isNull);
  });

  test('lists the shared Bestände on this device, not forgotten ones',
      () async {
    final active = ActiveBestand(prefs);
    await SyncLink(prefs, sharedBestand: 'ws-1').setLinkedUser('u');
    await SyncLink(prefs, sharedBestand: 'ws-2').setLinkedUser('u');
    await SyncLink(prefs).setLinkedUser('u');
    await active.select('ws-3');
    expect(active.sharedOnDevice, {'ws-1', 'ws-2', 'ws-3'});

    await active.forget('ws-2');
    expect(active.sharedOnDevice, {'ws-1', 'ws-3'});
  });

  test('signing out forgets and unlinks every shared Bestand', () async {
    final active = ActiveBestand(prefs);
    await SyncLink(prefs, sharedBestand: 'ws-1').setLinkedUser('u');
    await SyncLink(prefs).setLinkedUser('u');
    await active.select('ws-2');

    await active.forgetAllShared();

    expect(active.sharedOnDevice, isEmpty);
    expect(active.isShared, isFalse);
    expect(SyncLink(prefs, sharedBestand: 'ws-1').linkedUser, isNull);
    expect(SyncLink(prefs).linkedUser, 'u', reason: 'the own link stays');
    final deleted = <String>[];
    await active.deleteForgotten((name) async => deleted.add(name));
    expect(deleted, unorderedEquals(['birdbreeder-ws-1', 'birdbreeder-ws-2']));
  });

  test('recognises the database of every Bestand', () {
    expect(ActiveBestand.isBestandDatabase('birdbreeder'), isTrue);
    expect(ActiveBestand.isBestandDatabase('birdbreeder-ws-1'), isTrue);
    expect(ActiveBestand.isBestandDatabase('birdbreeder_images'), isFalse);
    expect(ActiveBestand.isBestandDatabase('other'), isFalse);
  });
}
