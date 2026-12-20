import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/shared/icons.dart';

enum MenuPage {
  home(),
  birds(),
  contacts(),
  breedings(),
  finances(),
  species(),
  cages(),
  colors(),
  financesCategories(),
  csvImport(),
  passportImport(),
  trash(),
  dashboard(),
  account(),
  more();

  const MenuPage();

  /// The destinations of the bottom bar and the navigation rail, in order.
  ///
  /// Every other page lives behind [more].
  static const List<MenuPage> destinations = [
    home,
    birds,
    breedings,
    finances,
    more,
  ];

  /// The destination that is highlighted while this page is shown.
  MenuPage get destination => destinations.contains(this) ? this : more;

  /// Whether this page is reached through the [more] hub, so its app bar
  /// offers a way back there.
  bool get isUnderMore => destination == more && this != more;

  IconData get icon => switch (this) {
        MenuPage.home => AppIcons.menuHome,
        MenuPage.birds => AppIcons.menuBirds,
        MenuPage.contacts => AppIcons.menuContacts,
        MenuPage.breedings => AppIcons.menuBreedings,
        MenuPage.finances => AppIcons.menuFinances,
        MenuPage.species => AppIcons.species,
        MenuPage.cages => AppIcons.menuCages,
        MenuPage.colors => AppIcons.color,
        MenuPage.financesCategories => AppIcons.menuCategories,
        MenuPage.csvImport => AppIcons.menuCsvImport,
        MenuPage.passportImport => AppIcons.menuPassportImport,
        MenuPage.trash => AppIcons.menuTrash,
        MenuPage.dashboard => AppIcons.menuDashboard,
        MenuPage.account => AppIcons.menuAccount,
        MenuPage.more => AppIcons.menuMore,
      };

  /// The two-tone variant shown for the selected destination.
  DuotoneIconData? get selectedIcon => switch (this) {
        MenuPage.home => AppIcons.menuHomeSelected,
        MenuPage.birds => AppIcons.menuBirdsSelected,
        MenuPage.breedings => AppIcons.menuBreedingsSelected,
        MenuPage.finances => AppIcons.menuFinancesSelected,
        MenuPage.more => AppIcons.menuMoreSelected,
        _ => null,
      };

  String getLabel(BuildContext context) {
    return switch (this) {
      MenuPage.home => context.tr.menu.home.title,
      MenuPage.birds => context.tr.menu.birds.title,
      MenuPage.contacts => context.tr.menu.contacts.title,
      MenuPage.breedings => context.tr.menu.breedings.title,
      MenuPage.finances => context.tr.menu.finances.title,
      MenuPage.species => context.tr.menu.species.title,
      MenuPage.cages => context.tr.menu.cages.title,
      MenuPage.colors => context.tr.menu.colors.title,
      MenuPage.financesCategories => context.tr.menu.finance_categories.title,
      MenuPage.csvImport => context.tr.menu.csv_import.title,
      MenuPage.passportImport => context.tr.menu.passport_import.title,
      MenuPage.trash => context.tr.menu.trash.title,
      MenuPage.dashboard => context.tr.menu.dashboard.title,
      MenuPage.account => context.tr.menu.account.title,
      MenuPage.more => context.tr.menu.more.title,
    };
  }

  /// Label in the bottom bar and the rail, where long words wrap at large
  /// text sizes; titles keep [getLabel].
  String getShortLabel(BuildContext context) => switch (this) {
        MenuPage.breedings => context.tr.menu.breedings.short,
        _ => getLabel(context),
      };

  String getSubtitle(BuildContext context) {
    return switch (this) {
      MenuPage.home => context.tr.menu.home.description,
      MenuPage.birds => context.tr.menu.birds.description,
      MenuPage.contacts => context.tr.menu.contacts.description,
      MenuPage.breedings => context.tr.menu.breedings.description,
      MenuPage.finances => context.tr.menu.finances.description,
      MenuPage.species => context.tr.menu.species.description,
      MenuPage.cages => context.tr.menu.cages.description,
      MenuPage.colors => context.tr.menu.colors.description,
      MenuPage.financesCategories =>
        context.tr.menu.finance_categories.description,
      MenuPage.csvImport => context.tr.menu.csv_import.description,
      MenuPage.passportImport => context.tr.menu.passport_import.description,
      MenuPage.trash => context.tr.menu.trash.description,
      MenuPage.dashboard => context.tr.menu.dashboard.description,
      MenuPage.account => context.tr.menu.account.description,
      MenuPage.more => context.tr.menu.more.description,
    };
  }

  /// Returns the route name for the page
  PageRouteInfo get routeName {
    return switch (this) {
      MenuPage.home => const HomeRoute(),
      MenuPage.birds => const BirdsOverviewRoute(),
      MenuPage.contacts => const ContactsRoute(),
      MenuPage.breedings => const BreedingPairsRoute(),
      MenuPage.finances => const FinancesRoute(),
      MenuPage.account => AccountRoute(),
      MenuPage.species => const SpeciesTabRoute(),
      MenuPage.cages => const CagesTabRoute(),
      MenuPage.colors => const ColorsTabRoute(),
      MenuPage.financesCategories => const CategoriesTabRoute(),
      MenuPage.csvImport => const CsvImportRoute(),
      MenuPage.passportImport => PassportImportRoute(),
      MenuPage.trash => const TrashRoute(),
      MenuPage.dashboard => const DashboardRoute(),
      MenuPage.more => const MoreRoute(),
    };
  }
}
