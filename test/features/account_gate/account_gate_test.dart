import 'package:birdbreeder/features/account_gate/account_gate_banner.dart';
import 'package:birdbreeder/features/account_gate/account_gate_cubit.dart';
import 'package:birdbreeder/features/account_gate/account_grace.dart';
import 'package:birdbreeder/features/account_gate/auto_link_page.dart';
import 'package:birdbreeder/features/account_gate/demo_mode.dart';
import 'package:birdbreeder/features/sync/link_sync_cubit.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/services/write_lock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/account/fake_account_service.dart';
import '../../services/sync/link_fixtures.dart';

/// The app needs an account, but never locks anybody out of their data
/// (B-96).
void main() {
  const anna = AccountUser(
    id: 'u1',
    email: 'anna@example.com',
    emailConfirmed: true,
  );
  late SharedPreferences prefs;
  late SyncLink link;
  late DemoMode demo;
  late FakeAccountService account;
  late bool hasData;
  late int demosLeft;
  late DateTime now;
  late WriteLock lock;
  var registered = 0;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    link = SyncLink(prefs);
    demo = DemoMode(prefs);
    account = FakeAccountService();
    hasData = false;
    demosLeft = 0;
    now = DateTime(2027);
    lock = WriteLock();
  });
  tearDown(() => account.dispose());

  AccountGateCubit gate({bool server = true, bool shared = false}) {
    final cubit = AccountGateCubit(
      account: server ? account : null,
      link: server ? link : null,
      demo: demo,
      grace: AccountGrace(prefs, clock: () => now),
      lock: lock,
      hasLocalData: () => hasData,
      leaveDemo: () async => demosLeft++,
      showsShared: shared,
    );
    addTearDown(cubit.close);
    return cubit;
  }

  group('gate', () {
    test('stays open without a server', () {
      expect(gate(server: false).state, const AccountGateState.open());
    });

    test('asks a new user for an account and connects after signing in',
        () async {
      final cubit = gate();
      expect(cubit.state, const AccountGateState.welcome());

      account.emit(anna);
      await pumpEventQueue();
      expect(cubit.state, const AccountGateState.linking('u1'));

      await link.setLinkedUser('u1');
      cubit.refresh();
      expect(cubit.state, const AccountGateState.open());
    });

    test('leaves existing data usable for 30 days without an account', () {
      hasData = true;
      final cubit = gate();
      expect(cubit.state, const AccountGateState.open(daysLeft: 30));
      expect(lock.isLocked, isFalse);

      now = now.add(const Duration(days: 29, hours: 1));
      cubit.recordsChanged();
      expect(cubit.state, const AccountGateState.open(daysLeft: 1));
      expect(lock.isLocked, isFalse);
    });

    test('after that the data can only be viewed until signing in', () async {
      hasData = true;
      gate();
      now = now.add(const Duration(days: 31));
      final cubit = gate();
      expect(cubit.state, const AccountGateState.open(daysLeft: 0));
      expect(lock.isLocked, isTrue);

      account.emit(anna);
      await pumpEventQueue();
      expect(cubit.state, const AccountGateState.linking('u1'));
      expect(lock.isLocked, isFalse);
    });

    test('a build without a server never locks', () {
      hasData = true;
      gate(server: false);
      now = now.add(const Duration(days: 365));
      expect(gate(server: false).state, const AccountGateState.open());
      expect(lock.isLocked, isFalse);
    });

    test('emptying the device leads back to the welcome screen', () async {
      hasData = true;
      await link.setLinkedUser('u1');
      account.emit(anna);
      final cubit = gate();

      hasData = false;
      await link.setLinkedUser(null);
      cubit.recordsChanged();
      expect(
        cubit.state,
        const AccountGateState.open(),
        reason: 'still signed in: must not load everything back',
      );

      account.emit(null);
      cubit.recordsChanged();
      expect(cubit.state, const AccountGateState.welcome());
    });

    test('an expired session does not lock a linked device', () async {
      await link.setLinkedUser('u1');
      expect(gate().state, const AccountGateState.open());
    });

    test('connecting can wait while the server is out of reach', () {
      hasData = true;
      account.emit(anna);
      final cubit = gate()..postpone();
      expect(cubit.state, const AccountGateState.open());
      expect(gate().state, const AccountGateState.linking('u1'));
    });

    test('data of another account is never connected', () async {
      await link.setLinkedUser('someone-else');
      account.emit(anna);
      expect(gate().state, const AccountGateState.foreignData());
    });

    test('a shared Bestand has its own link', () {
      account.emit(anna);
      expect(gate(shared: true).state, const AccountGateState.open());
    });

    test('signing in ends the demo, so it never reaches the account', () async {
      await demo.setActive(active: true);
      hasData = true;
      final cubit = gate();
      expect(cubit.state, const AccountGateState.open(demo: true));

      account.emit(anna);
      await pumpEventQueue();
      expect(demosLeft, 1);
      expect(cubit.state, const AccountGateState.open(demo: true));
    });
  });

  group('banner', () {
    Future<void> show(WidgetTester tester, AccountGateOpen gate) =>
        tester.pumpWidget(
          TranslationProvider(
            child: MaterialApp(
              home: Scaffold(
                body: AccountGateBanner(
                  gate: gate,
                  lock: lock,
                  onLeaveDemo: () {},
                  onRegister: () => registered++,
                  child: const Text('app'),
                ),
              ),
            ),
          ),
        );

    testWidgets('counts down and can be closed', (tester) async {
      await show(tester, const AccountGateOpen(daysLeft: 12));
      await tester.tap(find.text(t.gate.grace_register));
      expect(registered, 1);

      await tester.tap(find.byTooltip('Close'));
      await tester.pump();
      expect(
        find.text(t.gate.grace_banner(count: 12, Count: 12)),
        findsNothing,
      );
      expect(find.text('app'), findsOneWidget);
    });

    testWidgets('stays once the data is locked', (tester) async {
      await show(tester, const AccountGateOpen(daysLeft: 0));
      expect(find.text(t.gate.locked_banner), findsOneWidget);
      expect(find.byTooltip('Close'), findsNothing);
    });

    testWidgets('shows nothing with an account', (tester) async {
      await show(tester, const AccountGateOpen());
      expect(find.byType(FilledButton), findsNothing);
    });
  });

  group('connecting by itself', () {
    late LinkAccount server;
    late LinkDevice phone;

    setUp(() {
      server = LinkAccount();
      phone = LinkDevice(server, prefs);
    });
    tearDown(() => phone.close());

    LinkSyncCubit auto(LinkDevice device) {
      final cubit = LinkSyncCubit(
        linker: device.linker,
        userId: 'u1',
        onLinked: () {},
        automatic: true,
      );
      addTearDown(cubit.close);
      return cubit;
    }

    Future<LinkDevice> otherDevice() async {
      final device = LinkDevice(server, prefs);
      addTearDown(device.close);
      return device;
    }

    test('uploads what is on the device', () async {
      await phone.breeder('anna', birds: 2);
      final cubit = auto(phone);
      await cubit.load();

      expect(cubit.state, const LinkSyncState.done());
      expect(server.rows.rows(server.bestand!, 'birds'), hasLength(2));
      expect(phone.backups, 1);
    });

    test('loads the Bestand onto an empty device', () async {
      await phone.breeder('anna', birds: 2);
      await phone.linker.upload('u1');
      final tablet = await otherDevice();
      final cubit = auto(tablet);
      await cubit.load();

      expect(cubit.state, const LinkSyncState.done());
      expect(await tablet.ids('birds'), ['anna-0', 'anna-1']);
    });

    test('asks when both sides have records', () async {
      await phone.breeder('anna', birds: 2);
      await phone.linker.upload('u1');
      final tablet = await otherDevice();
      await tablet.breeder('tablet', birds: 1);
      final cubit = auto(tablet);
      await cubit.load();

      expect(cubit.state, isA<LinkSyncReady>());
      expect(await tablet.ids('birds'), ['tablet-0']);
    });

    test('asks which version counts after restoring an own backup', () async {
      await phone.breeder('anna', birds: 2);
      await phone.linker.upload('u1');
      await phone.linker.link.setLinkedUser(null);
      await phone.db.customStatement("UPDATE birds SET ringnumber = 'OLD' "
          "WHERE id = 'anna-0'");
      final cubit = auto(phone);
      await cubit.load();

      final plan = (cubit.state as LinkSyncReady).plan as LinkUpload;
      expect(plan.overwrites, isTrue);
      expect(
        server.rows.rows(server.bestand!, 'birds')['anna-0']?['ringnumber'],
        'DE-0',
      );

      await cubit.keepAccount();
      expect(cubit.state, const LinkSyncState.done());
      final bird = await phone.db
          .customSelect("SELECT ringnumber FROM birds WHERE id = 'anna-0'")
          .getSingle();
      expect(bird.read<String>('ringnumber'), 'DE-0');
    });

    testWidgets('offline, existing data stays reachable', (tester) async {
      hasData = true;
      account.emit(anna);
      final cubit = gate();
      final sync = _Failed(phone.linker);
      addTearDown(sync.close);
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: MultiBlocProvider(
              providers: [
                BlocProvider.value(value: cubit),
                BlocProvider<LinkSyncCubit>.value(value: sync),
              ],
              child: AutoLinkView(hasBackup: true, signOut: account.signOut),
            ),
          ),
        ),
      );
      await tester.tap(find.text(t.gate.later));

      expect(cubit.state, const AccountGateState.open());
    });
  });
}

class _Failed extends LinkSyncCubit {
  _Failed(SyncLinker linker)
      : super(linker: linker, userId: 'u1', onLinked: _nothing) {
    emit(const LinkSyncState.failed());
  }

  static void _nothing() {}
}
