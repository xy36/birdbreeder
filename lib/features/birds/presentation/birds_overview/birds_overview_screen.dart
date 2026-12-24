import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/core/extensions/widget_extensions.dart';
import 'package:birdbreeder/core/genetics/inbreeding_calculator.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/cubit/birds_filter_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/cubit/birds_table_view_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/bird_cage_group.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/bird_filter_bar.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/bird_row.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/bird_selection_bar.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/birds_roster_summary.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/widgets/birds_table.dart';
import 'package:birdbreeder/features/export/domain/columns/bird_export_columns.dart';
import 'package:birdbreeder/features/export/domain/export_request.dart';
import 'package:birdbreeder/features/export/presentation/cubit/export_cubit.dart';
import 'package:birdbreeder/features/export/presentation/export_sheet.dart';
import 'package:birdbreeder/features/menu/presentation/master_detail/master_detail_frame.dart';
import 'package:birdbreeder/features/menu/presentation/master_detail/master_pane.dart';
import 'package:birdbreeder/models/bird/bird_filter.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/cubits/generic_search_cubit/generic_search_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/utils/natural_compare.dart';
import 'package:birdbreeder/shared/widgets/bird_breeder_wrapper.dart';
import 'package:birdbreeder/shared/widgets/bottom_search_bar.dart';
import 'package:birdbreeder/shared/widgets/empty_state.dart';
import 'package:birdbreeder/shared/widgets/floating_header_scroll_view.dart';
import 'package:birdbreeder/shared/widgets/page_shortcuts.dart';
import 'package:birdbreeder/shared/widgets/sort_chip.dart';
import 'package:flutter/services.dart';

enum BirdOverviewMode {
  picker,
  viewer,
}

/// One cage and the birds it currently holds, for the grouped overview.
typedef _CageGroup = ({Cage? cage, String name, List<Bird> birds});

class BirdsOverviewScreen extends StatefulWidget {
  const BirdsOverviewScreen({
    super.key,
    this.mode = BirdOverviewMode.viewer,
    this.scrollController,
    this.partner,
  });

  final BirdOverviewMode mode;
  final ScrollController? scrollController;

  /// The bird a mate is being picked for; each row then shows the inbreeding
  /// of their offspring.
  final Bird? partner;

  @override
  State<BirdsOverviewScreen> createState() => _BirdsOverviewScreenState();
}

class _BirdsOverviewScreenState extends State<BirdsOverviewScreen> {
  /// Whether birds are grouped into cage cards (true) or shown as a flat list.
  bool _grouped = true;

  /// Ids of the birds selected in the table.
  Set<String> _selected = {};

  void _select(Set<String> ids) => setState(() => _selected = ids);

  /// Whether the screen is wide enough to offer the table (B-45): either the
  /// list sits beside a detail, or the overview spans a wide screen.
  bool _tableAvailable(double width) =>
      widget.mode == BirdOverviewMode.viewer &&
      (MasterPane.contains(context) || width >= MasterDetailFrame.minWidth);

  void openBird(Bird bird) {
    openDetail<void>(context, BirdRoute(bird: bird));
  }

  void pickBird(Bird bird) {
    context.router.maybePop(bird);
  }

  void onTapBird(Bird bird) {
    widget.mode == BirdOverviewMode.picker ? pickBird(bird) : openBird(bird);
  }

  /// Exports exactly what the list shows.
  ///
  /// The search cubit holds the filtered list the body last fed it, so its
  /// `searchedItems` is the rendered result of filter *and* search — no need
  /// to re-run either here.
  Future<void> exportBirds([List<Bird>? only]) async {
    final cubit = context.read<ExportCubit>();
    final translations = context.tr;
    final request = ExportRequest<Bird>(
      items: only ?? context.read<BirdSearchCubit>().searchedItems,
      listTitle: translations.export.lists.birds,
      fileBaseName: translations.export.file_names.birds,
      presets: BirdExportPresets.all,
    );

    final choice = await showExportSheet<Bird>(context, request);
    if (choice == null) return;

    await cubit.export(
      request: request,
      preset: choice.preset,
      format: choice.format,
      fileName: choice.fileName,
      profile: choice.profile,
      t: translations,
    );
  }

