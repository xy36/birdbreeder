import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/birds_table.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/filter_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../export/seeded_resources.dart';

const _father = Bird(id: 'f', ownerId: 'me', ringNumber: 'DE-10');
const _child = Bird(
  id: 'c',
  ownerId: 'me',
  ringNumber: 'DE-2',
  fatherId: 'f',
);
const _ancestor = Bird(id: 'a', ringNumber: 'NL-5', isExternal: true);

/// The selection the table last reported.
Set<String> _selection = {};

Future<void> _pump(
  WidgetTester tester,
  List<Bird> birds, {
  ValueChanged<Bird>? onTap,
  Map<BirdFilterDimension, FilterEntry> filters = const {},
}) {
  _selection = {};
  if (s1.isRegistered<BirdBreederCubit>()) {
    s1.unregister<BirdBreederCubit>();
  }
  registerSeededResources(exportTestResources(birds: birds));
  tester.view
    ..physicalSize = const Size(1400, 900)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  return tester.pumpWidget(
    TranslationProvider(
      child: BlocProvider.value(
        value: s1<BirdBreederCubit>(),
        child: MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) => CustomScrollView(
                slivers: [
                  BirdsTable(
                    birds: birds,
                    filters: filters,
                    onTap: onTap ?? (_) {},
                    selected: _selection,
                    onSelectionChanged: (ids) =>
                        setState(() => _selection = ids),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

List<String> _rings(WidgetTester tester) => [
      for (final text in tester.widgetList<Text>(find.byType(Text)))
        if (text.data case final data? when data.contains('-')) data,
    ];

void main() {
  tearDown(s1.reset);

  testWidgets('filters by a column without sorting it, even when empty',
      (tester) async {
    var opened = 0;
    FilterEntry entry(String label, List<String> values) => FilterEntry(
          label: label,
          values: values,
          inactiveValue: 'Alle',
          onOpen: (_) => opened++,
          onClear: () {},
        );
    await _pump(
      tester,
      const [],
      filters: {
        BirdFilterDimension.species: entry('Art', ['Kanarienvogel']),
        BirdFilterDimension.color: entry('Farbe', const []),
      },
    );
    final active = find.byTooltip(
      t.common.filter.column(Name: 'Art', Value: 'Kanarienvogel'),
    );
    expect(active, findsOneWidget);
    expect(
      find.byTooltip(t.common.filter.column(Name: 'Farbe', Value: 'Alle')),
      findsOneWidget,
    );

    // Hidden while it would only repeat the user's own name.
    expect(find.text(t.common.owner), findsNothing);
    await _pump(
      tester,
      const [],
      filters: {
        BirdFilterDimension.species: entry('Art', ['Kanarienvogel']),
        BirdFilterDimension.owner: entry('Besitzer', ['Alle']),
      },
    );
    expect(find.text(t.common.owner), findsOneWidget);

    await tester.tap(active);
    await tester.pump();
    expect(opened, 1);
    expect(find.byIcon(AppIcons.arrowUp), findsNothing);
  });

  testWidgets('keeps the given order until a header is tapped', (tester) async {
    await _pump(tester, const [_father, _child, _ancestor]);
    expect(_rings(tester).where((r) => r != 'DE-10').first, 'DE-2');
    final ringHeader = find.text(t.common.ringnumber);

    await tester.tap(ringHeader);
    await tester.pump();
    final ascending = _rings(tester);
    expect(
      ascending.indexOf('DE-2'),
      lessThan(ascending.lastIndexOf('DE-10')),
    );
    expect(find.byIcon(AppIcons.arrowUp), findsOneWidget);

    await tester.tap(ringHeader);
    await tester.pump();
    expect(_rings(tester).first, 'NL-5');
    expect(find.byIcon(AppIcons.arrowDown), findsOneWidget);
  });

  testWidgets('shows the father by ring number', (tester) async {
    await _pump(tester, const [_father, _child]);

    expect(find.text('DE-10'), findsNWidgets(2));
  });

  testWidgets('marks an external ancestor', (tester) async {
    await _pump(tester, const [_father, _child]);
    expect(find.byIcon(AppIcons.birdExternal), findsNothing);

    await _pump(tester, const [_ancestor]);
    expect(find.byIcon(AppIcons.birdExternal), findsOneWidget);
  });

  testWidgets('reports the tapped bird', (tester) async {
    Bird? tapped;
    await _pump(tester, const [_father, _ancestor], onTap: (b) => tapped = b);

    await tester.tap(find.text('NL-5'));
    expect(tapped, _ancestor);
  });

  testWidgets('the header checkbox selects every row and then none',
      (tester) async {
    await _pump(tester, const [_father, _child, _ancestor]);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();
    expect(_selection, {'f', 'c', 'a'});

    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();
    expect(_selection, isEmpty);
  });

  testWidgets('Shift-click selects a range, Ctrl-click toggles a row',
      (tester) async {
    Bird? opened;
    await _pump(
      tester,
      const [_father, _child, _ancestor],
      onTap: (b) => opened = b,
    );

    await tester.tap(find.byType(Checkbox).at(1));
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.tap(find.text('NL-5'));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    expect(_selection, {'f', 'c', 'a'});

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.tap(find.text('DE-2'));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(_selection, {'f', 'a'});
    expect(opened, isNull);
  });
}
