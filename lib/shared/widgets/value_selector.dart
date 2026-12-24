import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/utils/name_order.dart';
import 'package:birdbreeder/shared/widgets/named_field.dart';
import 'package:flutter/services.dart';

/// The list behind every choice of an entry: search, pick, and create a
/// missing one without leaving the form.
///
/// Closes itself with the picked or created entry. Creating asks for the name
/// only; a name that exists picks that entry instead of doubling it.
class ValueSelector<T> extends StatefulWidget {
  /// Offers [values] for picking.
  const ValueSelector({
    required this.values,
    required this.title,
    required this.nameOf,
    required this.itemBuilder,
    super.key,
    this.initialValue,
    this.filterFn,
    this.onAdd,
    this.addLabel,
    this.scrollController,
    this.compact = false,
  });

  /// The entry chosen so far, shown with a check mark.
  final T? initialValue;

  /// All entries. Sorted by name if they can be searched, else kept in order.
  final List<T> values;

  /// What is being chosen.
  final String title;

  /// The name of an entry, for sorting and for finding duplicates.
  final String Function(T item) nameOf;

  /// The row of an entry.
  final Widget Function(BuildContext context, T item, int index) itemBuilder;

  /// Whether an entry matches the search; without it there is no search.
  final bool Function(T item, String filter)? filterFn;

  /// Creates an entry; `null` as result keeps the list open.
  final Future<T?> Function(String name)? onAdd;

  /// Names the row that creates an entry, such as "New color".
  final String? addLabel;

  /// Scrolls the sheet around the list.
  final ScrollController? scrollController;

  /// Fits a popover: as high as its content, and the search has the focus.
  final bool compact;

  @override
  State<ValueSelector<T>> createState() => _ValueSelectorState<T>();
}

class _ValueSelectorState<T> extends State<ValueSelector<T>> {
  final _search = TextEditingController();
  final _name = TextEditingController();
  final GlobalKey _highlighted = GlobalKey();

  /// The row the arrow keys stand on; `null` for the best match.
  int? _row;
  bool _naming = false;
  bool _adding = false;

  @override
  void initState() {
    super.initState();
    _search.addListener(() => setState(() => _row = null));
  }

  @override
  void dispose() {
    _search.dispose();
    _name.dispose();
    super.dispose();
  }

  String get _query => _search.text.trim();

  List<T> get _matches {
    final filter = widget.filterFn;
    if (filter == null) return widget.values;
    return widget.values.where((item) => filter(item, _query)).toList()
      ..sort((a, b) => compareNames(widget.nameOf(a), widget.nameOf(b)));
  }

  T? _existing(String name) {
    for (final item in widget.values) {
      if (isSameName(widget.nameOf(item), name)) return item;
    }
    return null;
  }

  bool get _canAdd =>
      widget.onAdd != null && (_query.isEmpty || _existing(_query) == null);

  void _pick(T item) => Navigator.of(context).pop(item);

  Future<void> _create(String input) async {
    final name = input.trim();
    if (name.isEmpty || _adding) return;
    final existing = _existing(name);
    if (existing != null) return _pick(existing);

    setState(() => _adding = true);
    try {
      final created = await widget.onAdd!(name);
      if (created != null && mounted) _pick(created);
    } finally {
      if (mounted) setState(() => _adding = false);
    }
  }

  void _startAdding() {
    if (_query.isNotEmpty) {
      _create(_query);
    } else {
      setState(() => _naming = true);
    }
  }

