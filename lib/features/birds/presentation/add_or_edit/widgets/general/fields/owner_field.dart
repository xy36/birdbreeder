import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit.dart';
import 'package:birdbreeder/models/bird/bird_mode.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/picker/contact_picker_field.dart';

/// Who the bird belongs to.
///
/// A new bird belongs to the user, so the field stays behind a link there
/// until someone else's bird is entered.
class OwnerField extends StatefulWidget {
  /// Creates the field for [bird].
  const OwnerField(this.bird, {super.key});

  /// The bird as it is edited now.
  final Bird bird;

  @override
  State<OwnerField> createState() => _OwnerFieldState();
}

class _OwnerFieldState extends State<OwnerField> {
  bool _opened = false;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bird.owner;
    final bird = widget.bird;
    final me = context
        .watch<BirdBreederCubit>()
        .state
        .birdBreederResources
        .contacts
        .appUser;
    // Birds without an owner count as the user's own everywhere.
    final foreign = bird.ownerId != null && bird.ownerId != me?.id;
    final creating = context.read<BirdCubit>().state.mode == BirdMode.create;
    if (creating && !foreign && !_opened) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: () => setState(() => _opened = true),
          icon: const Icon(AppIcons.contacts),
          label: Text(tr.belongs_to_other),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ContactPickerField(
          name: 'owner_field',
          labelText: context.tr.common.owner,
          title: context.tr.common.owner,
          initialValue: bird.ownerResolved ?? (foreign ? null : me),
          onChanged: (contact) => context
              .read<BirdCubit>()
              .changeBird(bird.copyWith(ownerId: contact?.id)),
        ),
        if (foreign)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              tr.hidden_hint,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
      ],
    );
  }
}
