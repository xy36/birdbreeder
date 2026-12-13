import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';

enum ParentType { father, mother }

class ParentPickerField extends StatelessWidget {
  const ParentPickerField.father({
    super.key,
    this.initialValue,
    this.enabled = true,
    this.onChanged,
    this.validator,
    this.speciesId,
    this.partner,
  }) : parentType = ParentType.father;

  const ParentPickerField.mother({
    super.key,
    this.initialValue,
    this.enabled = true,
    this.onChanged,
    this.validator,
    this.speciesId,
    this.partner,
  }) : parentType = ParentType.mother;

  final ParentType parentType;
  final Bird? initialValue;
  final bool enabled;
  final void Function(Bird?)? onChanged;
  final String? Function(Bird?)? validator;

  /// When set, pre-filters the picker to this species (still changeable in the
  /// picker's filter sheet, e.g. for hybrid pairings).
  final String? speciesId;

  /// The mate already chosen; the picker then shows the inbreeding of their
  /// offspring next to every candidate.
  final Bird? partner;

  String _label(BuildContext c) => switch (parentType) {
        ParentType.father => c.tr.common.father,
        ParentType.mother => c.tr.common.mother,
      };

  IconData get _icon =>
      parentType == ParentType.father ? AppIcons.sexMale : AppIcons.sexFemale;

  String get name => 'parent_${parentType.name}';

  @override
  Widget build(BuildContext context) {
    return FormBuilderField<Bird?>(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      validator: validator,
      // Re-checked once the user picks, so a stale error disappears.
      autovalidateMode: AutovalidateMode.onUserInteraction,
      builder: (field) {
        final bird = field.value;
        final hasValue = bird != null;

        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: !enabled
              ? null
              : () async {
                  FocusManager.instance.primaryFocus?.unfocus();
                  final picked = await onPickBird(
                    context,
                    birdFilter: BirdFilter(
                      sexes: [
                        if (parentType == ParentType.father)
                          Sex.male
                        else
                          Sex.female,
                        Sex.unknown,
                      ],
                      speciesIds: speciesId == null ? const [] : [speciesId!],
                      showExternal: true,
                    ),
                    partner: partner,
                  );
                  if (picked != null) {
                    field.didChange(picked);
                    onChanged?.call(picked);
                  }
                },
          child: InputDecorator(
            isEmpty: !hasValue,
            decoration: InputDecoration(
              labelText: _label(context),
              prefixIcon: Icon(_icon),
              errorText: field.errorText,
              enabled: enabled,
              suffixIcon: hasValue && enabled
                  ? IconButton(
                      tooltip: context.tr.common.reset,
                      icon: const Icon(AppIcons.clear),
                      onPressed: () {
                        field.didChange(null);
                        onChanged?.call(null);
                      },
                    )
                  : null,
            ),
            child: hasValue
                ? BirdTag(
                    bird: bird,
                    style: Theme.of(context).textTheme.bodyLarge,
                  )
                : const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
