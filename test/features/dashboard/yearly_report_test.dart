import 'package:birdbreeder/features/dashboard/domain/yearly_report.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair_status.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:flutter_test/flutter_test.dart';

BirdBreederResources _resources({
  List<Bird> birds = const [],
  List<Brood> broods = const [],
  List<Egg> eggs = const [],
  List<Finance> finances = const [],
  List<Contact> contacts = const [],
}) =>
    BirdBreederResources(
      birds: birds,
      birdImages: const [],
      breedingPairs: [
        BreedingPair(
          id: 'p1',
          start: null,
          end: null,
          fatherId: 'm',
          motherId: 'f',
          cageId: null,
          status: BreedingPairStatus.active,
          notes: null,
        ),
      ],
      broods: broods,
      eggs: eggs,
      cages: const [],
      colors: const [],
      contacts: contacts,
      species: const [],
      financesCategories: const [
        FinanceCategory(
          id: 'in',
          name: 'Verkauf',
          color: '#00ff00',
          kind: FinanceCategoryKind.income,
        ),
        FinanceCategory(
          id: 'out',
          name: 'Futter',
          color: '#ff0000',
          kind: FinanceCategoryKind.expense,
        ),
      ],
      finances: finances,
    );

Brood _brood(String id, DateTime start) => Brood(
      id: id,
      start: start,
      end: null,
      notes: null,
      cage: null,
      breedingPair: 'p1',
    );

Finance _booking(String category, double amount, DateTime date) => Finance(
      id: '$category-$date',
      categoryId: category,
      amount: amount,
      title: 'x',
      date: date,
    );

void main() {
  final now = DateTime(2026, 6, 15);

  test('an empty stock has no years', () {
    expect(YearlyReport.from(_resources(), now: now).isEmpty, isTrue);
  });

  test('years run without gaps from the first record to today', () {
    final report = YearlyReport.from(
      _resources(
        finances: [_booking('out', 10, DateTime(2022, 3))],
      ),
      now: now,
    );
    expect(report.years, [2022, 2023, 2024, 2025, 2026]);
    expect(report.money(2023), (year: 2023, income: 0.0, expense: 0.0));
  });

  test('breeding is tallied per season', () {
    final report = YearlyReport.from(
      _resources(
        broods: [
          _brood('b1', DateTime(2025, 4)),
          _brood('b2', DateTime(2026, 4)),
        ],
        eggs: [
          Egg(
            id: 'e1',
            broodId: 'b1',
            number: 1,
            laidAt: DateTime(2025, 4),
            hatchedAt: DateTime(2025, 4, 20),
            fledgedAt: DateTime(2025, 5, 20),
          ),
          Egg(
            id: 'e2',
            broodId: 'b1',
            number: 2,
            laidAt: DateTime(2025, 4),
            unfertilizedAt: DateTime(2025, 4, 8),
          ),
          Egg(
            id: 'e3',
            broodId: 'b2',
            number: 1,
            laidAt: DateTime(2026, 4),
          ),
        ],
      ),
      now: now,
    );
    final season = report.breeding(2025);
    expect(season.clutches, 1);
    expect(season.laid, 2);
    expect(season.fledged, 1);
    expect(season.fertilityRate, 0.5);
    expect(report.breeding(2026).laid, 1);
  });

  test('stock counts arrivals, departures and the year-end stock', () {
    final report = YearlyReport.from(
      _resources(
        contacts: [
          Contact.create().copyWith(id: 'me', isAppUser: true),
          Contact.create().copyWith(id: 'friend'),
        ],
        birds: [
          Bird(id: 'bred', hatchedAt: DateTime(2024, 5)),
          Bird(
            id: 'bought',
            boughtAt: DateTime(2024, 2),
            hatchedAt: DateTime(2023, 5),
            ownerId: 'me',
          ),
          Bird(
            id: 'sold',
            hatchedAt: DateTime(2024, 6),
            soldAt: DateTime(2025, 3),
            saleStatus: SaleStatus.sold,
            ownerId: 'friend',
          ),
          Bird(
            id: 'died',
            hatchedAt: DateTime(2024, 6),
            diedAt: DateTime(2025, 9),
          ),
          const Bird(id: 'kept by friend', ownerId: 'friend'),
          Bird(id: 'ancestor', isExternal: true, hatchedAt: DateTime(2010)),
        ],
      ),
      now: now,
    );
    expect(report.years.first, 2024);
    expect(
      report.stock(2024),
      (year: 2024, bred: 3, bought: 1, sold: 0, died: 0, stockAtEnd: 4),
    );
    expect(
      report.stock(2025),
      (year: 2025, bred: 0, bought: 0, sold: 1, died: 1, stockAtEnd: 2),
    );
    expect(report.stock(2026).stockAtEnd, 2);
  });

  test('finances are summed by kind and the year of their date', () {
    final report = YearlyReport.from(
      _resources(
        finances: [
          _booking('in', 120, DateTime(2025, 2)),
          _booking('in', 30, DateTime(2025, 11)),
          _booking('out', 50, DateTime(2025, 7)),
          _booking('missing', 999, DateTime(2025, 7)),
        ],
      ),
      now: now,
    );
    expect(report.money(2025), (year: 2025, income: 150.0, expense: 50.0));
  });
}
