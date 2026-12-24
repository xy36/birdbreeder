import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/adaptive_sheet.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const _computer = TargetPlatformVariant({TargetPlatform.macOS});
const _tablet = TargetPlatformVariant({TargetPlatform.iOS});

Future<void> _pump(WidgetTester tester, WidgetBuilder button) async {
  tester.view.physicalSize = const Size(1200, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(left: 800, top: 200),
          child: Builder(builder: button),
        ),
      ),
    ),
  );
}

Widget _open(BuildContext context, {bool anchored = false}) => Align(
      alignment: Alignment.topLeft,
      child: Builder(
        builder: (button) => TextButton(
          onPressed: () => openSheet<void>(
            button,
            AdaptiveSheet(
              builder: (_, controller) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: ListView(
                      controller: controller,
                      shrinkWrap: true,
                      children: const [TextField(), Text('content')],
                    ),
                  ),
                ],
              ),
            ),
            anchored: anchored,
          ),
          child: const Text('open'),
        ),
      ),
    );

void main() {
  testWidgets(
    'a form is a dialog as high as it needs on a computer',
    (tester) async {
      await _pump(tester, _open);
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsNothing);
      final dialog = tester.getRect(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.byType(ConstrainedBox).last,
        ),
      );
      expect(dialog.height, lessThan(200));

      await tester.tap(find.byType(TextField));
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);
    },
    variant: _computer,
  );

  testWidgets(
    'an anchored one opens at its button',
    (tester) async {
      await _pump(tester, (context) => _open(context, anchored: true));
      final button = tester.getRect(find.byType(TextButton));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);
      final field = tester.getRect(find.byType(TextField));
      expect(field.top, inInclusiveRange(button.bottom, button.bottom + 40));
      expect(field.right, lessThanOrEqualTo(1200));
    },
    variant: _computer,
  );

  testWidgets(
    'a tablet keeps the sheet',
    (tester) async {
      await _pump(tester, (context) => _open(context, anchored: true));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsOneWidget);
    },
    variant: _tablet,
  );

  for (final (name, variant) in [('menu', _computer), ('sheet', _tablet)]) {
    testWidgets(
      'more actions open as a $name and run',
      (tester) async {
        final ran = <String>[];
        await _pump(
          tester,
          (context) => Align(
            alignment: Alignment.topLeft,
            child: moreMenu<int>(context, 7, [
              (
                icon: const Icon(AppIcons.edit),
                label: 'edit',
                action: (_, value) => ran.add('edit $value'),
              ),
              (
                icon: null,
                label: 'delete',
                action: (_, value) => ran.add('delete $value'),
              ),
            ]),
          ),
        );
        await tester.tap(find.byType(IconButton));
        await tester.pumpAndSettle();
        expect(
          find.byType(PopupMenuItem<int>),
          name == 'menu' ? findsNWidgets(2) : findsNothing,
        );
        await tester.tap(find.text('delete'));
        await tester.pumpAndSettle();
        expect(ran, ['delete 7']);
        expect(find.text('edit'), findsNothing);
      },
      variant: variant,
    );
  }

  testWidgets(
    'menu icons stay readable when the button sits on a dark header',
    (tester) async {
      await _pump(
        tester,
        (context) => Align(
          alignment: Alignment.topLeft,
          child: IconTheme(
            data: const IconThemeData(color: Colors.white),
            child: Builder(
              builder: (context) => moreMenu<int>(context, 7, [
                (
                  icon: const Icon(AppIcons.edit),
                  label: 'edit',
                  action: (_, __) {},
                ),
              ]),
            ),
          ),
        ),
      );
      await tester.tap(find.byType(IconButton));
      await tester.pumpAndSettle();
      final icon = tester.element(find.byIcon(AppIcons.edit));
      expect(
        IconTheme.of(icon).color,
        Theme.of(icon).colorScheme.onSurfaceVariant,
      );
    },
    variant: TargetPlatformVariant.only(TargetPlatform.windows),
  );
}
