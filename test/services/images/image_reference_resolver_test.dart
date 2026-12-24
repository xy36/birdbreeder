import 'dart:io';

import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/images/image_reference_resolver.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Every Bestand on the device has its own database but all share one photo
/// store (B-91): the clean-up must see the photos of all of them, a backup
/// only those of the own one.
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory folder;
  late SharedPreferences prefs;
  late ActiveBestand active;

  AppDatabase open(String name) =>
      AppDatabase.forTesting(NativeDatabase(File('${folder.path}/$name')));

  Future<void> photo(String name, String hash) async {
    final db = open(name);
    await db.customStatement(
      'INSERT INTO bird_images (id, bird, hash, position) VALUES (?, ?, ?, 0)',
      [hash, 'b', hash],
    );
    await db.close();
  }

  Future<void> run(String name) async {
    final db = open(name);
    s1.registerSingleton<AppDatabase>(db);
    addTearDown(db.close);
  }

  setUp(() async {
    folder = await Directory.systemTemp.createTemp('bestands');
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    active = ActiveBestand(prefs);
    await s1.reset();
    s1.registerSingleton(active);
    ImageReferenceResolver.openNamed = open;
    await photo('birdbreeder', 'own');
    await photo('birdbreeder-ws-1', 'shared');
    await photo('birdbreeder-ws-2', 'left');
    await SyncLink(prefs, sharedBestand: 'ws-1').setLinkedUser('u');
    await active.forget('ws-2');
  });

  tearDown(() async {
    await s1.reset();
    ImageReferenceResolver.openNamed = AppDatabase.new;
    await folder.delete(recursive: true);
  });

  test('a contact photo is kept, backed up and gets a preview', () async {
    final db = open('birdbreeder');
    await db.customStatement(
      "INSERT INTO contacts (id, photo_hash) VALUES ('c1', 'face'), "
      "('c2', NULL)",
    );
    await db.close();
    await run('birdbreeder');

    expect(await ImageReferenceResolver.referencedHashes(), {'own', 'face'});
    expect(await ImageReferenceResolver.previewedHashes(), {'own', 'face'});
  });

  test('in the own Bestand the clean-up keeps the shared photos', () async {
    await run('birdbreeder');

    expect(await ImageReferenceResolver.referencedHashes(), {'own'});
    expect(
      await ImageReferenceResolver.referencedHashesOnDevice(),
      {'own', 'shared'},
      reason: 'a forgotten Bestand goes with its photos',
    );
  });

  test('in a shared Bestand backups take the own photos', () async {
    await active.select('ws-1');
    await run('birdbreeder-ws-1');

    expect(await ImageReferenceResolver.referencedHashes(), {'own'});
    expect(
      await ImageReferenceResolver.referencedHashesOnDevice(),
      {'own', 'shared'},
    );
  });
}
