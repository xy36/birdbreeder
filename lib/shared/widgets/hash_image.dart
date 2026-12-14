import 'dart:io';

import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/image_sync_hub.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:flutter/material.dart';

/// Displays a content-addressed image blob from the local [ImageStore] by its
/// [hash]. Blobs have no file extension; `Image.file` detects the format by
/// content. Shows a broken-image placeholder while resolving or on error.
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
  late Future<File?> _file = _load();

  Future<File?> _load() async {
    final preview =
        widget.thumbnail ? await ImageStore.thumbnail(widget.hash) : null;
    if (preview != null) return preview;
    final original = await ImageStore.get(widget.hash);
    if (original != null) return original;
    // A synced photo may have only its preview on this device; the original
    // comes from the server when it is shown (B-22), the preview meanwhile.
    if (!widget.thumbnail && s1.isRegistered<ImageSyncHub>()) {
      try {
        await s1<ImageSyncHub>().fetchOriginal(widget.hash);
        final fetched = await ImageStore.get(widget.hash);
        if (fetched != null) return fetched;
      } on Object {
        // Offline: the preview below stands in.
      }
    }
    return ImageStore.thumbnail(widget.hash);
  }

  @override
  void didUpdateWidget(HashImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.hash != widget.hash ||
        oldWidget.thumbnail != widget.thumbnail) {
      _file = _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<File?>(
      future: _file,
      builder: (context, snapshot) {
        final file = snapshot.data;
        if (snapshot.connectionState == ConnectionState.done && file != null) {
          return Image.file(
            file,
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
