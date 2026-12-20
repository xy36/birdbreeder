import 'package:birdbreeder/features/finances/widgets/finance_overview_panel.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../export/seeded_resources.dart';

const _food = FinanceCategory(
  id: 'food',
  name: 'Futter',
  color: 'ffff0000',
  kind: FinanceCategoryKind.expense,
);
const _vet = FinanceCategory(
  id: 'vet',
  name: 'Tierarzt',
  color: 'ffff0000',
  kind: FinanceCategoryKind.expense,
);
const _sale = FinanceCategory(
  id: 'sale',
  name: 'Verkauf',
  color: 'ff00ff00',
  kind: FinanceCategoryKind.income,
);

Finance _booking(String id, String categoryId, double amount) =>
    Finance(id: id, categoryId: categoryId, amount: amount, title: id);

void main() {
  final finances = [
    _booking('a', 'food', 10),
    _booking('b', 'vet', 40),
    _booking('c', 'food', 12.5),
    _booking('d', 'sale', 30),
    _booking('e', 'gone', 99),
  ];

  setUpAll(
    () => registerSeededResources(
      exportTestResources(
        financeCategories: const [_food, _vet, _sale],
        finances: finances,
      ),
    ),
  );
  tearDownAll(s1.reset);

  test('sums one kind per category, largest first, without orphans', () {
    final shares = categoryShares(finances, FinanceCategoryKind.expense);

    expect(
      [for (final s in shares) (s.category.id, s.amount, s.count)],
      [('vet', 40.0, 1), ('food', 22.5, 2)],
    );
  });

  test('income has its own split', () {
    final shares = categoryShares(finances, FinanceCategoryKind.income);

    expect([for (final s in shares) s.category.id], ['sale']);
  });
}
