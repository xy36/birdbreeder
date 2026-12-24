import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/features/foreign_birds/cubit/foreign_birds_cubit.dart';
import 'package:birdbreeder/features/foreign_birds/foreign_birds.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';

/// Lets the user mark birds that belong to other contacts as sold to them.
@RoutePage()
class ForeignBirdsPage extends StatelessWidget {
  /// Creates the page, limited to [onlyIds] if given, as after an import.
  const ForeignBirdsPage({super.key, this.onlyIds});

  /// The birds to offer; `null` for all.
  final Set<String>? onlyIds;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (context) =>
            ForeignBirdsCubit(context.read<BirdBreederCubit>()),
        child: ForeignBirdsView(onlyIds: onlyIds),
      );
}

/// The page body, separate so tests can provide the cubit.
class ForeignBirdsView extends StatelessWidget {
  /// Creates the view; needs a [ForeignBirdsCubit] above it.
  const ForeignBirdsView({super.key, this.onlyIds});

  /// The birds to offer; `null` for all.
  final Set<String>? onlyIds;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.foreign_birds;
    final state = context.watch<ForeignBirdsCubit>().state;
    final birds = ForeignBirds.from(
      context.watch<BirdBreederCubit>().state.birdBreederResources,
      onlyIds: onlyIds,
    );
    final chosen = context.read<ForeignBirdsCubit>().chosen(birds);
    final choosing = switch (state.status) {
      ForeignBirdsStatus.choosing || ForeignBirdsStatus.backupFailed => true,
      ForeignBirdsStatus.working || ForeignBirdsStatus.done => false,
    };
    return Scaffold(
      appBar: AppBar(title: Text(tr.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: switch (state.status) {
            ForeignBirdsStatus.working =>
              const Center(child: CircularProgressIndicator()),
            ForeignBirdsStatus.done => _Done(count: state.before.length),
            _ when birds.isEmpty =>
              Center(child: Text(tr.none, textAlign: TextAlign.center)),
            _ => _BirdChoice(
                birds: birds,
                chosen: {for (final bird in chosen) bird.id},
                backupFailed: state.status == ForeignBirdsStatus.backupFailed,
              ),
          },
        ),
      ),
      bottomNavigationBar: !choosing || birds.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Center(
                  heightFactor: 1,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 688),
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: chosen.isEmpty
                          ? null
                          : () => unawaited(_confirm(context, chosen)),
                      icon: const Icon(AppIcons.sell),
                      label: Text(
                        chosen.isEmpty
                            ? tr.choose
                            : tr.action(
                                count: chosen.length,
                                Count: chosen.length,
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Future<void> _confirm(BuildContext context, List<Bird> chosen) async {
    final tr = context.tr.foreign_birds;
    final cubit = context.read<ForeignBirdsCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          tr.confirm_title(count: chosen.length, Count: chosen.length),
        ),
        content: Text(
          AppPlatform.isWeb
              ? tr.confirm_body
              : '${tr.confirm_body}\n\n${tr.backup_note}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.tr.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(tr.confirm),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await cubit.takeOver(chosen);
  }
}

class _BirdChoice extends StatelessWidget {
  const _BirdChoice({
    required this.birds,
    required this.chosen,
    required this.backupFailed,
  });

  final ForeignBirds birds;
  final Set<String> chosen;
  final bool backupFailed;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.foreign_birds;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                if (backupFailed)
                  Text(
                    tr.backup_failed,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                Text(tr.intro),
              ],
            ),
          ),
        ),
        ..._group(tr.bred_title, tr.bred_hint, birds.bred),
        ..._group(tr.others_title, tr.others_hint, birds.others),
      ],
    );
  }

  List<Widget> _group(String title, String hint, List<Bird> group) => [
        if (group.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: _GroupHeader(
              title: '$title (${group.length})',
              hint: hint,
              birds: group,
              chosen: chosen,
            ),
          ),
          SliverList.builder(
            itemCount: group.length,
            itemBuilder: (context, index) => _BirdTile(
              bird: group[index],
              chosen: chosen.contains(group[index].id),
            ),
          ),
        ],
      ];
}

/// Names a group of birds and chooses all or none of them.
class _GroupHeader extends StatelessWidget {
  const _GroupHeader({
    required this.title,
    required this.hint,
    required this.birds,
    required this.chosen,
  });

  final String title;
  final String hint;
  final List<Bird> birds;
  final Set<String> chosen;

  @override
  Widget build(BuildContext context) {
    final count = birds.where((bird) => chosen.contains(bird.id)).length;
    return CheckboxListTile(
      tristate: true,
      value: switch (count) {
        0 => false,
        _ when count == birds.length => true,
        _ => null,
      },
      onChanged: (_) => context
          .read<ForeignBirdsCubit>()
          .choose(birds, chosen: count < birds.length),
      title: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.w700),
      ),
      subtitle: Text(hint),
    );
  }
}

class _BirdTile extends StatelessWidget {
  const _BirdTile({required this.bird, required this.chosen});

  final Bird bird;
  final bool chosen;

  @override
  Widget build(BuildContext context) {
    final buyer = (bird.soldToResolved ?? bird.ownerResolved)?.fullName ?? '';
    return CheckboxListTile(
      value: chosen,
      onChanged: (value) => context
          .read<ForeignBirdsCubit>()
          .choose([bird], chosen: value ?? false),
      title: Text('${bird.sex.symbol} ${bird.ringNumber ?? '—'}'),
      subtitle: Text(
        [
          for (final part in [
            bird.speciesResolved?.name,
            bird.colorResolved?.name,
            bird.cageResolved?.name,
            context.tr.foreign_birds.buyer(Name: buyer.isEmpty ? '—' : buyer),
          ])
            if (part != null && part.isNotEmpty) part,
        ].join(' · '),
      ),
    );
  }
}

class _Done extends StatelessWidget {
  const _Done({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.foreign_birds;
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(
            AppIcons.checkCircle,
            size: 56,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Semantics(
            liveRegion: true,
            child: Text(
              tr.done(count: count, Count: count),
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 8),
          Text(tr.done_hint, textAlign: TextAlign.center),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              OutlinedButton(
                onPressed: () =>
                    unawaited(context.read<ForeignBirdsCubit>().undo()),
                child: Text(tr.undo),
              ),
              FilledButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(tr.finish),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
