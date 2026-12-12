import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Serves the theme's Google Fonts from the app bundle only (B-81).
///
/// The font files live in `assets/fonts/google/` under the names
/// `google_fonts` looks for (`Inter-Medium.ttf`, …), so the theme code stays
/// as it is. With fetching off, the app never contacts Google's servers; a
/// variant missing from the bundle shows up as an error in debug builds
/// instead of a silent download.
abstract final class BundledFonts {
  static const _licenses = {
    'Inter': 'assets/fonts/google/Inter_OFL.txt',
    'Fraunces': 'assets/fonts/google/Fraunces_OFL.txt',
    'Noto Sans Symbols': 'assets/fonts/google/NotoSansSymbols_OFL.txt',
    'Noto Sans Symbols 2': 'assets/fonts/google/NotoSansSymbols2_OFL.txt',
  };

  /// Turns runtime fetching off and lists the font licenses on the licenses
  /// page.
  static void configure() {
    GoogleFonts.config.allowRuntimeFetching = false;
    LicenseRegistry.addLicense(_licenseEntries);
  }

  static Stream<LicenseEntry> _licenseEntries() async* {
    for (final MapEntry(key: font, value: path) in _licenses.entries) {
      yield LicenseEntryWithLineBreaks(
        [font],
        await rootBundle.loadString(path),
      );
    }
  }
}
