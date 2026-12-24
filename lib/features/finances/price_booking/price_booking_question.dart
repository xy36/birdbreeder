import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';

/// Which of a bird's prices a question is about.
enum BirdDeal {
  /// The bird was bought; its price is an expense.
  purchase(FinanceCategoryKind.expense),

  /// The bird was sold; its price is an income.
  sale(FinanceCategoryKind.income);

  const BirdDeal(this.kind);

  /// The kind of category this deal is booked in.
  final FinanceCategoryKind kind;

  /// What [bird] cost or brought in, or `null` without a price.
  ///
  /// The final price counts only while the bird is sold.
  double? priceOf(Bird bird) {
    final price = switch (this) {
      purchase => bird.boughtPrice,
      sale => bird.saleStatus == SaleStatus.sold ? bird.finalPrice : null,
    };
    return price == null || price <= 0 ? null : price;
  }

  /// The day of the deal, if the bird has one.
  DateTime? dateOf(Bird bird) => switch (this) {
        purchase => bird.boughtAt,
        sale => bird.soldAt,
      };
}

/// What to ask after a bird was saved, so its prices reach the finances.
///
/// The app never books on its own (B-36).
sealed class PriceBookingQuestion {
  const PriceBookingQuestion({required this.deal, required this.bird});

  /// The deal in question.
  final BirdDeal deal;

  /// The bird as it was saved.
  final Bird bird;
}

/// Whether to book a new price.
final class BookPrice extends PriceBookingQuestion {
  /// Creates the question for [amount].
  const BookPrice({
    required super.deal,
    required super.bird,
    required this.amount,
    this.others = const [],
  });

  /// The price to book.
  final double amount;

  /// Bookings of the same kind the bird already has, with other amounts.
  ///
  /// One of them may be this price after all, changed by hand; the user can
  /// tell, the app cannot.
  final List<Finance> others;
}

/// Whether to bring a booking in line with a changed price.
final class AdjustBooking extends PriceBookingQuestion {
  /// Creates the question for [booking] and the new [amount].
  const AdjustBooking({
    required super.deal,
    required super.bird,
    required this.booking,
    required this.amount,
  });

  /// The booking of the old price.
  final Finance booking;

  /// The new price.
  final double amount;
}

/// Whether to delete the booking of a sale that was taken back.
final class DeleteBooking extends PriceBookingQuestion {
  /// Creates the question for [booking].
  const DeleteBooking({
    required super.deal,
    required super.bird,
    required this.booking,
  });

  /// The booking of the former sale.
  final Finance booking;
}

/// The questions that saving a bird raises: [before] is the bird as it was,
/// `null` for a new one, and [after] as it was saved.
///
/// A booking belongs to a deal when it is linked to the bird, its category
/// has the deal's kind and it has the deal's price. That also recognises
/// bookings from a hand-over, and other bookings of the bird, such as for
/// the vet, stay untouched.
List<PriceBookingQuestion> priceBookingQuestions({
  required Bird? before,
  required Bird after,
  required List<Finance> finances,
  required List<FinanceCategory> categories,
}) =>
    [
      for (final deal in BirdDeal.values)
        if (_questionFor(
          deal,
          before,
          after,
          _bookings(deal, after.id, finances, categories),
        )
            case final question?)
          question,
    ];

PriceBookingQuestion? _questionFor(
  BirdDeal deal,
  Bird? before,
  Bird after,
  List<Finance> bookings,
) {
  final oldPrice = before == null ? null : deal.priceOf(before);
  final price = deal.priceOf(after);
  if (_same(price, oldPrice)) return null;
  final booked = _booked(bookings, oldPrice, deal.dateOf(before ?? after));

  if (price == null) {
    final takenBack =
        deal == BirdDeal.sale && after.saleStatus != SaleStatus.sold;
    return takenBack && booked != null
        ? DeleteBooking(deal: deal, bird: after, booking: booked)
        : null;
  }
  if (_booked(bookings, price, null) != null) return null;
  return booked == null
      ? BookPrice(deal: deal, bird: after, amount: price, others: bookings)
      : AdjustBooking(
          deal: deal,
          bird: after,
          booking: booked,
          amount: price,
        );
}

List<Finance> _bookings(
  BirdDeal deal,
  String birdId,
  List<Finance> finances,
  List<FinanceCategory> categories,
) {
  final ids = {
    for (final category in categories)
      if (category.kind == deal.kind) category.id,
  };
  return [
    for (final finance in finances)
      if (finance.birdId == birdId && ids.contains(finance.categoryId)) finance,
  ];
}

/// The booking of [price], the one closest to [date] if there are several.
Finance? _booked(List<Finance> bookings, double? price, DateTime? date) {
  if (price == null) return null;
  int distance(Finance finance) => finance.date == null || date == null
      ? 0
      : finance.date!.difference(date).inMinutes.abs();
  final matches = [
    for (final booking in bookings)
      if (_same(booking.amount, price)) booking,
  ]..sort((a, b) => distance(a).compareTo(distance(b)));
  return matches.firstOrNull;
}

/// Whether two amounts are the same to the cent.
bool _same(double? a, double? b) =>
    a == null || b == null ? a == b : (a - b).abs() < 0.005;

/// The category to suggest for a booking of [kind]: the one used last, else
/// the first there is.
FinanceCategory? suggestedCategory(
  FinanceCategoryKind kind, {
  required List<Finance> finances,
  required List<FinanceCategory> categories,
}) {
  final candidates = {
    for (final category in categories)
      if (category.kind == kind) category.id: category,
  };
  Finance? latest;
  for (final finance in finances) {
    if (!candidates.containsKey(finance.categoryId)) continue;
    final created = finance.created ?? DateTime(0);
    if (latest == null || created.isAfter(latest.created ?? DateTime(0))) {
      latest = finance;
    }
  }
  return candidates[latest?.categoryId] ?? candidates.values.firstOrNull;
}
