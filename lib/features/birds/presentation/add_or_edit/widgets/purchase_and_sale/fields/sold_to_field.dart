import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/widgets/bird_property_field.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/shared/widgets/picker/contact_picker_field.dart';

class SoldToField extends StatelessWidget {
  const SoldToField({
    required this.bird,
    super.key,
  });

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final label = context.tr.common.sold.to;
    return BirdPropertyField<Contact>(
      bird: bird,
      label: label,
      name: 'sold_to_field',
      select: (b) => b.soldToResolved,
      apply: (b, v) => b.copyWith(soldToId: v?.id),
      builder: (context, initialValue, onChanged) => ContactPickerField(
        name: 'sold_to_field',
        initialValue: initialValue,
        labelText: label,
        labelAbove: true,
        title: context.tr.bird.select_sold_to_label,
        onChanged: onChanged,
      ),
    );
  }
}
