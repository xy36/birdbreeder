import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/genetics/inbreeding_calculator.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/breedings/planner/cubit/breeding_planner_cubit.dart';
import 'package:birdbreeder/features/breedings/planner/widgets/planner_board_data.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/inbreeding_presentation.dart';
import 'package:birdbreeder/shared/layout/breakpoints.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';
import 'package:birdbreeder/shared/widgets/inbreeding_details_sheet.dart';

/// The planned pairs in the middle of the board.
class PlannerDrafts extends StatelessWidget {
  /// Shows the drafts of the board.
  const PlannerDrafts({required this.board, super.key});

  final PlannerBoardData board;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.breeding_planner;
    final state = context.watch<BreedingPlannerCubit>().state;
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 12.0;
        final columns = constraints.maxWidth >= Breakpoints.twoColumns ? 2 : 1;
        final cardWidth =
            (constraints.maxWidth - 32 - gap * (columns - 1)) / columns;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            AccountSectionLabel(
              icon: AppIcons.menuBreedings,
              label: tr.planned_pairs,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                tr.hint,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
            Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final (index, draft) in state.drafts.indexed)
                  SizedBox(
                    width: cardWidth,
                    child: _DraftCard(
                      index: index,
                      draft: draft,
                      focused: index == state.focused,
                      board: board,
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _DraftCard extends StatelessWidget {
  const _DraftCard({
    required this.index,
    required this.draft,
    required this.focused,
    required this.board,
  });

  final int index;
  final PlannedPair draft;
  final bool focused;
  final PlannerBoardData board;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.breeding_planner;
    final scheme = Theme.of(context).colorScheme;
    final cubit = context.read<BreedingPlannerCubit>();
    final male = board.byId[draft.maleId];
    final female = board.byId[draft.femaleId];
    final inbreeding = male != null && female != null
        ? board.inbreedingOf(male, female)
        : null;
    final mixedSpecies = male != null &&
        female != null &&
        male.speciesId != null &&
        female.speciesId != null &&
        male.speciesId != female.speciesId;
    return DragTarget<Bird>(
      onWillAcceptWithDetails: (details) =>
          details.data.sex == Sex.male || details.data.sex == Sex.female,
      onAcceptWithDetails: (details) => cubit.place(details.data, index: index),
      builder: (context, candidates, _) {
        final hovering = candidates.isNotEmpty;
        return Material(
          color: hovering ? scheme.secondaryContainer : scheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color:
                  focused || hovering ? scheme.primary : scheme.outlineVariant,
              width: focused || hovering ? 2 : 1,
            ),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => cubit.focus(index),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 8, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          draft.isEmpty
                              ? tr.new_pair
                              : tr.pair_number(Number: index + 1),
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      if (!draft.isEmpty)
                        IconButton(
                          tooltip: tr.discard,
                          icon: const Icon(AppIcons.close, size: 18),
                          onPressed: () => cubit.remove(index),
                        )
                      else
                        const SizedBox(height: 40),
                    ],
                  ),
                  _Slot(
                    sex: Sex.male,
                    bird: male,
                    onClear: () => cubit.clearSlot(index, Sex.male),
                  ),
                  _Slot(
                    sex: Sex.female,
                    bird: female,
                    onClear: () => cubit.clearSlot(index, Sex.female),
                  ),
                  if (male != null && female != null && inbreeding != null)
                    _Outcome(
                      index: index,
                      male: male,
                      female: female,
                      inbreeding: inbreeding,
                      mixedSpecies: mixedSpecies,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Slot extends StatelessWidget {
  const _Slot({required this.sex, required this.bird, required this.onClear});

  final Sex sex;
  final Bird? bird;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.breeding_planner;
    final scheme = Theme.of(context).colorScheme;
    final bird = this.bird;
    return Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: const EdgeInsets.only(left: 12),
      decoration: BoxDecoration(
        color: bird == null ? null : scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(sex.iconData, size: 16, color: scheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: bird == null
                ? Text(
                    sex == Sex.male ? tr.drop_male : tr.drop_female,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  )
                : BirdTag(bird: bird),
          ),
          if (bird != null)
            IconButton(
              tooltip: tr.clear,
              icon: const Icon(AppIcons.close, size: 16),
              onPressed: onClear,
            ),
        ],
      ),
    );
  }
}

/// The inbreeding of a complete draft and the button that creates it.
class _Outcome extends StatelessWidget {
  const _Outcome({
    required this.index,
    required this.male,
    required this.female,
    required this.inbreeding,
    required this.mixedSpecies,
  });

  final int index;
  final Bird male;
  final Bird female;
  final InbreedingResult inbreeding;
  final bool mixedSpecies;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.breeding_planner;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(100),
              onTap: inbreeding.hasInbreeding
                  ? () => showInbreedingDetails(context, inbreeding)
                  : null,
              child: PlannerInbreedingChip(result: inbreeding, large: true),
            ),
            FilledButton.icon(
              icon: const Icon(AppIcons.add, size: 18),
              label: Text(tr.create),
              onPressed: () => _create(context),
            ),
          ],
        ),
        if (mixedSpecies)
          Text(
            tr.mixed_species,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: Theme.of(context).colorScheme.error),
          ),
      ],
    );
  }

  Future<void> _create(BuildContext context) async {
    final tr = context.tr;
    final cubit = context.read<BreedingPlannerCubit>();
    final birdBreeder = context.read<BirdBreederCubit>();
    if (inbreeding.severity != InbreedingSeverity.none &&
        !await _confirm(context)) {
      return;
    }
    final created = await birdBreeder.addBreedingPair(
      BreedingPair.create(
        fatherId: male.id,
        motherId: female.id,
        start: DateTime.now(),
      ),
    );
    if (created == null) return;
    cubit.remove(index);
    await s1.get<SnackbarService>().showSuccess(tr.breeding_planner.created);
  }

  Future<bool> _confirm(BuildContext context) async {
    final tr = context.tr.inbreeding;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(tr.pair_warning_title),
        content: Text(
          tr.pair_warning_body(
            Percent: formatInbreedingPercent(inbreeding.percent),
            Severity: inbreeding.severity.label(dialogContext),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.tr.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(tr.proceed_anyway),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }
}
