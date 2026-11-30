import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/shared/widgets/field_with_label.dart';
import 'package:birdbreeder/shared/widgets/icon_segment_picker.dart';

class SexField extends StatelessWidget {
  const SexField({
    required this.bird,
    super.key,
  });

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    return FieldWithLabel(
      label: context.tr.common.sex.name,
      hasChangedIndicator:
          bird.sex != context.read<BirdCubit>().initialBird?.sex,
      child: IconSegmentPicker<Sex>(
        segments: [
          for (final sex in Sex.values)
            (
              value: sex,
              icon: sex.iconData,
              label: sex.getDisplayName(context),
              iconColor: sex.colorOf(context),
            ),
        ],
        selected: bird.sex,
        onChanged: (sex) =>
            context.read<BirdCubit>().changeBird(bird.copyWith(sex: sex)),
      ),
    );
  }
}
