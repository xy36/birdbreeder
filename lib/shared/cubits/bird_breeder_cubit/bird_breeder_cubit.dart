import 'dart:async';
import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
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
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/thumbnails.dart';
import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit_event.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bird_breeder_cubit.freezed.dart';
part 'bird_breeder_state.dart';
part 'crud_files/bird_breeder_cubit.birds.dart';
part 'crud_files/bird_breeder_cubit.bird_images.dart';
part 'crud_files/bird_breeder_cubit.breeding_pairs.dart';
part 'crud_files/bird_breeder_cubit.broods.dart';
part 'crud_files/bird_breeder_cubit.cages.dart';
part 'crud_files/bird_breeder_cubit.colors.dart';
part 'crud_files/bird_breeder_cubit.contacts.dart';
part 'crud_files/bird_breeder_cubit.eggs.dart';
part 'crud_files/bird_breeder_cubit.finances.dart';
part 'crud_files/bird_breeder_cubit.finances_categories.dart';
part 'crud_files/bird_breeder_cubit.health_records.dart';
part 'crud_files/bird_breeder_cubit.species.dart';

class BirdBreederCubit extends Cubit<BirdBreederState>
    with BlocPresentationMixin<BirdBreederState, BirdBreederCubitEvent> {
  BirdBreederCubit(
    this._breedingsRepository,
    this._birdsRepository,
    this._contactsRepository,
    this._birdColorsRepository,
    this._cagesRepository,
    this._speciesRepository,
    this._broodsRepository,
    this._eggsRepository,
    this._financesRepository,
    this._financesCategoriesRepository,
    this._birdImagesRepository,
    this._healthRecordsRepository, {
    TrashService? trash,
    int? Function()? birdLimit,
  })  : _trash = trash,
        _birdLimit = birdLimit,
        super(
          initialState(),
        );

  static BirdBreederState initialState() => const BirdBreederState.initial(
        birdBreederResources: BirdBreederResources(
          birds: [],
          birdImages: [],
          breedingPairs: [],
          broods: [],
          cages: [],
          colors: [],
          contacts: [],
          species: [],
          eggs: [],
          finances: [],
          financesCategories: [],
        ),
      );

  final ICrudRepository<BirdImage> _birdImagesRepository;
  final ICrudRepository<HealthRecord> _healthRecordsRepository;
  final ICrudRepository<BirdColor> _birdColorsRepository;
  final ICrudRepository<Contact> _contactsRepository;
  final ICrudRepository<Cage> _cagesRepository;
  final ICrudRepository<Species> _speciesRepository;
  final ICrudRepository<BreedingPair> _breedingsRepository;
  final ICrudRepository<Brood> _broodsRepository;
  final ICrudRepository<Bird> _birdsRepository;
  final ICrudRepository<Egg> _eggsRepository;
  final ICrudRepository<Finance> _financesRepository;
  final ICrudRepository<FinanceCategory> _financesCategoriesRepository;

  /// Moves deleted records into the trash with what depends on them.
  ///
  /// Without it, as in tests with fake repositories, a delete only marks
  /// the record itself.
  final TrashService? _trash;

  /// How many active birds the account's plan allows, `null` for no limit.
  final int? Function()? _birdLimit;

  /// Live subscriptions to the repositories, see [_watchResources].
  final List<StreamSubscription<void>> _watches = [];

  void push(BirdBreederState newState) => emit(newState);

  BirdBreederState loading() =>
      BirdBreederLoading(birdBreederResources: state.birdBreederResources);
  BirdBreederState loaded() =>
      BirdBreederLoaded(birdBreederResources: state.birdBreederResources);

  void presentAddFailed() =>
      emitPresentation(const BirdBreederCubitEvent.addFailed());
  void presentUpdateFailed() =>
      emitPresentation(const BirdBreederCubitEvent.updateFailed());
  void presentDeleteFailed() =>
      emitPresentation(const BirdBreederCubitEvent.deleteFailed());
  void presentDuplicateFailed() =>
      emitPresentation(const BirdBreederCubitEvent.duplicateFailed());

  void presentBirdLimitReached(int limit) =>
      emitPresentation(BirdBreederCubitEvent.birdLimitReached(limit));

  Future<void> reset() async {
    await _cancelWatches();
    emit(initialState());
  }

  @override
  Future<void> close() async {
    await _cancelWatches();
    return super.close();
  }

  /// Keeps the state in step with the database from now on.
  ///
  /// Every repository reports each change to its table, so a write from
  /// anywhere (another cubit, a restore, later the sync) reaches the UI
  /// without a reload. A stream's first event repeats what [initialLoad]
  /// just read; it changes nothing because equal states are not emitted.
  Future<void> _watchResources() async {
    await _cancelWatches();
    _watches.addAll([
      _watch(_birdsRepository, (v) => emitLoaded(birds: v)),
      _watch(_birdImagesRepository, (v) => emitLoaded(birdImages: v)),
      _watch(_breedingsRepository, (v) => emitLoaded(breedingPairs: v)),
      _watch(_broodsRepository, (v) => emitLoaded(broods: v)),
      _watch(_cagesRepository, (v) => emitLoaded(cages: v)),
      _watch(_birdColorsRepository, (v) => emitLoaded(colors: v)),
      _watch(_contactsRepository, (v) => emitLoaded(contacts: v)),
      _watch(_speciesRepository, (v) => emitLoaded(species: v)),
      _watch(_eggsRepository, (v) => emitLoaded(eggs: v)),
      _watch(_financesRepository, (v) => emitLoaded(finances: v)),
      _watch(
        _financesCategoriesRepository,
        (v) => emitLoaded(financesCategories: v),
      ),
      _watch(_healthRecordsRepository, (v) => emitLoaded(healthRecords: v)),
    ]);
  }

  StreamSubscription<void> _watch<T>(
    ICrudRepository<T> repository,
    void Function(List<T> records) onRecords,
  ) =>
      repository.watchAll().listen(
        (records) {
          if (!isClosed) onRecords(records);
        },
        onError: (Object error, StackTrace stackTrace) => developer.log(
          'Watching $T failed',
          name: 'birdbreeder.data',
          level: 1000,
          error: error,
          stackTrace: stackTrace,
        ),
      );

  Future<void> _cancelWatches() async {
    final watches = [..._watches];
    _watches.clear();
    await Future.wait(watches.map((w) => w.cancel()));
  }

  Future<void> initialLoad() async {
    emit(initialState());
    await _purgeExpiredTrash();

    emit(
      BirdBreederLoading(
        birdBreederResources: state.birdBreederResources,
      ),
    );

    final (
      birds,
      breedingPairs,
      broods,
      cages,
      colors,
      contacts,
      species,
      eggs,
      financesCategories,
      finances,
      birdImages,
      healthRecords,
    ) = await Future.wait([
      fetchBirds(),
      fetchBreedingPairs(),
      fetchBroods(),
      fetchCages(),
      fetchColors(),
      fetchContacts(),
      fetchSpecies(),
      fetchEggs(),
      fetchFinancesCategories(),
      fetchFinances(),
      fetchBirdImages(),
      fetchHealthRecords(),
    ]).then(
      (list) => (
        list[0] as List<Bird>,
        list[1] as List<BreedingPair>,
        list[2] as List<Brood>,
        list[3] as List<Cage>,
        list[4] as List<BirdColor>,
        list[5] as List<Contact>,
        list[6] as List<Species>,
        list[7] as List<Egg>,
        list[8] as List<FinanceCategory>,
        list[9] as List<Finance>,
        list[10] as List<BirdImage>,
        list[11] as List<HealthRecord>,
      ),
    );

    emitLoaded(
      birds: birds,
      breedingPairs: breedingPairs,
      broods: broods,
      cages: cages,
      colors: colors,
      contacts: contacts,
      species: species,
      eggs: eggs,
      financesCategories: financesCategories,
      finances: finances,
      birdImages: birdImages,
      healthRecords: healthRecords,
    );

    await _watchResources();
  }

  /// Moves the [kind] record [id] into the trash.
  ///
  /// Returns whether it worked; a failure is reported to the UI.
  Future<bool> _moveToTrash(
    TrashKind kind,
    String id,
    ICrudRepository<Object?> repository,
  ) async {
    push(loading());
    final trash = _trash;
    var ok = true;
    if (trash == null) {
      ok = !(await repository.delete(id)).isError;
    } else {
      try {
        await trash.trash(kind, id);
      } on Object catch (error, stackTrace) {
        developer.log(
          'Moving $kind $id to the trash failed',
          name: 'birdbreeder.data',
          level: 1000,
          error: error,
          stackTrace: stackTrace,
        );
        ok = false;
      }
    }
    push(loaded());
    if (!ok) presentDeleteFailed();
    return ok;
  }

  /// Removes what has been in the trash longer than [TrashService.keep].
  Future<void> _purgeExpiredTrash() async {
    try {
      await _trash?.purgeExpired();
    } on Object catch (error, stackTrace) {
      developer.log(
        'Emptying the trash failed',
        name: 'birdbreeder.data',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  void emitLoaded({
    List<Bird>? birds,
    List<BirdImage>? birdImages,
    List<BreedingPair>? breedingPairs,
    List<Brood>? broods,
    List<Cage>? cages,
    List<BirdColor>? colors,
    List<Contact>? contacts,
    List<Species>? species,
    List<Egg>? eggs,
    List<FinanceCategory>? financesCategories,
    List<Finance>? finances,
    List<HealthRecord>? healthRecords,
  }) {
    emit(
      BirdBreederLoaded(
        birdBreederResources: BirdBreederResources(
          birds: birds ?? state.birdBreederResources.birds,
          birdImages: birdImages ?? state.birdBreederResources.birdImages,
          breedingPairs:
              breedingPairs ?? state.birdBreederResources.breedingPairs,
          broods: broods ?? state.birdBreederResources.broods,
          cages: cages ?? state.birdBreederResources.cages,
          colors: colors ?? state.birdBreederResources.colors,
          contacts: contacts ?? state.birdBreederResources.contacts,
          species: species ?? state.birdBreederResources.species,
          eggs: eggs ?? state.birdBreederResources.eggs,
          finances: finances ?? state.birdBreederResources.finances,
          financesCategories: financesCategories ??
              state.birdBreederResources.financesCategories,
          healthRecords:
              healthRecords ?? state.birdBreederResources.healthRecords,
        ),
      ),
    );
  }

  Future<List<Species>> fetchAllResources() async {
    final speciesF = fetchSpecies();
    final cagesF = fetchCages();
    final colorsF = fetchColors();

    await Future.wait(
      [
        speciesF,
        cagesF,
        colorsF,
      ],
    );

    final species = await speciesF;
    final cages = await cagesF;
    final colors = await colorsF;

    emitLoaded(
      species: species,
      cages: cages,
      colors: colors,
    );

    return species;
  }
}

/// [list] with [item] added, or with the entry of the same id replaced.
///
/// The repository watch may report a new record before the create call
/// returns; appending it again would show it twice until the next reload.
List<T> _withAdded<T>(List<T> list, T item, String Function(T) idOf) {
  final id = idOf(item);
  if (!list.any((e) => idOf(e) == id)) return [...list, item];
  return [
    for (final e in list)
      if (idOf(e) == id) item else e,
  ];
}
