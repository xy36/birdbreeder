import 'dart:async';
import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:birdbreeder/core/extensions/extensions.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/image_sync_hub.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:flutter/material.dart';

/// Displays a content-addressed image blob from the local [ImageStore] by its
/// [hash].
///
/// Blobs have no file extension; the decoder detects the format by content,
/// the same in the apps and in the browser. A photo that reaches the device
/// while this is on screen appears by itself.
class HashImage extends StatefulWidget {
  /// Shows the image with [hash]; [thumbnail] picks its list preview.
  const HashImage({
    required this.hash,
    this.fit = BoxFit.cover,
    this.thumbnail = false,
    super.key,
  });

  /// The content hash of the original.
  final String hash;

  /// How the image fills the space it is given.
  final BoxFit fit;

  /// Whether to show the small preview (B-22) instead of the original.
  ///
  /// For lists, grids and avatars. Falls back to the original while no
  /// preview exists yet, e.g. right after a restore. Otherwise the preview is
  /// only shown until the original is there, and the image is meant to stand
  /// on black.
  final bool thumbnail;

  /// How long a photo takes to fade in.
  static const fadeDuration = Duration(milliseconds: 200);

  /// How long the server may take before the preview has to do.
  static const fetchTimeout = Duration(seconds: 30);

  @override
  State<HashImage> createState() => _HashImageState();
}

class _HashImageState extends State<HashImage> {
  late final StreamSubscription<String> _additions;

  /// The preview below an original that is not there yet.
  Uint8List? _preview;

  /// What this widget is meant to show.
  Uint8List? _image;

  bool _loading = false;

  /// Whether the server is being asked for the original.
  bool _fetching = false;

  /// Whether something was stored while loading, maybe after the look at it.
  bool _addedMeanwhile = false;

  /// Counts the hashes shown, so a late answer for an earlier one is dropped.
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _additions = ImageStore.additions.listen(_onAdded);
    unawaited(_load());
  }

  @override
  void didUpdateWidget(HashImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.hash == widget.hash &&
        oldWidget.thumbnail == widget.thumbnail) {
      return;
    }
    _generation++;
    _preview = null;
    _image = null;
    _fetching = false;
    unawaited(_load());
  }

  @override
  void dispose() {
    unawaited(_additions.cancel());
    super.dispose();
  }

  void _onAdded(String hash) {
    if (hash != widget.hash || _image != null) return;
    if (_loading) {
      _addedMeanwhile = true;
    } else {
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    final generation = _generation;
    _loading = true;
    _addedMeanwhile = false;
    try {
      await (widget.thumbnail ? _loadThumbnail : _loadOriginal)(generation);
    } on Object catch (error, stackTrace) {
      developer.log(
        'Could not load ${widget.hash}',
        name: 'birdbreeder.images',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
    }
    if (!mounted || generation != _generation) return;
    if (_addedMeanwhile && _image == null) return _load();
    setState(() {
      _loading = false;
      _fetching = false;
    });
  }

  /// Applies [change] unless the widget has moved on to another image.
  void _update(int generation, VoidCallback change) {
    if (mounted && generation == _generation) setState(change);
  }

  Future<void> _loadThumbnail(int generation) async {
    final hash = widget.hash;
    final bytes = await ImageStore.readThumbnail(hash) ??
        await ImageStore.readBytes(hash);
    _update(generation, () => _image = bytes);
  }

  Future<void> _loadOriginal(int generation) async {
    final hash = widget.hash;
    final preview = await ImageStore.readThumbnail(hash);
    _update(generation, () => _preview = preview);
    var original = await ImageStore.readBytes(hash);
    // A synced photo may have only its preview on this device; the original
    // comes from the server when it is shown (B-22).
    if (original == null && s1.isRegistered<ImageSyncHub>()) {
      _update(generation, () => _fetching = true);
      original = await _fetch(hash);
    }
    _update(generation, () => _image = original);
  }

  Future<Uint8List?> _fetch(String hash) async {
    try {
      return await s1<ImageSyncHub>()
          .fetchOriginal(hash)
          .timeout(HashImage.fetchTimeout);
    } on Object {
      // Offline: the preview stands in.
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final preview = _preview;
    final image = _image;
    return ColoredBox(
      color: widget.thumbnail
          ? Theme.of(context).colorScheme.surfaceContainerHighest
          : Colors.transparent,
      // Expanding gives the preview and the larger original the same size.
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (preview != null)
            _FadingImage(
              key: const ValueKey('preview'),
              bytes: preview,
              fit: widget.fit,
              onError: const SizedBox.shrink(),
            ),
          if (image != null)
            _FadingImage(
              key: const ValueKey('image'),
              bytes: image,
              fit: widget.fit,
              onError: preview == null
                  ? _BrokenImage(onBlack: !widget.thumbnail)
                  : const SizedBox.shrink(),
            )
          else if (_fetching)
            const _FetchIndicator()
          else if (preview == null && !_loading)
            if (widget.thumbnail)
              _MissingThumbnail(hash: widget.hash)
            else
              const _BrokenImage(onBlack: true),
        ],
      ),
    );
  }
}

/// Fades [bytes] in once they are decoded.
class _FadingImage extends StatelessWidget {
  const _FadingImage({
    required this.bytes,
    required this.fit,
    required this.onError,
    super.key,
  });

  final Uint8List bytes;
  final BoxFit fit;

  /// Stands in for bytes that are no image.
  final Widget onError;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return Image.memory(
      bytes,
      gaplessPlayback: true,
      fit: fit,
      errorBuilder: (_, __, ___) => onError,
      frameBuilder: (_, child, frame, wasSynchronouslyLoaded) =>
          wasSynchronouslyLoaded
              ? child
              : AnimatedOpacity(
                  opacity: frame == null ? 0 : 1,
                  duration: still ? Duration.zero : HashImage.fadeDuration,
                  child: child,
                ),
    );
  }
}

/// Shows that the original is on its way, readable on any photo.
class _FetchIndicator extends StatelessWidget {
  const _FetchIndicator();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: Colors.black54,
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: Colors.white,
              semanticsLabel: context.tr.bird.sections.photos.loading,
            ),
          ),
        ),
      ),
    );
  }
}

/// A thumbnail that is not on the device: a calm surface as long as the photo
/// sync may still bring it, then the broken image.
class _MissingThumbnail extends StatelessWidget {
  const _MissingThumbnail({required this.hash});

  final String hash;

  @override
  Widget build(BuildContext context) {
    const broken = _BrokenImage(onBlack: false);
    if (!s1.isRegistered<ImageSyncHub>()) return broken;
    return ValueListenableBuilder(
      valueListenable: s1<ImageSyncHub>().absent,
      builder: (_, absent, __) =>
          absent.contains(hash) ? broken : const SizedBox.shrink(),
    );
  }
}

class _BrokenImage extends StatelessWidget {
  const _BrokenImage({required this.onBlack});

  final bool onBlack;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(
        AppIcons.brokenImageOutlined,
        color: onBlack
            ? Colors.white
            : Theme.of(context).colorScheme.onSurfaceVariant,
        size: onBlack ? 48 : null,
      ),
    );
  }
}