  void _move(int step, int count) {
    if (count == 0) return;
    setState(() => _row = ((_row ?? -1) + step).clamp(0, count - 1));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final row = _highlighted.currentContext;
      if (row != null) Scrollable.ensureVisible(row, alignment: 0.5);
    });
  }

  /// Enter takes the row of the arrow keys, else the first match, else
  /// creates what was typed.
  void _submit(List<T> matches) {
    final offset = _canAdd ? 1 : 0;
    final row = _row ?? (_query.isEmpty || matches.isEmpty ? null : offset);
    if (row == null) {
      if (_query.isNotEmpty && _canAdd) _startAdding();
    } else if (row < offset) {
      _startAdding();
    } else {
      _pick(matches[row - offset]);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_naming) {
      return _NameForm(
        title: widget.addLabel ?? context.tr.common.add,
        controller: _name,
        busy: _adding,
        onCancel: () => setState(() => _naming = false),
        onSave: () => _create(_name.text),
      );
    }
    final matches = _matches;
    final offset = _canAdd ? 1 : 0;
    final count = matches.length + offset;
    final list = ListView.builder(
      controller: widget.scrollController,
      shrinkWrap: widget.compact,
      padding: const EdgeInsets.only(bottom: 8),
      itemCount: count,
      itemBuilder: (context, index) => _Row(
        key: index == _row ? _highlighted : null,
        highlighted: index == _row,
        selected:
            index >= offset && matches[index - offset] == widget.initialValue,
        onTap: index < offset
            ? _startAdding
            : () => _pick(matches[index - offset]),
        child: index < offset
            ? _AddTile(
                label: _query.isEmpty
                    ? widget.addLabel ?? context.tr.common.add
                    : context.tr.common.picker.create(Name: _query),
                busy: _adding,
              )
            : widget.itemBuilder(
                context,
                matches[index - offset],
                index - offset,
              ),
      ),
    );

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
            _move(1, count),
        const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
            _move(-1, count),
      },
      child: Column(
        mainAxisSize: widget.compact ? MainAxisSize.min : MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16, widget.compact ? 12 : 0, 16, 8),
            child: Semantics(
              header: true,
              child: Text(
                widget.title,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ),
          if (widget.filterFn != null)
            _SearchField(
              controller: _search,
              autofocus: widget.compact,
              onSubmitted: () => _submit(matches),
            ),
          if (matches.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                _query.isEmpty
                    ? context.tr.common.picker.empty
                    : context.tr.common.picker.no_match,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          if (widget.compact) Flexible(child: list) else Expanded(child: list),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.autofocus,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final bool autofocus;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    final hint = context.tr.common.search_hint;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: NamedField(
        label: hint,
        child: TextField(
          controller: controller,
          autofocus: autofocus,
          textInputAction: TextInputAction.done,
          // Keeps the focus, so that a failed creation can be tried again.
          onEditingComplete: () {},
          onSubmitted: (_) => onSubmitted(),
          decoration: InputDecoration(
            hint: NameHint(hint),
            isDense: true,
            prefixIcon: const Icon(AppIcons.search),
            suffixIcon: controller.text.isEmpty
                ? null
                : IconButton(
                    tooltip:
                        MaterialLocalizations.of(context).clearButtonTooltip,
                    icon: const Icon(AppIcons.clear),
                    onPressed: controller.clear,
                  ),
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.highlighted,
    required this.selected,
    required this.onTap,
    required this.child,
    super.key,
  });

  final bool highlighted;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return MergeSemantics(
      child: Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: highlighted
              ? colors.onSurface.withValues(alpha: 0.08)
              : Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Row(
              children: [
                Expanded(child: child),
                if (selected)
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Icon(AppIcons.check, color: colors.primary),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddTile extends StatelessWidget {
  const _AddTile({required this.label, required this.busy});

  final String label;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return ListTile(
      leading: busy
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(AppIcons.add, color: color),
      title: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// Asks for the name of a new entry.
class _NameForm extends StatelessWidget {
  const _NameForm({
    required this.title,
    required this.controller,
    required this.busy,
    required this.onCancel,
    required this.onSave,
  });

  final String title;
  final TextEditingController controller;
  final bool busy;
  final VoidCallback onCancel;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: controller,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            onEditingComplete: () {},
            onSubmitted: (_) => onSave(),
            decoration: InputDecoration(
              labelText: context.tr.common.picker.name,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: 8,
            children: [
              TextButton(
                onPressed: busy ? null : onCancel,
                child: Text(context.tr.common.cancel),
              ),
              FilledButton(
                onPressed: busy ? null : onSave,
                child: Text(context.tr.common.picker.save),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
