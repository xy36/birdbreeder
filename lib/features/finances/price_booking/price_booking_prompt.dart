import 'package:shared_preferences/shared_preferences.dart';

/// Remembers whether saving a bird's price asks to book it.
///
/// On unless switched off, for those who do not use the finances. It belongs
/// to the device, like the other display settings.
class PriceBookingPrompt {
  /// Reads the choice from [prefs].
  const PriceBookingPrompt(this.prefs);

  /// The device's preferences.
  final SharedPreferences prefs;

  static const _key = 'price_booking_prompt';

  /// Whether to ask.
  bool get enabled => prefs.getBool(_key) ?? true;

  /// Switches the question on or off.
  Future<void> setEnabled({required bool enabled}) =>
      prefs.setBool(_key, enabled);
}
