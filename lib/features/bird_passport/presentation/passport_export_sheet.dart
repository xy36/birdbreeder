import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/widgets/bottom_sheet/bottom_sheet_footer.dart';
import 'package:birdbreeder/shared/widgets/bottom_sheet/bottom_sheet_header.dart';

/// What the seller chose in the hand-over sheet.
typedef PassportExportChoice = ({
  PassportOptions options,
  double? price,
  bool markSold,

  /// Income category to book the price in, or null to book nothing.
  String? incomeCategoryId,

  /// Hand over by link and QR code instead of a file (package 3.5).
  bool byLink,

  /// With [byLink], the linked contact whose account receives the transfer
  /// directly; null for anyone with the code (issue #134).
  String? toContactId,
});

/// Asks what a passport for [bird] carries; null if the seller backs out.
///
/// With [linkAvailable] the seller may hand over by link instead of a file,
/// and directly to one of the [linkedContacts].
Future<PassportExportChoice?> showPassportExportSheet(
  BuildContext context,
  Bird bird, {
  bool linkAvailable = false,
  List<Contact> linkedContacts = const [],
}) =>
    showModalBottomSheet<PassportExportChoice>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => PassportExportSheet(
        bird: bird,
        linkAvailable: linkAvailable,
        linkedContacts: linkedContacts,
      ),
    );

/// Options of a bird passport: contents, ancestors and sale.
class PassportExportSheet extends StatefulWidget {
  /// Creates the sheet for [bird].
  const PassportExportSheet({
    required this.bird,
    this.linkAvailable = false,
    this.linkedContacts = const [],
    super.key,
  });

  /// The bird to hand over.
  final Bird bird;

  /// Whether a signed-in account can hand over by link.
  final bool linkAvailable;

  /// Contacts linked to an app account, who can receive a transfer directly.
  final List<Contact> linkedContacts;

  @override
  State<PassportExportSheet> createState() => _PassportExportSheetState();
}

class _PassportExportSheetState extends State<PassportExportSheet> {
  PassportOptions _options = const PassportOptions();
  final _price = TextEditingController();
  bool _markSold = true;
  bool _bookIncome = false;
  bool _byLink = false;
  String? _category;
  String? _recipient;

  @override
  void initState() {
    super.initState();
    final asking = widget.bird.finalPrice ?? widget.bird.askingPrice;
    if (asking != null) {
      _price.text = asking == asking.roundToDouble()
          ? asking.toStringAsFixed(0)
          : asking.toStringAsFixed(2);
    }
    _category = _incomeCategories.firstOrNull?.id;
    final buyer = widget.bird.soldToId;
    if (widget.linkedContacts.any((c) => c.id == buyer)) _recipient = buyer;
  }

  @override
  void dispose() {
    _price.dispose();
    super.dispose();
  }

  List<FinanceCategory> get _incomeCategories => context
      .read<BirdBreederCubit>()
      .state
      .birdBreederResources
      .financesCategories
      .where((c) => c.kind == FinanceCategoryKind.income)
      .toList();

  double? get _priceValue =>
      double.tryParse(_price.text.trim().replaceAll(',', '.'));

