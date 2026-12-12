import 'dart:async';

import 'package:async/async.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:flutter_test/flutter_test.dart';

/// A repository whose table is empty and whose changes the test pushes.
class _StreamRepository<T> implements ICrudRepository<T> {
  final StreamController<List<T>> changes = StreamController.broadcast();
  int listeners = 0;

  @override
  Future<Result<List<T>>> getAll() async => Result.value(<T>[]);

  @override
  Stream<List<T>> watchAll() {
    listeners++;
    return changes.stream;
  }

  @override
  Future<Result<T>> create(T obj) => throw UnimplementedError();

  @override
  Future<Result<void>> delete(String id) => throw UnimplementedError();

  @override
  Future<Result<T>> getById(String id) => throw UnimplementedError();

  @override
  Future<Result<T>> update(String id, T obj) => throw UnimplementedError();

  @override
  Stream<T?> watchById(String id) => throw UnimplementedError();
}

void main() {
  late _StreamRepository<Bird> birds;
  late _StreamRepository<Cage> cages;
  late BirdBreederCubit cubit;

  setUp(() async {
    birds = _StreamRepository<Bird>();
    cages = _StreamRepository<Cage>();
    cubit = BirdBreederCubit(
      _StreamRepository<BreedingPair>(),
      birds,
      _StreamRepository<Contact>(),
      _StreamRepository<BirdColor>(),
      cages,
      _StreamRepository<Species>(),
      _StreamRepository<Brood>(),
      _StreamRepository<Egg>(),
      _StreamRepository<Finance>(),
      _StreamRepository<FinanceCategory>(),
      _StreamRepository<BirdImage>(),
      _StreamRepository<HealthRecord>(),
    );
    await cubit.initialLoad();
  });

  tearDown(() => cubit.close());

  test('a change in the database reaches the state without a reload', () async {
    birds.changes.add([const Bird(id: 'b1', ringNumber: 'DE-BB 24-017')]);
    await pumpEventQueue();

    expect(cubit.birds.single.ringNumber, 'DE-BB 24-017');
    expect(cubit.state, isA<BirdBreederLoaded>());
  });

  test('a change to one resource leaves the others as they are', () async {
    birds.changes.add([const Bird(id: 'b1')]);
    cages.changes.add([
      Cage(
        id: 'c1',
        name: 'Box 4',
        description: null,
        width: null,
        height: null,
        depth: null,
      ),
    ]);
    await pumpEventQueue();
    birds.changes.add([]);
    await pumpEventQueue();

    expect(cubit.birds, isEmpty);
    expect(cubit.cages.single.name, 'Box 4');
  });

  test('a second load does not subscribe twice', () async {
    await cubit.initialLoad();

    expect(birds.changes.hasListener, isTrue);
    expect(birds.listeners, 2);
    birds.changes.add([const Bird(id: 'b1')]);
    await pumpEventQueue();
    expect(cubit.birds, hasLength(1));
  });

  test('closing the cubit ends the watches', () async {
    await cubit.close();

    expect(birds.changes.hasListener, isFalse);
    expect(cages.changes.hasListener, isFalse);
  });
}
