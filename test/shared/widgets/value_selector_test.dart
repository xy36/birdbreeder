import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/generic_picker_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const _windows = TargetPlatformVariant({TargetPlatform.windows});
const _android = TargetPlatformVariant({TargetPlatform.android});

/// Shows a color field and collects what it reports.
Future<List<String?>> _pump(
  WidgetTester tester, {
  List<String> values = const ['Lutino', 'Blau', 'Ötzi 10', 'Ötzi 2'],
  String? initialValue,
  Future<String?> Function(String)? onAdd,
  bool searchable = true,
  Size size = const Size(1200, 900),
  double top = 100,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  LocaleSettings.setLocaleSync(AppLocale.de);
  final picked = <String?>[];
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Scaffold(
          body: Padding(
            padding: EdgeInsets.fromLTRB(100, top, 0, 0),
            child: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: 300,
                child: GenericPickerField<String>(
                  name: 'color',
                  title: 'Farbe auswählen',
                  addLabel: 'Neue Farbe',
                  values: values,
                  initialValue: initialValue,
                  displayStringFor: (v) => v,
                  itemBuilder: (_, v, __) => ListTile(title: Text(v)),
                  filterFn: searchable
                      ? (v, q) => v.toLowerCase().contains(q.toLowerCase())
                      : null,
                  onAdd: onAdd,
                  onChanged: picked.add,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.byType(InputDecorator));
  await tester.pumpAndSettle();
  return picked;
}

/// Types like a keyboard: every character replaces the selection.
Future<void> _type(WidgetTester tester, String text) async {
  final field = find.byType(EditableText);
  for (final character in text.split('')) {
    final value = tester.state<EditableTextState>(field).textEditingValue;
    final selection = value.selection;
    tester.testTextInput.updateEditingValue(
      TextEditingValue(
        text:
            value.text.replaceRange(selection.start, selection.end, character),
        selection: TextSelection.collapsed(offset: selection.start + 1),
      ),
    );
    await tester.pumpAndSettle();
  }
}

List<String> _rows(WidgetTester tester) => tester
    .widgetList<ListTile>(find.byType(ListTile))
    .map((tile) => (tile.title! as Text).data!)
    .toList();

void main() {
  testWidgets(
    'typing keeps every character and filters',
    (tester) async {
      await _pump(tester);
      await _type(tester, 'lut');
      expect(find.widgetWithText(TextField, 'lut'), findsOneWidget);
      expect(_rows(tester), ['Lutino']);
    },
    variant: _windows,
  );

  testWidgets('lists by name, with the new entry first', (tester) async {
    await _pump(tester, onAdd: (name) async => name);
    expect(
      _rows(tester),
      ['Neue Farbe', 'Blau', 'Lutino', 'Ötzi 2', 'Ötzi 10'],
    );
    expect(find.text('Farbe auswählen'), findsWidgets);
  });

  testWidgets('creates an entry without a search', (tester) async {
    final added = <String>[];
    final picked = await _pump(
      tester,
      onAdd: (name) async {
        added.add(name);
        return name;
      },
    );
    await tester.tap(find.text('Neue Farbe'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '  Zimt ');
    await tester.tap(find.text('Anlegen'));
    await tester.pumpAndSettle();
    expect(added, ['Zimt']);
    expect(picked, ['Zimt']);
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('creates what was searched for in vain', (tester) async {
    final picked = await _pump(tester, onAdd: (name) async => name);
    await tester.enterText(find.byType(TextField), 'Zimt');
    await tester.pumpAndSettle();
    await tester.tap(find.text('„Zimt“ anlegen'));
    await tester.pumpAndSettle();
    expect(picked, ['Zimt']);
  });

  testWidgets('never doubles a name', (tester) async {
    final added = <String>[];
    Future<String?> add(String name) async {
      added.add(name);
      return name;
    }

    final picked = await _pump(tester, onAdd: add);
    await tester.enterText(find.byType(TextField), ' lutino ');
    await tester.pumpAndSettle();
    expect(find.textContaining('anlegen'), findsNothing);
    expect(_rows(tester), ['Lutino']);

    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Neue Farbe'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'LUTINO');
    await tester.tap(find.text('Anlegen'));
    await tester.pumpAndSettle();
    expect(added, isEmpty);
    expect(picked, ['Lutino']);
  });

  testWidgets('stays open with the text if creating fails', (tester) async {
    final picked = await _pump(tester, onAdd: (_) async => null);
    await tester.enterText(find.byType(TextField), 'Zimt');
    await tester.pumpAndSettle();
    await tester.tap(find.text('„Zimt“ anlegen'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'Zimt'), findsOneWidget);
    expect(picked, isEmpty);
  });

  testWidgets('offers nothing new where nothing can be created',
      (tester) async {
    await _pump(tester, searchable: false);
    expect(find.text('Neue Farbe'), findsNothing);
    // And keeps the order of a fixed choice.
    expect(_rows(tester).first, 'Lutino');
  });

  testWidgets('marks the current entry', (tester) async {
    await _pump(tester, initialValue: 'Blau');
    expect(find.byIcon(AppIcons.check), findsOneWidget);
  });

  testWidgets(
    'opens at the field on a computer and follows the keys',
    (tester) async {
      final picked = await _pump(tester, onAdd: (name) async => name);
      expect(find.byType(BottomSheet), findsNothing);
      final field = tester.getRect(find.byType(GenericPickerField<String>));
      final search = tester.getRect(find.byType(TextField));
      expect(search.left, greaterThanOrEqualTo(field.left));
      expect(search.top, inInclusiveRange(field.bottom, field.bottom + 80));

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsNothing);
      expect(picked, isEmpty);

      await tester.tap(find.byType(InputDecorator));
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(picked, ['Lutino']);
    },
    variant: _windows,
  );

  testWidgets(
    'the search stays in place when the list above the field shrinks',
    (tester) async {
      await _pump(tester, top: 750);
      final search = find.byType(TextField);
      final before = tester.getRect(search);
      final field = tester.getRect(find.byType(GenericPickerField<String>));
      expect(before.bottom, lessThan(field.top));
      await _type(tester, 'lut');
      expect(_rows(tester), ['Lutino']);
      expect(tester.getRect(search).top, before.top);
    },
    variant: _windows,
  );

  testWidgets(
    'stays a sheet on tablets',
    (tester) async {
      await _pump(tester);
      expect(find.byType(BottomSheet), findsOneWidget);
    },
    variant: _android,
  );

  testWidgets(
    'stays a sheet in a narrow window',
    (tester) async {
      await _pump(tester, size: const Size(700, 900));
      expect(find.byType(BottomSheet), findsOneWidget);
    },
    variant: _windows,
  );

  testWidgets(
    'the sheet stays above the keyboard',
    (tester) async {
      await _pump(tester, size: const Size(500, 800));
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      await tester.pumpAndSettle();
      expect(tester.getRect(find.byType(TextField)).bottom, lessThan(400));
      expect(tester.getRect(find.text('Blau')).bottom, lessThan(500));
    },
    variant: _android,
  );
}
