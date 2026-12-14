import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/image_sync_hub.dart';
import 'package:birdbreeder/shared/icons.dart';

/// Marks a photo that is not synchronised because the plan allows fewer
/// photos per bird (B-23); shows nothing for synchronised photos.
class LocalOnlyBadge extends StatefulWidget {
  /// Creates the badge for the photo with [hash].
  const LocalOnlyBadge({required this.hash, super.key});

  /// Content hash of the photo.
  final String hash;

  @override
  State<LocalOnlyBadge> createState() => _LocalOnlyBadgeState();
}

class _LocalOnlyBadgeState extends State<LocalOnlyBadge> {
  late Future<bool> _localOnly = _check();

  Future<bool> _check() async {
    if (!s1.isRegistered<ImageSyncHub>()) return false;
    final hashes = await s1<ImageSyncHub>().localOnly();
    return hashes.contains(widget.hash);
  }

  @override
  void didUpdateWidget(LocalOnlyBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.hash != widget.hash) _localOnly = _check();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _localOnly,
      builder: (context, snapshot) {
        if (snapshot.data != true) return const SizedBox.shrink();
        final scheme = Theme.of(context).colorScheme;
        final label = context.tr.bird.sections.photos.local_only;
        return Tooltip(
          message: label,
          child: Semantics(
            label: label,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: scheme.surface.withValues(alpha: 0.85),
                shape: BoxShape.circle,
              ),
              child: Icon(AppIcons.cloudOff, size: 14, color: scheme.onSurface),
            ),
          ),
        );
      },
    );
  }
}
