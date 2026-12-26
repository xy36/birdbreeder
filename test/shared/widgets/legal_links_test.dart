import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/shared/widgets/legal_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<List<Uri>> pump(WidgetTester tester, String website) async {
    final opened = <Uri>[];
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: LegalLinks(website: website, onOpen: opened.add),
          ),
        ),
      ),
    );
    return opened;
  }

  testWidgets('opens both pages on the website', (tester) async {
    final opened = await pump(tester, 'https://example.org');
    await tester.tap(find.text(t.common.legal.imprint));
    await tester.tap(find.text(t.common.legal.privacy));
    expect(opened.map((page) => '$page'), [
      'https://example.org/impressum/',
      'https://example.org/datenschutz/',
    ]);
  });

  testWidgets('shows nothing without a website', (tester) async {
    await pump(tester, '');
    expect(find.byType(TextButton), findsNothing);
  });
}
