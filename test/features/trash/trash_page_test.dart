import 'dart:async';

import 'package:birdbreeder/features/trash/trash_cubit.dart';
import 'package:birdbreeder/features/trash/trash_page.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

/// A trash whose entries the test sets, recording what the page asks for.
class _FakeTrash extends TrashService {
  _FakeTrash(super.database);

  final entries = StreamController<List<TrashEntry>>.broadcast();
  final restored = <String>[];
  final purged = <String>[];

  @override
  Stream<List<TrashEntry>> watch() => entries.stream;

  @override
  Future<void> restore(TrashKind kind, String id) async => restored.add(id);

  @override
  Future<void> purge(TrashKind kind, String id) async => purged.add(id);
}

void main() {
  late AppDatabase db;
  late _FakeTrash trash;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    trash = _FakeTrash(db);
  });
  tearDown(() async {
    await trash.entries.close();
    await db.close();
  });

  Future<void> pump(WidgetTester tester, List<TrashEntry> entries) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: BlocProvider(
            create: (_) => TrashCubit(trash),
            child: const TrashView(),
          ),
        ),
      ),
    );
    trash.entries.add(entries);
    await tester.pump();
  }

  final bird = (
    kind: TrashKind.bird,
    id: 'b1',
    deletedAt: DateTime.now().subtract(const Duration(days: 3)),
    name: 'DE-1',
    date: null,
    dependents: 3,
  );

  testWidgets('an empty trash says so', (tester) async {
    await pump(tester, const []);

    expect(find.text(t.trash.empty_title), findsOneWidget);
  });

  testWidgets('an entry shows what went with it and the days left',
      (tester) async {
    await pump(tester, [bird]);

    expect(find.text('DE-1'), findsOneWidget);
    expect(find.textContaining('27'), findsOneWidget);
    expect(
      find.text(
        [
          t.trash.kinds.bird,
          t.trash.dependents(count: 3, Count: 3),
          t.trash.days_left(count: 27, Count: 27),
        ].join(' · '),
      ),
      findsOneWidget,
    );
  });

  testWidgets('restore and purge reach the trash', (tester) async {
    await pump(tester, [bird]);

    await tester.tap(find.byIcon(AppIcons.restore));
    await tester.pump();
    expect(trash.restored, ['b1']);
    expect(find.text(t.trash.restored), findsOneWidget);

    await tester.tap(find.byIcon(AppIcons.delete));
    await tester.pumpAndSettle();
    expect(find.text(t.trash.purge_message), findsOneWidget);
    await tester.tap(find.text(t.common.ok));
    await tester.pumpAndSettle();
    expect(trash.purged, ['b1']);
  });

  test('days left count down from 30 and never go below zero', () {
    final now = DateTime(2026, 12, 13);
    TrashEntry deleted(int daysAgo) => (
          kind: TrashKind.contact,
          id: 'c',
          deletedAt: now.subtract(Duration(days: daysAgo)),
          name: '',
          date: null,
          dependents: 0,
        );

    expect(TrashCubit.daysLeft(deleted(0), now), 30);
    expect(
      TrashCubit.daysLeft(deleted(0), now.add(const Duration(minutes: 1))),
      30,
    );
    expect(TrashCubit.daysLeft(deleted(29), now), 1);
    expect(TrashCubit.daysLeft(deleted(40), now), 0);
  });
}
