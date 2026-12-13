import 'package:birdbreeder/shared/widgets/environment_banner.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('store builds carry no banner', (tester) async {
    await tester.pumpWidget(const EnvironmentBanner(child: SizedBox()));

    expect(find.byType(Banner), findsNothing);
  });

  testWidgets('a test deployment names its environment', (tester) async {
    await tester.pumpWidget(
      const EnvironmentBanner(environment: 'dev', child: SizedBox()),
    );

    final banner = tester.widget<Banner>(find.byType(Banner));
    expect(banner.message, 'DEV');
  });

  test('the build-time environment is empty unless defined', () {
    expect(deploymentEnvironment, isEmpty);
  });
}
