import 'package:birdbreeder/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// google_fonts names a family `<Family>_<variant>` (e.g. `Inter_500`) and,
/// with runtime fetching off, looks for an asset ending in
/// `<Family>-<Variant>.ttf`. Bundling a font in the wrong weight fails only
/// at runtime, so this test maps every family the theme asks for to its
/// asset and loads it.
const _variantNames = {
  '100': 'Thin',
  '200': 'ExtraLight',
  '300': 'Light',
  'regular': 'Regular',
  '500': 'Medium',
  '600': 'SemiBold',
  '700': 'Bold',
  '800': 'ExtraBold',
  '900': 'Black',
};

String _assetFor(String family) {
  final separator = family.lastIndexOf('_');
  final name = family.substring(0, separator).replaceAll(' ', '');
  final variant = family.substring(separator + 1);
  final italic = variant.endsWith('italic');
  final weight = italic ? variant.replaceFirst('italic', '') : variant;
  final weightName = _variantNames[weight.isEmpty ? 'regular' : weight]!;
  final suffix = italic
      ? (weightName == 'Regular' ? 'Italic' : '${weightName}Italic')
      : weightName;
  return 'assets/fonts/google/$name-$suffix.ttf';
}

Set<String> _familiesOf(ThemeData theme) {
  final styles = <TextStyle?>[
    theme.textTheme.displayLarge,
    theme.textTheme.displayMedium,
    theme.textTheme.displaySmall,
    theme.textTheme.headlineLarge,
    theme.textTheme.headlineMedium,
    theme.textTheme.headlineSmall,
    theme.textTheme.titleLarge,
    theme.textTheme.titleMedium,
    theme.textTheme.titleSmall,
    theme.textTheme.bodyLarge,
    theme.textTheme.bodyMedium,
    theme.textTheme.bodySmall,
    theme.textTheme.labelLarge,
    theme.textTheme.labelMedium,
    theme.textTheme.labelSmall,
    theme.appBarTheme.titleTextStyle,
  ];
  return {
    for (final style in styles.nonNulls) ...[
      if (style.fontFamily case final family?) family,
      ...?style.fontFamilyFallback,
    ],
  }.where((family) => family.contains('_')).toSet();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  testWidgets('every Google font the theme uses is bundled', (tester) async {
    late Set<String> families;
    await tester.pumpWidget(
      Builder(
        builder: (context) {
          const theme = MaterialTheme();
          families = {
            ..._familiesOf(theme.light(context)),
            ..._familiesOf(theme.dark(context)),
          };
          return const SizedBox();
        },
      ),
    );

    expect(families, isNotEmpty);
    for (final family in families) {
      final asset = _assetFor(family);
      await expectLater(
        rootBundle.load(asset),
        completes,
        reason: '$family needs $asset',
      );
    }
  });

  test('maps google_fonts family names to asset file names', () {
    expect(_assetFor('Inter_500'), 'assets/fonts/google/Inter-Medium.ttf');
    expect(
      _assetFor('Noto Sans Symbols 2_regular'),
      'assets/fonts/google/NotoSansSymbols2-Regular.ttf',
    );
    expect(_assetFor('Inter_italic'), 'assets/fonts/google/Inter-Italic.ttf');
    expect(
      _assetFor('Fraunces_600italic'),
      'assets/fonts/google/Fraunces-SemiBoldItalic.ttf',
    );
  });
}
