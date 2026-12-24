import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/category_avatar.dart';
import 'package:birdbreeder/shared/widgets/generic_picker_field.dart';

class FinancesCategoryPickerField extends StatelessWidget {
  const FinancesCategoryPickerField({
    super.key,
    this.kind,
    this.initialValue,
    this.enabled = true,
    this.onChanged,
    this.validator,
  });

  /// Offers and creates only categories of this kind, if set.
  final FinanceCategoryKind? kind;
  final FinanceCategory? initialValue;
  final bool enabled;
  final void Function(FinanceCategory?)? onChanged;
  final String? Function(FinanceCategory?)? validator;

  /// Creates a category from the picker's search text.
  ///
  /// The kind decides the sign of every booking in it and cannot be changed
  /// once bookings exist, so the user picks it instead of a silent default.
  Future<FinanceCategory?> _addCategory(
    BuildContext context,
    String name,
  ) async {
    final cubit = context.read<BirdBreederCubit>();
    final colorOf = {
      for (final kind in FinanceCategoryKind.values)
        kind: kind.colorOf(context).toARGB32().toRadixString(16),
    };
    final kind = this.kind ??
        await showDialog<FinanceCategoryKind>(
          context: context,
          builder: (context) => _CategoryKindDialog(categoryName: name),
        );
    if (kind == null) return null;

    return cubit.addFinancesCategory(
      FinanceCategory.create(
        name: name,
        kind: kind,
        color: colorOf[kind]!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GenericPickerField<FinanceCategory>(
      name: 'finances_category_selector',
      values: context
          .watch<BirdBreederCubit>()
          .state
          .birdBreederResources
          .financesCategories
          .where((category) => kind == null || category.kind == kind)
          .toList(),
      displayStringFor: (category) => category.name,
      initialValue: initialValue,
      enabled: enabled,
      onChanged: onChanged,
      validator: validator,
      labelText: context.tr.finances.add.category,
      itemBuilder: (context, item, index) => ListTile(
        selected: item == initialValue,
        subtitle: Text(
          item.kind.getDisplayData(context).label,
          style: context.textTheme.bodySmall,
        ),
        leading: CategoryAvatar(
          cat: item,
          size: 36,
        ),
        title: Text(item.name),
      ),
      filterFn: (item, filter) =>
          item.name.toLowerCase().contains(filter.toLowerCase()),
      title: context.tr.finances.add.category,
      selectedItemBuilder: (item) =>
          item != null ? Text(item.name) : const SizedBox(),
      addLabel: context.tr.finances.categories.add_new,
      onAdd: (name) => _addCategory(context, name),
    );
  }
}

/// Asks whether a new category books income or expenses.
class _CategoryKindDialog extends StatelessWidget {
  const _CategoryKindDialog({required this.categoryName});

  final String categoryName;

  @override
  Widget build(BuildContext context) {
    final labels = context.tr.finances.categories.kind_singular;
    return SimpleDialog(
      title: Text(
        context.tr.finances.add.new_category_kind(Name: categoryName),
      ),
      children: [
        for (final kind in FinanceCategoryKind.values)
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(kind),
            child: ListTile(
              leading: Icon(
                kind == FinanceCategoryKind.income
                    ? AppIcons.trendingUp
                    : AppIcons.trendingDown,
                color: kind.colorOf(context),
              ),
              title: Text(
                switch (kind) {
                  FinanceCategoryKind.income => labels.income,
                  FinanceCategoryKind.expense => labels.expense,
                },
              ),
            ),
          ),
      ],
    );
  }
}
