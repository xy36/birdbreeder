import 'dart:typed_data';

import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/empty_router_page.dart';
import 'package:birdbreeder/features/account/account_page.dart';
// Referenced by the generated AccountRoute args; the generator does not
// add imports for types it only sees through a page's constructor.
import 'package:birdbreeder/features/account/account_section.dart';
import 'package:birdbreeder/features/account/online/online_sign_in_page.dart';
import 'package:birdbreeder/features/backup/backup_list_page.dart';
import 'package:birdbreeder/features/bestands/shared_bestands_page.dart';
import 'package:birdbreeder/features/bird_passport/presentation/passport_import_page.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/bird_page.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/birds_overview_page.dart';
import 'package:birdbreeder/features/birds/presentation/compare/bird_compare_page.dart';
import 'package:birdbreeder/features/birds/presentation/pedigree/pedigree_page.dart';
import 'package:birdbreeder/features/birds/presentation/photos/bird_photos_page.dart';
import 'package:birdbreeder/features/breedings/breeding_pair_details/breeding_pair_details_page.dart';
import 'package:birdbreeder/features/breedings/breeding_pairs/breeding_pairs_page.dart';
import 'package:birdbreeder/features/breedings/planner/breeding_planner_page.dart';
import 'package:birdbreeder/features/breedings/stats/breeding_stats_page.dart';
import 'package:birdbreeder/features/contacts/contact_details_page.dart';
import 'package:birdbreeder/features/contacts/contact_view_page.dart';
import 'package:birdbreeder/features/contacts/contacts_page.dart';
import 'package:birdbreeder/features/csv_import/csv_import_page.dart';
import 'package:birdbreeder/features/dashboard/dashboard_page.dart';
import 'package:birdbreeder/features/export/presentation/header/pdf_header_edit_page.dart';
import 'package:birdbreeder/features/export/presentation/header/pdf_header_list_page.dart';
import 'package:birdbreeder/features/finances/finances_page.dart';
import 'package:birdbreeder/features/foreign_birds/foreign_birds_page.dart';
import 'package:birdbreeder/features/health/bird_health_page.dart';
import 'package:birdbreeder/features/home/breeding_calendar_page.dart';
import 'package:birdbreeder/features/home/home_page.dart';
import 'package:birdbreeder/features/master_data/master_data_page.dart';
import 'package:birdbreeder/features/menu/presentation/menu_page.dart';
import 'package:birdbreeder/features/more/more_page.dart';
import 'package:birdbreeder/features/ressourcen_center/cages/cage_detail_page.dart';
import 'package:birdbreeder/features/ressourcen_center/cages/cages_page.dart';
import 'package:birdbreeder/features/ressourcen_center/categories/categories_page.dart';
import 'package:birdbreeder/features/ressourcen_center/categories/finance_category_detail_page.dart';
import 'package:birdbreeder/features/ressourcen_center/colors/color_detail_page.dart';
import 'package:birdbreeder/features/ressourcen_center/colors/colors_page.dart';
import 'package:birdbreeder/features/ressourcen_center/species/species_detail_page.dart';
import 'package:birdbreeder/features/ressourcen_center/species/species_page.dart';
import 'package:birdbreeder/features/sync/duplicates_page.dart';
import 'package:birdbreeder/features/sync/link_sync_page.dart';
import 'package:birdbreeder/features/transfer/accept_transfer_page.dart';
import 'package:birdbreeder/features/transfer/my_transfers_page.dart';
import 'package:birdbreeder/features/transfer/transfer_code_scanner_page.dart';
import 'package:birdbreeder/features/transfer/transfer_share_page.dart';
import 'package:birdbreeder/features/trash/trash_page.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/pdf_header/entity/pdf_header_profile.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:collection/collection.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        CustomRoute<void>(
          page: MenuRoute.page,
          path: '/',
          initial: true,
          transitionsBuilder: TransitionsBuilders.slideLeft,
          children: [
            AutoRoute(page: HomeRoute.page, path: 'home', initial: true),
            AutoRoute(page: BreedingCalendarRoute.page, path: 'home/calendar'),
            AutoRoute(page: BirdsOverviewRoute.page, path: 'birds'),
            AutoRoute(page: MoreRoute.page, path: 'more'),
            AutoRoute(page: BirdRoute.page, path: 'birds/bird'),
            AutoRoute(page: BirdPhotosRoute.page, path: 'birds/bird/photos'),
            AutoRoute(page: PedigreeRoute.page, path: 'birds/pedigree'),
            AutoRoute(page: BirdCompareRoute.page, path: 'birds/compare'),
            AutoRoute(page: ForeignBirdsRoute.page, path: 'birds/foreign'),
            AutoRoute(page: BirdHealthRoute.page, path: 'birds/health'),
            AutoRoute(page: ContactsRoute.page, path: 'contacts'),
            AutoRoute(page: ContactViewRoute.page, path: 'contacts/view'),
            AutoRoute(page: ContactDetailsRoute.page, path: 'contacts/details'),
            AutoRoute(page: BreedingPairsRoute.page, path: 'breedingPairs'),
            AutoRoute(
              page: BreedingPairDetailsRoute.page,
              path: 'breedingPairs/details',
            ),
            AutoRoute(
              page: BreedingStatsRoute.page,
              path: 'breedingPairs/stats',
            ),
            AutoRoute(
              page: BreedingPlannerRoute.page,
              path: 'breedingPairs/planner',
            ),
            AutoRoute(page: FinancesRoute.page, path: 'finances'),
            AutoRoute(page: AccountRoute.page, path: 'account'),
            AutoRoute(page: BackupListRoute.page, path: 'account/backups'),
            AutoRoute(page: OnlineSignInRoute.page, path: 'account/sign-in'),
            AutoRoute(page: MyTransfersRoute.page, path: 'transfers'),
            AutoRoute(page: SharedBestandsRoute.page, path: 'bestands'),
            AutoRoute(page: SyncLinkRoute.page, path: 'sync/link'),
            AutoRoute(page: DuplicatesRoute.page, path: 'sync/duplicates'),
            AutoRoute(page: AcceptTransferRoute.page, path: 'transfers/accept'),
            // "Accept in the browser" on the transfer page lands here. A page
            // may be registered only once, so the link redirects.
            RedirectRoute(
              path: 'transfer/:code',
              redirectTo: 'transfers/accept?code=:code',
            ),
            AutoRoute(
              page: TransferCodeScannerRoute.page,
              path: 'transfers/scan',
            ),
            AutoRoute(page: TransferShareRoute.page, path: 'transfers/share'),
            AutoRoute(
              page: PdfHeaderListRoute.page,
              path: 'account/pdf-header',
            ),
            AutoRoute(
              page: PdfHeaderEditRoute.page,
              path: 'account/pdf-header/edit',
            ),
            AutoRoute(page: CsvImportRoute.page, path: 'csv-import'),
            AutoRoute(
              page: PassportImportRoute.page,
              path: 'passport-import',
            ),
            AutoRoute(page: TrashRoute.page, path: 'trash'),
            AutoRoute(page: DashboardRoute.page, path: 'dashboard'),
            AutoRoute(page: MasterDataRoute.page, path: 'resources'),
            AutoRoute(page: CagesTabRoute.page, path: 'resources/cages'),
            AutoRoute(page: ColorsTabRoute.page, path: 'resources/colors'),
            AutoRoute(page: SpeciesTabRoute.page, path: 'resources/species'),
            AutoRoute(
              page: CategoriesTabRoute.page,
              path: 'resources/categories',
            ),
            AutoRoute(
              page: CageDetailRoute.page,
              path: 'resources/cages/detail',
            ),
            AutoRoute(
              page: ColorDetailRoute.page,
              path: 'resources/colors/detail',
            ),
            AutoRoute(
              page: SpeciesDetailRoute.page,
              path: 'resources/species/detail',
            ),
            AutoRoute(
              page: CategoryDetailRoute.page,
              path: 'resources/categories/detail',
            ),
          ],
        ),
      ];
}
