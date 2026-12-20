part of '../bird_breeder_cubit.dart';

extension BirdBreederCubitBreedingPairsX on BirdBreederCubit {
  Future<List<BreedingPair>> fetchBreedingPairs() async {
    final res = await _breedingsRepository.getAll();

    return res.asValue?.value ?? const [];
  }

  Future<void> reloadBreedingPairs() async {
    push(loading());

    final pairs = await fetchBreedingPairs();

    emitLoaded(breedingPairs: pairs);
  }

  Future<BreedingPair?> addBreedingPair(BreedingPair pair) async {
    push(loading());

    final result = await _breedingsRepository.create(pair);

    push(loaded());

    if (result.isError) {
      presentAddFailed();
      return null;
    }

    final created = result.asValue!.value;
    _addPairToState(created);

    return created;
  }

  Future<BreedingPair?> updateBreedingPair(BreedingPair pair) async {
    push(loading());

    final result = await _breedingsRepository.update(pair.id, pair);

    push(loaded());

    if (result.isError) {
      presentUpdateFailed();
      return null;
    }

    final updated = result.asValue!.value;
    _updatePairInState(updated);

    return updated;
  }

  /// Moves [pair] into the trash with its broods and their eggs.
  Future<void> deleteBreedingPair(BreedingPair pair) async {
    final moved = await _moveToTrash(
      TrashKind.breedingPair,
      pair.id,
      _breedingsRepository,
    );
    if (!moved) return;
    _removePairFromState(pair.id);
    if (_trash == null) return;
    final broodIds = {
      for (final brood in broods)
        if (brood.breedingPair == pair.id) brood.id,
    };
    emitLoaded(
      broods: broods.where((b) => !broodIds.contains(b.id)).toList(),
      eggs: state.birdBreederResources.eggs
          .where((e) => !broodIds.contains(e.broodId))
          .toList(),
    );
  }

  void _addPairToState(BreedingPair pair) {
    final updated =
        _withAdded(state.birdBreederResources.breedingPairs, pair, (e) => e.id);
    _emitUpdatedPairs(updated);
  }

  void _updatePairInState(BreedingPair updatedPair) {
    final updated = state.birdBreederResources.breedingPairs
        .map((p) => p.id == updatedPair.id ? updatedPair : p)
        .toList();

    _emitUpdatedPairs(updated);
  }

  void _removePairFromState(String id) {
    final updated = state.birdBreederResources.breedingPairs
        .where((p) => p.id != id)
        .toList();

    _emitUpdatedPairs(updated);
  }

  void _emitUpdatedPairs(List<BreedingPair> pairs) {
    emitLoaded(breedingPairs: pairs);
  }

  // Getter
  List<BreedingPair> get breedingPairs =>
      state.birdBreederResources.breedingPairs;
}
