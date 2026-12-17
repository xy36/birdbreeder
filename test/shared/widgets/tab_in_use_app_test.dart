import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/platform/tabs/active_tab.dart';
import 'package:birdbreeder/shared/widgets/tab_in_use_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tr = t.web_tabs;

  Future<void> pump(WidgetTester tester, {required bool yielded}) =>
      tester.pumpWidget(
        TranslationProvider(child: TabInUseApp(yielded: yielded)),
      );

  testWidgets('a second tab explains that the app runs elsewhere',
      (tester) async {
    await pump(tester, yielded: false);

    expect(find.text(tr.in_use_title), findsOneWidget);
    expect(find.text(tr.use_here), findsOneWidget);
  });

  testWidgets('a tab that gave the app away says so', (tester) async {
    await pump(tester, yielded: true);

    expect(find.text(tr.yielded_title), findsOneWidget);
  });

  testWidgets('taking over waits for the other tab', (tester) async {
    await pump(tester, yielded: false);

    await tester.tap(find.text(tr.use_here));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  test('native apps always run', () async {
    expect(await claimActiveTab(), TabClaim.active);
  });
}
