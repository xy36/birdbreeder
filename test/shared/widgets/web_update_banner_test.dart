import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/web_update/web_update_cubit.dart';
import 'package:birdbreeder/shared/widgets/web_update_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _StubUpdates extends WebUpdateCubit {
  _StubUpdates() : super(versionUrl: Uri.parse('https://app.example/v'));

  void announce() => emit(true);
}

void main() {
  final tr = t.web_update;

  Future<void> pump(
    WidgetTester tester, {
    WebUpdateCubit? updates,
    VoidCallback? onReload,
  }) =>
      tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: WebUpdateBanner(
              updates: updates,
              onReload: onReload ?? () {},
              child: const Scaffold(body: Text('app')),
            ),
          ),
        ),
      );

  testWidgets('native apps show no banner', (tester) async {
    await pump(tester);

    expect(find.text('app'), findsOneWidget);
    expect(find.text(tr.available), findsNothing);
  });

  testWidgets('a new deployment offers to reload', (tester) async {
    final updates = _StubUpdates();
    addTearDown(updates.close);
    var reloads = 0;
    await pump(tester, updates: updates, onReload: () => reloads++);
    expect(find.text(tr.available), findsNothing);

    updates.announce();
    await tester.pump();
    expect(find.text(tr.available), findsOneWidget);
    expect(find.text('app'), findsOneWidget);

    await tester.tap(find.text(tr.reload));
    expect(reloads, 1);
  });

  testWidgets('screen readers find it above the pages', (tester) async {
    final updates = _StubUpdates();
    addTearDown(updates.close);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          builder: (context, child) =>
              WebUpdateBanner(updates: updates, child: child!),
          home: const Scaffold(body: Text('app')),
        ),
      ),
    );
    updates.announce();
    await tester.pump();

    expect(find.semantics.byLabel(tr.reload), findsOne);
    expect(
      tester.getTopLeft(find.text(tr.available)).dy,
      lessThan(tester.getTopLeft(find.text('app')).dy),
    );
  });

  testWidgets('what was typed stays when it appears', (tester) async {
    final updates = _StubUpdates();
    addTearDown(updates.close);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: WebUpdateBanner(
            updates: updates,
            child: const Scaffold(body: TextField()),
          ),
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'AZ 12');
    updates.announce();
    await tester.pump();

    expect(find.text('AZ 12'), findsOneWidget);
  });
}
