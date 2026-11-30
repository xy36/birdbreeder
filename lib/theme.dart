import 'package:birdbreeder/theme/app_colors.dart';
import 'package:birdbreeder/theme/app_surfaces.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The app's look ("Nest"): moss green on warm eggshell, apricot for eggs
/// and hatching, a serif display face over a sans body.
///
/// Both schemes start from [seed] so every Material role stays harmonious;
/// only the surfaces are overridden, because the generated neutrals are cool
/// grey and the design wants paper-warm ones.
class MaterialTheme {
  const MaterialTheme();

  /// Moss green, the primary brand color.
  static const seed = Color(0xff3f6b4e);

  static ColorScheme lightScheme() => ColorScheme.fromSeed(
        seedColor: seed,
      ).copyWith(
        primary: seed,
        onPrimary: Colors.white,
        primaryContainer: const Color(0xffd5e6d6),
        onPrimaryContainer: const Color(0xff1f3a2a),
        secondary: const Color(0xff5c6a61),
        secondaryContainer: const Color(0xffe1ebdf),
        onSecondaryContainer: const Color(0xff2c4d38),
        tertiary: const Color(0xff8a4b1e),
        onTertiary: Colors.white,
        tertiaryContainer: const Color(0xfff7dec6),
        onTertiaryContainer: const Color(0xff5a2e0e),
        surface: const Color(0xfff6f3ec),
        onSurface: const Color(0xff1f2a24),
        onSurfaceVariant: const Color(0xff4f5b53),
        surfaceContainerLowest: const Color(0xfffffdf8),
        surfaceContainerLow: const Color(0xfffaf7f0),
        surfaceContainer: const Color(0xfff0ece2),
        surfaceContainerHigh: const Color(0xffece6d9),
        surfaceContainerHighest: const Color(0xffe5dfd2),
        surfaceBright: const Color(0xfffffdf8),
        surfaceDim: const Color(0xffe2ddd2),
        outline: const Color(0xff7a847d),
        outlineVariant: const Color(0xffdcd6c8),
      );

  ThemeData light(BuildContext context) => theme(context, lightScheme());

  static ColorScheme darkScheme() => ColorScheme.fromSeed(
        seedColor: seed,
        brightness: Brightness.dark,
      ).copyWith(
        primary: const Color(0xffa5d0b1),
        onPrimary: const Color(0xff0f3720),
        primaryContainer: const Color(0xff285238),
        onPrimaryContainer: const Color(0xffc1eccc),
        secondaryContainer: const Color(0xff2c3e33),
        onSecondaryContainer: const Color(0xffd3e8d8),
        tertiary: const Color(0xfff2b98c),
        onTertiary: const Color(0xff4a2508),
        tertiaryContainer: const Color(0xff6a3a16),
        onTertiaryContainer: const Color(0xffffdcc4),
        surface: const Color(0xff141a16),
        onSurface: const Color(0xffe6e2d9),
        onSurfaceVariant: const Color(0xffbec7bf),
        surfaceContainerLowest: const Color(0xff1c231e),
        surfaceContainerLow: const Color(0xff1a211c),
        surfaceContainer: const Color(0xff1e2620),
        surfaceContainerHigh: const Color(0xff252e28),
        surfaceContainerHighest: const Color(0xff2f3832),
        surfaceBright: const Color(0xff333c36),
        surfaceDim: const Color(0xff101512),
        outline: const Color(0xff87918a),
        outlineVariant: const Color(0xff3a443d),
      );

  ThemeData dark(BuildContext context) => theme(context, darkScheme());

  /// Inter for running text, Fraunces for the large display and headline
  /// styles so page titles and key numbers read as the app's voice.
  static TextTheme _textTheme(TextTheme base) {
    final body = GoogleFonts.interTextTheme(base);
    TextStyle? serif(TextStyle? style) => GoogleFonts.fraunces(
          textStyle: style,
          fontWeight: FontWeight.w600,
        );
    return body
        .copyWith(
          displayLarge: serif(base.displayLarge),
          displayMedium: serif(base.displayMedium),
          displaySmall: serif(base.displaySmall),
          headlineLarge: serif(base.headlineLarge),
          headlineMedium: serif(base.headlineMedium),
          headlineSmall: serif(base.headlineSmall),
        )
        .apply(fontFamilyFallback: _symbolFallback);
  }

