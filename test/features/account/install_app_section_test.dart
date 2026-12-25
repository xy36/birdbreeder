import 'package:birdbreeder/features/account/widgets/install_app_section.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/platform/install/install_way.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() => LocaleSettings.setLocale(AppLocale.de));

  group('the way follows the browser', () {
    const webKit = 'AppleWebKit/605.1.15 (KHTML, like Gecko)';
    const mac = 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)';
    const windows = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)';
    for (final (name, userAgent, touchPoints, way) in [
      (
        'Safari on iPhone',
        'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) $webKit '
            'Version/18.5 Mobile/15E148 Safari/604.1',
        5,
        InstallWay.iosShare,
      ),
      (
        'Safari on iPad',
        '$mac $webKit Version/18.5 Safari/605.1.15',
        5,
        InstallWay.iosShare,
      ),
      (
        'Safari on a Mac',
        '$mac $webKit Version/18.5 Safari/605.1.15',
        0,
        InstallWay.macSafari,
      ),
      (
        'Chrome on a Mac',
        '$mac AppleWebKit/537.36 Chrome/143.0.0.0 Safari/537.36',
        0,
        InstallWay.desktopMenu,
      ),
      (
        'Edge on a Windows tablet',
        '$windows AppleWebKit/537.36 Chrome/143.0.0.0 Safari/537.36 '
            'Edg/143.0.0.0',
        10,
        InstallWay.desktopMenu,
      ),
      (
        'Firefox on Android',
        'Mozilla/5.0 (Android 15; Mobile; rv:146.0) Gecko/146.0 Firefox/146.0',
        5,
        InstallWay.androidMenu,
      ),
      (
        'Firefox on Windows',
        '$windows Gecko/20100101 Firefox/146.0',
        0,
        InstallWay.otherBrowser,
      ),
    ]) {
      test(name, () {
        expect(
          InstallWay.guess(userAgent: userAgent, touchPoints: touchPoints),
          way,
        );
      });
    }
  });

  Future<void> show(
    WidgetTester tester,
    ValueNotifier<InstallWay?>? way, {
    Future<void> Function()? prompt,
  }) =>
      tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: InstallAppSection(
                key: UniqueKey(),
                way: way,
                prompt: prompt,
              ),
            ),
          ),
        ),
      );

  testWidgets('opens the dialog of the browser and leaves once installed', (
    tester,
  ) async {
    final way = ValueNotifier<InstallWay?>(InstallWay.prompt);
    var prompts = 0;
    await show(tester, way, prompt: () async => prompts++);

    await tester.tap(find.text(t.account.install.title));
    await tester.pump();
    expect(prompts, 1);
    expect(find.byType(AlertDialog), findsNothing);

    way.value = null;
    await tester.pump();
    expect(find.text(t.account.install.title), findsNothing);
  });

  testWidgets('explains the steps where the browser has no dialog', (
    tester,
  ) async {
    final tr = t.account.install;
    for (final (way, text) in [
      (InstallWay.iosShare, tr.steps_ios[1]),
      (InstallWay.macSafari, tr.steps_mac[1]),
      (InstallWay.androidMenu, tr.steps_android[1]),
      (InstallWay.desktopMenu, tr.steps_desktop[1]),
      (InstallWay.otherBrowser, tr.other_browser),
    ]) {
      await show(tester, ValueNotifier(way));
      await tester.tap(find.text(tr.title));
      await tester.pumpAndSettle();
      expect(find.text(text), findsOneWidget, reason: '$way');
      await tester.tap(find.byType(TextButton));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('the native apps show nothing', (tester) async {
    await show(tester, null);
    expect(find.text(t.account.install.title), findsNothing);
  });
}
