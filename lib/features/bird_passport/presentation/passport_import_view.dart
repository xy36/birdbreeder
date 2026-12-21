import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/bird_passport/data/passport_codec.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_import_plan.dart';
import 'package:birdbreeder/features/bird_passport/presentation/cubit/passport_import_cubit.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/empty_state.dart';
import 'package:bloc_presentation/bloc_presentation.dart';

/// Choose a passport file, check the preview, import.
class PassportImportView extends StatelessWidget {
  /// Creates the view.
  const PassportImportView({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.passport.import;
    return BlocPresentationListener<PassportImportCubit, PassportImportEvent>(
      listener: (context, event) async {
        switch (event) {
          case PassportImported(:final bird):
            context.snackSuccess(tr.done(Ring: bird.ringNumber ?? ''));
            await context.router.push(BirdRoute(bird: bird));
          case PassportImportFailed():
            context.snackError(tr.failed);
          case PassportImportLimitReached():
            context.snackError(context.tr.account.online.plan.limit_reached);
        }
      },
      child: Scaffold(
        appBar: SharedAppBarWithDrawer(title: tr.title),
        body: BlocBuilder<PassportImportCubit, PassportImportState>(
          builder: (context, state) => switch (state) {
            PassportImportIdle() => const _Choose(),
            PassportImportReading() =>
              const Center(child: CircularProgressIndicator()),
            PassportImportProblem(:final problem) => _Choose(problem: problem),
            final PassportImportPreview preview => _Preview(preview: preview),
          },
        ),
      ),
    );
  }
}

class _Choose extends StatelessWidget {
  const _Choose({this.problem});

  final PassportProblem? problem;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.passport.import;
    return EmptyState(
      icon: problem == null ? AppIcons.menuPassportImport : AppIcons.warning,
      title: switch (problem) {
        null => tr.title,
        PassportProblem.notAPassport => tr.not_a_passport,
        PassportProblem.newerFormat => tr.newer_format,
        PassportProblem.damaged => tr.damaged,
      },
      message: problem == null ? tr.intro : null,
      actionLabel: tr.pick,
      onAction: () => context.read<PassportImportCubit>().choose(),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.preview});

  final PassportImportPreview preview;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.passport.import;
    final plan = preview.plan;
    final passport = plan.passport;
    final cubit = context.read<PassportImportCubit>();
    final newSpecies = plan.species.entries.where((e) => e.value == null);
    final newColors = plan.colors.entries.where((e) => e.value == null);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        _BirdHeader(preview: preview),
        if (plan.isAlreadyImported)
          _Notice(icon: AppIcons.warning, text: tr.already_imported)
        else if (plan.takesOverAncestor)
          _Notice(icon: AppIcons.info, text: tr.takes_over),
        _Section(
          title: tr.contents,
          children: [
            _Line(tr.ancestors(Count: passport.ancestors.length)),
            _Line(tr.images(Count: passport.images.length)),
            _Line(tr.health(Count: passport.bird.health.length)),
            if (plan.known.isNotEmpty)
              _Line(
                tr.known(
                  Count: plan.known.keys
                      .where((id) => id != passport.bird.originId)
                      .length,
                ),
              ),
            for (final name in newSpecies.map((e) => e.key))
              _Line(tr.new_species(Name: name)),
            for (final name in newColors.map((e) => e.key))
              _Line(tr.new_color(Name: name)),
          ],
        ),
        if (plan.suggested.isNotEmpty)
          _Section(
            title: tr.matches,
            children: [
              for (final MapEntry(key: originId, value: bird)
                  in plan.suggested.entries)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(tr.match(Ring: bird.ringNumber ?? '')),
                  value: preview.choices.linked.contains(originId),
                  onChanged: (linked) =>
                      cubit.setLinked(originId, linked: linked),
                ),
            ],
          ),
        if (passport.manifest.seller != null) _Seller(preview: preview),
        if (passport.manifest.price != null) _Expense(preview: preview),
        const SizedBox(height: 16),
        FilledButton.icon(
          icon: preview.importing
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(AppIcons.check),
          label: Text(tr.confirm),
          onPressed: plan.isAlreadyImported || preview.importing
              ? null
              : cubit.confirm,
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: preview.importing ? null : cubit.reset,
          child: Text(context.tr.common.cancel),
        ),
      ],
    );
  }
}

