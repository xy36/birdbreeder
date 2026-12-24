import 'package:birdbreeder/features/finances/price_booking/price_booking_question.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:flutter_test/flutter_test.dart';

/// Which question saving a bird's price raises (issue #254).
void main() {
  const categories = [
    FinanceCategory(
      id: 'vet',
      name: 'Tierarzt',
      color: '0',
      kind: FinanceCategoryKind.expense,
    ),
    FinanceCategory(
      id: 'buy',
      name: 'Kauf',
      color: '0',
      kind: FinanceCategoryKind.expense,
    ),
    FinanceCategory(
      id: 'sell',
      name: 'Verkauf',
      color: '0',
      kind: FinanceCategoryKind.income,
    ),
  ];
  const plain = Bird(id: 'b');
  final bought = plain.copyWith(boughtPrice: 40);
  final sold = plain.copyWith(saleStatus: SaleStatus.sold, finalPrice: 60);

  Finance booking(
    String category,
    double amount, {
    String id = 'f',
    String bird = 'b',
    DateTime? date,
    DateTime? created,
  }) =>
      Finance(
        id: id,
        categoryId: category,
        amount: amount,
        title: '',
        birdId: bird,
        date: date,
        created: created,
      );

  List<PriceBookingQuestion> ask(
    Bird? before,
    Bird after, [
    List<Finance> finances = const [],
  ]) =>
      priceBookingQuestions(
        before: before,
        after: after,
        finances: finances,
        categories: categories,
      );

  test('a new price asks to book it', () {
    final purchase = ask(null, bought).single as BookPrice;
    expect((purchase.deal, purchase.amount), (BirdDeal.purchase, 40));

    final sale = ask(plain, sold).single as BookPrice;
    expect((sale.deal, sale.amount), (BirdDeal.sale, 60));
  });

  test('buying and selling at once asks for both', () {
    expect(
      ask(null, sold.copyWith(boughtPrice: 40)).map((q) => q.deal),
      BirdDeal.values,
    );
  });

  test('no price, a price of 0 or an unchanged one asks nothing', () {
    expect(ask(null, plain), isEmpty);
    expect(ask(null, plain.copyWith(boughtPrice: 0)), isEmpty);
    expect(ask(bought, bought.copyWith(notes: 'x')), isEmpty);
    expect(ask(bought, plain, [booking('buy', 40)]), isEmpty);
  });

  test('a final price counts only once the bird is sold', () {
    final listed = sold.copyWith(saleStatus: SaleStatus.listed);
    expect(ask(plain, listed), isEmpty);
    expect(ask(listed, sold).single, isA<BookPrice>());
  });

  test('a changed price adjusts its booking', () {
    final question = ask(
      sold,
      sold.copyWith(finalPrice: 55),
      [booking('sell', 60)],
    ).single as AdjustBooking;
    expect((question.booking.id, question.amount), ('f', 55));
  });

  test('a changed price that was never booked asks again', () {
    expect(
      ask(bought, bought.copyWith(boughtPrice: 45)).single,
      isA<BookPrice>(),
    );
  });

  test('a price that is already booked asks nothing', () {
    expect(ask(plain, sold, [booking('sell', 60)]), isEmpty);
    expect(
      ask(
        bought,
        bought.copyWith(boughtPrice: 45),
        [booking('buy', 40), booking('buy', 45, id: 'g')],
      ),
      isEmpty,
    );
  });

  test('a sale taken back offers to delete its booking', () {
    final question =
        ask(sold, plain, [booking('sell', 60)]).single as DeleteBooking;
    expect(question.booking.id, 'f');
    expect(ask(sold, plain), isEmpty);
  });

  test('a price removed from a sold bird leaves the booking alone', () {
    expect(
      ask(sold, sold.copyWith(finalPrice: null), [booking('sell', 60)]),
      isEmpty,
    );
  });

  test('other bookings are never adjusted, only shown', () {
    final question = ask(plain, bought, [
      booking('vet', 15),
      booking('sell', 40, id: 'income'),
      booking('buy', 40, id: 'other bird', bird: 'x'),
    ]).single as BookPrice;
    expect(question.others.map((f) => f.id), ['f']);
  });

  test('of several equal bookings the one closest to the deal is meant', () {
    final before = bought.copyWith(boughtAt: DateTime(2026, 5));
    final question = ask(before, before.copyWith(boughtPrice: 45), [
      booking('vet', 40, id: 'far', date: DateTime(2026, 9)),
      booking('buy', 40, id: 'near', date: DateTime(2026, 5, 2)),
    ]).single as AdjustBooking;
    expect(question.booking.id, 'near');
  });

  group('the suggested category', () {
    FinanceCategory? suggest(List<Finance> finances) => suggestedCategory(
          FinanceCategoryKind.expense,
          finances: finances,
          categories: categories,
        );

    test('is the one booked in last', () {
      final finances = [
        booking('buy', 1, created: DateTime(2026, 2)),
        booking('vet', 1, created: DateTime(2026)),
        booking('sell', 1, created: DateTime(2026, 3)),
      ];
      expect(suggest(finances)?.id, 'buy');
    });

    test('is the first one without bookings', () {
      expect(suggest(const [])?.id, 'vet');
    });
  });
}
