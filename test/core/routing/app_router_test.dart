import 'package:auto_route/auto_route.dart';
// The matcher is not exported, but it is what resolves a link to a page.
import 'package:auto_route/src/matcher/route_matcher.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('builds the route tree without duplicate route names', () {
    expect(
      () => RouteCollection.fromList(AppRouter().routes, root: true),
      returnsNormally,
    );
  });

  test('opens a transfer link with its code', () {
    final matcher =
        RouteMatcher(RouteCollection.fromList(AppRouter().routes, root: true));

    final match = matcher.match('/transfer/ABCDEFGHJK');

    var accept = match?.last;
    while (accept?.children?.isNotEmpty ?? false) {
      accept = accept!.children!.last;
    }
    expect(accept?.name, AcceptTransferRoute.name);
    expect(accept?.queryParams.optString('code'), 'ABCDEFGHJK');
  });
}
