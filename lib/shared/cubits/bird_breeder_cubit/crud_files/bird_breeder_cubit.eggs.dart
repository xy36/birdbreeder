part of '../bird_breeder_cubit.dart';

extension BirdBreederCubitEggsX on BirdBreederCubit {
  Future<List<Egg>> fetchEggs() async {
    final res = await _eggsRepository.getAll();

    return res.asValue?.value ?? const [];
  }

  Future<void> reloadEggs() async {
    push(loading());

    final eggs = await fetchEggs();

    emitLoaded(eggs: eggs);
  }

  Future<Egg?> addEgg(Egg egg) async {
    push(loading());

    final result = await _eggsRepository.create(egg);

    push(loaded());

    if (result.isError) {
      presentAddFailed();
      return null;
    }

    final created = result.asValue!.value;
    _addEggToState(created);

    return created;
  }

  Future<Egg?> updateEgg(Egg egg) async {
    push(loading());

    final result = await _eggsRepository.update(egg.id, egg);

    push(loaded());

    if (result.isError) {
      presentUpdateFailed();
      return null;
    }

    final updated = result.asValue!.value;
    _updateEggInState(updated);

    return updated;
  }

  // Future<Egg?> createBirdFromEgg(Egg egg) async {
  //   push(loading());

  //   final Bird bird = Bird.egg(
  //     name: egg.name,
  //     colorId: egg.colorId,
  //   );

  //   final result = await _birdsRepository.create();

  //   push(loaded());

  //   if (result.isError) {
  //     presentAddFailed();
  //     return null;
  //   }

  //   final created = result.asValue!.value;
  //   context.read<BirdBreederCubit>().addBird(created);

  //   return created;
  // }

  Future<void> deleteEgg(Egg egg) async {
    push(loading());

    final result = await _eggsRepository.delete(egg.id);

    push(loaded());

    if (result.isError) {
      presentDeleteFailed();
      return;
    }

    _removeEggFromState(egg.id);
  }

  void _addEggToState(Egg egg) {
    final updated =
        _withAdded(state.birdBreederResources.eggs, egg, (e) => e.id);
    _emitUpdatedEggs(updated);
  }

  void _updateEggInState(Egg updatedEgg) {
    final updated = state.birdBreederResources.eggs
        .map((e) => e.id == updatedEgg.id ? updatedEgg : e)
        .toList();

    _emitUpdatedEggs(updated);
  }

  void _removeEggFromState(String id) {
    final updated =
        state.birdBreederResources.eggs.where((e) => e.id != id).toList();

    _emitUpdatedEggs(updated);
  }

  void _emitUpdatedEggs(List<Egg> eggs) {
    emitLoaded(eggs: eggs);
  }

  // Getter
  List<Egg> get eggs => state.birdBreederResources.eggs;
}
