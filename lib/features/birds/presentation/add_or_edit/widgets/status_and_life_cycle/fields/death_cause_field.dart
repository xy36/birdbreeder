import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/widgets/bird_text_property_field.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';

/// What the bird died of, free text. Shown once a date of death is set.
class DeathCauseField extends StatelessWidget {
  /// Creates the field for [bird].
  const DeathCauseField({required this.bird, super.key});

  /// The bird being edited.
  final Bird bird;

  @override
  Widget build(BuildContext context) {
    return BirdTextPropertyField(
      bird: bird,
      name: 'death_cause_field',
      label: context.tr.health.death_cause,
      hint: context.tr.health.death_cause_hint,
      select: (b) => b.deathCause ?? '',
      apply: (b, value) => b.copyWith(
        deathCause: (value?.trim().isEmpty ?? true) ? null : value!.trim(),
      ),
    );
  }
}
