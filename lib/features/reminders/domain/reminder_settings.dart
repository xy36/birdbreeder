import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_settings.freezed.dart';
part 'reminder_settings.g.dart';

/// What the daily breeding reminder covers and when it arrives.
///
/// Day offsets count from the lay date (candling) or the hatch date
/// (ringing). Hatch and fledge dates come from the species' incubation and
/// nestling periods instead, so they need no setting here.
@freezed
abstract class ReminderSettings with _$ReminderSettings {
  /// Creates reminder settings; reminders start switched off because they
  /// need the notification permission, which is asked for on first enable.
  const factory ReminderSettings({
    @Default(false) bool enabled,
    @Default(8) int hour,
    @Default(0) int minute,
    @Default(true) bool candling,
    @Default(7) int candlingDay,
    @Default(true) bool hatch,
    @Default(true) bool ringing,
    @Default(6) int ringingDay,
    @Default(true) bool fledge,
  }) = _ReminderSettings;

  /// Reads settings stored by [ReminderSettings.toJson].
  factory ReminderSettings.fromJson(Map<String, dynamic> json) =>
      _$ReminderSettingsFromJson(json);

  /// Smallest and largest day a candling or ringing offset may take.
  static const ({int min, int max}) dayRange = (min: 1, max: 21);
}
