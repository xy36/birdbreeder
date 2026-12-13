import 'package:birdbreeder/services/database/app_database.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'large_flock.dart';
import 'test_repositories.dart';

void main() {
  final flock = LargeFlock.build();
  final r = flock.resources;

  test('has the requested size', () {
    expect(r.birds, hasLength(500));
    expect(r.birdImages, hasLength(1000));
    expect(flock.images, hasLength(1000));
    expect(r.breedingPairs, isNotEmpty);
    expect(r.eggs.length, greaterThan(r.birds.length ~/ 2));
  });

  test('the same seed builds the same flock', () {
    expect(LargeFlock.build().resources, r);
    expect(LargeFlock.build(seed: 2).resources, isNot(r));
  });

  test('every reference points at a record of the set', () {
    final birds = {for (final b in r.birds) b.id};
    final contacts = {for (final c in r.contacts) c.id};
    final broods = {for (final b in r.broods) b.id};
    final pairs = {for (final p in r.breedingPairs) p.id};
    for (final b in r.birds) {
      if (b.fatherId case final id?) expect(birds, contains(id));
      if (b.motherId case final id?) expect(birds, contains(id));
      if (b.broodId case final id?) expect(broods, contains(id));
      if (b.ownerId case final id?) expect(contacts, contains(id));
      if (b.soldToId case final id?) expect(contacts, contains(id));
    }
    for (final p in r.breedingPairs) {
      expect(birds, containsAll([p.fatherId, p.motherId]));
    }
    for (final b in r.broods) {
      expect(pairs, contains(b.breedingPair));
    }
    for (final e in r.eggs) {
      expect(broods, contains(e.broodId));
      if (e.birdId case final id?) expect(birds, contains(id));
    }
    for (final i in r.birdImages) {
      expect(birds, contains(i.birdId));
      expect(flock.images, contains(i.hash));
    }
  });

  test('pedigrees run several generations and parents are older', () {
    final byId = {for (final b in r.birds) b.id: b};
    int depth(String? id) {
      final bird = id == null ? null : byId[id];
      if (bird == null) return 0;
      return 1 +
          [depth(bird.fatherId), depth(bird.motherId)].reduce(
            (a, b) => a > b ? a : b,
          );
    }

    for (final b in r.birds.where((b) => b.fatherId != null)) {
      expect(b.hatchedAt!.isAfter(byId[b.fatherId]!.hatchedAt!), isTrue);
      expect(b.hatchedAt!.isAfter(byId[b.motherId]!.hatchedAt!), isTrue);
    }
    final deepest = r.birds.map((b) => depth(b.id)).reduce(
          (a, b) => a > b ? a : b,
        );
    expect(deepest, greaterThanOrEqualTo(4));
  });

  test('image files match their hashes', () {
    for (final MapEntry(:key, :value) in flock.images.entries) {
      expect(sha256.convert(value).toString(), key);
    }
  });

  test('the whole flock fits through the app repositories', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repositories = TestRepositories(database);

    await repositories.seed(r);
    final loaded = await repositories.load();

    expect(loaded.birds, hasLength(r.birds.length));
    expect(loaded.eggs, hasLength(r.eggs.length));
    expect(loaded.birdImages, hasLength(r.birdImages.length));
    expect(loaded.healthRecords, hasLength(r.healthRecords.length));
    final own = loaded.contacts.singleWhere((c) => c.isAppUser);
    expect(own.id, flock.ownContactId);
  });
}
