import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/health/widgets/health_kind_style.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/dialogs/delete_dialog.dart';
import 'package:intl/intl.dart';

/// Opens the form for a new health entry of [birdId], or for editing
/// [record] when one is given. [kind] preselects the kind of a new entry.
Future<void> showHealthRecordSheet(
  BuildContext context, {
  required BirdId birdId,
  HealthRecord? record,
  HealthRecordKind kind = HealthRecordKind.weight,
}) {
  final now = DateTime.now();
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _HealthRecordSheet(
      initial: record ??
          HealthRecord.create(
            birdId: birdId,
            kind: kind,
            date: DateTime(now.year, now.month, now.day),
          ),
    ),
  );
}

class _HealthRecordSheet extends StatefulWidget {
  const _HealthRecordSheet({required this.initial});

  final HealthRecord initial;

  @override
  State<_HealthRecordSheet> createState() => _HealthRecordSheetState();
}

class _HealthRecordSheetState extends State<_HealthRecordSheet> {
  late HealthRecord _record = widget.initial;
  late final _name = TextEditingController(text: widget.initial.name);
  late final _dose = TextEditingController(text: widget.initial.dose);
  late final _notes = TextEditingController(text: widget.initial.notes);
  late final _weight = TextEditingController();
  bool _submitted = false;
  bool _saving = false;

  bool get _isNew => widget.initial.id.isEmpty;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final grams = widget.initial.weightGrams;
    if (grams != null && _weight.text.isEmpty) {
      _weight.text = NumberFormat.decimalPattern(_locale).format(grams);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _dose.dispose();
    _notes.dispose();
    _weight.dispose();
    super.dispose();
  }

  String get _locale => Localizations.localeOf(context).toLanguageTag();

  /// Reads the weight as typed, with either decimal separator.
  double? get _grams {
    final value = double.tryParse(_weight.text.trim().replaceAll(',', '.'));
    return value == null || value <= 0 ? null : value;
  }

  String? _trimmed(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  bool get _isWeight => _record.kind == HealthRecordKind.weight;

  bool get _valid => _isWeight ? _grams != null : _trimmed(_name) != null;

  Future<void> _save() async {
    setState(() => _submitted = true);
    if (!_valid || _saving) return;
    setState(() => _saving = true);
    final medication = _record.kind == HealthRecordKind.medication;
    final record = _record.copyWith(
      name: _isWeight ? null : _trimmed(_name),
      weightGrams: _isWeight ? _grams : null,
      dose: medication ? _trimmed(_dose) : null,
      endsAt: medication ? _record.endsAt : null,
      notes: _trimmed(_notes),
    );
    final cubit = context.read<BirdBreederCubit>();
    final saved = _isNew
        ? await cubit.addHealthRecord(record)
        : await cubit.updateHealthRecord(record);
    if (!mounted) return;
    if (saved == null) {
      setState(() => _saving = false);
      return;
    }
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final cubit = context.read<BirdBreederCubit>();
    final navigator = Navigator.of(context);
    await DeleteDialog.show(
      context: context,
      title: context.tr.health.delete_title,
      onDelete: () {
        unawaited(cubit.deleteHealthRecord(widget.initial));
        navigator.pop();
      },
    );
  }

  Future<DateTime?> _pickDate(DateTime initial, {DateTime? first}) =>
      showDatePicker(
        context: context,
        initialDate: initial,
        firstDate: first ?? DateTime(2000),
        lastDate: DateTime.now().add(const Duration(days: 365)),
      );

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.health;
    final theme = Theme.of(context);
    final dates = DateFormat.yMMMd(_locale);
    final kind = _record.kind;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.9,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _isNew ? tr.new_entry : tr.edit_entry,
                      style: theme.textTheme.headlineSmall,
                    ),
                  ),
                  if (!_isNew)
                    IconButton(
                      tooltip: tr.delete_title,
                      icon: const Icon(AppIcons.deleteOutline),
                      color: theme.colorScheme.error,
                      onPressed: _delete,
                    ),
                ],
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                children: [
                  _KindPicker(
                    selected: kind,
                    onSelected: (k) => setState(
                      () => _record = _record.copyWith(kind: k),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _DateRow(
                    label: tr.field.date,
                    value: dates.format(_record.date),
                    onTap: () async {
                      final picked = await _pickDate(_record.date);
                      if (picked == null) return;
                      setState(() => _record = _record.copyWith(date: picked));
                    },
                  ),
                  const SizedBox(height: 12),
                  if (_isWeight)
                    TextField(
                      controller: _weight,
                      autofocus: _isNew,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: tr.field.weight,
                        suffixText: tr.unit_grams,
                        errorText: _submitted && _grams == null
                            ? tr.field.weight_missing
                            : null,
                      ),
                      onChanged: (_) => setState(() {}),
                    )
                  else
                    TextField(
                      controller: _name,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: kind.nameLabel(context),
                        errorText: _submitted && _trimmed(_name) == null
                            ? tr.field.name_missing
                            : null,
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  if (kind == HealthRecordKind.medication) ...[
                    const SizedBox(height: 12),
                    TextField(
                      controller: _dose,
                      decoration: InputDecoration(
                        labelText: tr.field.dose,
                        hintText: tr.field.dose_hint,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _DateRow(
                      label: tr.field.ends_at,
                      value: _record.endsAt == null
                          ? tr.field.single_dose
                          : dates.format(_record.endsAt!),
                      onClear: _record.endsAt == null
                          ? null
                          : () => setState(
                                () => _record = _record.copyWith(endsAt: null),
                              ),
                      onTap: () async {
                        final picked = await _pickDate(
                          _record.endsAt ?? _record.date,
                          first: _record.date,
                        );
                        if (picked == null) return;
                        setState(
                          () => _record = _record.copyWith(endsAt: picked),
                        );
                      },
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextField(
                    controller: _notes,
                    minLines: 2,
                    maxLines: 6,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: context.tr.common.notes,
                    ),
                  ),
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(context.tr.common.cancel),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: _saving ? null : _save,
                        child: Text(context.tr.common.save),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One chip per kind of entry.
class _KindPicker extends StatelessWidget {
  const _KindPicker({required this.selected, required this.onSelected});

  final HealthRecordKind selected;
  final ValueChanged<HealthRecordKind> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final kind in HealthRecordKind.values)
          ChoiceChip(
            avatar: Icon(kind.icon, size: 18),
            label: Text(kind.label(context)),
            selected: kind == selected,
            showCheckmark: false,
            onSelected: (_) => onSelected(kind),
          ),
      ],
    );
  }
}

/// A tappable row that shows a date and opens the picker.
class _DateRow extends StatelessWidget {
  const _DateRow({
    required this.label,
    required this.value,
    required this.onTap,
    this.onClear,
  });

  final String label;
  final String value;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(AppIcons.calendarToday),
          suffixIcon: onClear == null
              ? null
              : IconButton(
                  tooltip: context.tr.common.reset,
                  icon: const Icon(AppIcons.close),
                  onPressed: onClear,
                ),
        ),
        child: Text(value),
      ),
    );
  }
}
