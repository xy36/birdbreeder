import 'package:birdbreeder/features/menu/presentation/master_detail/master_detail_frame.dart';
import 'package:birdbreeder/features/menu/presentation/master_detail/master_pane.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _list = Text('list');
const _navigator = Text('navigator');

MasterList? _masters(String root) =>
    root == 'Birds' ? (list: _list, icon: Icons.pets) : null;

Future<void> _pump(WidgetTester tester, double width, List<String> routes) {
  tester.view
    ..physicalSize = Size(width, 800)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  return tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Scaffold(
          body: MasterDetailLayout(
            routes: routes,
            masterFor: _masters,
            navigator: _navigator,
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('narrow screens show only the routed page', (tester) async {
    await _pump(tester, 800, ['Birds', 'Bird']);

    expect(find.text('list'), findsNothing);
    expect(find.text('navigator'), findsOneWidget);
  });

  testWidgets('pages without a list stay a single column', (tester) async {
    await _pump(tester, 1200, ['Finances']);

    expect(find.text('list'), findsNothing);
    expect(
      tester.getSize(find.text('navigator')).width,
      lessThanOrEqualTo(MasterDetailFrame.maxColumnWidth),
    );
  });

  testWidgets('wide screens keep the list beside the detail', (tester) async {
    await _pump(tester, 1200, ['Birds', 'Bird']);

    expect(find.text('list'), findsOneWidget);
    expect(
      find.ancestor(of: find.text('list'), matching: find.byType(MasterPane)),
      findsOneWidget,
    );
    expect(find.text('navigator'), findsOneWidget);
    expect(find.byIcon(Icons.pets), findsNothing);
  });

  testWidgets('without a detail the right side asks to pick one',
      (tester) async {
    await _pump(tester, 1200, ['Birds']);

    expect(find.text('list'), findsOneWidget);
    expect(find.byIcon(Icons.pets), findsOneWidget);
  });
}
