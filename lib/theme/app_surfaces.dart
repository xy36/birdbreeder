import 'package:flutter/material.dart';

/// The raised card look shared by every grouped list and summary card.
///
/// In light mode cards sit on the eggshell background without a border and
/// are lifted by two soft shadows; dark mode has no visible shadows, so a
/// hairline border separates the card instead.
abstract final class AppSurfaces {
  /// Corner radius of cards.
  static const radius = 18.0;

  /// Warm near-black the shadows are tinted with.
  static const shadowTint = Color(0xff1f2a24);

  static const _lifted = [
    BoxShadow(
      color: Color(0x0f1f2a24),
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
    BoxShadow(
      color: Color(0x121f2a24),
      blurRadius: 20,
      offset: Offset(0, 8),
    ),
  ];

  /// Decoration of a raised card in the current theme.
  static BoxDecoration card(BuildContext context, {double radius = radius}) {
    final scheme = Theme.of(context).colorScheme;
    final isLight = scheme.brightness == Brightness.light;
    return BoxDecoration(
      color: scheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(radius),
      border: isLight ? null : Border.all(color: scheme.outlineVariant),
      boxShadow: isLight ? _lifted : null,
    );
  }
}
