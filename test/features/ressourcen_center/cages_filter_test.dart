import 'package:birdbreeder/features/ressourcen_center/cages/cubit/cages_filter_cubit.dart';
import 'package:birdbreeder/features/ressourcen_center/cages/cubit/cages_filter_state.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:flutter_test/flutter_test.dart';

Cage _cage(String id, CageType type) =>
    Cage.create(name: id).copyWith(id: id, type: type);

/// Type and use of a cage are separate filters, so they can be combined.
void main() {
  late CagesFilterCubit cubit;
  final cages = [
    _cage('aviary', CageType.aviary),
    _cage('box empty', CageType.breedingBox),
    _cage('box full', CageType.breedingBox),
    _cage('box brood', CageType.breedingBox),
  ];

  List<String> shown() => [
        for (final cage in cubit.filterCages(
          cages,
          const {'aviary': 3, 'box full': 1, 'box brood': 2},
          breedingCageIds: const {'box brood'},
        ))
          cage.id,
      ];

  setUp(() => cubit = CagesFilterCubit());
  tearDown(() => cubit.close());

  test('finds the empty breeding boxes', () {
    cubit
      ..setTypes([CageType.breedingBox])
      ..setUses([CageUse.empty]);
    expect(shown(), ['box empty']);
  });

  test('shows cages of any of the chosen uses', () {
    cubit.setUses([CageUse.empty, CageUse.breeding]);
    expect(shown(), unorderedEquals(['box empty', 'box brood']));
    cubit.setUses([CageUse.occupied]);
    expect(shown(), unorderedEquals(['aviary', 'box full', 'box brood']));
  });

  test('a reset keeps the search and the sorting', () {
    cubit
      ..setQuery('box')
      ..setSort(CageSortField.capacity, false);
    expect(cubit.isFiltered, isFalse);

    cubit
      ..setUses([CageUse.empty])
      ..reset();
    expect(cubit.isFiltered, isFalse);
    expect(cubit.state.query, 'box');
    expect(cubit.state.sortField, CageSortField.capacity);
  });
}
