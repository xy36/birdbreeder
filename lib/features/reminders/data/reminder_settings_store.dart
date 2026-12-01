import 'dart:convert';
import 'dart:developer' as developer;

import 'package:birdbreeder/features/reminders/domain/reminder_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the [ReminderSettings] in the device preferences.
class ReminderSettingsStore {
  /// Creates a store backed by the shared preferences.
  const ReminderSettingsStore();

  static const _key = 'reminder_settings';

  /// The stored settings, or the defaults when none are stored or they
  /// cannot be read.
  Future<ReminderSettings> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return const ReminderSettings();
    try {
      return ReminderSettings.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } on Object catch (error, stackTrace) {
      developer.log(
        'Stored reminder settings unreadable, using defaults',
        name: 'birdbreeder.reminders',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
      return const ReminderSettings();
    }
  }

  /// Stores [settings].
  Future<void> save(ReminderSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(settings.toJson()));
  }
}
