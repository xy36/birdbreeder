import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit_event.dart';
import 'package:bloc_presentation/bloc_presentation.dart';

/// Tells the user when the plan has no room for another active bird (B-96),
/// wherever in the app the bird was to be added.
class BirdLimitListener extends StatelessWidget {
  /// Creates the listener around [child].
  const BirdLimitListener({required this.child, super.key});

  /// The app below.
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      BlocPresentationListener<BirdBreederCubit, BirdBreederCubitEvent>(
        listener: (context, event) {
          if (event case BirdbreederEventBirdLimitReached(:final limit)) {
            context.snackError(
              context.tr.account.online.plan.bird_blocked(Limit: limit),
            );
          }
        },
        child: child,
      );
}
