import 'package:birdbreeder/features/health/widgets/weight_chart.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() => initializeDateFormatting('de'));

  testWidgets('lays out inside a scrolling list', (tester) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          locale: const Locale('de'),
          supportedLocales: const [Locale('de')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: Scaffold(
            body: ListView(
              children: [
                WeightChart(
                  points: [
                    (date: DateTime(2026, 11, 10), grams: 23.8),
                    (date: DateTime(2026, 12), grams: 24.5),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    // The scale reaches at least a gram beyond the weighings.
    expect(find.text('25,5 g'), findsOneWidget);
    expect(find.text('22,8 g'), findsOneWidget);
    expect(find.text('1. Dez.'), findsOneWidget);
  });
}
