import 'package:flutter_bloc/flutter_bloc.dart';

/// Whether the bird overview shows a full-width table instead of the list.
///
/// Kept app-wide, because the shell lays the overview out differently in
/// table view: the table takes the whole width instead of the list pane.
class BirdsTableViewCubit extends Cubit<bool> {
  /// Starts with the list.
  BirdsTableViewCubit() : super(false);

  /// Switches between table and list.
  void toggle() => emit(!state);
}
