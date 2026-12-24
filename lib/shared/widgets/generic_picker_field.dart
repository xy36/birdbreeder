import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/named_field.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';

class GenericPickerField<T> extends StatelessWidget {
  const GenericPickerField({
    required this.name,
    required this.title,
    required this.values,
    required this.displayStringFor,
    required this.itemBuilder,
    super.key,
    this.initialValue,
    this.enabled = true,
    this.onChanged,
    this.validator,
    this.labelText,
    this.hintText,
    this.prefixIcon,
    this.clearable = true,
    this.filterFn,
    this.onAdd,
    this.addLabel,
    this.labelAbove = false,
    this.decoration,
    this.pickerBuilder, // custom picker UI if you prefer your own
    this.selectedItemBuilder,
  });

  /// Form field name
  final String name;

  /// Initial value
  final T? initialValue;

  /// Items to choose from
  final List<T> values;

  /// Whether the field is interactive
  final bool enabled;

  /// How to render a T as a one-line label
  final String Function(T) displayStringFor;

  /// Called when the field changes
  final void Function(T?)? onChanged;

  /// Form validator
  final String? Function(T?)? validator;

  /// Label for the InputDecorator
  final String? labelText;

  /// Hint text for the InputDecorator
  final String? hintText;

  /// Optional prefix icon
  final IconData? prefixIcon;

  /// Allow clearing the current value
  final bool clearable;

  /// Optional filter predicate (default uses displayStringFor contains)
  final bool Function(T item, String filter)? filterFn;

  /// Optional custom ListTile for an item in the default picker
  final Widget Function(BuildContext context, T item, int index) itemBuilder;

  /// Creates an entry from its name; without it the picker offers none.
  final Future<T?> Function(String name)? onAdd;

  /// Names the row of the picker that creates an entry, such as "New color".
  final String? addLabel;

  /// Whether the name already stands above the field. The field then shows it
  /// as a placeholder only.
  final bool labelAbove;

  /// Title for the default picker
  final String title;

  /// Override the decoration; if provided, `labelText`, `prefixIcon` are ignored.
  final InputDecoration? decoration;

  /// Custom picker builder:
  /// If provided, this will be called to pick an item instead of the default bottom sheet.
  // ignore: unintended_html_in_doc_comment
  /// Signature: Future<T?> Function(BuildContext, List<T> values, T? current)
  final Future<T?> Function(BuildContext, List<T>, T?)? pickerBuilder;

  final Widget Function(T? item)? selectedItemBuilder;

  @override
  Widget build(BuildContext context) {
    return FormBuilderField<T?>(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      validator: validator,
      // Re-checked once the user picks, so a stale error disappears.
      autovalidateMode: AutovalidateMode.onUserInteraction,
      builder: (field) {
        final value = field.value;
        final hasValue = value != null;
        final display = hasValue ? displayStringFor(value as T) : '';

        final deco = decoration ??
            InputDecoration(
              labelText: labelAbove
                  ? null
                  : labelText ?? context.tr.common.hint.select,
              hint: labelAbove ? NameHint(labelText ?? title) : null,
              contentPadding: labelAbove ? const EdgeInsets.all(8) : null,
              prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
              errorText: field.errorText,
              hintText: labelAbove ? null : hintText,
              enabled: enabled,
              suffixIcon: hasValue && enabled && clearable
                  ? IconButton(
                      tooltip:
                          MaterialLocalizations.of(context).clearButtonTooltip,
                      icon: const Icon(AppIcons.clear),
                      onPressed: () {
                        field.didChange(null);
                        onChanged?.call(null);
                      },
                    )
                  : null,
            );

        final input = InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: !enabled
              ? null
              : () async {
                  final T? picked;
                  if (pickerBuilder != null) {
                    picked = await pickerBuilder!(context, values, field.value);
                  } else {
                    picked = await promptValueSelector<T>(
                      context,
                      values: values,
                      title: title,
                      filterFn: filterFn,
                      nameOf: displayStringFor,
                      itemBuilder: itemBuilder,
                      onAdd: onAdd,
                      addLabel: addLabel,
                      initialValue: field.value,
                      anchored: true,
                    );
                  }

                  if (picked != null) {
                    field.didChange(picked);
                    onChanged?.call(picked);
                  }
                },
          child: InputDecorator(
            isEmpty: !hasValue,
            decoration: deco,
            child: selectedItemBuilder?.call(value) ??
                Text(
                  display,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
          ),
        );
        return labelAbove
            ? NamedField(label: labelText ?? title, child: input)
            : input;
      },
    );
  }
}
