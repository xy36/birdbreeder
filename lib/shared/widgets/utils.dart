import 'dart:ui';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/birds_overview_screen.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/cubit/birds_filter_cubit.dart';
import 'package:birdbreeder/features/breedings/breeding_pair_details/brood_sheet.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/screen_size.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/cubits/generic_search_cubit/generic_search_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/layout/desktop_overlays.dart';
import 'package:birdbreeder/shared/widgets/adaptive_sheet.dart';
import 'package:birdbreeder/shared/widgets/anchored_popover.dart';
import 'package:birdbreeder/shared/widgets/value_selector.dart';
import 'package:flutter/services.dart';

Future<bool> showChildAsDrawerDialog(
  BuildContext context,
  Widget child,
) async {
  double getScreenWidth(BuildContext context) {
    final size = ScreenSize.getScreenSize(context);
    final widthFactor = switch (size) {
      ScreenSize.xs => 1,
      ScreenSize.sm => 1,
      ScreenSize.md => 0.6,
      ScreenSize.lg => 0.35,
    };
    return MediaQuery.of(context).size.width * widthFactor;
  }

  final success = await showGeneralDialog<bool>(
    context: context,
    transitionBuilder: (context, a1, a2, widget) {
      final curvedValue = Curves.easeInOut.transform(a1.value) - 1;
      final width = getScreenWidth(context);
      return Transform(
        transform: Matrix4.translationValues(
          curvedValue * -width,
          0,
          0,
        ),
        child: widget,
      );
    },
    pageBuilder: (
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
    ) {
      return SafeArea(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Dialog(
            insetPadding: EdgeInsets.zero,
            alignment: Alignment.centerRight,
            child: SizedBox(
              width: getScreenWidth(context),
              child: child,
            ),
          ),
        ),
      );
    },
  );

  return success ?? false;
}

/// Opens [child] as a sheet on phones and tablets.
///
/// On a computer it becomes a dialog of at most [desktopWidth], or, if
/// [anchored], a small surface right at the widget of [context]: pass the
/// context of the button then, not of the page.
Future<T?> openSheet<T>(
  BuildContext context,
  Widget child, {
  bool anchored = false,
  double desktopWidth = 560,
}) async {
  if (usesDesktopOverlays(context)) {
    final content = Padding(
      padding: const EdgeInsets.only(top: 12),
      child: child,
    );
    if (anchored) {
      return showAnchoredPopover<T>(
        context,
        width: 420,
        maxHeight: 480,
        builder: (_) => content,
      );
    }
    return showDialog<T>(
      context: context,
      // The navigator a sheet uses as well: closing goes through the router
      // of the page in some forms.
      useRootNavigator: false,
      builder: (context) => Dialog(
        clipBehavior: Clip.antiAlias,
        backgroundColor: Theme.of(context).colorScheme.surface,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: desktopWidth,
            maxHeight: MediaQuery.sizeOf(context).height * 0.85,
          ),
          child: content,
        ),
      ),
    );
  }

  // Fokus vom vorherigen Textfeld lösen, damit nix zurückspringt
  FocusManager.instance.primaryFocus?.unfocus();

  return showModalBottomSheet<T>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => AnimatedPadding(
      duration: const Duration(milliseconds: 120),
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: MediaQuery.removeViewInsets(
        context: context,
        removeBottom: true,
        child: child,
      ),
    ),
  );
}

Future<void> onOpenBrood(BuildContext context, Brood brood) async {
  await openSheet<Brood>(
    context,
    AdaptiveSheet(
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      builder: (context, scrollController) => BroodSheetContent(
        brood: brood,
        scrollController: scrollController,
      ),
    ),
  );
}

Future<Bird?> onPickBird(
  BuildContext context, {
  BirdFilter? birdFilter,
  Bird? partner,
}) async {
  final bird = await openSheet<Bird?>(
    context,
    AdaptiveSheet(
      initialChildSize: 1,
      builder: (context, scrollController) {
        // Scope fresh filter/search cubits to the picker so it never mutates the
        // app-wide instances the main overview watches.
        return MultiBlocProvider(
          providers: [
            BlocProvider.value(value: s1.get<BirdBreederCubit>()),
            BlocProvider(create: (_) => BirdSearchCubit()),
            BlocProvider(
              create: (_) => BirdsFilterCubit()
                ..applyFilter(birdFilter ?? const BirdFilter()),
            ),
          ],
          child: BirdsOverviewScreen(
            mode: BirdOverviewMode.picker,
            scrollController: scrollController,
            partner: partner,
          ),
        );
      },
    ),
    desktopWidth: 760,
  );
  return bird;
}

