import 'package:birdbreeder/theme.dart';
import 'package:birdbreeder/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// WCAG contrast ratio of [a] against [b].
double _ratio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final (hi, lo) = la > lb ? (la, lb) : (lb, la);
  return (hi + 0.05) / (lo + 0.05);
}

void _expectReadable(
  Map<String, Color> texts,
  Map<String, Color> surfaces,
) {
  for (final text in texts.entries) {
    for (final surface in surfaces.entries) {
      expect(
        _ratio(text.value, surface.value),
        greaterThanOrEqualTo(4.5),
        reason: '${text.key} on ${surface.key}',
      );
    }
  }
}

Map<String, Color> _surfaces(ColorScheme s) => {
      'surface': s.surface,
      'surfaceContainerLowest': s.surfaceContainerLowest,
      'surfaceContainerLow': s.surfaceContainerLow,
      'surfaceContainer': s.surfaceContainer,
      'surfaceContainerHigh': s.surfaceContainerHigh,
      'surfaceContainerHighest': s.surfaceContainerHighest,
    };

Map<String, Color> _texts(ColorScheme s, AppColors c) => {
      'onSurface': s.onSurface,
      'onSurfaceVariant': s.onSurfaceVariant,
      'primary': s.primary,
      'tertiary': s.tertiary,
      'error': s.error,
      'income': c.income,
      'expense': c.expense,
      'sexMale': c.sexMale,
      'sexFemale': c.sexFemale,
      'sexUnknown': c.sexUnknown,
      'statusSuccess': c.statusSuccess,
      'statusWarning': c.statusWarning,
      'statusError': c.statusError,
      'statusInfo': c.statusInfo,
    };

void main() {
  test('text colors reach 4.5:1 on every light surface', () {
    final scheme = MaterialTheme.lightScheme();
    _expectReadable(
      {
        ..._texts(scheme, AppColors.light),
        'destructive': AppColors.destructive,
      },
      _surfaces(scheme),
    );
  });

  test('text colors reach 4.5:1 on every dark surface', () {
    final scheme = MaterialTheme.darkScheme();
    _expectReadable(_texts(scheme, AppColors.dark), _surfaces(scheme));
  });
}
