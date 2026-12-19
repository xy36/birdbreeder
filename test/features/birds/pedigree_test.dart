import 'package:birdbreeder/features/birds/presentation/pedigree/pedigree_layout.dart';
import 'package:birdbreeder/features/birds/presentation/pedigree/pedigree_node.dart';
import 'package:birdbreeder/features/birds/presentation/pedigree/pedigree_page.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../export/seeded_resources.dart';

// G is the grandfather on both sides, so the focal bird C is inbred.
const _g = Bird(id: 'g', ringNumber: 'DE-G', sex: Sex.male);
const _f = Bird(id: 'f', ringNumber: 'DE-F', sex: Sex.male, fatherId: 'g');
const _m = Bird(id: 'm', ringNumber: 'DE-M', sex: Sex.female, fatherId: 'g');
const _c = Bird(id: 'c', ringNumber: 'DE-C', fatherId: 'f', motherId: 'm');
const _k = Bird(id: 'k', ringNumber: 'DE-K', fatherId: 'c');

Widget _app(Widget child) => TranslationProvider(
      child: BlocProvider.value(
        value: s1<BirdBreederCubit>(),
        child: MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: FilledButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => child),
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );

Future<void> _open(WidgetTester tester, Size size) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(_app(const PedigreePage(bird: _c)));
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

/// The ring shown under the title, i.e. the focal bird.
String? _focalRing(WidgetTester tester) => tester
    .widget<Text>(
      find
          .descendant(of: find.byType(AppBar), matching: find.byType(Text))
          .at(1),
    )
    .data;

void main() {
  setUp(
    () => registerSeededResources(
      exportTestResources(birds: const [_g, _f, _m, _c, _k]),
    ),
  );
  tearDown(s1.reset);

  group('layout', () {
    testWidgets('marks every way from an ancestor to the focal bird',
        (tester) async {
      final layout = AncestorLayout(_c, 4);
      final grandfather = [
        for (final node in layout.nodes)
          if (node.bird?.id == 'g') node.index,
      ];
      expect(grandfather, hasLength(2));

      final path = layout.pathTo('g');
      final ids = {for (final i in path) layout.nodes[i].bird?.id};
      expect(ids, {'g', 'f', 'm', 'c'});
      expect(path, hasLength(5));
      expect(layout.pathTo('unknown'), isEmpty);
    });

    testWidgets('links descendants back to the focal bird', (tester) async {
      final layout = DescendantLayout(_c, 4);
      expect(layout.nodes, hasLength(2));
      expect(layout.edges, hasLength(1));
      expect(layout.pathTo('k'), hasLength(2));
    });

    test('picks the card detail from the zoom level', () {
      expect(PedigreeDetail.forScale(0.3), PedigreeDetail.compact);
      expect(PedigreeDetail.forScale(1), PedigreeDetail.normal);
      expect(PedigreeDetail.forScale(2), PedigreeDetail.full);
    });
  });

  testWidgets('selecting, centering and going back on a phone', (tester) async {
    await _open(tester, const Size(420, 900));
    expect(_focalRing(tester), 'DE-C');
    expect(find.text(t.pedigree.center_here), findsNothing);

    await tester.tap(find.text('DE-F').first);
    await tester.pumpAndSettle();
    expect(find.text(t.pedigree.center_here), findsOneWidget);
    final dimmed = tester.widgetList<PedigreeNodeCard>(
      find.byType(PedigreeNodeCard),
    );
    expect(
      {for (final card in dimmed) card.bird.id: card.dimmed},
      containsPair('m', true),
    );

    await tester.tap(find.text(t.pedigree.center_here));
    await tester.pumpAndSettle();
    expect(_focalRing(tester), 'DE-F');
    expect(find.bySemanticsLabel(t.pedigree.trail), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(_focalRing(tester), 'DE-C');
    expect(find.byType(PedigreePage), findsOneWidget);
  });

  testWidgets('shows the details beside the tree on a wide screen',
      (tester) async {
    await _open(tester, const Size(1400, 900));
    expect(find.text(t.pedigree.open_profile), findsOneWidget);
    expect(find.text(t.pedigree.center_here), findsNothing);

    await tester.tap(find.text('DE-G').first);
    await tester.pumpAndSettle();
    expect(find.text(t.pedigree.center_here), findsOneWidget);

    await tester.tap(find.byTooltip('${t.pedigree.zoom_out} (−)'));
    await tester.tap(find.byTooltip('${t.pedigree.zoom_out} (−)'));
    await tester.tap(find.byTooltip('${t.pedigree.zoom_out} (−)'));
    await tester.pumpAndSettle();
    final cards = tester.widgetList<PedigreeNodeCard>(
      find.byType(PedigreeNodeCard),
    );
    expect(cards.first.detail, PedigreeDetail.compact);
  });
}
