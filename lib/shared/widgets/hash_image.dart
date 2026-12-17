import 'dart:typed_data';

import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/image_sync_hub.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:flutter/material.dart';

/// Displays a content-addressed image blob from the local [ImageStore] by its
/// [hash]. Blobs have no file extension; the decoder detects the format by
/// content, the same in the apps and in the browser. Shows a broken-image placeholder while resolving or on error.
class HashImage extends StatefulWidget {
  /// Shows the image with [hash]; [thumbnail] picks its list preview.
  const HashImage({
    required this.hash,
    this.fit = BoxFit.cover,
    this.thumbnail = false,
    super.key,
  });

  final String hash;
  final BoxFit fit;

  /// Whether to show the small preview (B-22) instead of the original.
  ///
  /// For lists, grids and avatars. Falls back to the original while no
  /// preview exists yet, e.g. right after a restore.
  final bool thumbnail;

  @override
  State<HashImage> createState() => _HashImageState();
}

class _HashImageState extends State<HashImage> {
  late Future<Uint8List?> _bytes = _load();

  Future<Uint8List?> _load() async {
    final preview =
        widget.thumbnail ? await ImageStore.readThumbnail(widget.hash) : null;
    if (preview != null) return preview;
    final original = await ImageStore.readBytes(widget.hash);
    if (original != null) return original;
    // A synced photo may have only its preview on this device; the original
    // comes from the server when it is shown (B-22), the preview meanwhile.
    if (!widget.thumbnail && s1.isRegistered<ImageSyncHub>()) {
      try {
        await s1<ImageSyncHub>().fetchOriginal(widget.hash);
        final fetched = await ImageStore.readBytes(widget.hash);
        if (fetched != null) return fetched;
      } on Object {
        // Offline: the preview below stands in.
      }
    }
    return ImageStore.readThumbnail(widget.hash);
  }

  @override
  void didUpdateWidget(HashImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.hash != widget.hash ||
        oldWidget.thumbnail != widget.thumbnail) {
      _bytes = _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List?>(
      future: _bytes,
      builder: (context, snapshot) {
        final bytes = snapshot.data;
        if (snapshot.connectionState == ConnectionState.done && bytes != null) {
          return Image.memory(
            bytes,
            gaplessPlayback: true,
            fit: widget.fit,
            errorBuilder: (_, __, ___) => const _Placeholder(),
          );
        }
        return const _Placeholder();
      },
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: Icon(
          AppIcons.brokenImageOutlined,
          color: scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
