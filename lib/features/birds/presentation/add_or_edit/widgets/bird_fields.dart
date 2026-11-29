import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/bird_summary_header.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/breeding/breeder_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/breeding/children_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/breeding/parent_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/identification_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/keeping_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/notes_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/photos_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/purchase_and_sale/purchase_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/purchase_and_sale/sale_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/purchase_and_sale/sale_status_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/status_and_life_cycle/life_stage_section.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/icons.dart';

enum BirdSections {
  general,
  statusAndLifeCycle,
  breeding,
  purchaseAndSale;

  String getDisplayName(BuildContext context) {
    switch (this) {
      case BirdSections.general:
        return context.tr.bird.tabs.general;
      case BirdSections.statusAndLifeCycle:
        return context.tr.bird.tabs.state_and_life;
      case BirdSections.breeding:
        return context.tr.bird.tabs.breeding;
      case BirdSections.purchaseAndSale:
        return context.tr.bird.tabs.purchase_and_sale;
    }
  }

  Widget getIcon() {
    return Icon(
      switch (this) {
        BirdSections.general => AppIcons.birdTabsGeneral,
        BirdSections.breeding => AppIcons.birdTabsBreeding,
        BirdSections.statusAndLifeCycle => AppIcons.birdTabsStatusAndLifeCycle,
        BirdSections.purchaseAndSale => AppIcons.birdTabsPurchaseAndSale,
      },
    );
  }

  List<Widget> getSectionWidgets(BuildContext context, Bird bird) {
    switch (this) {
      case BirdSections.general:
        return [
          IdentificationSection(bird),
          KeepingSection(bird),
          PhotosSection(bird),
          NotesSection(bird),
        ];
      case BirdSections.statusAndLifeCycle:
        return [
          LifeStageSection(bird),
        ];
      case BirdSections.breeding:
        return [
          ParentSection(bird),
          ChildrenSection(bird),
          BreederSection(bird),
        ];
      case BirdSections.purchaseAndSale:
        return [
          SaleStatusSection(bird),
          PurchaseSection(bird),
          SaleSection(bird),
        ];
    }
  }
}

final formKey = GlobalKey<FormBuilderState>();

class BirdFields extends StatefulWidget {
  const BirdFields({required this.bird, super.key, this.quickCreate = false});

  final Bird bird;

  /// Shows only what a new bird needs, without tabs.
  ///
  /// Everything else (photos, parents, life stage, sale) is added after the
  /// first save, when the screen switches to the full tabbed form.
  final bool quickCreate;

  @override
  State<BirdFields> createState() => _BirdFieldsState();
}

class _BirdFieldsState extends State<BirdFields> with TickerProviderStateMixin {
  late final TabController controller;

  @override
  void initState() {
    super.initState();
    controller = TabController(length: BirdSections.values.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.quickCreate) {
      return FormBuilder(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            BirdSummaryHeader(bird: widget.bird),
            IdentificationSection(widget.bird),
            KeepingSection(widget.bird),
            const _MoreAfterSaveHint(),
          ],
        ),
      );
    }
    return FormBuilder(
      key: formKey,
      child: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          // Summary scrolls away with the header.
          SliverToBoxAdapter(child: BirdSummaryHeader(bird: widget.bird)),
          // Tabs stay pinned beneath it.
          SliverOverlapAbsorber(
            handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            sliver: SliverPersistentHeader(
              pinned: true,
              delegate: _PinnedTabBar(_buildTabBar(context)),
            ),
          ),
        ],
        body: TabBarView(
          controller: controller,
          children: [
            for (final section in BirdSections.values)
              Builder(
                builder: (context) => CustomScrollView(
                  key: PageStorageKey(section),
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  slivers: [
                    SliverOverlapInjector(
                      handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                        context,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Column(
                        children:
                            section.getSectionWidgets(context, widget.bird),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  TabBar _buildTabBar(BuildContext context) {
    return TabBar(
      indicatorPadding: const EdgeInsets.symmetric(vertical: 8),
      controller: controller,
      isScrollable: true,
      physics: const BouncingScrollPhysics(),
      tabAlignment: TabAlignment.center,
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Theme.of(context).colorScheme.primaryContainer,
      ),
      tabs: BirdSections.values
          .map(
            (tab) => Padding(
              padding: const EdgeInsets.all(8),
              child: Tab(
                icon: tab.getIcon(),
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    tab.getDisplayName(context),
                    style: context.bodySmall,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

/// Pins the [TabBar] beneath the collapsing summary header.
class _PinnedTabBar extends SliverPersistentHeaderDelegate {
  const _PinnedTabBar(this.tabBar);

  final TabBar tabBar;

  static const double _height = 88;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_PinnedTabBar oldDelegate) => oldDelegate.tabBar != tabBar;
}

/// Tells the user where the rest of the form went in [BirdFields.quickCreate].
class _MoreAfterSaveHint extends StatelessWidget {
  const _MoreAfterSaveHint();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(AppIcons.infoOutline, size: 18, color: scheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              context.tr.bird.more_after_save,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}
