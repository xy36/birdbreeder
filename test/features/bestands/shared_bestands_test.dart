import 'package:birdbreeder/features/bestands/shared_bestands_cubit.dart';
import 'package:birdbreeder/features/bestands/shared_bestands_page.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/snackbar_service.dart';
import 'package:birdbreeder/services/workspace/shared_bestand_loader.dart';
import 'package:birdbreeder/services/workspace/shared_bestand_service.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeService implements SharedBestandService {
  final calls = <String>[];
  SharedBestandError? fail;
  List<BestandSummary> bestands = const [
    BestandSummary(id: 'own', isOwner: true, memberCount: 2),
    BestandSummary(id: 'olga', isOwner: false, ownerName: 'Olga'),
  ];
  List<BestandMember> people = const [
    BestandMember(userId: 'me', isOwner: true, isMe: true, name: 'Ich'),
    BestandMember(userId: 'ben', isOwner: false, isMe: false, name: 'Ben'),
  ];

  Future<T> _call<T>(String call, T answer) async {
    calls.add(call);
    final error = fail;
    if (error != null) throw SharedBestandException(error);
    return answer;
  }

  @override
  Future<List<BestandSummary>> mine() => _call('mine', bestands);

  @override
  Future<BestandInvite> invite(String id) => _call(
        'invite $id',
        (code: 'ABCDEFGHJK', expiresAt: DateTime.utc(2026, 12, 27)),
      );

  @override
  Future<void> revokeInvite(String id) => _call('revoke $id', null);

  @override
  Future<BestandSummary> join(String code) => _call(
        'join $code',
        const BestandSummary(id: 'karl', isOwner: false, ownerName: 'Karl'),
      );

  @override
  Future<List<BestandMember>> members(String id) =>
      _call('members $id', people);

  @override
  Future<void> remove(String id, String userId) =>
      _call('remove $id $userId', null);

  @override
  Future<void> leave(String id) => _call('leave $id', null);
}

class _FakeLoader implements SharedBestandLoader {
  final calls = <String>[];

  @override
  Future<void> load(String id, String userId) async =>
      calls.add('load $id $userId');

  @override
  Future<void> forget(String id) async => calls.add('forget $id');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _FakeService service;
  late _FakeLoader loader;
  late List<String?> switched;
  late List<String> shared;

  setUp(() {
    service = _FakeService();
    loader = _FakeLoader();
    switched = [];
    shared = [];
  });

  SharedBestandsCubit cubit({String? activeId}) => SharedBestandsCubit(
        service: service,
        loader: loader,
        userId: 'me',
        activeId: activeId,
        switchTo: (id) async => switched.add(id),
        shareName: () async => shared.add('name'),
      );

  blocTest<SharedBestandsCubit, SharedBestandsState>(
    'loads the own Bestand, the joined ones and the members',
    build: cubit,
    act: (c) => c.load(),
    verify: (c) {
      expect(c.state.loading, isFalse);
      expect(c.state.own?.id, 'own');
      expect(c.state.joined.single.ownerName, 'Olga');
      expect(c.state.members.map((m) => m.name), ['Ich', 'Ben']);
    },
  );

  test('without an own Bestand on the server there are no members', () async {
    service.bestands = const [
      BestandSummary(id: 'olga', isOwner: false, ownerName: 'Olga'),
    ];
    final c = cubit();
    await c.load();
    expect(c.state.own, isNull);
    expect(service.calls, ['mine']);
  });

  test('joining shares the name, loads the Bestand and switches', () async {
    final c = cubit();
    await c.join(' abcdefghjk ');
    expect(shared, ['name']);
    expect(service.calls, ['join abcdefghjk']);
    expect(loader.calls, ['load karl me']);
    expect(switched, ['karl']);
  });

  test('a refused code reports and switches nothing', () async {
    service.fail = SharedBestandError.notOpen;
    final c = cubit();
    final events = <SharedBestandsEvent>[];
    final sub = c.presentation.listen(events.add);
    await c.join('ABCDEFGHJK');
    await Future<void>.delayed(Duration.zero);
    expect(
      events,
      [const SharedBestandsEvent.failed(SharedBestandError.notOpen)],
    );
    expect(switched, isEmpty);
    await sub.cancel();
  });

  test('opening the own Bestand switches without loading', () async {
    final c = cubit(activeId: 'olga');
    await c.open(null);
    expect(loader.calls, isEmpty);
    expect(switched, [null]);
  });

  test('opening the Bestand shown does nothing', () async {
    final c = cubit(activeId: 'olga');
    await c.open('olga');
    expect(switched, isEmpty);
  });

  test('leaving the shown Bestand forgets it and returns home', () async {
    final c = cubit(activeId: 'olga');
    await c.leave('olga');
    expect(service.calls, ['leave olga']);
    expect(loader.calls, ['forget olga']);
    expect(switched, [null]);
  });

  test('inviting and withdrawing the code', () async {
    final c = cubit();
    await c.load();
    await c.invite();
    expect(c.state.invite?.code, 'ABCDEFGHJK');
    expect(shared, ['name'], reason: 'members see the owner by name');
    await c.revokeInvite();
    expect(c.state.invite, isNull);
    expect(service.calls, containsAllInOrder(['invite own', 'revoke own']));
  });

  test('removing a member reloads the list', () async {
    final c = cubit();
    await c.load();
    await c.remove('ben');
    expect(service.calls, containsAllInOrder(['remove own ben', 'mine']));
  });

  group('view', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      LocaleSettings.setLocaleSync(AppLocale.de);
      if (!s1.isRegistered<SnackbarService>()) {
        s1.registerSingleton(SnackbarService());
      }
    });

    Future<SharedBestandsCubit> pump(WidgetTester tester) async {
      final c = cubit(activeId: 'olga');
      await c.load();
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            scaffoldMessengerKey: s1<SnackbarService>().messengerKey,
            home: BlocProvider.value(
              value: c,
              child: const SharedBestandsView(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return c;
    }

    testWidgets('lists the Bestände and the members', (tester) async {
      await pump(tester);
      expect(find.text('Mein Bestand'), findsOneWidget);
      expect(find.text('Bestand von Olga'), findsOneWidget);
      expect(find.textContaining('angezeigt'), findsOneWidget);
      expect(find.text('Ben'), findsOneWidget);
      expect(find.text('Inhaber · du'), findsOneWidget);
    });

    testWidgets('joins with the code from the dialog', (tester) async {
      await pump(tester);
      await tester.tap(find.text('Mit Code beitreten'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'ABCDE-FGHJK');
      await tester.tap(find.widgetWithText(FilledButton, 'Beitreten'));
      await tester.pumpAndSettle();
      expect(service.calls, contains('join ABCDE-FGHJK'));
      expect(switched, ['karl']);
    });

    testWidgets('shows a new invitation code', (tester) async {
      await pump(tester);
      await tester.ensureVisible(find.text('Einladungscode erstellen'));
      await tester.tap(find.text('Einladungscode erstellen'));
      await tester.pumpAndSettle();
      expect(find.text('ABCDE-FGHJK'), findsOneWidget);
    });

    testWidgets('removes a member after asking', (tester) async {
      await pump(tester);
      await tester.tap(find.byTooltip('Entfernen'));
      await tester.pumpAndSettle();
      expect(find.text('Ben entfernen?'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Entfernen'));
      await tester.pumpAndSettle();
      expect(service.calls, contains('remove own ben'));
    });
  });
}
