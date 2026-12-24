import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/finances/price_booking/price_booking_prompt.dart';
import 'package:birdbreeder/features/finances/price_booking/price_booking_question.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/widgets/picker/finances_category_picker_field.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Asks [questions] one after another and books what the user agrees to.
///
/// Asks nothing once the user switched the question off.
Future<void> askAboutPriceBookings(
  BuildContext context,
  List<PriceBookingQuestion> questions,
) async {
  final prompt = PriceBookingPrompt(s1<SharedPreferences>());
  for (final question in questions) {
    if (!context.mounted || !prompt.enabled) return;
    await showDialog<void>(
      context: context,
      builder: (_) => switch (question) {
        BookPrice() => _BookDialog(question: question, prompt: prompt),
        AdjustBooking() => _AdjustDialog(question: question),
        DeleteBooking() => _DeleteDialog(question: question),
      },
    );
  }
}

class _BookDialog extends StatefulWidget {
  const _BookDialog({required this.question, required this.prompt});

  final BookPrice question;
  final PriceBookingPrompt prompt;

  @override
  State<_BookDialog> createState() => _BookDialogState();
}

class _BookDialogState extends State<_BookDialog> {
  late FinanceCategory? _category;
  bool _stopAsking = false;

  BookPrice get _question => widget.question;

  @override
  void initState() {
    super.initState();
    final resources =
        context.read<BirdBreederCubit>().state.birdBreederResources;
    _category = suggestedCategory(
      _question.deal.kind,
      finances: resources.finances,
      categories: resources.financesCategories,
    );
  }

  String get _title {
    final ring = _question.bird.ringNumber ?? '';
    final passport = context.tr.passport;
    return switch (_question.deal) {
      BirdDeal.purchase => passport.import.expense_title(Ring: ring),
      BirdDeal.sale => passport.export.income_title(Ring: ring),
    }
        .trim();
  }

  DateTime get _date => _question.deal.dateOf(_question.bird) ?? DateTime.now();

  void _close({required FinanceCategory? bookIn}) {
    if (_stopAsking) unawaited(widget.prompt.setEnabled(enabled: false));
    if (bookIn != null) {
      unawaited(
        context.read<BirdBreederCubit>().addFinances(
              Finance.create(
                categoryId: bookIn.id,
                amount: _question.amount,
                title: _title,
                birdId: _question.bird.id,
                date: _date,
              ),
            ),
      );
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.finances.price_booking;
    final theme = Theme.of(context);
    final date = MaterialLocalizations.of(context).formatShortDate(_date);
    final category = _category;
    return AlertDialog(
      scrollable: true,
      title: Text(
        switch (_question.deal) {
          BirdDeal.purchase => tr.book_expense,
          BirdDeal.sale => tr.book_income,
        },
      ),
      content: SizedBox(
        width: 400,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              context.money.format(_question.amount),
              style: theme.textTheme.headlineSmall,
            ),
            Text('$_title · $date'),
            if (_question.others.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(tr.already_booked),
              for (final other in _question.others)
                Text('• ${other.title}: ${context.money.format(other.amount)}'),
            ],
            const SizedBox(height: 16),
            FinancesCategoryPickerField(
              kind: _question.deal.kind,
              initialValue: category,
              onChanged: (category) => setState(() => _category = category),
            ),
            const SizedBox(height: 8),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _stopAsking,
              onChanged: (value) =>
                  setState(() => _stopAsking = value ?? false),
              title: Text(tr.stop_asking),
              subtitle: Text(tr.stop_asking_hint),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => _close(bookIn: null),
          child: Text(tr.skip),
        ),
        FilledButton(
          onPressed: category == null ? null : () => _close(bookIn: category),
          child: Text(tr.book),
        ),
      ],
    );
  }
}

class _AdjustDialog extends StatelessWidget {
  const _AdjustDialog({required this.question});

  final AdjustBooking question;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.finances.price_booking;
    final booking = question.booking;
    return _ConfirmDialog(
      title: tr.adjust_title,
      body: tr.adjust_body(
        Title: booking.title,
        Old: context.money.format(booking.amount),
        New: context.money.format(question.amount),
      ),
      decline: tr.adjust_keep,
      confirm: tr.adjust,
      onConfirm: () => context.read<BirdBreederCubit>().updateFinances(
            booking.copyWith(amount: question.amount),
          ),
    );
  }
}

class _DeleteDialog extends StatelessWidget {
  const _DeleteDialog({required this.question});

  final DeleteBooking question;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.finances.price_booking;
    final booking = question.booking;
    return _ConfirmDialog(
      title: tr.delete_title,
      body: tr.delete_body(
        Title: booking.title,
        Amount: context.money.format(booking.amount),
      ),
      decline: tr.delete_keep,
      confirm: tr.delete,
      onConfirm: () => context.read<BirdBreederCubit>().deleteFinances(booking),
    );
  }
}

class _ConfirmDialog extends StatelessWidget {
  const _ConfirmDialog({
    required this.title,
    required this.body,
    required this.decline,
    required this.confirm,
    required this.onConfirm,
  });

  final String title;
  final String body;
  final String decline;
  final String confirm;

  /// Changes the booking; a failure is reported by the cubit.
  final Future<void> Function() onConfirm;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(decline),
        ),
        FilledButton(
          onPressed: () {
            unawaited(onConfirm());
            Navigator.of(context).pop();
          },
          child: Text(confirm),
        ),
      ],
    );
  }
}
