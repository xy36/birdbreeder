import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';

/// Full-width save button pinned to the bottom of an edit form.
///
/// Easier to find and to reach with the thumb than an icon in the app bar,
/// and it stays above the keyboard while typing. Passing a null [onSave]
/// shows it disabled, e.g. before anything was entered.
class SaveBar extends StatelessWidget {
  const SaveBar({required this.label, required this.onSave, super.key});

  final String label;
  final Future<void> Function()? onSave;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: onSave,
            icon: const Icon(AppIcons.check),
            label: Text(label),
          ),
        ),
      ),
    );
  }
}
