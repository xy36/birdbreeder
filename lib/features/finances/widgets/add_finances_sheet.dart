import 'package:auto_route/auto_route.dart';
import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/finances_extension.dart';
import 'package:birdbreeder/core/extensions/generic_join.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/layout/desktop_overlays.dart';
import 'package:birdbreeder/shared/utils/formatter/price_formatter.dart';
import 'package:birdbreeder/shared/widgets/adaptive_sheet.dart';
import 'package:birdbreeder/shared/widgets/bottom_sheet/bottom_sheet_footer.dart';
import 'package:birdbreeder/shared/widgets/bottom_sheet/bottom_sheet_header.dart';
import 'package:birdbreeder/shared/widgets/category_avatar.dart';
import 'package:birdbreeder/shared/widgets/picker/bird_picker_field.dart';
import 'package:birdbreeder/shared/widgets/picker/finances_category_picker_field.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class AddFinancesSheet extends StatefulWidget {
  const AddFinancesSheet({required this.finances, super.key});

  final Finance? finances;

  @override
  State<AddFinancesSheet> createState() => _AddFinancesSheetState();
}

class _AddFinancesSheetState extends State<AddFinancesSheet> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _category = widget.finances?.categoryResolved;
    _bird = widget.finances?.birdResolved;
    _date = widget.finances?.date ?? DateTime.now();
    _notesCtrl = TextEditingController(text: widget.finances?.notes);
    _amountCtrl = TextEditingController();

    _titleCtrl = TextEditingController(text: widget.finances?.title);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_amountInitialized) return;
    _amountInitialized = true;
    _priceFormatter =
        PriceFormatter(Localizations.localeOf(context).languageCode);
    final amount = widget.finances?.amount;
    if (amount != null) {
      _amountCtrl.text = _priceFormatter.format(amount);
    }
  }

  FinanceCategory? _category;
  double? get _amount => _priceFormatter.parse(_amountCtrl.text);
  Bird? _bird;
  DateTime _date = DateTime.now();

  late PriceFormatter _priceFormatter;
  bool _amountInitialized = false;

  late TextEditingController _notesCtrl;
  late TextEditingController _titleCtrl;
  late TextEditingController _amountCtrl;

  bool _submitting = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _notesCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1980),
      lastDate: DateTime(2050),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _submit() async {
    final formOk = _formKey.currentState?.validate() ?? false;
    if (!formOk) return;

    setState(() => _submitting = true);

    final function = widget.finances != null
        ? () => context.read<BirdBreederCubit>().updateFinances(
              (widget.finances!.copyWith(
                categoryId: _category!.id,
                birdId: _bird?.id,
                title: _titleCtrl.text,
                notes: _notesCtrl.text,
                amount: _amount!,
                date: _date,
              )),
            )
        : () => context.read<BirdBreederCubit>().addFinances(
              Finance.create(
                categoryId: _category!.id,
                birdId: _bird?.id,
                title: _titleCtrl.text,
                notes: _notesCtrl.text,
                amount: _amount!,
                date: _date,
              ),
            );

    final result = await function();

    if (mounted) setState(() => _submitting = false);

    // on success pop the page
    if (result != null) {
      if (mounted) await context.router.maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AdaptiveSheet(
          initialChildSize: 0.6,
          builder: (context, scrollController) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BottomSheetHeader(
                title: context.tr.finances.add.name,
              ),
              Flexible(
                child: Form(
                  key: _formKey,
                  child: Builder(
                    builder: (context) {
                      return ListView(
                        padding: const EdgeInsets.all(12),
                        controller: scrollController,
                        shrinkWrap: usesDesktopOverlays(context),
                        children: <Widget>[
                          TextFormField(
                            controller: _titleCtrl,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            minLines: 1,
                            decoration: InputDecoration(
                              labelText: context.tr.finances.add.title,
                              alignLabelWithHint: true,
                            ),
                            enabled: !_submitting,
                            validator: FormBuilderValidators.compose([
                              FormBuilderValidators.required(),
                            ]),
                          ),
                          Row(
                            spacing: 8,
                            children: [
                              Expanded(
                                child: FinancesCategoryPickerField(
                                  initialValue: _category,
                                  enabled: !_submitting,
                                  onChanged: (category) => {
                                    setState(
                                      () => _category = category,
                                    ),
                                  },
                                  validator: FormBuilderValidators.required(),
                                ),
                              ),
                              if (_category != null)
                                CategoryAvatar(cat: _category!),
                            ],
                          ),
                          TextFormField(
                            decoration: InputDecoration(
                              labelText: context.tr.finances.add.date,
                            ),
                            controller: TextEditingController(
                              text: MaterialLocalizations.of(context)
                                  .formatShortDate(_date),
                            ),
                            onTap: _submitting ? null : _pickDate,
                            validator: FormBuilderValidators.required(),
                          ),
                          TextFormField(
                            controller: _amountCtrl,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            decoration: InputDecoration(
                              labelText: context.tr.finances.add.amount,
                              alignLabelWithHint: true,
                            ),
                            enabled: !_submitting,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [_priceFormatter.inputFormatter],
                            validator: (value) {
                              final amount = _priceFormatter.parse(value);
                              if (amount == null || amount == 0) {
                                return context.tr.finances.add.amount_invalid;
                              }
                              return null;
                            },
                          ),
                          TextFormField(
                            controller: _notesCtrl,
                            minLines: 3,
                            maxLines: 5,
                            decoration: InputDecoration(
                              labelText: context.tr.finances.add.notes,
                              alignLabelWithHint: true,
                            ),
                            enabled: !_submitting,
                          ),
                          BirdPickerField(
                            initialValue: _bird,
                            label: context.tr.finances.add.bird,
                            onChanged: (bird) {
                              setState(() {
                                _bird = bird;
                              });
                            },
                          ),
                        ].genericJoin(12.heightBox),
                      );
                    },
                  ),
                ),
              ),
              BottomSheetFooter(
                onPrimaryButton: _submit,
              ),
            ],
          ),
        ),
        // Loading Overlay
        if (_submitting)
          Positioned.fill(
            child: ColoredBox(
              color:
                  Theme.of(context).colorScheme.surface.withValues(alpha: 0.1),
              child: const Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}

class BaseSheet extends StatelessWidget {
  const BaseSheet({
    required this.title,
    required this.children,
    super.key,
    this.onPrimaryButton,
    this.onSecondaryButton,
  });

  final String title;
  final List<Widget> children;

  final VoidCallback? onSecondaryButton;
  final VoidCallback? onPrimaryButton;

  @override
  Widget build(BuildContext context) {
    return AdaptiveSheet(
      initialChildSize: 0.6,
      maxChildSize: 0.95,
      shouldCloseOnMinExtent: false,
      builder: (context, scrollController) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BottomSheetHeader(
            title: title,
          ),
          Flexible(
            child: ListView(
              controller: scrollController,
              shrinkWrap: usesDesktopOverlays(context),
              children: children,
            ),
          ),
          BottomSheetFooter(
            onPrimaryButton: onPrimaryButton,
            onSecondaryButton: onSecondaryButton,
          ),
        ],
      ),
    );
  }
}
