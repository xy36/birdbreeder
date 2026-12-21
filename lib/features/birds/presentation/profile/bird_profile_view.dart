import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/birds/domain/bird_profile_facts.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/keeping_section.dart';
import 'package:birdbreeder/features/birds/presentation/profile/bird_edit_sheet.dart';
import 'package:birdbreeder/features/birds/presentation/profile/bird_profile_cards.dart';
import 'package:birdbreeder/features/menu/presentation/master_detail/master_pane.dart';
import 'package:birdbreeder/models/bird/bird_actions.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';
import 'package:birdbreeder/shared/widgets/hash_image.dart';
import 'package:birdbreeder/shared/widgets/image_lightbox.dart';
import 'package:birdbreeder/shared/widgets/navigate_back_button.dart';
import 'package:birdbreeder/shared/widgets/scroll_edge_fade.dart';

/// Read view of a saved bird: who it is at a glance, then one card per topic.
///
/// Nothing here is an input field; each card has a pencil that edits just
/// its fields in a sheet, so looking a bird up can never change it by
/// accident.
class BirdProfileView extends StatelessWidget {
  const BirdProfileView({required this.bird, super.key});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final resources =
        context.watch<BirdBreederCubit>().state.birdBreederResources;
    final facts = BirdProfileFacts.of(bird, resources, now: DateTime.now());
    final hero = _HeroColors.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: hero.background,
        foregroundColor: hero.foreground,
        automaticallyImplyLeading: false,
        leading: DetailPane.isFirstDetail(context)
            ? null
            : const NavigateBackButton(discardDialogEnabled: false),
        actions: [
          BirdActions.buildMenu(
            context,
            bird,
            [
              BirdActions.documents,
              BirdActions.handOver,
              BirdActions.duplicate,
              BirdActions.delete,
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          _Hero(bird: bird, facts: facts, colors: hero),
          _QuickActions(bird: bird),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: BirdProfileCards(bird: bird, facts: facts),
          ),
        ],
      ),
    );
  }
}

/// Dark green in light mode, a soft green in dark mode, so the header always
/// stands apart from the page.
class _HeroColors {
  const _HeroColors(this.background, this.foreground, this.muted);

  factory _HeroColors.of(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return scheme.brightness == Brightness.light
        ? _HeroColors(
            scheme.onSecondaryContainer,
            scheme.surface,
            scheme.secondaryContainer,
          )
        : _HeroColors(
            scheme.secondaryContainer,
            scheme.onSecondaryContainer,
            scheme.onSurfaceVariant,
          );
  }

  final Color background;
  final Color foreground;
  final Color muted;
}

class _Hero extends StatelessWidget {
  const _Hero({required this.bird, required this.facts, required this.colors});

  final Bird bird;
  final BirdProfileFacts facts;
  final _HeroColors colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.bird;
    final ring = bird.ringNumber;
    final details = [
      '${bird.sex.symbol} ${bird.sex.getDisplayName(context)}',
      bird.speciesResolved?.name,
      bird.colorResolved?.name,
    ].whereType<String>().where((part) => part.isNotEmpty).join(' · ');
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _ProfilePhoto(bird: bird, ring: colors.foreground),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        (ring?.isNotEmpty ?? false)
                            ? ring!
                            : tr.summary.unknown,
                        maxLines: 1,
                        softWrap: false,
                        style: BirdTag.ringNumberStyle(
                          context,
                          theme.textTheme.titleLarge!,
                        ).copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.foreground,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      details,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: colors.muted),
                    ),
                    const SizedBox(height: 8),
                    _StatusChips(bird: bird, facts: facts, colors: colors),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _StatTile(
                value: _ageLabel(context, bird),
                label: tr.summary.age,
                colors: colors,
              ),
              const SizedBox(width: 8),
              _StatTile(
                value: '${facts.broodCount}',
                label: tr.profile.broods,
                colors: colors,
              ),
              const SizedBox(width: 8),
              _StatTile(
                value: '${facts.children.length}',
                label: tr.summary.offspring,
                colors: colors,
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// "2 J. 3 M." style age, measured to the death date for deceased birds.
  static String _ageLabel(BuildContext context, Bird bird) {
    final born = bird.effectiveBornAt;
    if (born == null) return context.tr.bird.summary.unknown;
    final end = bird.diedAt ?? DateTime.now();
    var months = (end.year - born.year) * 12 + (end.month - born.month);
    if (end.day < born.day) months--;
    final years = months ~/ 12;
    months %= 12;
    if (years <= 0 && months <= 0) return '${end.difference(born).inDays} T';
    if (years > 0 && months > 0) return '$years J $months M';
    if (years > 0) return '$years J';
    return '$months M';
  }
}

