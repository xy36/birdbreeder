import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit_event.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fixtures/test_repositories.dart';

/// A full plan blocks new active birds and nothing else (B-96).
void main() {
  late local_db.AppDatabase db;
  late BirdBreederCubit cubit;
  late List<BirdBreederCubitEvent> events;
  late String me;
  int? limit;

  setUp(() async {
    limit = 2;
    db = local_db.AppDatabase.forTesting(NativeDatabase.memory());
    final repositories = TestRepositories(db);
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
      birdLimit: () => limit,
    );
    final contact = await repositories.contacts
        .create(Contact.create().copyWith(firstName: 'Ich', isAppUser: true));
    me = contact.asValue!.value.id;
    await cubit.initialLoad();
    events = [];
    final listener = cubit.presentation.listen(events.add);
    addTearDown(listener.cancel);
  });
  tearDown(() async {
    await cubit.close();
    await db.close();
  });

  Bird own() => Bird.create().copyWith(ownerId: me);

  Future<void> fill() async {
    expect(await cubit.addBird(own()), isNotNull);
    expect(await cubit.addBird(own()), isNotNull);
  }

  test('refuses the bird after the last free place and says so', () async {
    await fill();

    expect(await cubit.addBird(own()), isNull);
    await cubit.duplicateBird(cubit.birds.first);
    await Future<void>.delayed(Duration.zero);

    expect(cubit.birds, hasLength(2));
    expect(events, const [
      BirdBreederCubitEvent.birdLimitReached(2),
      BirdBreederCubitEvent.birdLimitReached(2),
    ]);
  });

  test('birds that do not count stay possible', () async {
    await fill();

    for (final bird in [
      own().copyWith(isExternal: true),
      own().copyWith(diedAt: DateTime(2026)),
      own().copyWith(saleStatus: SaleStatus.sold),
      Bird.create(),
    ]) {
      expect(await cubit.addBird(bird), isNotNull);
    }
    expect(events, isEmpty);
  });

  test('editing over the limit stays possible, selling makes room', () async {
    await fill();
    limit = 1;
    final bird = cubit.birds.first;

    await cubit.updateBird(bird.copyWith(ringNumber: 'DE-9'));
    expect(cubit.birds.map((b) => b.ringNumber), contains('DE-9'));

    limit = 2;
    await cubit.updateBird(bird.copyWith(saleStatus: SaleStatus.sold));
    expect(await cubit.addBird(own()), isNotNull);
  });

  test('without a limit everything goes', () async {
    limit = null;
    await fill();
    expect(await cubit.addBird(own()), isNotNull);
  });
}
