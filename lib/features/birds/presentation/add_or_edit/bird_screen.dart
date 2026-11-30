import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/create/new_bird_form.dart';
import 'package:birdbreeder/features/birds/presentation/profile/bird_profile_view.dart';
import 'package:birdbreeder/models/bird/bird_mode.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/widgets/bird_breeder_wrapper.dart';
import 'package:birdbreeder/shared/widgets/navigate_back_button.dart';
import 'package:birdbreeder/shared/widgets/save_bar.dart';

/// A saved bird opens as its read-only profile; a new one as the create
/// form.
class BirdScreen extends StatelessWidget {
  const BirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BirdCubit, BirdState>(
      builder: (context, state) {
        if (state is BirdLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return switch (state.mode) {
          BirdMode.edit =>
            BirdBreederWrapper(child: BirdProfileView(bird: state.bird)),
          BirdMode.create => _CreateScaffold(bird: state.bird),
        };
      },
    );
  }
}

class _CreateScaffold extends StatelessWidget {
  const _CreateScaffold({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BirdCubit>();
    final isDirty = cubit.initialBird != bird;
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr.bird.add),
        leading: NavigateBackButton(discardDialogEnabled: isDirty),
      ),
      bottomNavigationBar: SaveBar(
        label: context.tr.home.actions.add_bird,
        onSave: cubit.save,
      ),
      body: BirdBreederWrapper(child: NewBirdForm(bird: bird)),
    );
  }
}
