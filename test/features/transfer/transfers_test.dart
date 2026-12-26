import 'package:birdbreeder/features/transfer/accept_transfer_page.dart';
import 'package:birdbreeder/features/transfer/my_transfers_page.dart';
import 'package:birdbreeder/features/transfer/transfers_cubit.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:birdbreeder/services/snackbar_service.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../services/transfer/fake_transfer_service.dart';

void main() {
  late FakeTransferService service;

  setUp(() {
    service = FakeTransferService();
    s1.registerSingleton(SnackbarService());
  });
  tearDown(s1.reset);

  group('transfers cubit', () {
    late TransfersCubit cubit;
    late List<TransfersEvent> events;

    setUp(() {
      cubit = TransfersCubit(service);
      events = [];
      cubit.presentation.listen(events.add);
    });
    tearDown(() => cubit.close());

    test('loads both lists', () async {
      service
        ..outgoingTransfers = [testTransfer(status: TransferStatus.open)]
        ..receivedTransfers = [testTransfer(id: 't2')];

      await cubit.load();

      expect(cubit.state.outgoing.single.id, 't1');
      expect(cubit.state.received.single.id, 't2');
      expect(cubit.state.loading, isFalse);
    });

    test('accepting downloads the package for the import', () async {
      await cubit
          .accept('ABCDEFGHJK', profile: (name: 'Karl', breederNumber: null));
      await Future<void>.delayed(Duration.zero);

      expect(service.calls, ['accept ABCDEFGHJK Karl', 'download t1']);
      expect(events.single, isA<TransfersOpenImport>());
    });

    test('a wrong code reports why and opens nothing', () async {
      service.failWith = TransferError.unknownCode;

      await cubit.accept('ABCDEFGHJK');
      await Future<void>.delayed(Duration.zero);

      expect(events, [const TransfersEvent.failed(TransferError.unknownCode)]);
      expect(cubit.state.busy, isFalse);
    });

    test('revoking removes the transfer from the list', () async {
      service.outgoingTransfers = [testTransfer(status: TransferStatus.open)];
      await cubit.load();

      await cubit.revoke('t1');

      expect(cubit.state.outgoing, isEmpty);
      expect(service.calls.last, 'revoke t1');
    });
  });

  Future<void> pump(WidgetTester tester, Widget child) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: BlocProvider(
            create: (_) => TransfersCubit(service),
            child: child,
          ),
        ),
      ),
    );
    await tester.pump();
  }

  group('accept page', () {
    test('normalizes what the buyer types', () {
      expect(normalizeTransferCode(' abcde-fghjk '), 'ABCDEFGHJK');
    });

    testWidgets('refuses a code of the wrong shape', (tester) async {
      await pump(
        tester,
        AcceptTransferView(
          profile: () => null,
          signedIn: true,
          canScan: false,
        ),
      );

      await tester.enterText(find.byType(TextFormField), 'ABC');
      await tester.tap(find.text(t.transfer.accept.action));
      await tester.pump();

      expect(find.text(t.transfer.accept.code_invalid), findsOneWidget);
      expect(service.calls, isEmpty);
    });

    testWidgets('accepts a typed code', (tester) async {
      await pump(
        tester,
        AcceptTransferView(
          profile: () => null,
          signedIn: true,
          canScan: false,
        ),
      );

      await tester.enterText(find.byType(TextFormField), 'abcde-fghjk');
      await tester.tap(find.text(t.transfer.accept.action));
      await tester.pumpAndSettle();

      expect(service.calls.first, startsWith('accept ABCDEFGHJK'));
    });

    testWidgets('shares the name only if the buyer turns it on',
        (tester) async {
      await pump(
        tester,
        AcceptTransferView(
          profile: () => (name: 'Test Buyer', breederNumber: null),
          signedIn: true,
          canScan: false,
        ),
      );
      await tester.enterText(find.byType(TextFormField), 'abcde-fghjk');
      await tester.tap(find.text(t.transfer.accept.action));
      await tester.pumpAndSettle();
      expect(service.calls.join(), isNot(contains('Test Buyer')));

      service.calls.clear();
      await tester.tap(find.byType(SwitchListTile));
      await tester.pump();
      await tester.tap(find.text(t.transfer.accept.action));
      await tester.pumpAndSettle();
      expect(service.calls.join(), contains('Test Buyer'));
    });
  });

  group('my transfers page', () {
    testWidgets('shows open transfers with their code action', (tester) async {
      service.outgoingTransfers = [testTransfer(status: TransferStatus.open)];
      await pump(tester, const MyTransfersView());
      await tester.runAsync(
        () => tester
            .element(find.byType(MyTransfersView))
            .read<TransfersCubit>()
            .load(),
      );
      await tester.pumpAndSettle();

      expect(find.text('DE 1'), findsOneWidget);
      expect(find.byTooltip(t.transfer.list.show_code), findsOneWidget);
      expect(find.byTooltip(t.transfer.list.revoke), findsOneWidget);
    });
  });
}
