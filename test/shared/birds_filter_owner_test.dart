import 'package:birdbreeder/features/birds/presentation/birds_overview/cubit/birds_filter_cubit.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:flutter_test/flutter_test.dart';

/// Birds saved before new birds defaulted to the app user have no owner.
/// They must still count as the user's own, or the default filter hides them.
const _mine = Bird(id: 'mine', ownerId: 'me');
const _theirs = Bird(id: 'theirs', ownerId: 'other');
const _ownerless = Bird(id: 'ownerless');

const List<Bird> _all = [_mine, _theirs, _ownerless];

void main() {
  late BirdsFilterCubit cubit;

  setUp(
    () => cubit = BirdsFilterCubit(
      currentUserContactId: 'me',
      resolveSpecies: (_) => null,
    ),
  );
  tearDown(() => cubit.close());

  List<String> idsOf(List<Bird> birds) => birds.map((b) => b.id).toList();

  test('the default filter keeps ownerless birds', () {
    expect(idsOf(cubit.filterBirds(_all)), ['mine', 'ownerless']);
  });

  test('filtering on another owner leaves ownerless birds out', () {
    final result = cubit.filterBirdsWith(
      const BirdFilter(ownerIds: ['other']),
      _all,
    );
    expect(idsOf(result), ['theirs']);
  });

  test('the app user seeded later also owns ownerless birds', () {
    final late = BirdsFilterCubit(resolveSpecies: (_) => null)
      ..initOwnerDefault('me');
    addTearDown(late.close);

    expect(idsOf(late.filterBirds(_all)), ['mine', 'ownerless']);
  });
}
