import 'dart:io';

import 'package:birdbreeder/features/reminders/data/bestand_reminder_sources.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The reminders cover every Bestand on the device (B-93), so the ones not
/// shown are read from their own databases.
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory folder;
  late ActiveBestand active;

  AppDatabase open(String name) =>
      AppDatabase.forTesting(NativeDatabase(File('${folder.path}/$name')));

  Future<void> seed(String name, String owner, int eggs) async {
    final db = open(name);
    await db.customStatement(
      'INSERT INTO contacts (id, first_name, last_name, is_app_user) '
      "VALUES ('me', ?, 'Muster', 1)",
      [owner],
    );
    for (var i = 0; i < eggs; i++) {
      await db.customStatement(
        'INSERT INTO eggs (id, brood, number, laid_at) '
        "VALUES (?, 'brood', ?, 1764547200)",
        ['egg-$i', i + 1],
      );
    }
    await db.close();
  }

  BestandReminderSources sources() => BestandReminderSources(
        active: active,
        logging: LoggingService(),
        open: open,
      );

  setUp(() async {
    folder = await Directory.systemTemp.createTemp('reminders');
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    active = ActiveBestand(prefs);
    await seed('birdbreeder', 'Ben', 1);
    await seed('birdbreeder-ws-1', 'Anna', 2);
    await seed('birdbreeder-ws-2', 'Karl', 3);
    await SyncLink(prefs, sharedBestand: 'ws-1').setLinkedUser('u');
    await SyncLink(prefs, sharedBestand: 'ws-2').setLinkedUser('u');
  });

  tearDown(() => folder.delete(recursive: true));

  test('in the own Bestand it reads the shared ones', () async {
    final others = await sources().read();

    expect(others.map((o) => o.sharedId), unorderedEquals(['ws-1', 'ws-2']));
    final anna = others.firstWhere((o) => o.sharedId == 'ws-1');
    expect(anna.ownerName, 'Anna Muster');
    expect(anna.resources.eggs, hasLength(2));
  });

  test('in a shared Bestand it reads the own one and the others', () async {
    await active.select('ws-1');

    final others = await sources().read();

    expect(others.map((o) => o.sharedId), [null, 'ws-2']);
    expect(others.first.resources.eggs, hasLength(1));
  });

  test('a forgotten Bestand brings no reminders', () async {
    await active.forget('ws-2');

    final others = await sources().read();

    expect(others.map((o) => o.sharedId), ['ws-1']);
  });
}
