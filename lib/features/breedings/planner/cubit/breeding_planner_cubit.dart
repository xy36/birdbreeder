import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'breeding_planner_cubit.freezed.dart';

/// A pair on the planning board that is not created yet.
@freezed
abstract class PlannedPair with _$PlannedPair {
  /// Creates a draft with the birds placed so far.
  const factory PlannedPair({String? maleId, String? femaleId}) = _PlannedPair;

  const PlannedPair._();

  /// Whether both birds are placed, so the pair can be created.
  bool get isComplete => maleId != null && femaleId != null;

  /// Whether no bird is placed yet.
  bool get isEmpty => maleId == null && femaleId == null;

  /// The id in the slot for [sex].
  String? idFor(Sex sex) => sex == Sex.female ? femaleId : maleId;
}

/// The planning board: drafts of pairs and the one that taps fill.
@freezed
abstract class BreedingPlannerState with _$BreedingPlannerState {
  /// Creates the board state.
  const factory BreedingPlannerState({
    /// Drafts in order; the last one is always empty, ready for new birds.
    @Default([PlannedPair()]) List<PlannedPair> drafts,

    /// Index of the draft that a tapped bird goes to.
    @Default(0) int focused,

    /// Species the candidate lists show, or null for all.
    String? speciesId,
  }) = _BreedingPlannerState;
}

/// Puts birds together into planned pairs before any pair is created.
///
/// Nothing here is saved: the board is a scratch pad, and only the pairs the
/// user creates from it end up in the data.
class BreedingPlannerCubit extends Cubit<BreedingPlannerState> {
  /// Starts with one empty draft.
  BreedingPlannerCubit() : super(const BreedingPlannerState());

  /// Puts [bird] into the slot for its sex of draft [index], or of the
  /// focused draft. Birds of unknown sex are ignored.
  ///
  /// When the draft is complete afterwards, the focus moves on to the empty
  /// draft at the end, so tapping a male and a female in turn plans pair
  /// after pair.
  void place(Bird bird, {int? index}) {
    if (bird.sex != Sex.male && bird.sex != Sex.female) return;
    final target = index ?? state.focused;
    final drafts = [...state.drafts];
    final draft = drafts[target];
    drafts[target] = bird.sex == Sex.male
        ? draft.copyWith(maleId: bird.id)
        : draft.copyWith(femaleId: bird.id);
    _emit(drafts, focusId: drafts[target], moveOn: drafts[target].isComplete);
  }

  /// Empties the slot for [sex] in draft [index].
  void clearSlot(int index, Sex sex) {
    final drafts = [...state.drafts];
    final draft = drafts[index];
    drafts[index] = sex == Sex.female
        ? PlannedPair(maleId: draft.maleId)
        : PlannedPair(femaleId: draft.femaleId);
    _emit(drafts, focusId: drafts[index]);
  }

  /// Drops draft [index], e.g. after its pair was created.
  void remove(int index) {
    final drafts = [...state.drafts]..removeAt(index);
    _emit(drafts);
  }

  /// Makes draft [index] the one that taps fill.
  void focus(int index) => emit(state.copyWith(focused: index));

  /// Shows only birds of [speciesId] in the candidate lists, or all.
  void filterSpecies(String? speciesId) =>
      emit(state.copyWith(speciesId: speciesId));

  /// Keeps exactly one empty draft, at the end, and points the focus at
  /// [focusId] (or the empty draft when [moveOn] or none is given).
  void _emit(
    List<PlannedPair> drafts, {
    PlannedPair? focusId,
    bool moveOn = false,
  }) {
    final kept = [
      for (final draft in drafts)
        if (!draft.isEmpty) draft,
      const PlannedPair(),
    ];
    final focused = moveOn || focusId == null || focusId.isEmpty
        ? kept.length - 1
        : kept.indexOf(focusId);
    emit(state.copyWith(drafts: kept, focused: focused < 0 ? 0 : focused));
  }
}