class _BirdHeader extends StatelessWidget {
  const _BirdHeader({required this.preview});

  final PassportImportPreview preview;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final passport = preview.plan.passport;
    final bird = passport.bird;
    final seller = passport.manifest.seller;
    final details = [
      bird.speciesName,
      bird.colorName,
      bird.sex.getDisplayName(context),
    ].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
    return Card(
      child: ListTile(
        leading: const Icon(AppIcons.passportHandOver),
        title: Text(
          bird.ringNumber ?? '–',
          style: theme.textTheme.titleLarge,
        ),
        subtitle: Text(
          [
            details,
            if (seller != null && seller.name.isNotEmpty)
              context.tr.passport.import.from(Name: seller.name),
          ].join('\n'),
        ),
      ),
    );
  }
}

class _Seller extends StatelessWidget {
  const _Seller({required this.preview});

  final PassportImportPreview preview;

  static const _new = '\u0000new';
  static const _none = '\u0000none';

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.passport.import;
    final contacts = context
        .read<BirdBreederCubit>()
        .state
        .birdBreederResources
        .contacts
        .where((c) => !c.isAppUser)
        .toList()
      ..sort((a, b) => a.fullName.compareTo(b.fullName));
    final value = switch (preview.choices.seller) {
      NewSellerContact() => _new,
      NoSellerContact() => _none,
      ExistingSellerContact(:final contactId) => contactId,
    };
    return _Section(
      title: tr.seller,
      children: [
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          items: [
            DropdownMenuItem(value: _new, child: Text(tr.seller_new)),
            for (final contact in contacts)
              DropdownMenuItem(
                value: contact.id,
                child: Text(contact.fullName, overflow: TextOverflow.ellipsis),
              ),
            DropdownMenuItem(value: _none, child: Text(tr.seller_none)),
          ],
          onChanged: (id) => context.read<PassportImportCubit>().setSeller(
                switch (id) {
                  _new || null => const NewSellerContact(),
                  _none => const NoSellerContact(),
                  final id => ExistingSellerContact(id),
                },
              ),
        ),
      ],
    );
  }
}

class _Expense extends StatelessWidget {
  const _Expense({required this.preview});

  final PassportImportPreview preview;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.passport.import;
    final price = preview.plan.passport.manifest.price!;
    final categories = context
        .read<BirdBreederCubit>()
        .state
        .birdBreederResources
        .financesCategories
        .where((c) => c.kind == FinanceCategoryKind.expense)
        .toList();
    final selected = preview.choices.expenseCategoryId;
    final title = tr.expense_title(
      Ring: preview.plan.passport.bird.ringNumber ?? '',
    );
    final cubit = context.read<PassportImportCubit>();
    return _Section(
      title: tr.price,
      children: [
        _Line(context.money.format(price.amount)),
        if (categories.isEmpty)
          _Line(tr.no_category)
        else ...[
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(tr.book_expense),
            value: selected != null,
            onChanged: (book) => cubit.setExpense(
              book ? categories.first.id : null,
              title: title,
            ),
          ),
          if (selected != null)
            DropdownButtonFormField<String>(
              initialValue: selected,
              isExpanded: true,
              items: [
                for (final category in categories)
                  DropdownMenuItem(
                    value: category.id,
                    child: Text(category.name),
                  ),
              ],
              onChanged: (id) => cubit.setExpense(id, title: title),
            ),
        ],
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            ...children,
          ],
        ),
      );
}

class _Line extends StatelessWidget {
  const _Line(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
      );
}

class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.secondaryContainer,
      child: ListTile(
        leading: Icon(icon, color: scheme.onSecondaryContainer),
        title: Text(
          text,
          style: TextStyle(color: scheme.onSecondaryContainer),
        ),
      ),
    );
  }
}
