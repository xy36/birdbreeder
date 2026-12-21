import 'package:birdbreeder/shared/layout/breakpoints.dart';
import 'package:birdbreeder/shared/widgets/adaptive_columns.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _columnsIn(double width) => MaterialApp(
      home: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: width,
          child: const AdaptiveColumns(
            start: [Text('start')],
            end: [Text('end')],
          ),
        ),
      ),
    );

void main() {
  test('window classes and content widths ascend', () {
    expect(Breakpoints.medium, lessThan(Breakpoints.expanded));
    expect(Breakpoints.expanded, lessThan(Breakpoints.large));
    expect(Breakpoints.large, lessThan(Breakpoints.extraLarge));
    expect(Breakpoints.twoColumns, lessThan(Breakpoints.besideDetail));
  });

  testWidgets(
    'a detail inside the rail of a tablet in portrait gets two columns',
    (tester) async {
      // 820 window - 80 rail - 2 x 16 page padding.
      await tester.pumpWidget(_columnsIn(708));
      expect(find.byType(Row), findsOneWidget);
    },
  );

  testWidgets('a phone keeps one column', (tester) async {
    await tester.pumpWidget(_columnsIn(390));
    expect(find.byType(Row), findsNothing);
  });
}
