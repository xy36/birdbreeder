import 'package:birdbreeder/features/account/widgets/price_booking_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit_event.dart';
import 'package:birdbreeder/features/finances/price_booking/price_booking_dialog.dart';
import 'package:birdbreeder/features/finances/price_booking/price_booking_prompt.dart';
import 'package:birdbreeder/features/finances/price_booking/price_booking_question.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/services/authentication/i_authentication_service.dart';
import 'package:birdbreeder/services/authentication/local_authentication_service.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/cubits/currency_cubit/currency_cubit.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../fixtures/test_repositories.dart';

/// Saving a bird, answering the question and what ends up in the finances.
void main() {
  final tr = t.finances.price_booking;
  late local_db.AppDatabase db;
  late BirdBreederCubit cubit;
  late PriceBookingPrompt prompt;

  Future<void> prepare({bool categories = true}) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    s1
      ..registerSingleton<SharedPreferences>(prefs)
      ..registerSingleton<IAuthenticationService>(LocalAuthenticationService());
    prompt = PriceBookingPrompt(prefs);
    db = local_db.AppDatabase.forTesting(NativeDatabase.memory());
    final repositories = TestRepositories(db);
    cubit = BirdBreederCubit(
      repositories.pairs,
      repositories.birds,
      repositories.contacts,
      repositories.colors,
      repositories.cages,
      repositories.species,
      repositories.broods,
      repositories.eggs,
      repositories.finances,
      repositories.financeCategories,
      repositories.images,
      repositories.health,
    );
    s1.registerSingleton<BirdBreederCubit>(cubit);
    if (categories) {
      await repositories.financeCategories
          .create(FinanceCategory.expense(name: 'Ankauf', color: 'ff000000'));
      await repositories.financeCategories
          .create(FinanceCategory.income(name: 'Verkauf', color: 'ff000000'));
    }
    await cubit.initialLoad();
  }

  tearDown(s1.reset);

  /// Saves [change] of [bird], or of a new bird, and returns the questions.
  Future<List<PriceBookingQuestion>> save(
    WidgetTester tester,
    Bird Function(Bird) change, {
    Bird? bird,
  }) async =>
      (await tester.runAsync(() async {
        final form = BirdCubit(cubit, initialBird: bird);
        final event = form.presentation.first;
        await form.changeBird(change(form.state.bird));
        await form.save();
        final saved = await event as BirdCubitEventSaved;
        await form.close();
        return saved.questions;
      }))!;

  Future<void> ask(
    WidgetTester tester,
    List<PriceBookingQuestion> questions, {
    Widget? body,
  }) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MultiBlocProvider(
          providers: [
            BlocProvider.value(value: cubit),
            BlocProvider(create: (_) => CurrencyCubit()),
          ],
          child: MaterialApp(
            home: Scaffold(
              body: body ??
                  Builder(
                    builder: (context) => TextButton(
                      onPressed: () => askAboutPriceBookings(
                        context,
                        questions,
                      ),
                      child: const Text('ask'),
                    ),
                  ),
            ),
          ),
        ),
      ),
    );
    if (body != null) return;
    await tester.tap(find.text('ask'));
    await tester.pumpAndSettle();
  }

  Future<void> answer(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();
  }

  Future<void> finish(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() async {
      await cubit.close();
      await db.close();
    });
  }

  List<Finance> finances() => cubit.state.birdBreederResources.finances;

  testWidgets('a sale is booked, adjusted and deleted, never twice',
      (tester) async {
    await tester.runAsync(prepare);
    final day = DateTime(2026, 5, 3);
    await ask(
      tester,
      await save(
        tester,
        (b) => b.copyWith(
          ringNumber: 'DE-7',
          saleStatus: SaleStatus.sold,
          soldAt: day,
          finalPrice: 60,
        ),
      ),
    );
    expect(find.text(tr.book_income), findsOneWidget);
    expect(find.text('Verkauf'), findsOneWidget);
    await answer(tester, tr.book);

    var booking = finances().single;
    expect(booking.amount, 60);
    expect(booking.title, t.passport.export.income_title(Ring: 'DE-7'));
    expect(booking.birdId, cubit.birds.single.id);
    expect(booking.date, day);

    expect(
      await save(
        tester,
        (b) => b.copyWith(notes: 'x'),
        bird: cubit.birds.single,
      ),
      isEmpty,
    );

    await ask(
      tester,
      await save(
        tester,
        (b) => b.copyWith(finalPrice: 55),
        bird: cubit.birds.single,
      ),
    );
    await answer(tester, tr.adjust);
    booking = finances().single;
    expect(booking.amount, 55);

    await ask(
      tester,
      await save(
        tester,
        (b) => b.copyWith(
          saleStatus: SaleStatus.notForSale,
          soldAt: null,
          finalPrice: null,
        ),
        bird: cubit.birds.single,
      ),
    );
    await answer(tester, tr.delete);
    expect(finances(), isEmpty);
    await finish(tester);
  });

  testWidgets('declining keeps the bird and asks again for a new price',
      (tester) async {
    await tester.runAsync(prepare);
    await ask(tester, await save(tester, (b) => b.copyWith(boughtPrice: 40)));
    expect(find.text(tr.book_expense), findsOneWidget);
    await answer(tester, tr.skip);

    expect(finances(), isEmpty);
    expect(cubit.birds.single.boughtPrice, 40);
    final again = await save(
      tester,
      (b) => b.copyWith(boughtPrice: 45),
      bird: cubit.birds.single,
    );
    expect(again.single, isA<BookPrice>());
    await finish(tester);
  });

  testWidgets('no longer asks once switched off, until switched on again',
      (tester) async {
    await tester.runAsync(prepare);
    final questions = await save(tester, (b) => b.copyWith(boughtPrice: 40));
    await ask(tester, questions);
    await tester.tap(find.text(tr.stop_asking));
    await tester.pump();
    await answer(tester, tr.skip);
    expect(prompt.enabled, isFalse);

    await ask(tester, questions);
    expect(find.byType(AlertDialog), findsNothing);

    await ask(tester, const [], body: const PriceBookingSection());
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(prompt.enabled, isTrue);
    await finish(tester);
  });

  testWidgets('without a category there is nothing to book in yet',
      (tester) async {
    await tester.runAsync(() => prepare(categories: false));
    await ask(tester, await save(tester, (b) => b.copyWith(boughtPrice: 40)));

    final book = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, tr.book),
    );
    expect(book.onPressed, isNull);
    await finish(tester);
  });
}
