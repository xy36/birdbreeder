import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/genetics/inbreeding_calculator.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/breedings/planner/cubit/breeding_planner_cubit.dart';
import 'package:birdbreeder/features/breedings/planner/widgets/planner_board_data.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/shared/widgets/app_filter_chip.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';
import 'package:birdbreeder/shared/widgets/empty_state.dart';

/// The males or the females of the stock, ready to be dragged onto a pair or
/// tapped into the focused one.
///
/// Each bird shows its inbreeding coefficient against the partner already in
/// the focused pair, so the best match stands out before it is placed.
class PlannerCandidates extends StatelessWidget {
  /// Lists the birds of [sex].
  const PlannerCandidates({
    required this.board,
    required this.sex,
    this.showHeader = true,
    super.key,
  });

  /// Width of a list beside the pairs.
  static const double width = 300;

  final PlannerBoardData board;
  final Sex sex;

  /// Whether to show the list's title; the phone has a switch instead.
  final bool showHeader;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.breeding_planner;
    final state = context.watch<BreedingPlannerCubit>().state;
    final draft = state.drafts[state.focused];
    final partner =
        board.byId[draft.idFor(sex == Sex.male ? Sex.female : Sex.male)];
    final planned = {
      for (final d in state.drafts)
        if (d.idFor(sex) case final id?) id,
    };
    final speciesIds = {for (final bird in board.stock) bird.speciesId};
    final birds = [
      for (final bird in board.stock)
        if (bird.sex == sex &&
            (state.speciesId == null || bird.speciesId == state.speciesId))
          bird,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showHeader)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: AccountSectionLabel(
              icon: sex.iconData,
              label: '${sex == Sex.male ? tr.males : tr.females} '
                  '(${birds.length})',
            ),
          ),
        // One filter serves both lists: above the males on a wide board.
        if (speciesIds.length > 1 && (sex == Sex.male || !showHeader))
          _SpeciesFilter(stock: board.stock),
        Expanded(
          child: birds.isEmpty
              ? EmptyState(icon: sex.iconData, title: tr.no_candidates)
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(8, 4, 8, 16),
                  itemCount: birds.length,
                  itemBuilder: (context, index) {
                    final bird = birds[index];
                    // A partner of another species makes no pair, so the
                    // bird gets no coefficient and steps back.
                    final otherSpecies = partner != null &&
                        partner.speciesId != null &&
                        bird.speciesId != null &&
                        partner.speciesId != bird.speciesId;
                    return _Candidate(
                      otherSpecies: otherSpecies,
                      bird: bird,
                      inFocusedPair: draft.idFor(sex) == bird.id,
                      planned: planned.contains(bird.id),
                      paired: board.paired.contains(bird.id),
                      inbreeding: partner == null || otherSpecies
                          ? null
                          : sex == Sex.male
                              ? board.inbreedingOf(bird, partner)
                              : board.inbreedingOf(partner, bird),
                      longPressToDrag: !showHeader,
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _SpeciesFilter extends StatelessWidget {
  const _SpeciesFilter({required this.stock});

  final List<Bird> stock;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<BreedingPlannerCubit>();
    final selected = cubit.state.speciesId;
    final species = {
      for (final bird in stock)
        if (bird.speciesResolved case final s?) s.id: s.name,
    };
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        children: [
          AppFilterChip(
            label: context.tr.breeding_planner.all_species,
            selected: selected == null,
            onTap: () => cubit.filterSpecies(null),
          ),
          for (final MapEntry(key: id, value: name) in species.entries)
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: AppFilterChip(
                label: name ?? '',
                selected: selected == id,
                onTap: () => cubit.filterSpecies(id),
              ),
            ),
        ],
      ),
    );
  }
}

class _Candidate extends StatelessWidget {
  const _Candidate({
    required this.otherSpecies,
    required this.bird,
    required this.inFocusedPair,
    required this.planned,
    required this.paired,
    required this.inbreeding,
    required this.longPressToDrag,
  });

  final bool otherSpecies;
  final Bird bird;
  final bool inFocusedPair;
  final bool planned;
  final bool paired;
  final InbreedingResult? inbreeding;
  final bool longPressToDrag;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.breeding_planner;
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final details = [
      bird.speciesResolved?.name,
      bird.colorResolved?.name,
    ].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
    final tile = Material(
      color: inFocusedPair ? scheme.secondaryContainer : scheme.surface,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => context.read<BreedingPlannerCubit>().place(bird),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    BirdTag(bird: bird),
                    if (details.isNotEmpty)
                      Text(
                        details,
                        style: text.labelSmall
                            ?.copyWith(color: scheme.onSurfaceVariant),
                        overflow: TextOverflow.ellipsis,
                      ),
                    if (paired || planned)
                      Text(
                        [if (paired) tr.in_pair, if (planned) tr.planned]
                            .join(' · '),
                        style: text.labelSmall?.copyWith(color: scheme.primary),
                      ),
                  ],
                ),
              ),
              if (inbreeding case final result?)
                PlannerInbreedingChip(result: result),
            ],
          ),
        ),
      ),
    );
    final feedback = Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: BirdTag(bird: bird),
      ),
    );
    final padded = Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: otherSpecies ? Opacity(opacity: 0.45, child: tile) : tile,
    );
    final ghost = Opacity(opacity: 0.4, child: padded);
    return longPressToDrag
        ? LongPressDraggable<Bird>(
            data: bird,
            feedback: feedback,
            childWhenDragging: ghost,
            child: padded,
          )
        : Draggable<Bird>(
            data: bird,
            feedback: feedback,
            childWhenDragging: ghost,
            child: padded,
          );
  }
}
