import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/breedings/breeding_pair_details/broods_tab/add_brood_sheet.dart';
import 'package:birdbreeder/models/breeding/breeding_pair_actions.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/item_action.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/dialogs/delete_dialog.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';
import 'package:birdbreeder/theme/app_colors.dart';

enum BroodActions implements ItemAction<Brood> {
  open,
  edit,
  delete;

  static Widget buildMenu(
    BuildContext context,
    Brood brood,
    BreedingPair breedingPar, {
    List<BreedingPairActions>? include,
  }) {
    return moreMenu<Brood>(
      context,
      brood,
      values
          .map(
            (action) => (
              icon: action.icon,
              label: action.getLabel(context),
              action: (BuildContext ctx, Brood brood) =>
                  action.execute(ctx, brood, extra: breedingPar),
            ),
          )
          .toList(),
    );
  }

  @override
  Icon get icon {
    return switch (this) {
      edit => const Icon(AppIcons.edit),
      delete => const Icon(AppIcons.delete, color: AppColors.destructive),
      open => const Icon(AppIcons.open),
    };
  }

  @override
  String getLabel(BuildContext context) {
    return switch (this) {
      edit => context.tr.pop_up_menu.edit,
      delete => context.tr.pop_up_menu.delete,
      open => context.tr.pop_up_menu.open,
    };
  }

  @override
  Future<void> execute(
    BuildContext context,
    Brood brood, {
    dynamic extra,
  }) async {
    if (extra is! BreedingPair) {
      throw ArgumentError(
        'Expected extra to be of type BreedingPair, but got ${extra.runtimeType}',
      );
    }

    return switch (this) {
      open => onOpenBrood(context, brood),
      edit => await openSheet<void>(
          context,
          AddBroodSheet(
            breedingPair: extra,
            brood: brood,
          ),
        ),
      delete => {
          if (context.mounted)
            await DeleteDialog.show(
              context: context,
              title: '${context.tr.pop_up_menu.delete}?',
              content: context.tr.trash.delete_hint,
              onDelete: () =>
                  context.read<BirdBreederCubit>().deleteBrood(brood),
            ),
        }
    };
  }
}
