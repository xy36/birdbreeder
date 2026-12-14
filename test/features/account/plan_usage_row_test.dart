import 'package:birdbreeder/features/account/online/plan_usage_row.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/plan_usage.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../services/account/fake_account_service.dart';

/// A sync whose state the test sets.
class _StubSync extends SyncCubit {
  _StubSync(SyncTracker tracker)
      : super(
          account: FakeAccountService(),
          tracker: tracker,
          connect: (_) async => null,
        );

  void set(SyncState state) => emit(state);
}

void main() {
  late AppDatabase db;
  final plan = t.account.online.plan;

  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<(_StubSync, List<int>)> pump(
    WidgetTester tester,
    PlanUsage? usage,
  ) async {
    final loads = <int>[];
    final cubit = PlanUsageCubit(() async {
      loads.add(loads.length);
      return usage;
    });
    final sync = _StubSync(SyncTracker(db));
    addTearDown(cubit.close);
    addTearDown(sync.close);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: PlanUsageRow(usage: cubit, sync: sync)),
        ),
      ),
    );
    await tester.pump();
    return (sync, loads);
  }

  testWidgets('shows the plan and the active birds against its limit',
      (tester) async {
    await pump(
      tester,
      const PlanUsage(plan: 'free', activeBirds: 8, maxActiveBirds: 10),
    );

    expect(find.text(plan.title(Plan: plan.names.free)), findsOneWidget);
    expect(find.text(plan.active_of(Count: 8, Max: 10)), findsOneWidget);
  });

  testWidgets('an unlimited plan shows only the count', (tester) async {
    await pump(tester, const PlanUsage(plan: 'sync_l', activeBirds: 420));

    expect(find.text(plan.title(Plan: plan.names.l)), findsOneWidget);
    expect(find.text(plan.active_unlimited(Count: 420)), findsOneWidget);
  });

  testWidgets('over the limit names the day the sync pauses', (tester) async {
    await pump(
      tester,
      PlanUsage(
        plan: 'free',
        activeBirds: 11,
        maxActiveBirds: 10,
        graceEndsAt: DateTime(2026, 12, 28, 12),
      ),
    );

    expect(find.text(plan.over_limit(Date: 'Dec 28, 2026')), findsOneWidget);
  });

  testWidgets('a paused Bestand explains how to lift the pause',
      (tester) async {
    await pump(
      tester,
      const PlanUsage(
        plan: 'free',
        activeBirds: 11,
        maxActiveBirds: 10,
        paused: true,
      ),
    );

    expect(find.text(plan.paused), findsOneWidget);
  });

  testWidgets('shows nothing without a Bestand and reloads after a sync',
      (tester) async {
    final (sync, loads) = await pump(tester, null);

    expect(find.byType(ListTile), findsNothing);
    expect(find.textContaining(plan.names.free), findsNothing);
    expect(loads, hasLength(1));

    sync.set(const SyncState.idle());
    await tester.pump();
    expect(loads, hasLength(2));
  });
}
