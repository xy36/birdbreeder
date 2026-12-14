import 'dart:async';

import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/transfer/accept_transfer_page.dart';
import 'package:birdbreeder/features/transfer/transfer_link_listener.dart';
import 'package:birdbreeder/features/transfer/transfers_cubit.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/snackbar_service.dart';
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

  Future<void> pumpView(
    WidgetTester tester, {
    String? code,
    bool signedIn = true,
    bool canScan = false,
  }) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: BlocProvider(
            create: (_) => TransfersCubit(service),
            child: AcceptTransferView(
              code: code,
              profile: () => null,
              signedIn: signedIn,
              canScan: canScan,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  group('accept page opened from a link', () {
    testWidgets('fills in the code but waits for the buyer', (tester) async {
      await pumpView(tester, code: 'ABCDEFGHJK');

      expect(find.text('ABCDE-FGHJK'), findsOneWidget);
      expect(service.calls, isEmpty);

      await tester.tap(find.text(t.transfer.accept.action));
      await tester.pump();
      expect(service.calls.first, 'accept ABCDEFGHJK null');
    });

    testWidgets('asks to sign in first', (tester) async {
      await pumpView(tester, code: 'ABCDEFGHJK', signedIn: false);

      expect(find.text(t.transfer.accept.sign_in_hint), findsOneWidget);
      final accept = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, t.transfer.accept.action),
      );
      expect(accept.onPressed, isNull);
    });

    testWidgets('offers the scanner only where there is one', (tester) async {
      await pumpView(tester);
      expect(find.text(t.transfer.accept.scan), findsNothing);

      await pumpView(tester, canScan: true);
      expect(find.text(t.transfer.accept.scan), findsOneWidget);
    });
  });

  group('link listener', () {
    testWidgets('without a server it explains the file download', (
      tester,
    ) async {
      final codes = StreamController<String>();
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            scaffoldMessengerKey: s1<SnackbarService>().messengerKey,
            home: Scaffold(
              body: TransferLinkListener(
                appRouter: AppRouter(),
                codes: codes.stream,
                canAccept: false,
                child: const SizedBox(),
              ),
            ),
          ),
        ),
      );

      codes.add('ABCDEFGHJK');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text(t.transfer.link.no_account), findsOneWidget);
      await codes.close();
    });

    testWidgets('stops listening when it leaves the tree', (tester) async {
      final codes = StreamController<String>.broadcast();
      await tester.pumpWidget(
        TransferLinkListener(
          appRouter: AppRouter(),
          codes: codes.stream,
          canAccept: false,
          child: const SizedBox(),
        ),
      );
      expect(codes.hasListener, isTrue);

      await tester.pumpWidget(const SizedBox());
      expect(codes.hasListener, isFalse);
      await codes.close();
    });
  });
}