/// Lets the user pick one of [values], or create one if [onAdd] is given.
///
/// A sheet on phones and tablets. On a computer a list that opens at the
/// widget of [context] if it is [anchored], else a dialog.
Future<T?> promptValueSelector<T>(
  BuildContext context, {
  required List<T> values,
  required String title,
  required String Function(T item) nameOf,
  required Widget Function(BuildContext context, T item, int index) itemBuilder,
  required bool Function(T item, String filter)? filterFn,
  T? initialValue,
  Future<T?> Function(String value)? onAdd,
  String? addLabel,
  bool anchored = false,
}) async {
  Widget selector({ScrollController? scrollController}) => ValueSelector<T>(
        initialValue: initialValue,
        values: values,
        title: title,
        nameOf: nameOf,
        itemBuilder: itemBuilder,
        filterFn: filterFn,
        onAdd: onAdd,
        addLabel: addLabel,
        scrollController: scrollController,
        compact: scrollController == null,
      );

  if (usesDesktopOverlays(context)) {
    if (anchored) {
      return showAnchoredPopover<T>(context, builder: (_) => selector());
    }
    return showDialog<T>(
      context: context,
      useRootNavigator: false,
      builder: (_) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420, maxHeight: 520),
          child: selector(),
        ),
      ),
    );
  }
  return openSheet<T?>(
    context,
    AdaptiveSheet(
      initialChildSize: 0.7,
      maxChildSize: 0.95,
      builder: (context, scrollController) =>
          selector(scrollController: scrollController),
    ),
  );
}

Future<DateTime?> promptDateValue(
  BuildContext context, {
  DateTime? initialDate,
  String? title,
}) async {
  FocusManager.instance.primaryFocus?.unfocus();
  final now = DateTime.now();
  final picked = await showDatePicker(
    helpText: title,
    context: context,
    initialDate: initialDate ?? now,
    firstDate: DateTime(now.year - 50),
    lastDate: DateTime(now.year + 10),
  );

  return picked;
}

Future<String?> promptTextValue(
  BuildContext context, {
  required String title,
  String? labelText,
  String? initialValue,
  String? hintText,
  IconData? icon,
  TextInputType keyboardType = TextInputType.text,
  List<TextInputFormatter>? inputFormatters,
  String? Function(String value)? validator,
}) async {
  FocusManager.instance.primaryFocus?.unfocus();
  final ctrl = TextEditingController(text: initialValue ?? '');
  String? error;

  return openSheet<String>(
    context,
    Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: StatefulBuilder(
        builder: (ctx, setState) {
          void trySubmit() {
            final v = ctrl.text.trim();
            final err = validator?.call(v);
            if (err != null) {
              setState(() => error = err);
              return;
            }
            Navigator.pop(ctx, v.isEmpty ? null : v);
          }

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: MaterialLocalizations.of(ctx).closeButtonTooltip,
                    icon: const Icon(AppIcons.close),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: ctrl,
                keyboardType: keyboardType,
                inputFormatters: inputFormatters,
                decoration: InputDecoration(
                  labelText: labelText,
                  hintText: hintText,
                  prefixIcon: icon != null ? Icon(icon) : null,
                  errorText: error,
                ),
                autofocus: true,
                onSubmitted: (_) => trySubmit(),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Abbrechen'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      icon: const Icon(AppIcons.check),
                      label: const Text('Speichern'),
                      onPressed: trySubmit,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    ),
  );
}

Widget moreMenu<T>(
  BuildContext context,
  T value,
  List<
          ({
            Icon? icon,
            String label,
            void Function(BuildContext context, T value) action
          })>
      actions,
) {
  return Builder(
    builder: (button) => IconButton(
      tooltip: MaterialLocalizations.of(context).moreButtonTooltip,
      icon: const Icon(AppIcons.more, size: 18),
      onPressed: () async {
        final chosen = usesDesktopOverlays(button)
            ? await _showActionMenu(button, actions)
            : await _showActionSheet(button, actions);
        if (chosen == null || !context.mounted) return;
        actions[chosen].action(context, value);
      },
    ),
  );
}

/// Opens a menu at the widget of [button]; returns the index of the choice.
Future<int?> _showActionMenu(
  BuildContext button,
  List<({Icon? icon, String label, Function action})> actions,
) {
  final iconColor = Theme.of(button).colorScheme.onSurfaceVariant;
  final box = button.findRenderObject()! as RenderBox;
  final overlay =
      Navigator.of(button).overlay!.context.findRenderObject()! as RenderBox;
  final corner = box.localToGlobal(
    box.size.bottomRight(Offset.zero),
    ancestor: overlay,
  );
  return showMenu<int>(
    context: button,
    position: RelativeRect.fromLTRB(
      corner.dx,
      corner.dy,
      overlay.size.width - corner.dx,
      0,
    ),
    items: [
      for (final (index, action) in actions.indexed)
        PopupMenuItem(
          value: index,
          child: Row(
            spacing: 12,
            children: [
              if (action.icon case final icon?)
                // The button may sit on a dark header with white icons.
                IconTheme.merge(
                  data: IconThemeData(color: iconColor),
                  child: icon,
                ),
              Flexible(child: Text(action.label)),
            ],
          ),
        ),
    ],
  );
}

/// Opens a sheet for touch; returns the index of the choice.
Future<int?> _showActionSheet(
  BuildContext context,
  List<({Icon? icon, String label, Function action})> actions,
) =>
    showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (index, action) in actions.indexed)
                ListTile(
                  leading: action.icon,
                  title: Text(action.label),
                  onTap: () => Navigator.pop(sheet, index),
                ),
            ],
          ),
        ),
      ),
    );

class EmptyEgg extends StatelessWidget {
  const EmptyEgg({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(AppIcons.egg, size: 40),
            const SizedBox(height: 12),
            Text('Noch kein Ei gelegt', style: t.titleMedium),
          ],
        ),
      ),
    );
  }
}
