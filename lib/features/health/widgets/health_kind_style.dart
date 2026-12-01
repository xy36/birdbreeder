import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/shared/icons.dart';

/// How each kind of health entry looks: its symbol, name and accent.
extension HealthKindStyle on HealthRecordKind {
  /// The symbol in lists, chips and the form.
  IconData get icon => switch (this) {
        HealthRecordKind.weight => AppIcons.healthWeight,
        HealthRecordKind.medication => AppIcons.healthMedication,
        HealthRecordKind.vaccination => AppIcons.healthVaccination,
        HealthRecordKind.illness => AppIcons.healthIllness,
        HealthRecordKind.care => AppIcons.healthCare,
      };

  /// The kind's name, as on the filter chips.
  String label(BuildContext context) {
    final tr = context.tr.health.kind;
    return switch (this) {
      HealthRecordKind.weight => tr.weight,
      HealthRecordKind.medication => tr.medication,
      HealthRecordKind.vaccination => tr.vaccination,
      HealthRecordKind.illness => tr.illness,
      HealthRecordKind.care => tr.care,
    };
  }

  /// Label of the name field, which means something else per kind.
  String nameLabel(BuildContext context) {
    final tr = context.tr.health.field;
    return switch (this) {
      HealthRecordKind.weight => tr.name_care,
      HealthRecordKind.medication => tr.name_medication,
      HealthRecordKind.vaccination => tr.name_vaccination,
      HealthRecordKind.illness => tr.name_illness,
      HealthRecordKind.care => tr.name_care,
    };
  }

  /// Accent of the kind's symbol; illnesses stand out in the error color.
  Color accent(ColorScheme scheme) => switch (this) {
        HealthRecordKind.weight => scheme.primary,
        HealthRecordKind.medication => scheme.tertiary,
        HealthRecordKind.vaccination => scheme.secondary,
        HealthRecordKind.illness => scheme.error,
        HealthRecordKind.care => scheme.primary,
      };
}
