import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/widgets/section_card.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';

/// Opens the fields of one profile card in a bottom sheet.
///
/// The sheet edits the page's [BirdCubit] directly, so it reuses every field
/// of the bird form. Saving goes through [BirdCubit.save], whose listener
/// closes the sheet; closing it any other way throws the changes away.
Future<void> openBirdEditSheet(
  BuildContext context, {
  required String title,
  required List<Widget> Function(Bird bird) fields,
}) async {
  final cubit = context.read<BirdCubit>();
  FocusManager.instance.primaryFocus?.unfocus();
  await showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: _BirdEditSheet(title: title, fields: fields),
    ),
  );
  final saved = cubit.initialBird;
  if (saved != null && cubit.state.bird != saved) {
    await cubit.changeBird(saved);
  }
}

class _BirdEditSheet extends StatelessWidget {
  const _BirdEditSheet({required this.title, required this.fields});

  final String title;
  final List<Widget> Function(Bird bird) fields;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bird = context.watch<BirdCubit>().state.bird;
    final dirty = context.read<BirdCubit>().initialBird != bird;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.85,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.headlineSmall),
                  if (bird.ringNumber?.isNotEmpty ?? false)
                    Text(
                      bird.ringNumber!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            Flexible(
              child: FormBuilder(
                child: PlainSectionScope(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                    children: fields(bird)
                        .expand((f) => [f, const SizedBox(height: 16)])
                        .toList(),
                  ),
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(context.tr.common.cancel),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: dirty
                            ? () => context.read<BirdCubit>().save()
                            : null,
                        child: Text(context.tr.common.save),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
