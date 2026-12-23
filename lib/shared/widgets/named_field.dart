import 'package:birdbreeder/common_imports.dart';

/// Gives a field whose name stands beside it, or only in its
/// placeholder, that name for screen readers.
///
/// Flutter announces the placeholder only while the field is empty, so the
/// field would lose its name with the first character. Fields with a
/// `labelText` need no [NamedField].
class NamedField extends StatelessWidget {
  /// Names [child].
  const NamedField({required this.label, required this.child, super.key});

  /// The field's name; `null` for none.
  final String? label;

  /// The text field.
  final Widget child;

  @override
  Widget build(BuildContext context) => Semantics(label: label, child: child);
}

/// A placeholder that repeats the name of its [NamedField].
///
/// Screen readers skip it, or they would say the name twice. Use it as
/// `InputDecoration.hint`; it looks like `hintText`.
class NameHint extends StatelessWidget {
  /// Shows [name].
  const NameHint(this.name, {super.key});

  /// The field's name.
  final String name;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ExcludeSemantics(
      child: Text(
        name,
        style: theme.textTheme.bodyLarge
            ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
