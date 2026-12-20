import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/finances_extension.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/theme/app_colors.dart';

/// One category's part of the income or the expenses of a list of bookings.
typedef CategoryShare = ({FinanceCategory category, double amount, int count});

/// Sums [finances] of [kind] per category, largest first.
///
/// Bookings without a category are left out, as in [FinanceTotals].
List<CategoryShare> categoryShares(
  List<Finance> finances,
  FinanceCategoryKind kind,
) {
  final byId = <String, CategoryShare>{};
  for (final finance in finances) {
    final category = finance.categoryResolved;
    if (category == null || category.kind != kind) continue;
    final share = byId[category.id];
    byId[category.id] = (
      category: category,
      amount: (share?.amount ?? 0) + finance.amount,
      count: (share?.count ?? 0) + 1,
    );
  }
  return byId.values.toList()..sort((a, b) => b.amount.compareTo(a.amount));
}

/// The overview beside the bookings on a wide screen: the balance of the
/// chosen period and how it splits into categories.
///
/// It ignores the kind, category and search filters, so the split stays
/// whole while the list narrows. Tapping a category toggles it in the
/// category filter, the same as the filter chips.
class FinanceOverviewPanel extends StatelessWidget {
  /// Creates the panel for the bookings of the chosen period.
  const FinanceOverviewPanel({
    required this.finances,
    required this.selectedCategories,
    required this.onToggleCategory,
    super.key,
  });

  /// Width the panel takes beside the list.
  static const double width = 380;

  final List<Finance> finances;
  final Set<String> selectedCategories;
  final ValueChanged<String> onToggleCategory;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.finances;
    final colors = context.appColors;
    final income = categoryShares(finances, FinanceCategoryKind.income);
    final expense = categoryShares(finances, FinanceCategoryKind.expense);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      children: [
        AccountSectionLabel(icon: AppIcons.stats, label: tr.overview),
        _Totals(finances: finances),
        for (final (label, shares, color) in [
          (tr.kind.income, income, colors.income),
          (tr.kind.expense, expense, colors.expense),
        ])
          if (shares.isNotEmpty) ...[
            const SizedBox(height: 20),
            AccountSectionLabel(icon: AppIcons.menuCategories, label: label),
            AccountCard(
              child: Column(
                children: [
                  for (final share in shares)
                    _ShareRow(
                      share: share,
                      total: shares.fold(0, (sum, s) => sum + s.amount),
                      color: color,
                      selected: selectedCategories.contains(share.category.id),
                      onTap: () => onToggleCategory(share.category.id),
                    ),
                ],
              ),
            ),
          ],
      ],
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals({required this.finances});

  final List<Finance> finances;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.finances;
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final net = finances.net;
    Widget row(
      String label,
      String value,
      Color color, {
      bool strong = false,
    }) =>
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: strong ? text.titleSmall : text.bodyMedium,
                ),
              ),
              Text(
                value,
                style: (strong ? text.titleLarge : text.titleSmall)?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        );
    return AccountCard(
      child: Column(
        children: [
          row(
            tr.kind.income,
            context.money.withSign('+', finances.income),
            colors.income,
          ),
          row(
            tr.kind.expense,
            context.money.withSign('−', finances.expense),
            colors.expense,
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          row(
            tr.summary.net,
            net == 0 ? context.money.format(0) : context.money.signed(net),
            net < 0 ? colors.expense : colors.income,
            strong: true,
          ),
        ],
      ),
    );
  }
}

class _ShareRow extends StatelessWidget {
  const _ShareRow({
    required this.share,
    required this.total,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final CategoryShare share;
  final double total;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final fraction = total == 0 ? 0.0 : share.amount / total;
    return Material(
      color: selected ? scheme.secondaryContainer : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Semantics(
          selected: selected,
          button: true,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 6,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        share.category.name,
                        style: text.bodyMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '${(fraction * 100).round()} %',
                      style: text.labelSmall
                          ?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      context.money.format(share.amount),
                      style: text.titleSmall?.copyWith(
                        color: color,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: fraction,
                    minHeight: 6,
                    color: color,
                    backgroundColor: scheme.surfaceContainerHighest,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