  /// Buckets birds by their cage, ordered by cage name with the
  /// "no cage" bucket last. Order within a group preserves the incoming
  /// (already filtered + sorted) order.
  List<_CageGroup> _groupByCage(List<Bird> birds) {
    final buckets = <String?, List<Bird>>{};
    for (final bird in birds) {
      buckets.putIfAbsent(bird.cageId, () => []).add(bird);
    }

    final groups = buckets.entries.map((entry) {
      final cage = entry.value.first.cageResolved;
      return (
        cage: cage,
        name: cage?.name ?? context.tr.birds.overview.no_cage,
        birds: entry.value,
      );
    }).toList();

    return groups
      ..sort((a, b) {
        if (a.cage == null) return 1;
        if (b.cage == null) return -1;
        return naturalCompare(a.name, b.name);
      });
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final available = _tableAvailable(constraints.maxWidth);
          final table = available &&
              !MasterPane.contains(context) &&
              context.watch<BirdsTableViewCubit>().state;
          return _scaffold(tableAvailable: available, showTable: table);
        },
      );

  Widget _scaffold({required bool tableAvailable, required bool showTable}) {
    return Scaffold(
      body: BlocListener<BirdBreederCubit, BirdBreederState>(
        listener: (context, state) {
          final appUserId = state.birdBreederResources.contacts.appUser?.id;
          if (appUserId != null) {
            context.read<BirdsFilterCubit>().initOwnerDefault(appUserId);
          }
        },
        child: BirdBreederWrapper(
          child: BlocBuilder<BirdBreederCubit, BirdBreederState>(
            builder: (context, state) {
              return BlocBuilder<BirdsFilterCubit, BirdFilter>(
                builder: (context, filter) {
                  final birds = state.birdBreederResources.birds;
                  final list =
                      context.watch<BirdsFilterCubit>().filterBirds(birds);
                  context.read<BirdSearchCubit>().setItems(list);

                  return BlocBuilder<BirdSearchCubit, Query>(
                    builder: (context, _) {
                      final searchedBirds =
                          context.read<BirdSearchCubit>().searchedItems;
                      final groups = _groupByCage(searchedBirds);
                      return FloatingHeaderScrollView(
                        controller: widget.scrollController,
                        header: _header(
                          filter,
                          searchedBirds,
                          groups,
                          tableAvailable: tableAvailable,
                          showTable: showTable,
                        ),
                        slivers: [
                          // An empty table keeps its header, which holds the
                          // filters that emptied it.
                          if (showTable &&
                              (searchedBirds.isNotEmpty ||
                                  context.read<BirdsFilterCubit>().isFiltered))
                            SliverPadding(
                              padding: searchedBirds.isEmpty
                                  ? const EdgeInsets.only(top: 4)
                                  : _listPadding,
                              sliver: BirdsTable(
                                birds: searchedBirds,
                                filters: BirdFilterBar.entriesOf(context),
                                onTap: onTapBird,
                                selected: _selected,
                                onSelectionChanged: _select,
                              ),
                            ),
                          if (searchedBirds.isEmpty)
                            _emptyList()
                          else if (showTable)
                            const SliverToBoxAdapter()
                          // A single "no cage" group adds a card around
                          // everything without grouping anything, so it
                          // falls back to the list.
                          else if (_grouped && !_onlyUncaged(groups))
                            _groupedList(groups)
                          else
                            _flatList(searchedBirds),
                        ],
                      ).withRefresher(
                        onRefresh: () async {
                          await context.read<BirdBreederCubit>().fetchBirds();
                        },
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
      floatingActionButtonLocation: BottomSearchBar.location,
      floatingActionButton: _bottomBar(selecting: showTable),
    );
  }

  /// The search bar, or the selection's actions while birds are selected in
  /// the table. The search bar stays mounted underneath, so its text and
  /// the search it drives survive a selection.
  Widget _bottomBar({required bool selecting}) {
    final selected = selecting
        ? context
            .read<BirdSearchCubit>()
            .searchedItems
            .where((b) => _selected.contains(b.id))
            .toList()
        : const <Bird>[];
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Visibility(
          visible: selected.isEmpty,
          maintainState: true,
          child: BottomSearchBar(
            hint: context.tr.common.search_in.birds,
            onSearch: (query) {
              context.read<BirdSearchCubit>().setSearch(query);
            },
            onAdd: () async {
              await openDetail<void>(context, BirdRoute(bird: null));
            },
          ),
        ),
        if (selected.isNotEmpty)
          PageShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.escape): () =>
                  _select({}),
            },
            child: BirdSelectionBar(
              birds: selected,
              onExport: () => unawaited(exportBirds(selected)),
              onClear: () => _select({}),
            ),
          ),
      ],
    );
  }

  /// App bar, filters and roster summary, which slide away while scrolling.
  Widget _header(
    BirdFilter filter,
    List<Bird> searchedBirds,
    List<_CageGroup> groups, {
    required bool tableAvailable,
    required bool showTable,
  }) {
    final forSale = searchedBirds
        .where(
          (b) => b.saleStatus == SaleStatus.listed,
        )
        .length;
    final filterCubit = context.read<BirdsFilterCubit>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SharedAppBarWithDrawer(
          title: context.tr.birds.title,
          hideMenuButton: widget.mode == BirdOverviewMode.picker,
          actions: [
            if (tableAvailable)
              IconButton(
                icon: Icon(showTable ? AppIcons.list : AppIcons.viewTable),
                tooltip: showTable
                    ? context.tr.birds.overview.view_list
                    : context.tr.birds.overview.view_table,
                onPressed: context.read<BirdsTableViewCubit>().toggle,
              ),
            if (!showTable)
              IconButton(
                icon: Icon(_grouped ? AppIcons.list : AppIcons.cageAviary),
                tooltip: _grouped
                    ? context.tr.birds.overview.view_list
                    : context.tr.birds.overview.view_grouped,
                onPressed: () => setState(() => _grouped = !_grouped),
              ),
            if (widget.mode == BirdOverviewMode.viewer)
              IconButton(
                icon: const Icon(AppIcons.export),
                tooltip: context.tr.export.title,
                onPressed: () => unawaited(exportBirds()),
              ),
          ],
        ),
        // The table filters and sorts in its header; what has no column is in
        // the overview next to the number of birds.
        if (!showTable) const BirdFilterBar(),
        if (widget.partner case final partner?) _PartnerHint(partner: partner),
        BirdsRosterSummary(
          total: searchedBirds.length,
          cageCount: groups.where((g) => g.cage != null).length,
          forSale: forSale,
          unfilteredTotal: filterCubit.isFiltered
              ? filterCubit
                  .unfilteredCount(context.read<BirdBreederCubit>().birds)
              : null,
          onResetFilter: filterCubit.resetFilter,
          trailing: showTable
              ? BirdFilterBar.overviewButton(context)
              : SortChip<BirdSort>(
                  current: filter.sort ?? BirdSort.updated,
                  ascending: filter.sortAscending,
                  options: BirdSort.values,
                  labelFor: (ctx, s) => s.getDisplayName(ctx),
                  onChanged: filterCubit.setSort,
                ),
        ),
      ],
    );
  }

  /// Inbreeding of an offspring of each bird with [BirdsOverviewScreen.partner],
  /// or null when no mate is being picked.
  ///
  /// One calculator serves the whole list so ancestors shared by many
  /// candidates are only evaluated once.
  InbreedingResult? Function(Bird bird)? _inbreedingFor() {
    final partner = widget.partner;
    if (partner == null) return null;
    final birds =
        context.read<BirdBreederCubit>().state.birdBreederResources.birds;
    final calculator = InbreedingCalculator(
      resolve: (id) => id == null ? null : birds.findById(id),
    );
    return (bird) => calculator.forOffspring(bird, partner);
  }

  static bool _onlyUncaged(List<_CageGroup> groups) =>
      groups.length == 1 && groups.single.cage == null;

  static const _listPadding = EdgeInsets.only(
    top: 4,
    bottom: BottomSearchBar.listPadding,
  );

  /// Distinguishes "no birds yet" from "the filter hides every bird", and
  /// offers the action that fixes each.
  Widget _emptyList() {
    final tr = context.tr.birds.overview;
    final hasBirds = context
        .read<BirdBreederCubit>()
        .state
        .birdBreederResources
        .birds
        .isNotEmpty;
    final filterCubit = context.read<BirdsFilterCubit>();
    final filterActive = filterCubit.isFiltered;
    return SliverToBoxAdapter(
      child: hasBirds
          ? EmptyState(
              icon: AppIcons.filterAltOff,
              title: tr.empty,
              message: tr.empty_filtered_message,
              // Only offered when a filter is set; a search without hits is
              // fixed in the search field, not here.
              actionLabel: filterActive ? tr.reset_filter : null,
              onAction: filterCubit.resetFilter,
            )
          : EmptyState(
              icon: AppIcons.menuBirds,
              title: tr.empty_none_title,
              message: tr.empty_none_message,
              actionLabel: context.tr.home.actions.add_bird,
              onAction: () => openDetail<void>(context, BirdRoute(bird: null)),
            ),
    );
  }

  /// Cage-grouped view: one [BirdCageGroup] card per cage.
  Widget _groupedList(List<_CageGroup> groups) {
    final inbreedingFor = _inbreedingFor();
    return SliverPadding(
      padding: _listPadding,
      sliver: SliverList.builder(
        itemCount: groups.length,
        itemBuilder: (context, i) {
          final group = groups[i];
          return BirdCageGroup(
            cage: group.cage,
            cageName: group.name,
            birds: group.birds,
            onTapBird: onTapBird,
            inbreedingFor: inbreedingFor,
          );
        },
      ),
    );
  }

  /// Flat view: all birds in a single full-width list, no cage grouping.
  Widget _flatList(List<Bird> birds) {
    final cs = Theme.of(context).colorScheme;
    final inbreedingFor = _inbreedingFor();
    return SliverPadding(
      padding: _listPadding,
      sliver: SliverList.builder(
        itemCount: birds.length,
        itemBuilder: (context, i) {
          return ColoredBox(
            color: cs.surface,
            child: BirdRow(
              bird: birds[i],
              isLast: i == birds.length - 1,
              showCage: true,
              onTap: () => onTapBird(birds[i]),
              inbreeding: inbreedingFor?.call(birds[i]),
            ),
          );
        },
      ),
    );
  }
}

/// Tells the breeder what the colored chips in the list mean while a mate
/// is picked.
class _PartnerHint extends StatelessWidget {
  const _PartnerHint({required this.partner});

  final Bird partner;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 2),
      child: Row(
        children: [
          Icon(AppIcons.infoOutline, size: 14, color: color),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              context.tr.inbreeding.picker_hint(
                Partner: '${partner.sex.symbol} ${partner.ringNumber ?? '—'}',
              ),
              style: TextStyle(fontSize: 12, color: color),
            ),
          ),
        ],
      ),
    );
  }
}
