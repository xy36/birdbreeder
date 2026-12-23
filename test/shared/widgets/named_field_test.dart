import 'package:birdbreeder/shared/widgets/named_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('a field keeps its name once it holds text', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: NamedField(
            label: 'Ringnummer',
            child: TextField(
              decoration: InputDecoration(hint: NameHint('Ringnummer')),
            ),
          ),
        ),
      ),
    );
    final field = find.byType(TextField);
    // Once, although the placeholder shows the same word.
    expect(
      tester.getSemantics(field),
      isSemantics(label: 'Ringnummer', isTextField: true),
    );

    await tester.enterText(field, 'DE-1');
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(field),
      isSemantics(label: 'Ringnummer', value: 'DE-1', isTextField: true),
    );
    semantics.dispose();
  });

  testWidgets('the placeholder looks like an ordinary one', (tester) async {
    Future<TextStyle> styleOf(InputDecoration decoration) async {
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: TextField(decoration: decoration))),
      );
      return tester
          .renderObject<RenderParagraph>(find.text('Name'))
          .text
          .style!;
    }

    final hint = await styleOf(const InputDecoration(hintText: 'Name'));
    final name = await styleOf(const InputDecoration(hint: NameHint('Name')));
    expect(name.color, hint.color);
    expect(name.fontSize, hint.fontSize);
    expect(name.height, hint.height);
    expect(name.letterSpacing, hint.letterSpacing);
    expect(name.fontWeight, hint.fontWeight);
  });
}
