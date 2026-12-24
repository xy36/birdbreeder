import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/widgets/bird_property_field.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/shared/widgets/picker/contact_picker_field.dart';

class BoughtFromField extends StatelessWidget {
  const BoughtFromField({
    required this.bird,
    super.key,
  });

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final label = context.tr.common.bought.from;
    return BirdPropertyField<Contact>(
      bird: bird,
      label: label,
      name: 'bought_from_field',
      select: (b) => b.boughtFromResolved,
      apply: (b, v) => b.copyWith(boughtFromId: v?.id),
      builder: (context, initialValue, onChanged) => ContactPickerField(
        name: 'bought_from_field',
        initialValue: initialValue,
        labelText: label,
        labelAbove: true,
        title: context.tr.bird.select_bought_from_label,
        onChanged: onChanged,
      ),
    );
  }
}
