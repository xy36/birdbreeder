import 'package:birdbreeder/services/sync/bird_limit.dart';
import 'package:birdbreeder/services/sync/plan_usage.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('reads the answer of get_my_workspace', () {
    final usage = PlanUsage.fromWorkspace({
      'id': 'w1',
      'plan': 'free',
      'limits': {'max_active_birds': 10, 'max_images_per_bird': 1},
      'usage': {'active_birds': 11, 'max_images_on_a_bird': 1},
    });

    expect(usage.plan, 'free');
    expect(usage.activeBirds, 11);
    expect(usage.maxActiveBirds, 10);
    expect(usage.limitReached, isTrue);
  });

  test('an unlimited plan is never over its limit', () {
    final usage = PlanUsage.fromWorkspace({
      'plan': 'sync_l',
      'limits': {'max_active_birds': null},
      'usage': {'active_birds': 900},
    });

    expect(usage.maxActiveBirds, isNull);
    expect(usage.limitReached, isFalse);
  });

  test('a failed refresh keeps the last usage', () async {
    var fail = false;
    final cubit = PlanUsageCubit(() async {
      if (fail) throw Exception('offline');
      return const PlanUsage(plan: 'free', activeBirds: 3, maxActiveBirds: 10);
    });
    addTearDown(cubit.close);

    await cubit.refresh();
    fail = true;
    await cubit.refresh();

    expect(cubit.state?.activeBirds, 3);
  });

  test('the bird limit stays known offline while linked', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final link = SyncLink(prefs);
    final limit = BirdLimit(prefs, link);
    await link.setLinkedUser('u1');
    expect(limit.max, isNull);

    int? max = 10;
    final cubit = PlanUsageCubit(
      () async => PlanUsage(plan: 'x', activeBirds: 3, maxActiveBirds: max),
      limit: limit,
    );
    addTearDown(cubit.close);
    await cubit.refresh();
    expect(BirdLimit(prefs, link).max, 10);
    expect(BirdLimit(prefs, link, sharedBestand: 's1').max, isNull);

    await link.setLinkedUser(null);
    expect(limit.max, isNull);

    await link.setLinkedUser('u1');
    max = null;
    await cubit.refresh();
    expect(limit.max, isNull);
  });
}
