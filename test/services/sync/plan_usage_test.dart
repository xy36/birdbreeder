import 'package:birdbreeder/services/sync/plan_usage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads the answer of get_my_workspace', () {
    final usage = PlanUsage.fromWorkspace({
      'id': 'w1',
      'plan': 'free',
      'sync_paused': false,
      'over_limit_since': '2026-12-01T10:00:00+00:00',
      'grace_ends_at': '2026-12-15T10:00:00+00:00',
      'limits': {'max_active_birds': 10, 'max_images_per_bird': 1},
      'usage': {'active_birds': 11, 'max_images_on_a_bird': 1},
    });

    expect(usage.plan, 'free');
    expect(usage.activeBirds, 11);
    expect(usage.maxActiveBirds, 10);
    expect(usage.graceEndsAt, DateTime.utc(2026, 12, 15, 10));
    expect(usage.overLimit, isTrue);
    expect(usage.paused, isFalse);
  });

  test('an unlimited plan is never over its limit', () {
    final usage = PlanUsage.fromWorkspace({
      'plan': 'sync_l',
      'limits': {'max_active_birds': null},
      'usage': {'active_birds': 900},
    });

    expect(usage.maxActiveBirds, isNull);
    expect(usage.overLimit, isFalse);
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
}
