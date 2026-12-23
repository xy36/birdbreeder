import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/widgets/bird_property_field.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/icons.dart';

class BirdDatePropertyField extends StatelessWidget {
  const BirdDatePropertyField({
    required this.bird,
    required this.label,
    required this.name,
    required this.select,
    required this.apply,
    super.key,
    this.hint,
  });

  final Bird bird;
  final String label;
  final String name;
  final String? hint;

  final DateTime? Function(Bird) select;
  final Bird Function(Bird, DateTime?) apply;

  @override
  Widget build(BuildContext context) {
    return BirdPropertyField<DateTime>(
      bird: bird,
      label: label,
      name: name,
      hint: hint,
      select: select,
      apply: apply,
      builder: (ctx, initialValue, onChanged) {
        return FormBuilderField<DateTime>(
          name: name,
          initialValue: initialValue,
          builder: (field) {
            return InputDecorator(
              decoration: InputDecoration(
                hintText: hint ?? label,
                contentPadding: const EdgeInsets.all(8),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(AppIcons.date),
                    if (field.value != null)
                      IconButton(
                        tooltip: MaterialLocalizations.of(context)
                            .clearButtonTooltip,
                        icon: const Icon(AppIcons.clear),
                        onPressed: () {
                          field.didChange(null);
                          onChanged(null);
                        },
                      ),
                  ],
                ),
              ),
              child: InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: field.value ?? DateTime.now(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) {
                    field.didChange(picked);
                    onChanged(picked);
                  }
                },
                child: Text(
                  field.value != null
                      ? context.getDateFormat().format(field.value!)
                      : hint ?? label,
                  semanticsLabel: field.value != null
                      ? '$label, ${context.getDateFormat().format(field.value!)}'
                      : null,
                  style: field.value != null
                      ? context.bodyLarge
                      : context.bodyLarge?.copyWith(
                          color: Theme.of(context).hintColor,
                        ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
