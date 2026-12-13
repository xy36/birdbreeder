import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every locale carries exactly the keys and placeholders of German.
///
/// A key missing in one locale silently falls back to German, and a
/// placeholder spelt differently breaks the generated Dart signature, so
/// both are checked against the base file.
void main() {
  const base = 'de';
  const others = ['en', 'es', 'fr', 'it', 'nl'];
  final placeholder = RegExp(r'\{\{(\w+)\}\}');

  Map<String, String> flatten(Map<String, dynamic> json, [String path = '']) {
    final out = <String, String>{};
    for (final MapEntry(:key, :value) in json.entries) {
      final at = path.isEmpty ? key : '$path.$key';
      if (value is Map<String, dynamic>) {
        out.addAll(flatten(value, at));
      } else {
        out[at] = '$value';
      }
    }
    return out;
  }

  Map<String, String> load(String code) => flatten(
        jsonDecode(File('lib/i18n/$code.i18n.json').readAsStringSync())
            as Map<String, dynamic>,
      );

  Set<String> placeholdersOf(String text) =>
      placeholder.allMatches(text).map((m) => m.group(1)!).toSet();

  final german = load(base);
  final singleBrace = RegExp(r'(?<!\{)\{\w+\}(?!\})');

  for (final code in [base, ...others]) {
    test('$code writes every placeholder in double braces', () {
      // Only {{name}} is interpolated; a single-brace {name} reaches the
      // screen as it is written.
      final literal = [
        for (final MapEntry(:key, :value) in load(code).entries)
          if (singleBrace.hasMatch(value)) key,
      ];
      expect(literal, isEmpty);
    });
  }

  for (final code in others) {
    test('$code has the same keys as $base', () {
      final keys = load(code).keys.toSet();
      expect(german.keys.toSet().difference(keys), isEmpty, reason: 'missing');
      expect(keys.difference(german.keys.toSet()), isEmpty, reason: 'extra');
    });

    test('$code uses the same placeholders as $base', () {
      final texts = load(code);
      final mismatched = [
        for (final MapEntry(:key, :value) in german.entries)
          if (texts[key] case final text?)
            if (!_sameSet(placeholdersOf(value), placeholdersOf(text))) key,
      ];
      expect(mismatched, isEmpty);
    });

    test('$code has no empty texts', () {
      final empty = [
        for (final MapEntry(:key, :value) in load(code).entries)
          if (value.trim().isEmpty) key,
      ];
      expect(empty, isEmpty);
    });
  }
}

bool _sameSet(Set<String> a, Set<String> b) =>
    a.length == b.length && a.containsAll(b);
