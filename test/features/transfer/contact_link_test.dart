import 'package:birdbreeder/features/bird_passport/presentation/passport_export_sheet.dart';
import 'package:birdbreeder/features/transfer/contact_account_widgets.dart';
import 'package:birdbreeder/features/transfer/contact_link_cubit.dart';
import 'package:birdbreeder/features/transfer/my_transfers_page.dart';
import 'package:birdbreeder/features/transfer/transfers_cubit.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:birdbreeder/services/snackbar_service.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../export/seeded_resources.dart';
import '../../services/transfer/fake_transfer_service.dart';

void main() {
  late FakeTransferService service;

  final ben = Contact.create().copyWith(
    id: 'c-ben',
    firstName: 'Ben',
    lastName: 'Berg',
  );

  setUp(() {
    service = FakeTransferService();
    registerSeededResources(exportTestResources(contacts: [ben]));
    s1.registerSingleton(SnackbarService());
  });
  tearDown(s1.reset);

  group('contact link cubit', () {
    late ContactLinkCubit cubit;
    late List<ContactLinkEvent> events;

    setUp(() {
      cubit = ContactLinkCubit(service, 'c-ben');
      events = [];
      cubit.presentation.listen(events.add);
    });
    tearDown(() => cubit.close());

    test('loads whether the contact is linked', () async {
      service.links.add('c-ben');

      await cubit.load();

      expect(cubit.state.linked, isTrue);
    });

    test('links by code and passes on what the account shares', () async {
      await cubit.link('klmnp-qrstv');
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state.linked, isTrue);
      expect(service.calls, ['link c-ben klmnp-qrstv']);
      expect(
        events.single,
        const ContactLinkEvent.linked(name: 'Ben', breederNumber: 'B-7'),
      );
    });

    test('reports an own code and stays unlinked', () async {
      service.failWith = TransferError.ownTransfer;

      await cubit.link('KLMNPQRSTV');
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state.linked, isNull);
      expect(
        events.single,
        const ContactLinkEvent.failed(TransferError.ownTransfer),
      );
    });

    test('unlinks', () async {
      service.links.add('c-ben');
      await cubit.load();

      await cubit.unlink();

      expect(cubit.state.linked, isFalse);
      expect(service.links, isEmpty);
    });
  });

  test('the contact code is fetched with the own profile', () async {
    final cubit =
        ContactCodeCubit(service, (name: 'Anna', breederNumber: null));
    addTearDown(cubit.close);

    await cubit.load();

    expect(cubit.state.code, 'KLMNPQRSTV');
    expect(service.calls, ['code Anna']);
  });

  Widget app(Widget child) => TranslationProvider(
        child: BlocProvider.value(
          value: s1<BirdBreederCubit>(),
          child: MaterialApp(home: Scaffold(body: child)),
        ),
      );

  testWidgets('a contact is linked by entering a code', (tester) async {
    final filled = <String>[];
    await tester.pumpWidget(
      app(
        BlocProvider(
          create: (_) => ContactLinkCubit(service, 'c-ben')..load(),
          child: ContactAccountCard(
            onLinked: (name, number) async => filled.add(name),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(t.contacts.account.not_linked), findsOneWidget);

    await tester.tap(find.text(t.contacts.account.link));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'KLMNP-QRSTV');
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text(t.contacts.account.link),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(t.contacts.account.linked), findsOneWidget);
    expect(filled, ['Ben']);
  });

  testWidgets('the hand-over sheet offers linked contacts as recipient',
      (tester) async {
    PassportExportChoice? choice;
    await tester.pumpWidget(
      app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async => choice = await showPassportExportSheet(
              context,
              Bird.create().copyWith(id: 'b1', soldToId: 'c-ben'),
              linkAvailable: true,
              linkedContacts: [ben],
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text(t.passport.sheet.recipient), findsNothing);

    await tester.tap(find.text(t.passport.sheet.delivery_link));
    await tester.pumpAndSettle();

    expect(find.text('Ben Berg'), findsOneWidget);
    expect(find.text(t.passport.sheet.direct_hint), findsOneWidget);
    await tester.tap(find.text(t.passport.sheet.action_direct));
    await tester.pumpAndSettle();
    expect(choice?.toContactId, 'c-ben');
  });

  testWidgets('transfers sent to this account wait under received',
      (tester) async {
    service.incomingTransfers = [
      testTransfer(status: TransferStatus.open, fromName: 'Anna'),
    ];
    await tester.pumpWidget(
      app(
        BlocProvider(
          create: (_) => TransfersCubit(service)..load(),
          child: const MyTransfersView(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(t.transfer.list.tab_received_new(Count: 1)));
    await tester.pumpAndSettle();

    expect(
      find.textContaining(t.transfer.list.from(Name: 'Anna')),
      findsOneWidget,
    );
    expect(find.text(t.transfer.list.accept), findsOneWidget);
  });
}