  void _set(PassportOptions options) => setState(() => _options = options);

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.passport.sheet;
    final theme = Theme.of(context);
    final hasPrice = _priceValue != null;
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BottomSheetHeader(title: tr.title),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.only(bottom: 12),
                children: [
                  if (widget.linkAvailable)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: SegmentedButton<bool>(
                        segments: [
                          ButtonSegment(
                            value: false,
                            label: Text(tr.delivery_file),
                          ),
                          ButtonSegment(
                            value: true,
                            label: Text(tr.delivery_link),
                          ),
                        ],
                        selected: {_byLink},
                        onSelectionChanged: (selection) =>
                            setState(() => _byLink = selection.first),
                      ),
                    ),
                  if (_byLink && widget.linkedContacts.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                      child: DropdownButtonFormField<String?>(
                        initialValue: _recipient,
                        decoration: InputDecoration(
                          labelText: tr.recipient,
                          isDense: true,
                        ),
                        items: [
                          DropdownMenuItem(child: Text(tr.recipient_anyone)),
                          for (final contact in widget.linkedContacts)
                            DropdownMenuItem(
                              value: contact.id,
                              child: Text(contact.fullName),
                            ),
                        ],
                        onChanged: (id) => setState(() => _recipient = id),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Text(
                      !_byLink
                          ? tr.subtitle
                          : _recipient == null
                              ? tr.link_hint
                              : tr.direct_hint,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  _Label(text: tr.contents),
                  _Switch(
                    title: tr.lifecycle,
                    value: _options.lifecycle,
                    onChanged: (v) => _set(_options.copyWith(lifecycle: v)),
                  ),
                  _Switch(
                    title: tr.brood,
                    value: _options.brood,
                    onChanged: (v) => _set(_options.copyWith(brood: v)),
                  ),
                  _Switch(
                    title: tr.health,
                    value: _options.health,
                    onChanged: (v) => _set(_options.copyWith(health: v)),
                  ),
                  _Switch(
                    title: tr.images,
                    value: _options.images,
                    onChanged: (v) => _set(_options.copyWith(images: v)),
                  ),
                  _Switch(
                    title: tr.notes,
                    subtitle: tr.notes_hint,
                    value: _options.notes,
                    onChanged: (v) => _set(_options.copyWith(notes: v)),
                  ),
                  _Label(text: tr.ancestors),
                  _Ancestors(options: _options, onChanged: _set),
                  _Label(text: tr.sale),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                    child: TextField(
                      controller: _price,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: tr.price,
                        isDense: true,
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  _Switch(
                    title: tr.mark_sold,
                    value: _markSold,
                    onChanged: (v) => setState(() => _markSold = v),
                  ),
                  if (hasPrice && _incomeCategories.isNotEmpty) ...[
                    _Switch(
                      title: tr.book_income,
                      value: _bookIncome,
                      onChanged: (v) => setState(() => _bookIncome = v),
                    ),
                    if (_bookIncome)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                        child: DropdownButtonFormField<String>(
                          initialValue: _category,
                          decoration: InputDecoration(
                            labelText: tr.category,
                            isDense: true,
                          ),
                          items: [
                            for (final category in _incomeCategories)
                              DropdownMenuItem(
                                value: category.id,
                                child: Text(category.name),
                              ),
                          ],
                          onChanged: (id) => setState(() => _category = id),
                        ),
                      ),
                  ],
                ],
              ),
            ),
            BottomSheetFooter(
              primaryButtonLabel: !_byLink
                  ? tr.action
                  : _recipient == null
                      ? tr.action_link
                      : tr.action_direct,
              onPrimaryButton: () => Navigator.of(context).pop(
                (
                  options: _options,
                  price: _priceValue,
                  markSold: _markSold,
                  incomeCategoryId: hasPrice && _bookIncome ? _category : null,
                  byLink: _byLink,
                  toContactId: _byLink ? _recipient : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Number of generations and how much of each ancestor goes along.
class _Ancestors extends StatelessWidget {
  const _Ancestors({required this.options, required this.onChanged});

  final PassportOptions options;
  final ValueChanged<PassportOptions> onChanged;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.passport.sheet;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(tr.generations, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 4),
          SegmentedButton<int>(
            showSelectedIcon: false,
            segments: [
              for (var g = 0; g <= PassportOptions.maxGenerations; g++)
                ButtonSegment(value: g, label: Text('$g')),
            ],
            selected: {options.generations},
            onSelectionChanged: (s) =>
                onChanged(options.copyWith(generations: s.single)),
          ),
          if (options.generations > 0) ...[
            const SizedBox(height: 8),
            SegmentedButton<AncestorDetail>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: AncestorDetail.basic,
                  label: Text(tr.detail_basic),
                ),
                ButtonSegment(
                  value: AncestorDetail.full,
                  label: Text(tr.detail_full),
                ),
              ],
              selected: {options.ancestorDetail},
              onSelectionChanged: (s) =>
                  onChanged(options.copyWith(ancestorDetail: s.single)),
            ),
            const SizedBox(height: 4),
            Text(
              tr.detail_hint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Switch extends StatelessWidget {
  const _Switch({
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => SwitchListTile(
        dense: true,
        title: Text(title),
        subtitle: subtitle == null ? null : Text(subtitle!),
        value: value,
        onChanged: onChanged,
      );
}

class _Label extends StatelessWidget {
  const _Label({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Text(text, style: Theme.of(context).textTheme.labelLarge),
      );
}
