import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';

/// A bird in the lists of the detail pages (cage, color, species, contact):
/// the [BirdTag] above species and color as words, like the bird list.
///
/// A tap opens the bird unless [onTap] says otherwise; [trailing] replaces
/// the chevron, for instance with the role a contact had for the bird.
class ResourceBirdRow extends StatelessWidget {
  const ResourceBirdRow({
    required this.bird,
    super.key,
    this.last = true,
    this.onTap,
    this.trailing,
  });

  final Bird bird;

  /// Whether this is the last row; the others draw a divider below.
  final bool last;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final details = [bird.speciesResolved?.name, bird.colorResolved?.name]
        .whereType<String>()
        .where((part) => part.isNotEmpty)
        .join(' · ');
    return InkWell(
      onTap: onTap ?? () => context.pushRoute(BirdRoute(bird: bird)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          border: last
              ? null
              : Border(bottom: BorderSide(color: cs.outlineVariant)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BirdTag(
                    bird: bird,
                    style: TextStyle(fontSize: 14, color: cs.onSurface),
                  ),
                  if (details.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      details,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            trailing ??
                Icon(
                  AppIcons.chevronRight,
                  size: 18,
                  color: cs.onSurfaceVariant,
                ),
          ],
        ),
      ),
    );
  }
}