class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto({required this.bird, required this.ring});

  final Bird bird;
  final Color ring;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final images = bird.imagesResolved;
    final color = bird.colorResolved?.hex;
    final photos = images;
    return Semantics(
      button: true,
      label: context.tr.bird.profile.actions.photos,
      child: GestureDetector(
        onTap: () => photos.isEmpty
            ? context.router.push(BirdPhotosRoute(bird: bird))
            : ImageLightbox.show(
                context,
                hashes: [for (final image in photos) image.hash],
                initialIndex: 0,
              ),
        child: Container(
          width: 88,
          height: 88,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: ring, width: 3),
            color: color == null ? scheme.primaryContainer : _parseHex(color),
          ),
          child: photos.isEmpty
              ? Icon(
                  AppIcons.addAPhoto,
                  size: 30,
                  color: scheme.onPrimaryContainer,
                )
              : HashImage(hash: photos.first.hash, thumbnail: true),
        ),
      ),
    );
  }

  static Color _parseHex(String hex) {
    var value = hex.replaceAll('#', '').trim();
    if (value.length == 6) value = 'ff$value';
    final parsed = int.tryParse(value, radix: 16);
    // The bird's own color, softened so the camera icon stays readable.
    return parsed == null
        ? Colors.transparent
        : Color(parsed).withValues(alpha: 0.55);
  }
}

class _StatusChips extends StatelessWidget {
  const _StatusChips({
    required this.bird,
    required this.facts,
    required this.colors,
  });

  final Bird bird;
  final BirdProfileFacts facts;
  final _HeroColors colors;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tr = context.tr.bird.profile;
    final day = facts.runningBroodDay;
    final cage = bird.cageResolved?.name;
    final price =
        bird.saleStatus == SaleStatus.sold ? bird.finalPrice : bird.askingPrice;
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        if (bird.isExternal)
          _Chip(
            bird.originBreeder == null
                ? tr.external
                : tr.external_from(Breeder: bird.originBreeder!),
            scheme.surfaceContainerHighest,
            scheme.onSurfaceVariant,
          ),
        if (bird.diedAt != null)
          _Chip(tr.deceased, scheme.errorContainer, scheme.onErrorContainer),
        if (day != null)
          _Chip(
            tr.in_brood(Day: day),
            scheme.tertiaryContainer,
            scheme.onTertiaryContainer,
          ),
        if (bird.saleStatus != SaleStatus.notForSale)
          _Chip(
            [
              bird.saleStatus.getDisplayName(context),
              if (price != null) context.money.format(price, decimals: false),
            ].join(' · '),
            scheme.secondaryContainer,
            scheme.onSecondaryContainer,
          ),
        if (cage != null && cage.isNotEmpty)
          _Chip(
            cage,
            colors.foreground.withValues(alpha: 0.14),
            colors.foreground,
          ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.label, this.background, this.foreground);

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.value,
    required this.label,
    required this.colors,
  });

  final String value;
  final String label;
  final _HeroColors colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: colors.foreground.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(color: colors.foreground),
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(color: colors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

/// The things a breeder does with a bird most often, one tap away.
class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bird.profile;
    final actions = <(IconData, String, Future<void> Function())>[
      (
        AppIcons.birdMove,
        tr.actions.move,
        () => openBirdEditSheet(
              context,
              title: context.tr.bird.sections.keeping.title,
              fields: (bird) => [KeepingSection(bird)],
            ),
      ),
      (
        AppIcons.photoLibraryOutlined,
        tr.actions.photos,
        () => context.router.push(BirdPhotosRoute(bird: bird)),
      ),
      (
        AppIcons.health,
        context.tr.health.title,
        () => context.router.push(BirdHealthRoute(bird: bird)),
      ),
      (
        AppIcons.pedigree,
        tr.actions.pedigree,
        () => context.router.push(PedigreeRoute(bird: bird)),
      ),
      (
        AppIcons.sell,
        tr.actions.sell,
        () => openTradeSheet(context),
      ),
    ];
    return SizedBox(
      height: 64,
      child: ScrollEdgeFade(
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          itemCount: actions.length,
          separatorBuilder: (context, index) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final (icon, label, onTap) = actions[index];
            return ActionChip(
              avatar: Icon(icon, size: 18),
              label: Text(label),
              onPressed: () => unawaited(onTap()),
            );
          },
        ),
      ),
    );
  }
}
