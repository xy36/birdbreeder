import 'package:birdbreeder/features/menu/presentation/master_detail/master_detail_frame.dart';
import 'package:birdbreeder/features/menu/presentation/master_detail/master_pane.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _list = Text('list');
const _navigator = Text('navigator');

MasterList? _masters(String root) =>
    root == 'Birds' ? (list: _list, icon: Icons.pets) : null;

Future<void> _pump(
  WidgetTester tester,
  double width,
  List<String> routes, {
  Set<String> fullWidthRoots = const {},
  Set<String> dashboardRoots = const {},
}) {
  return _pumpLayout(
    tester,
    width,
    MasterDetailLayout(
      routes: routes,
      masterFor: _masters,
      fullWidthRoots: fullWidthRoots,
      dashboardRoots: dashboardRoots,
      navigator: _navigator,
    ),
  );
}

const _menu = Text('menu');

Future<void> _pumpMenu(
  WidgetTester tester,
  double width,
  List<String> routes,
) =>
    _pumpLayout(
      tester,
      width,
      MasterDetailLayout(
        routes: routes,
        masterFor: _masters,
        menu: _menu,
        menuHub: 'More',
        menuRoots: const {'More', 'Cages'},
        navigator: _navigator,
      ),
    );

Future<void> _pumpLayout(
  WidgetTester tester,
  double width,
  MasterDetailLayout layout,
) {
  tester.view
    ..physicalSize = Size(width, 800)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  return tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Scaffold(
          body: layout,
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('screen readers find the visible list only', (tester) async {
    final semantics = tester.ensureSemantics();
    Future<void> pump(List<String> routes) => _pumpLayout(
          tester,
          1200,
          MasterDetailLayout(
            routes: routes,
            masterFor: _masters,
            // Like the router's, a navigator with a route over its first page.
            navigator: Navigator(
              onGenerateRoute: (_) =>
                  MaterialPageRoute<void>(builder: (_) => _navigator),
            ),
          ),
        );

    await pump(['Birds']);
    expect(find.semantics.byLabel('list'), findsOne);
    expect(find.semantics.byLabel('navigator'), findsNothing);

    await pump(['Birds', 'Bird']);
    expect(find.semantics.byLabel('list'), findsOne);
    expect(find.semantics.byLabel('navigator'), findsOne);
    semantics.dispose();
  });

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

  double frameWidth(WidgetTester tester) => tester
      .widget<ConstrainedBox>(
        find
            .ancestor(
              of: find.text('navigator'),
              matching: find.byType(ConstrainedBox),
            )
            .first,
      )
      .constraints
      .maxWidth;

  testWidgets('a full-width root uses the whole frame', (tester) async {
    await _pump(tester, 1600, ['Table'], fullWidthRoots: {'Table'});

    expect(frameWidth(tester), MasterDetailFrame.maxFrameWidth);
  });

  testWidgets('a detail above a full-width root has room for two columns',
      (tester) async {
    await _pump(tester, 1600, ['Table', 'Bird'], fullWidthRoots: {'Table'});

    expect(frameWidth(tester), MasterDetailFrame.maxDetailWidth);
  });

  testWidgets('a dashboard root gets room for columns, pages above it not',
      (tester) async {
    await _pump(tester, 1600, ['Home'], dashboardRoots: {'Home'});
    expect(frameWidth(tester), MasterDetailFrame.maxDetailWidth);

    await _pump(tester, 1600, ['Home', 'Calendar'], dashboardRoots: {'Home'});
    expect(frameWidth(tester), MasterDetailFrame.maxColumnWidth);
  });

  testWidgets('list and detail use the whole width of a large window',
      (tester) async {
    double listWidth() => tester
        .getSize(
          find
              .ancestor(
                of: find.byType(MasterPane),
                matching: find.byType(SizedBox),
              )
              .first,
        )
        .width;

    await _pump(tester, 1920, ['Birds', 'Bird']);
    expect(listWidth(), MasterDetailFrame.wideListWidth);
    expect(
      tester.getTopLeft(find.byType(MasterPane)).dx,
      0,
      reason: 'the frame is no longer centred with empty margins',
    );

    await _pump(tester, 1200, ['Birds', 'Bird']);
    expect(listWidth(), MasterDetailFrame.listWidth);
  });

  group('the More menu', () {
    testWidgets('stays beside a page chosen from it', (tester) async {
      await _pumpMenu(tester, 1400, ['Cages', 'Cage']);

      expect(find.text('menu'), findsOneWidget);
      expect(find.text('navigator'), findsOneWidget);
      expect(
        find.ancestor(
          of: find.text('navigator'),
          matching: find.byType(BesideMenu),
        ),
        findsOneWidget,
      );
    });

    testWidgets('shows a hint instead of the hub itself', (tester) async {
      await _pumpMenu(tester, 1400, ['More']);

      expect(find.text(t.menu.detail_pane.title), findsOneWidget);
    });

    testWidgets('opens a page beside the hub when asked to', (tester) async {
      var opened = 0;
      await _pumpLayout(
        tester,
        1400,
        MasterDetailLayout(
          routes: const ['More'],
          masterFor: _masters,
          menu: _menu,
          menuHub: 'More',
          menuRoots: const {'More', 'Cages'},
          onMenuHub: () => opened++,
          navigator: _navigator,
        ),
      );
      await tester.pump();
      expect(opened, 1);
    });

    testWidgets('is left out on narrow screens and for other pages',
        (tester) async {
      await _pumpMenu(tester, 800, ['Cages']);
      expect(find.text('menu'), findsNothing);

      await _pumpMenu(tester, 1400, ['Home']);
      expect(find.text('menu'), findsNothing);
    });
  });
}
