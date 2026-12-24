import 'package:birdbreeder/features/breedings/stats/domain/breeding_stats.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';

/// How the stock changed in one year.
///
/// The last count is the birds kept on 31 December, or today for the
/// running year.
typedef StockYear = ({
  int year,
  int bred,
  int bought,
  int sold,
  int died,
  int stockAtEnd,
});

/// Income and expenses booked in one year.
typedef MoneyYear = ({int year, double income, double expense});

/// The breeding results, stock changes and finances of every year, side by
/// side.
///
/// The years run without gaps from the first one with any record up to the
/// running year, so a quiet year shows as zero instead of vanishing.
class YearlyReport {
  const YearlyReport._({
    required this.years,
    required BreedingStats breeding,
    required List<_StockSpan> stock,
    required Map<int, MoneyYear> money,
    required DateTime now,
  })  : _breeding = breeding,
        _stock = stock,
        _money = money,
        _now = now;

  /// Evaluates [resources] as of [now].
  factory YearlyReport.from(
    BirdBreederResources resources, {
    required DateTime now,
  }) {
    final breeding = BreedingStats.from(resources);
    final appUserId = resources.contacts
        .where((c) => c.isAppUser)
        .map((c) => c.id)
        .firstOrNull;
    final stock = [
      for (final bird in resources.birds)
        if (_isOwn(bird, appUserId)) _StockSpan.of(bird),
    ];
    final money = _moneyByYear(resources);
    final firstYears = [
      ...breeding.years,
      ...money.keys,
      for (final span in stock) ...?span.years,
    ];
    final years = firstYears.isEmpty
        ? const <int>[]
        : [
            for (var y = firstYears.reduce((a, b) => a < b ? a : b);
                y <= now.year;
                y++)
              y,
          ];
    return YearlyReport._(
      years: years,
      breeding: breeding,
      stock: stock,
      money: money,
      now: now,
    );
  }

  /// Every year from the first record to the running one, oldest first.
  final List<int> years;

  final BreedingStats _breeding;
  final List<_StockSpan> _stock;
  final Map<int, MoneyYear> _money;
  final DateTime _now;

  /// Whether nothing at all is recorded.
  bool get isEmpty => years.isEmpty;

  /// Clutches, eggs, young and rates of [year].
  BreedingTally breeding(int year) => _breeding.total(year: year);

  /// Birds that came, went and stayed in [year].
  StockYear stock(int year) {
    final end = year == _now.year ? _now : DateTime(year + 1);
    var bred = 0;
    var bought = 0;
    var sold = 0;
    var died = 0;
    var stockAtEnd = 0;
    for (final span in _stock) {
      if (span.entered?.year == year) {
        span.wasBought ? bought++ : bred++;
      }
      if (span.left?.year == year) {
        span.died ? died++ : sold++;
      }
      if (span.isKeptAt(end)) stockAtEnd++;
    }
    return (
      year: year,
      bred: bred,
      bought: bought,
      sold: sold,
      died: died,
      stockAtEnd: stockAtEnd,
    );
  }

  /// Income and expenses booked in [year].
  MoneyYear money(int year) =>
      _money[year] ?? (year: year, income: 0, expense: 0);

  /// Birds that count as the user's own: not an ancestor from a passport,
  /// and not kept by someone else unless the user sold it to them.
  static bool _isOwn(Bird bird, String? appUserId) {
    if (bird.isExternal) return false;
    final owner = bird.ownerId;
    return owner == null ||
        owner == appUserId ||
        bird.soldAt != null ||
        bird.saleStatus == SaleStatus.sold;
  }

  /// Sums bookings by the year of their date, falling back to when they
  /// were entered. Bookings without a category are left out, as in the
  /// finance overview.
  static Map<int, MoneyYear> _moneyByYear(BirdBreederResources resources) {
    final kinds = {
      for (final category in resources.financesCategories)
        category.id: category.kind,
    };
    final byYear = <int, MoneyYear>{};
    for (final finance in resources.finances) {
      final year = (finance.date ?? finance.created)?.toLocal().year;
      final kind = kinds[finance.categoryId];
      if (year == null || kind == null) continue;
      final sum = byYear[year] ?? (year: year, income: 0.0, expense: 0.0);
      byYear[year] = switch (kind) {
        FinanceCategoryKind.income => (
            year: year,
            income: sum.income + finance.amount,
            expense: sum.expense
          ),
        FinanceCategoryKind.expense => (
            year: year,
            income: sum.income,
            expense: sum.expense + finance.amount
          ),
      };
    }
    return byYear;
  }
}

/// When one bird joined and left the stock, and how.
class _StockSpan {
  const _StockSpan({
    required this.entered,
    required this.left,
    required this.wasBought,
    required this.died,
    this.leftUndated = false,
  });

  /// Reads the dates of [bird]. A bought bird joins on its purchase, a bred
  /// one on hatching or birth, and either falls back to when it was entered.
  /// It leaves on its sale or death, whichever came first. A sale without a
  /// date belongs to no year; such a bird counts as gone all along.
  factory _StockSpan.of(Bird bird) {
    final bought = bird.boughtAt;
    final entered = bought ?? bird.hatchedAt ?? bird.bornAt ?? bird.created;
    final soldAt = bird.soldAt;
    final diedAt = bird.diedAt;
    final died = diedAt != null && (soldAt == null || diedAt.isBefore(soldAt));
    return _StockSpan(
      entered: entered?.toLocal(),
      left: (died ? diedAt : soldAt)?.toLocal(),
      wasBought: bought != null,
      died: died,
      leftUndated: bird.saleStatus == SaleStatus.sold &&
          soldAt == null &&
          diedAt == null,
    );
  }

  final DateTime? entered;
  final DateTime? left;
  final bool wasBought;
  final bool died;

  /// Whether the bird was sold at an unknown time.
  final bool leftUndated;

  /// The years this bird's records begin in, for the range of the report.
  List<int>? get years => [
        if (entered case final e?) e.year,
        if (left case final l?) l.year,
      ];

  /// Whether the bird was in the stock just before [moment]. A bird with no
  /// date of arrival counts as always having been there.
  bool isKeptAt(DateTime moment) {
    if (leftUndated) return false;
    final entered = this.entered;
    final left = this.left;
    if (entered != null && !entered.isBefore(moment)) return false;
    return left == null || !left.isBefore(moment);
  }
}
