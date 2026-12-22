import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Whether the user wants the navigation rail with labels beside the icons;
/// `null` until they chose, then remembered on this device.
class RailExtendedCubit extends Cubit<bool?> {
  /// Reads the last choice.
  RailExtendedCubit() : super(null) {
    _load();
  }

  static const _key = 'navigation_extended';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!isClosed && state == null) emit(prefs.getBool(_key));
  }

  /// Extends or collapses the rail and remembers it.
  Future<void> setExtended({required bool extended}) async {
    emit(extended);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, extended);
  }
}
