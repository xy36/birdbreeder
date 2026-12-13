import 'package:flutter/widgets.dart';

/// Name of the deployment environment, set at build time with
/// `--dart-define=BIRDBREEDER_ENV=dev`.
///
/// Empty in store and release builds, so only test deployments of the web app
/// carry the banner.
const deploymentEnvironment = String.fromEnvironment('BIRDBREEDER_ENV');

/// Marks a test deployment with a corner ribbon naming its environment.
///
/// Without an [environment] the child is returned unchanged.
class EnvironmentBanner extends StatelessWidget {
  /// Wraps [child]; [environment] defaults to [deploymentEnvironment].
  const EnvironmentBanner({
    required this.child,
    this.environment = deploymentEnvironment,
    super.key,
  });

  /// The app.
  final Widget child;

  /// The environment shown in the ribbon, e.g. `dev`.
  final String environment;

  @override
  Widget build(BuildContext context) {
    if (environment.isEmpty) return child;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Banner(
        message: environment.toUpperCase(),
        location: BannerLocation.topEnd,
        child: child,
      ),
    );
  }
}
