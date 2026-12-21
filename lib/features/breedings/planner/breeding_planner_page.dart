import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/core/genetics/inbreeding_calculator.dart';
import 'package:birdbreeder/features/breedings/planner/cubit/breeding_planner_cubit.dart';
import 'package:birdbreeder/features/breedings/planner/widgets/planner_board_data.dart';
import 'package:birdbreeder/features/breedings/planner/widgets/planner_candidates.dart';
import 'package:birdbreeder/features/breedings/planner/widgets/planner_drafts.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair_status.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/layout/breakpoints.dart';

/// The breeding planning board (B-47).
///
/// Males on the left, females on the right and the planned pairs between
/// them. Birds are dragged onto a pair or tapped into the focused one; the
/// inbreeding coefficient of every pair, and of every candidate against the
/// focused pair's partner, shows at once. A planned pair becomes a real one
/// with a single tap.
@RoutePage()
class BreedingPlannerPage extends StatelessWidget {
  /// Creates the board.
  const BreedingPlannerPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => BreedingPlannerCubit(),
        child: const _PlannerView(),
      );
}

class _PlannerView extends StatefulWidget {
  const _PlannerView();

  @override
  State<_PlannerView> createState() => _PlannerViewState();
}

class _PlannerViewState extends State<_PlannerView> {
  /// Narrowest width that shows both lists beside the pairs.
  static const double boardFrom = Breakpoints.besideDetail;

  final _inbreeding = <(String, String), InbreedingResult>{};
  List<Bird>? _cachedFor;

  /// The coefficient of offspring of [male] and [female], computed once per
  /// pair while the birds stay the same.
  InbreedingResult _inbreedingOf(Bird male, Bird female) =>
      _inbreeding.putIfAbsent(
        (male.id, female.id),
        () => inbreedingForPair(male, female),
      );

  @override
  Widget build(BuildContext context) {
    final resources =
        context.watch<BirdBreederCubit>().state.birdBreederResources;
    if (!identical(_cachedFor, resources.birds)) {
      _inbreeding.clear();
      _cachedFor = resources.birds;
    }
    final appUserId = resources.contacts.appUser?.id;
    final paired = {
      for (final pair in resources.breedingPairs)
        if (pair.status == BreedingPairStatus.active) ...[
          pair.fatherId,
          pair.motherId,
        ],
    };
    final stock = [
      for (final bird in resources.birds)
        if (bird.diedAt == null &&
            !bird.isExternal &&
            bird.saleStatus != SaleStatus.sold &&
            (bird.ownerId == null || bird.ownerId == appUserId) &&
            (bird.sex == Sex.male || bird.sex == Sex.female))
          bird,
    ]..sort((a, b) => (a.ringNumber ?? '').compareTo(b.ringNumber ?? ''));
    final board = PlannerBoardData(
      stock: stock,
      byId: {for (final bird in resources.birds) bird.id: bird},
      paired: paired,
      inbreedingOf: _inbreedingOf,
    );
    return Scaffold(
      appBar: AppBar(title: Text(context.tr.breeding_planner.title)),
      body: LayoutBuilder(
        builder: (context, constraints) => constraints.maxWidth >= boardFrom
            ? _WideBoard(board: board)
            : _NarrowBoard(board: board),
      ),
    );
  }
}

class _WideBoard extends StatelessWidget {
  const _WideBoard({required this.board});

  final PlannerBoardData board;

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: PlannerCandidates.width,
            child: PlannerCandidates(board: board, sex: Sex.male),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: PlannerDrafts(board: board)),
          const VerticalDivider(width: 1),
          SizedBox(
            width: PlannerCandidates.width,
            child: PlannerCandidates(board: board, sex: Sex.female),
          ),
        ],
      );
}

/// On a phone the pairs sit on top and one list below, switched between
/// males and females.
class _NarrowBoard extends StatefulWidget {
  const _NarrowBoard({required this.board});

  final PlannerBoardData board;

  @override
  State<_NarrowBoard> createState() => _NarrowBoardState();
}

class _NarrowBoardState extends State<_NarrowBoard> {
  Sex _sex = Sex.male;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.breeding_planner;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(flex: 5, child: PlannerDrafts(board: widget.board)),
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          child: SegmentedButton<Sex>(
            segments: [
              ButtonSegment(value: Sex.male, label: Text(tr.males)),
              ButtonSegment(value: Sex.female, label: Text(tr.females)),
            ],
            selected: {_sex},
            onSelectionChanged: (selection) =>
                setState(() => _sex = selection.first),
          ),
        ),
        Expanded(
          flex: 6,
          child: PlannerCandidates(
            board: widget.board,
            sex: _sex,
            showHeader: false,
          ),
        ),
      ],
    );
  }
}
