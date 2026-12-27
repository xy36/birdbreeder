import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/breeding_pairs_extension.dart';
import 'package:birdbreeder/core/extensions/brood_extension.dart';
import 'package:birdbreeder/features/birds/domain/unassigned_eggs.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/breeding/parent_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/identification_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/keeping_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/purchase_and_sale/purchase_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/widgets/section_card.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';
import 'package:birdbreeder/shared/widgets/icon_segment_picker.dart';
import 'package:birdbreeder/shared/widgets/named_field.dart';
import 'package:birdbreeder/theme/app_surfaces.dart';
import 'package:intl/intl.dart';

/// Where a new bird comes from; decides which fields the form asks for.
enum BirdOrigin { own, bought, other }

/// The form for a new bird: its origin first, then only what fits it.
///
/// A home-bred bird is picked from a hatched egg, which fills in parents,
/// species and dates; a bought bird asks for seller, price and date. The
/// remaining details are the same for every origin.
class NewBirdForm extends StatefulWidget {
  const NewBirdForm({required this.bird, super.key});

  final Bird bird;

  @override
  State<NewBirdForm> createState() => _NewBirdFormState();
}

class _NewBirdFormState extends State<NewBirdForm> {
  BirdOrigin _origin = BirdOrigin.own;
  bool _manualParents = false;

  @override
  void initState() {
    super.initState();
    context.read<BirdCubit>().homeBred = _origin == BirdOrigin.own;
  }

  void _setOrigin(BirdOrigin origin) {
    final cubit = context.read<BirdCubit>()
      ..homeBred = origin == BirdOrigin.own;
    if (origin != BirdOrigin.own) cubit.discardEgg();
    setState(() => _origin = origin);
  }

  void _setManualParents({required bool manual}) {
    if (manual) context.read<BirdCubit>().takeFromEgg(null);
    setState(() => _manualParents = manual);
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bird.create;
    final eggs = UnassignedEggs.from(
      context.watch<BirdBreederCubit>().state.birdBreederResources,
    );
    final egg = context.read<BirdCubit>().sourceEgg;
    final manual = _manualParents || eggs.count == 0;
    return FormBuilder(
      // The bird holds the values; else rebuilt fields show their old ones.
      clearValueOnUnregister: true,
      child: PlainSectionScope(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            _Label(tr.origin_question),
            IconSegmentPicker<BirdOrigin>(
              segments: [
                (
                  value: BirdOrigin.own,
                  icon: AppIcons.hatchExpected,
                  label: tr.origin.own,
                  iconColor: null,
                ),
                (
                  value: BirdOrigin.bought,
                  icon: AppIcons.sell,
                  label: tr.origin.bought,
                  iconColor: null,
                ),
                (
                  value: BirdOrigin.other,
                  icon: AppIcons.originOther,
                  label: tr.origin.other,
                  iconColor: null,
                ),
              ],
              selected: _origin,
              onChanged: _setOrigin,
            ),
            const SizedBox(height: 16),
            if (_origin == BirdOrigin.own)
              _Panel(
                children: manual
                    ? [
                        if (eggs.count == 0) _Hint(tr.no_eggs),
                        ParentSection(widget.bird),
                        if (eggs.count > 0)
                          TextButton(
                            onPressed: () => _setManualParents(manual: false),
                            child: Text(tr.pick_egg),
                          ),
                      ]
                    : [
                        _EggPicker(eggs: eggs, selected: egg),
                        TextButton(
                          onPressed: () => _setManualParents(manual: true),
                          child: Text(tr.pick_parents),
                        ),
                      ],
              ),
            if (_origin == BirdOrigin.bought)
              _Panel(children: [PurchaseSection(widget.bird)]),
            if (_origin != BirdOrigin.other) const SizedBox(height: 16),
            _Label(tr.details),
            // Rebuilt per egg and origin: the fields keep their own state and
            // would otherwise not show what the egg filled in or took along.
            KeyedSubtree(
              key: ValueKey((egg?.id, _origin)),
              child: _Panel(
                children: [
                  IdentificationSection(widget.bird),
                  KeepingSection(widget.bird),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppSurfaces.card(context),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: children,
      ),
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: theme.textTheme.bodySmall
            ?.copyWith(color: theme.colorScheme.onSecondaryContainer),
      ),
    );
  }
}

/// Hatched eggs without a bird, grouped by brood, with a search once the
/// list gets long.
class _EggPicker extends StatefulWidget {
  const _EggPicker({required this.eggs, required this.selected});

  final UnassignedEggs eggs;
  final Egg? selected;

  /// From this many eggs on, a search field helps finding the right one.
  static const searchFrom = 6;

  @override
  State<_EggPicker> createState() => _EggPickerState();
}

class _EggPickerState extends State<_EggPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.bird.create;
    final count = widget.eggs.count;
    final groups = widget.eggs.search(
      _query,
      (g) => [
        g.pair?.fatherResolved?.ringNumber,
        g.pair?.motherResolved?.ringNumber,
        g.brood.cageResolved?.name,
      ].whereType<String>(),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                tr.egg_question,
                style: theme.textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            Text(
              tr.eggs_open(count: count, Count: count),
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
        if (count >= _EggPicker.searchFrom)
          NamedField(
            label: tr.egg_search,
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                prefixIcon: const Icon(AppIcons.search),
                hint: NameHint(tr.egg_search),
              ),
            ),
          ),
        if (groups.isEmpty) _Hint(tr.no_match),
        for (final group in groups) ...[
          PairTag(
            pair: group.pair,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          for (final egg in group.eggs)
            _EggTile(egg: egg, selected: egg.id == widget.selected?.id),
        ],
        if (widget.selected != null) _Hint(tr.egg_taken),
      ],
    );
  }
}

class _EggTile extends StatelessWidget {
  const _EggTile({required this.egg, required this.selected});

  final Egg egg;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tr = context.tr.bird.create;
    final format =
        DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag());
    final fledged = egg.fledgedAt;
    final hatched = egg.hatchedAt;
    final when = fledged != null
        ? tr.fledged_on(Date: format.format(fledged))
        : hatched != null
            ? tr.hatched_on(Date: format.format(hatched))
            : '';
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? scheme.tertiaryContainer : scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: selected ? scheme.tertiary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => context.read<BirdCubit>().takeFromEgg(egg),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Icon(AppIcons.hatchExpected, color: scheme.tertiary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.tr.home.hatches.egg(Number: egg.number),
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      if (when.isNotEmpty)
                        Text(
                          when,
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                    ],
                  ),
                ),
                if (selected) Icon(AppIcons.check, color: scheme.tertiary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
