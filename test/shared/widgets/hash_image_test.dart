import 'dart:async';

import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/storage/blob_storage.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/image_sync_hub.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/hash_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

import '../../fixtures/memory_blob_storage.dart';

/// Answers for the server as the test decides.
class _StubHub extends ImageSyncHub {
  /// Created in the test's own zone, or an error would not reach the widget.
  late final answer = Completer<Uint8List?>();

  @override
  final ValueNotifier<Set<String>> absent = ValueNotifier(const {});

  @override
  Future<Uint8List?> fetchOriginal(String hash) => answer.future;
}

Uint8List _png(int width, int height) =>
    img.encodePng(img.Image(width: width, height: height));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final preview = _png(4, 3);
  final original = _png(16, 12);
  final hash = ImageStore.hashBytes(original);
  final broken = find.byIcon(AppIcons.brokenImageOutlined);
  final indicator = find.byType(CircularProgressIndicator);
  final previewImage = find.byKey(const ValueKey('preview'));
  final originalImage = find.byKey(const ValueKey('image'));
  late BlobStorage before;
  late _StubHub hub;

  setUp(() {
    // Bytes decoded by an earlier test would appear without a fade.
    PaintingBinding.instance.imageCache.clear();
    before = ImageStore.storage;
    ImageStore.storage = MemoryBlobStorage();
    s1.registerSingleton<ImageSyncHub>(hub = _StubHub());
  });

  tearDown(() async {
    ImageStore.storage = before;
    await s1.unregister<ImageSyncHub>();
  });

  /// Lets real decoding happen, then runs the fades.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 30)),
      );
      await tester.pump(HashImage.fadeDuration);
    }
  }

  Future<void> show(
    WidgetTester tester, {
    bool thumbnail = false,
    bool reduceMotion = false,
  }) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(disableAnimations: reduceMotion),
            child: Center(
              child: SizedBox.square(
                dimension: 300,
                child: HashImage(
                  hash: hash,
                  thumbnail: thumbnail,
                  fit: thumbnail ? BoxFit.cover : BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await settle(tester);
  }

  group('opened', () {
    testWidgets('shows the preview until the original is there',
        (tester) async {
      await ImageStore.putThumbnail(hash, preview);
      await show(tester);
      expect(previewImage, findsOneWidget);
      expect(indicator, findsOneWidget);
      expect(find.bySemanticsLabel(t.bird.sections.photos.loading), findsOne);
      final size = tester.getSize(previewImage);

      hub.answer.complete(original);
      await settle(tester);
      expect(indicator, findsNothing);
      expect(tester.getSize(originalImage), size);
      final fade = find.descendant(
        of: originalImage,
        matching: find.byType(AnimatedOpacity),
      );
      expect(tester.widget<AnimatedOpacity>(fade).opacity, 1);
    });

    testWidgets('shows that it loads without a preview', (tester) async {
      await show(tester);
      expect(indicator, findsOneWidget);
      expect(broken, findsNothing);

      hub.answer.complete(null);
      await settle(tester);
      expect(indicator, findsNothing);
      expect(broken, findsOneWidget);
    });

    testWidgets('keeps the preview offline', (tester) async {
      await ImageStore.putThumbnail(hash, preview);
      await show(tester);
      hub.answer.completeError(Exception('offline'));
      await settle(tester);
      expect(previewImage, findsOneWidget);
      expect(indicator, findsNothing);
      expect(broken, findsNothing);
    });

    testWidgets('gives up on a server that does not answer', (tester) async {
      await show(tester);
      await tester.pump(HashImage.fetchTimeout);
      await tester.pump();
      expect(indicator, findsNothing);
      expect(broken, findsOneWidget);
    });

    testWidgets('does not fade with reduced motion', (tester) async {
      await ImageStore.put(original);
      await show(tester, reduceMotion: true);
      final fade = find.descendant(
        of: originalImage,
        matching: find.byType(AnimatedOpacity),
      );
      expect(tester.widget<AnimatedOpacity>(fade).duration, Duration.zero);
    });
  });

  group('thumbnail', () {
    testWidgets('appears once its file arrives', (tester) async {
      await show(tester, thumbnail: true);
      expect(originalImage, findsNothing);
      expect(broken, findsNothing);

      await ImageStore.putThumbnail(hash, preview);
      await settle(tester);
      expect(originalImage, findsOneWidget);
    });

    testWidgets('is broken once the server has none either', (tester) async {
      await show(tester, thumbnail: true);
      hub.absent.value = {hash};
      await tester.pump();
      expect(broken, findsOneWidget);
    });

    testWidgets('is broken when its bytes are no image', (tester) async {
      await ImageStore.putThumbnail(hash, Uint8List.fromList([1, 2, 3]));
      await show(tester, thumbnail: true);
      expect(broken, findsOneWidget);
    });
  });
}
