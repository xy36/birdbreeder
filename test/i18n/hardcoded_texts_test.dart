import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Texts the user sees belong into the translation files.
///
/// Finds the two ways they slipped past them so far: a plain string handed to
/// a widget, and a German sentence or word returned from code.
/// The example data of the demo is left out.
void main() {
  test('no widget shows a text that is not translated', () {
    final inWidget = RegExp(
      r'''(?:\bText\(|\b(?:label|labelText|hintText|tooltip|title|subtitle|semanticLabel): )(?:const )?(?:Text\()?\s*['"]([^'"$]*[A-Za-zÄÖÜäöü]{3}[^'"$]*)['"]''',
    );
    final returned = RegExp(
      r'''(?:return|=>|\?|:)\s*['"]([^'"$]*(?:[äöüÄÖÜß][a-z]| (?:ist|und|oder|nicht|wurde|hinzufügen|löschen|bearbeiten)\b)[^'"$]*)['"]''',
    );
    // Endonyms and the pattern of a code are the same in every language.
    const allowed = {'Español', 'Français', 'ABCDE-FGHJK'};

    final found = <String>[];
    for (final file in Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .where((file) => !file.path.endsWith('demo_data.dart'))
        .where((file) => !file.path.contains('.g.dart'))
        .where((file) => !file.path.contains('.freezed.dart'))) {
      final code = file
          .readAsLinesSync()
          .where((line) => !line.trimLeft().startsWith('//'))
          .join('\n');
      for (final match in [
        ...inWidget.allMatches(code),
        ...returned.allMatches(code),
      ]) {
        if (!allowed.contains(match[1])) found.add('${file.path}: ${match[1]}');
      }
    }
    expect(found, isEmpty, reason: 'move these to lib/i18n/*.i18n.json');
  });
}
