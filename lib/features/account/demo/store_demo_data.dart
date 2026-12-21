import 'package:birdbreeder/features/account/demo/demo_data.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';

/// Thrown when a demo record could not be stored.
class DemoDataException implements Exception {
  const DemoDataException(this.record);

  /// Which record failed, for the log.
  final String record;

  @override
  String toString() => 'DemoDataException: could not store $record';
}

/// Stores every record of [data] through [cubit], one at a time.
///
/// Throws [DemoDataException] at the first record that is rejected; what
/// was stored before stays.
Future<void> storeDemoData(BirdBreederCubit cubit, DemoData data) async {
  Future<void> each<T>(
    List<T> items,
    Future<Object?> Function(T item) add,
    String kind,
  ) async {
    for (final item in items) {
      if (await add(item) == null) throw DemoDataException(kind);
    }
  }

  await each(data.contacts, cubit.addContact, 'contact');
  await each(data.species, cubit.addSpecies, 'species');
  await each(data.colors, cubit.addColor, 'color');
  await each(data.cages, cubit.addCage, 'cage');
  await each(data.financeCategories, cubit.addFinancesCategory, 'category');
  await each(data.birds, cubit.addBird, 'bird');
  await each(data.pairs, cubit.addBreedingPair, 'pair');
  await each(data.broods, cubit.addBrood, 'brood');
  await each(data.eggs, cubit.addEgg, 'egg');
  await each(data.finances, cubit.addFinances, 'booking');
  await each(data.healthRecords, cubit.addHealthRecord, 'health');
}
