part of '../bird_breeder_cubit.dart';

/// Health history of the birds: weighings, medication, vaccinations,
/// illnesses and care.
extension BirdBreederCubitHealthRecordsX on BirdBreederCubit {
  /// Loads every stored health record.
  Future<List<HealthRecord>> fetchHealthRecords() async {
    final res = await _healthRecordsRepository.getAll();
    return res.asValue?.value ?? const [];
  }

  List<HealthRecord> get _healthRecords =>
      state.birdBreederResources.healthRecords;

  /// Stores a new [record] and returns it with its id, or null on failure.
  Future<HealthRecord?> addHealthRecord(HealthRecord record) async {
    push(loading());
    final result = await _healthRecordsRepository.create(record);
    push(loaded());

    if (result.isError) {
      presentAddFailed();
      return null;
    }
    final created = result.asValue!.value;
    emitLoaded(healthRecords: [..._healthRecords, created]);
    return created;
  }

  /// Saves changes to an existing [record].
  Future<HealthRecord?> updateHealthRecord(HealthRecord record) async {
    push(loading());
    final result = await _healthRecordsRepository.update(record.id, record);
    push(loaded());

    if (result.isError) {
      presentUpdateFailed();
      return null;
    }
    final updated = result.asValue!.value;
    emitLoaded(
      healthRecords: [
        for (final r in _healthRecords)
          if (r.id == updated.id) updated else r,
      ],
    );
    return updated;
  }

  /// Removes [record] for good.
  Future<void> deleteHealthRecord(HealthRecord record) async {
    push(loading());
    final result = await _healthRecordsRepository.delete(record.id);
    push(loaded());

    if (result.isError) {
      presentDeleteFailed();
      return;
    }
    emitLoaded(
      healthRecords: _healthRecords.where((r) => r.id != record.id).toList(),
    );
  }

  Future<void> _deleteHealthRecordsForBird(String birdId) async {
    final affected = _healthRecords.where((r) => r.birdId == birdId).toList();
    for (final record in affected) {
      await deleteHealthRecord(record);
    }
  }
}
