import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;
import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fixtures/test_repositories.dart';

/// Acceptance of package 2.4: a deleted bird comes back with its photos
/// and health records, also in what the app shows.
void main() {
  late local_db.AppDatabase db;
  late TestRepositories repositories;
  late TrashService trash;
  late BirdBreederCubit cubit;

  setUp(() async {
    db = local_db.AppDatabase.forTesting(NativeDatabase.memory());
    repositories = TestRepositories(db);
    trash = TrashService(db);
    cubit = BirdBreederCubit(
      repositories.pairs,
      repositories.birds,
      repositories.contacts,
      repositories.colors,
      repositories.cages,
      repositories.species,
      repositories.broods,
      repositories.eggs,
      repositories.finances,
      repositories.financeCategories,
      repositories.images,
      repositories.health,
      trash: trash,
    );
  });
  tearDown(() async {
    await cubit.close();
    await db.close();
  });

  Future<Bird> seedBird() async {
    final bird = (await repositories.birds
            .create(Bird.create().copyWith(ringNumber: 'DE-1')))
        .asValue!
        .value;
    for (final (position, hash) in ['h1', 'h2'].indexed) {
      await repositories.images.create(
        BirdImage.create(birdId: bird.id, hash: hash, position: position),
      );
    }
    await repositories.health.create(
      HealthRecord.create(
        birdId: bird.id,
        kind: HealthRecordKind.vaccination,
        date: DateTime(2026, 5),
      ),
    );
    return bird;
  }

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('a deleted bird returns with its photos and health records', () async {
    final bird = await seedBird();
    await cubit.initialLoad();
    expect(cubit.state.birdBreederResources.birdImages, hasLength(2));

    await cubit.deleteBird(bird);

    var resources = cubit.state.birdBreederResources;
    expect(resources.birds, isEmpty);
    expect(resources.birdImages, isEmpty);
    expect(resources.healthRecords, isEmpty);

    await trash.restore(TrashKind.bird, bird.id);
    await settle();

    resources = cubit.state.birdBreederResources;
    expect(resources.birds.map((b) => b.id), [bird.id]);
    expect(resources.birdImages, hasLength(2));
    expect(resources.healthRecords, hasLength(1));
  });

  test('loading the records empties what expired in the trash', () async {
    final bird = await seedBird();
    await TrashService(
      db,
      clock: () => DateTime.now().subtract(const Duration(days: 31)),
    ).trash(TrashKind.bird, bird.id);

    await cubit.initialLoad();

    final rows = await db.customSelect('SELECT id FROM birds').get();
    expect(rows, isEmpty);
  });
}
