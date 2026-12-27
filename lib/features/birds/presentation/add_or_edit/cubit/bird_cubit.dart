import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit_event.dart';
import 'package:birdbreeder/features/finances/price_booking/price_booking_question.dart';
import 'package:birdbreeder/models/bird/bird_mode.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bird_cubit.freezed.dart';
part 'bird_state.dart';

class BirdCubit extends Cubit<BirdState>
    with BlocPresentationMixin<BirdState, BirdCubitEvent> {
  BirdCubit(
    this.birdBreederCubit, {
    required this.initialBird,
  }) : super(
          BirdLoaded(
            bird: initialBird ?? Bird.create().addUserAsOwner(),
            mode: initialBird == null ? BirdMode.create : BirdMode.edit,
          ),
        ) {
    initialBird = state.bird;
  }

  Bird? initialBird;
  final BirdBreederCubit birdBreederCubit;

  /// The hatched egg a new bird is created from, linked to it on save.
  Egg? sourceEgg;

  /// The bird before and after an egg filled it in, to take that back.
  ({Bird before, Bird after})? _filledIn;

  /// Fills a new bird from [egg]: its brood's parents, the species, color,
  /// cage and lifecycle dates. Whatever an egg picked before filled in goes.
  ///
  /// Passing null forgets the egg again but keeps what was filled in, so
  /// switching to manual parents loses nothing.
  void takeFromEgg(Egg? egg) {
    if (egg != null && egg.id == sourceEgg?.id) return;
    sourceEgg = egg;
    if (egg == null) return;
    final bird = _withoutEgg();
    final resources = birdBreederCubit.state.birdBreederResources;
    final brood =
        resources.broods.where((b) => b.id == egg.broodId).firstOrNull;
    final pair = resources.breedingPairs
        .where((p) => p.id == brood?.breedingPair)
        .firstOrNull;
    final mother =
        resources.birds.where((b) => b.id == pair?.motherId).firstOrNull;
    final filled = bird.copyWith(
      fatherId: pair?.fatherId ?? bird.fatherId,
      motherId: pair?.motherId ?? bird.motherId,
      speciesId: egg.speciesId ?? mother?.speciesId ?? bird.speciesId,
      colorId: egg.colorId ?? bird.colorId,
      cageId: egg.cageId ?? brood?.cage ?? bird.cageId,
      ringNumber: egg.ringnumber ?? bird.ringNumber,
      broodId: egg.broodId,
      // Bred here, even if it already belongs to someone else.
      breederId: Bird.create().addUserAsOwner().ownerId,
      laidAt: egg.laidAt,
      hatchedAt: egg.hatchedAt,
      fledgedAt: egg.fledgedAt,
      bornAt: egg.hatchedAt,
    );
    _filledIn = (before: bird, after: filled);
    changeBird(filled);
  }

  /// Takes back what an egg filled in, for a bird that is not home-bred.
  void discardEgg() {
    sourceEgg = null;
    if (_filledIn == null) return;
    changeBird(_withoutEgg());
    _filledIn = null;
  }

  /// The bird without the values of an egg; the user's own changes stay.
  Bird _withoutEgg() {
    final bird = state.bird;
    final filledIn = _filledIn;
    if (filledIn == null) return bird;
    final (:before, :after) = filledIn;
    T own<T>(T Function(Bird bird) value) =>
        value(value(bird) == value(after) ? before : bird);
    return bird.copyWith(
      fatherId: own((b) => b.fatherId),
      motherId: own((b) => b.motherId),
      speciesId: own((b) => b.speciesId),
      colorId: own((b) => b.colorId),
      cageId: own((b) => b.cageId),
      ringNumber: own((b) => b.ringNumber),
      broodId: own((b) => b.broodId),
      breederId: own((b) => b.breederId),
      laidAt: own((b) => b.laidAt),
      hatchedAt: own((b) => b.hatchedAt),
      fledgedAt: own((b) => b.fledgedAt),
      bornAt: own((b) => b.bornAt),
    );
  }

  Future<void> changeBird(Bird bird) async {
    return emit(
      BirdLoaded(
        bird: bird,
        mode: state.mode,
      ),
    );
  }

  Future<void> save() async {
    final before = state.mode == BirdMode.edit ? initialBird : null;
    final result = switch (state.mode) {
      BirdMode.create => await birdBreederCubit.addBird(state.bird),
      BirdMode.edit => await birdBreederCubit.updateBird(state.bird),
    };

    if (result == null) {
      return emit(
        BirdLoaded(
          bird: state.bird,
          mode: state.mode,
        ),
      );
    }

    initialBird = result;
    final egg = sourceEgg;
    if (state.mode == BirdMode.create && egg != null) {
      // The egg has become this bird; it no longer shows up as unassigned.
      await birdBreederCubit.updateEgg(
        egg.copyWith(birdId: result.id, status: EggStatus.inStock),
      );
      sourceEgg = null;
    }

    emit(
      BirdLoaded(
        bird: result,
        mode: BirdMode.edit,
      ),
    );

    emitPresentation(
      BirdCubitEvent.saved(
        questions: _priceQuestions(before: before, after: result),
      ),
    );
  }

  List<PriceBookingQuestion> _priceQuestions({
    required Bird? before,
    required Bird after,
  }) {
    final resources = birdBreederCubit.state.birdBreederResources;
    return priceBookingQuestions(
      before: before,
      after: after,
      finances: resources.finances,
      categories: resources.financesCategories,
    );
  }

  Future<void> duplicate() async {
    final result = await birdBreederCubit.addBird(
      state.bird.copyWith(
        id: '',
        ringNumber: 'Copy of ${state.bird.ringNumber ?? ''}',
      ),
    );

    if (result == null) {
      return emit(
        BirdLoaded(
          bird: state.bird,
          mode: state.mode,
        ),
      );
    }

    emitPresentation(
      const BirdCubitEvent.duplicated(),
    );
  }

  Future<void> delete() async {
    emit(
      BirdLoading(
        bird: state.bird,
        mode: state.mode,
      ),
    );

    await birdBreederCubit.deleteBird(state.bird);

    emitPresentation(
      const BirdCubitEvent.deleted(),
    );
  }

  Future<void> addAndSelectSpecies(String speciesName) async {
    final species =
        await birdBreederCubit.addSpecies(Species.create(name: speciesName));

    if (species != null) {
      emit(
        BirdLoaded(
          bird: state.bird.copyWith(speciesId: species.id),
          mode: state.mode,
        ),
      );
    }
  }

  Future<void> addAndSelectCage(String cageName) async {
    final cage = await birdBreederCubit.addCage(Cage.create(name: cageName));

    if (cage != null) {
      emit(
        BirdLoaded(
          bird: state.bird.copyWith(cageId: cage.id),
          mode: state.mode,
        ),
      );
    }
  }

  Future<void> addAndSelectColor(String colorName) async {
    final color =
        await birdBreederCubit.addColor(BirdColor.create(name: colorName));

    if (color != null) {
      emit(
        BirdLoaded(
          bird: state.bird.copyWith(colorId: color.id),
          mode: state.mode,
        ),
      );
    }
  }
}
