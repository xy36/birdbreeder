import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/foreign_birds/foreign_birds.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

ForeignBirds _watchForeignBirds(BuildContext context, [Set<String>? onlyIds]) =>
    ForeignBirds.from(
      context.watch<BirdBreederCubit>().state.birdBreederResources,
      onlyIds: onlyIds,
    );

/// Asks on the start page whether birds of other owners were sold.
///
/// Shows nothing without such birds or once hidden; the account page keeps
/// the entry.
class ForeignBirdsHomeCard extends StatefulWidget {
  /// Creates the card.
  const ForeignBirdsHomeCard({super.key});

  @override
  State<ForeignBirdsHomeCard> createState() => _ForeignBirdsHomeCardState();
}

class _ForeignBirdsHomeCardState extends State<ForeignBirdsHomeCard> {
  static const _hiddenKey = 'foreign_birds_offer_hidden';

  final SharedPreferences _prefs = s1<SharedPreferences>();

  Future<void> _hide() async {
    await _prefs.setBool(_hiddenKey, true);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final birds = _watchForeignBirds(context);
    if (birds.isEmpty || (_prefs.getBool(_hiddenKey) ?? false)) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: _OfferCard(count: birds.count, onHide: _hide),
    );
  }
}

/// Offers the same for the birds with [ids] that were just imported.
class ForeignBirdsImportCard extends StatelessWidget {
  /// Creates the card.
  const ForeignBirdsImportCard({required this.ids, super.key});

  /// The imported birds.
  final Set<String> ids;

  @override
  Widget build(BuildContext context) {
    final birds = _watchForeignBirds(context, ids);
    if (birds.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: _OfferCard(count: birds.count, onlyIds: ids),
    );
  }
}

/// The entry on the account page; shows nothing without such birds.
class ForeignBirdsAccountSection extends StatelessWidget {
  /// Creates the section.
  const ForeignBirdsAccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final birds = _watchForeignBirds(context);
    if (birds.isEmpty) return const SizedBox.shrink();
    final tr = context.tr.foreign_birds;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: AccountCard(
        child: AccountRow(
          badge: const AccountIconBadge(icon: AppIcons.sell),
          title: tr.offer_title(count: birds.count, Count: birds.count),
          subtitle: Text(tr.offer_body),
          trailing: const Icon(AppIcons.chevronRight),
          onTap: () => context.router.push(ForeignBirdsRoute()),
        ),
      ),
    );
  }
}

class _OfferCard extends StatelessWidget {
  const _OfferCard({required this.count, this.onlyIds, this.onHide});

  final int count;
  final Set<String>? onlyIds;
  final VoidCallback? onHide;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.foreign_birds;
    final theme = Theme.of(context);
    return AccountCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr.offer_title(count: count, Count: count),
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              onHide == null
                  ? tr.offer_body
                  : '${tr.offer_body} ${tr.offer_hide_hint}',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonal(
                  onPressed: () =>
                      context.router.push(ForeignBirdsRoute(onlyIds: onlyIds)),
                  child: Text(tr.offer_action),
                ),
                if (onHide case final onHide?)
                  TextButton(onPressed: onHide, child: Text(tr.offer_hide)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
