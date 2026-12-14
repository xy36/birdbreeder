import 'package:birdbreeder/features/birds/presentation/photos/local_only_badge.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/image_sync_hub.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// A photo sync that reports a fixed set of photos beyond the plan limit.
class _StubHub extends ImageSyncHub {
  _StubHub(this.hashes);

  final Set<String> hashes;

  @override
  Future<Set<String>> localOnly() async => hashes;
}

void main() {
  final label = t.bird.sections.photos.local_only;

  tearDown(() async {
    if (s1.isRegistered<ImageSyncHub>()) await s1.unregister<ImageSyncHub>();
  });

  Future<void> pump(WidgetTester tester, String hash) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: LocalOnlyBadge(hash: hash)),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('marks a photo beyond the limit', (tester) async {
    s1.registerSingleton<ImageSyncHub>(_StubHub({'a'}));
    await pump(tester, 'a');
    expect(find.byTooltip(label), findsOneWidget);
  });

  testWidgets('shows nothing for a synchronised photo', (tester) async {
    s1.registerSingleton<ImageSyncHub>(_StubHub({'a'}));
    await pump(tester, 'b');
    expect(find.byTooltip(label), findsNothing);
  });

  testWidgets('shows nothing without online account', (tester) async {
    await pump(tester, 'a');
    expect(find.byTooltip(label), findsNothing);
  });
}
