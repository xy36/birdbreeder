part of '../bird_breeder_cubit.dart';

extension BirdBreederCubitBirdsX on BirdBreederCubit {
  Future<List<Bird>> fetchBirds() async {
    final res = await _birdsRepository.getAll();
    return res.asValue?.value ?? const [];
  }

  Future<void> reloadBirds() async {
    push(loading());

    final birds = await fetchBirds();

    emitLoaded(birds: birds);
  }

  Future<Bird?> addBird(Bird bird) async {
    push(loading());

    final result = await _birdsRepository.create(bird);

    push(loaded());

    if (result.isError) {
      presentAddFailed();
      return null;
    }

    final created = result.asValue!.value;

    _addBirdToState(created);
    return created;
  }

  Future<Bird?> updateBird(Bird bird) async {
    push(loading());

    final result = await _birdsRepository.update(bird.id, bird);

    push(loaded());

    if (result.isError) {
      presentUpdateFailed();
      return null;
    }

    final updated = result.asValue!.value;

    _updateBirdInState(updated);
    return updated;
  }

  /// Moves [bird] into the trash with its photos and health records.
  ///
  /// Eggs keep their link to the bird, so restoring it brings the link
  /// back; emptying the trash clears it.
  Future<void> deleteBird(Bird bird) async {
    if (!await _moveToTrash(TrashKind.bird, bird.id, _birdsRepository)) {
      return;
    }
    _removeBirdFromState(bird.id);
    emitLoaded(
      birdImages: birdImages.where((i) => i.birdId != bird.id).toList(),
      healthRecords: _healthRecords.where((r) => r.birdId != bird.id).toList(),
    );
  }

  Future<void> duplicateBird(Bird bird) async {
    push(loading());

    final result = await _birdsRepository.create(
      bird.copyWith(
        id: '',
        ringNumber: '${bird.ringNumber ?? ''} (copy)',
      ),
    );

    push(loaded());

    if (result.isError) {
      presentDuplicateFailed();
      return;
    }

    final created = result.asValue!.value;
    _addBirdToState(created);
  }

  void _addBirdToState(Bird bird) {
    final updated =
        _withAdded(state.birdBreederResources.birds, bird, (e) => e.id);
    _emitUpdatedBirds(updated);
  }

  void _updateBirdInState(Bird updatedBird) {
    final updated = state.birdBreederResources.birds
        .map((b) => b.id == updatedBird.id ? updatedBird : b)
        .toList();

    _emitUpdatedBirds(updated);
  }

  void _removeBirdFromState(String id) {
    final updated =
        state.birdBreederResources.birds.where((b) => b.id != id).toList();

    _emitUpdatedBirds(updated);
  }

  void _emitUpdatedBirds(List<Bird> birds) {
    emitLoaded(birds: birds);
  }

  // Getter
  List<Bird> get birds => state.birdBreederResources.birds;
}
