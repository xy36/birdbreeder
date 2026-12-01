import 'package:birdbreeder/features/reminders/data/reminder_settings_store.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_settings.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Holds and persists the user's [ReminderSettings].
class ReminderSettingsCubit extends Cubit<ReminderSettings> {
  /// Starts on the defaults and switches to the stored settings once read.
  ///
  /// [requestPermission] asks the system whether the app may notify; it is
  /// called whenever reminders are switched on.
  ReminderSettingsCubit({
    required Future<bool> Function() requestPermission,
    ReminderSettingsStore store = const ReminderSettingsStore(),
  })  : _requestPermission = requestPermission,
        _store = store,
        super(const ReminderSettings()) {
    _load();
  }

  final Future<bool> Function() _requestPermission;
  final ReminderSettingsStore _store;

  Future<void> _load() async {
    final stored = await _store.load();
    if (!isClosed && stored != state) emit(stored);
  }

  /// Switches reminders on or off; returns false when switching on failed
  /// because the system denied the notification permission.
  Future<bool> setEnabled({required bool enabled}) async {
    if (enabled && !await _requestPermission()) return false;
    await update(state.copyWith(enabled: enabled));
    return true;
  }

  /// Replaces the settings and remembers them.
  Future<void> update(ReminderSettings settings) async {
    if (settings == state) return;
    emit(settings);
    await _store.save(settings);
  }
}
