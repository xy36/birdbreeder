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

  /// Whether the account's plan has room for [bird] as a new bird (B-96).
  ///
  /// Only birds that count as active need room: own, alive, not sold and
  /// not external.
  bool hasRoomFor(Bird bird) {
    final limit = _birdLimit?.call();
    final me = state.birdBreederResources.contacts.appUser?.id;
    bool isActive(Bird b) =>
        b.ownerId == me &&
        !b.isExternal &&
        b.diedAt == null &&
        b.saleStatus != SaleStatus.sold;
    if (limit == null || me == null || !isActive(bird)) return true;
    return birds.where(isActive).length < limit;
  }

  bool _refuseOverLimit(Bird bird) {
    if (hasRoomFor(bird)) return false;
    presentBirdLimitReached(_birdLimit!()!);
    return true;
  }

  /// Adds [bird]; `null` when it failed or the plan has no room for it.
  Future<Bird?> addBird(Bird bird) async {
    if (_refuseOverLimit(bird)) return null;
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

  /// Updates several birds and shows the change once; returns those saved.
  Future<List<Bird>> updateBirds(List<Bird> changed) async {
    push(loading());
    final saved = <Bird>[];
    for (final bird in changed) {
      final result = await _birdsRepository.update(bird.id, bird);
      if (result.asValue case final value?) saved.add(value.value);
    }
    final byId = {for (final bird in saved) bird.id: bird};
    _emitUpdatedBirds([for (final bird in birds) byId[bird.id] ?? bird]);
    if (saved.length < changed.length) presentUpdateFailed();
    return saved;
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
    if (_refuseOverLimit(bird)) return;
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
