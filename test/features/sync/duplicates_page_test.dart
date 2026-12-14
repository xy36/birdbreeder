import 'package:birdbreeder/features/sync/duplicates_cubit.dart';
import 'package:birdbreeder/features/sync/duplicates_page.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_cleanup.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tr = t.account.online.duplicates;

  testWidgets('keeping one entry merges the others into it', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final cubit = DuplicatesCubit(SyncCleanup(db));
    addTearDown(cubit.close);
    await tester.runAsync(() async {
      await db.customStatement(
        'INSERT INTO birds (id, ringnumber, created) VALUES '
        "('a', 'DE-1', '2026-01-01T00:00:00.000Z'), "
        "('b', 'DE-1', '2026-02-01T00:00:00.000Z')",
      );
      await db.customStatement(
        'INSERT INTO birds (id, ringnumber, father) VALUES '
        "('child', 'DE-9', 'b')",
      );
      await cubit.refresh();
    });

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: BlocProvider.value(
            value: cubit,
            child: const DuplicatesView(),
          ),
        ),
      ),
    );
    expect(find.text(tr.kinds.bird), findsOneWidget);
    expect(find.text('DE-1'), findsNWidgets(2));

    await tester.tap(find.text(tr.keep).first);
    await tester.pumpAndSettle();
    expect(find.text(tr.confirm_body(Count: 1)), findsOneWidget);
    await tester.tap(find.text(tr.merge));
    await tester.pump();
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();

    expect(find.text(tr.none), findsOneWidget);
    final father = await tester.runAsync(
      () async => (await db
              .customSelect("SELECT father FROM birds WHERE id = 'child'")
              .getSingle())
          .read<String?>('father'),
    );
    expect(father, 'a', reason: 'the older bird was kept');
  });

  testWidgets('says so when there is nothing to merge', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final cubit = DuplicatesCubit(SyncCleanup(db));
    addTearDown(cubit.close);

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: BlocProvider.value(
            value: cubit,
            child: const DuplicatesView(),
          ),
        ),
      ),
    );

    expect(find.text(tr.none), findsOneWidget);
  });
}