  /// Fonts with plain ♂ and ♀ glyphs, tried before the system fonts.
  ///
  /// Inter and Fraunces have no sex symbols, and Android's next fallback is
  /// its color emoji font, which draws them in fixed cyan and magenta no
  /// matter what text color the theme asks for.
  static final List<String> _symbolFallback = [
    GoogleFonts.notoSansSymbols2().fontFamily!,
    GoogleFonts.notoSansSymbols().fontFamily!,
  ];

  ThemeData theme(BuildContext context, ColorScheme colorScheme) {
    final isLight = colorScheme.brightness == Brightness.light;
    // Geometry (sizes, weights) and colors together; ThemeData.textTheme
    // alone carries only colors until Theme.of localizes it.
    final typography = Typography.material2021(colorScheme: colorScheme);
    final base = _textTheme(
      typography.englishLike
          .merge(isLight ? typography.black : typography.white),
    );
    const radius = BorderRadius.all(Radius.circular(AppSurfaces.radius));
    const buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
    );
    const buttonSize = WidgetStatePropertyAll(Size(64, 48));
    final buttonText = WidgetStatePropertyAll(
      base.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      textTheme: base,
      scaffoldBackgroundColor: colorScheme.surface,
      canvasColor: colorScheme.surface,
      extensions: [
        if (isLight) AppColors.light else AppColors.dark,
      ],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        scrolledUnderElevation: 0,
        backgroundColor: colorScheme.surface,
        // The serif title outranks the big summary numbers underneath it.
        titleTextStyle: GoogleFonts.fraunces(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
      ),
      dividerTheme: DividerThemeData(
        space: 1,
        color: colorScheme.outlineVariant,
      ),
      cardTheme: CardThemeData(
        elevation: isLight ? 2 : 0,
        shadowColor: AppSurfaces.shadowTint.withValues(alpha: 0.35),
        margin: EdgeInsets.zero,
        color: colorScheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: isLight
              ? BorderSide.none
              : BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surface,
        showDragHandle: true,
      ),
      // One look for every filter, choice and status chip in the app.
      chipTheme: ChipThemeData(
        shape: StadiumBorder(
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        side: BorderSide(color: colorScheme.outlineVariant),
        backgroundColor: colorScheme.surfaceContainerLowest,
        selectedColor: colorScheme.secondaryContainer,
        showCheckmark: false,
        labelStyle: base.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurfaceVariant,
        ),
        secondaryLabelStyle: base.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: colorScheme.onSecondaryContainer,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 4),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          visualDensity: VisualDensity.compact,
          textStyle: WidgetStatePropertyAll(
            base.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          side: WidgetStatePropertyAll(
            BorderSide(color: colorScheme.outlineVariant),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainerLowest,
        indicatorColor: colorScheme.secondaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => base.labelMedium?.copyWith(
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colorScheme.surfaceContainerLowest,
        indicatorColor: colorScheme.secondaryContainer,
        selectedLabelTextStyle: base.labelMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: colorScheme.onSurface,
        ),
        unselectedLabelTextStyle: base.labelMedium?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerLowest,
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          shape: const WidgetStatePropertyAll(buttonShape),
          minimumSize: buttonSize,
          textStyle: buttonText,
          // The primary action glows softly in its own color.
          elevation: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled) ? 0 : 3,
          ),
          shadowColor: WidgetStatePropertyAll(
            colorScheme.primary.withValues(alpha: 0.45),
          ),
        ),
      ),
      textButtonTheme: const TextButtonThemeData(
        style: ButtonStyle(shape: WidgetStatePropertyAll(buttonShape)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          shape: const WidgetStatePropertyAll(buttonShape),
          minimumSize: buttonSize,
          textStyle: buttonText,
          backgroundColor: WidgetStatePropertyAll(
            colorScheme.surfaceContainerLowest,
          ),
          side: WidgetStatePropertyAll(
            BorderSide(color: colorScheme.outlineVariant),
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        shape: buttonShape,
      ),
    );
  }
}
