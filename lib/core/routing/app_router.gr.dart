// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AcceptTransferPage]
class AcceptTransferRoute extends PageRouteInfo<AcceptTransferRouteArgs> {
  AcceptTransferRoute({String? code, Key? key, List<PageRouteInfo>? children})
      : super(
          AcceptTransferRoute.name,
          args: AcceptTransferRouteArgs(code: code, key: key),
          rawQueryParams: {'code': code},
          initialChildren: children,
        );

  static const String name = 'AcceptTransferRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<AcceptTransferRouteArgs>(
        orElse: () =>
            AcceptTransferRouteArgs(code: queryParams.optString('code')),
      );
      return AcceptTransferPage(code: args.code, key: args.key);
    },
  );
}

class AcceptTransferRouteArgs {
  const AcceptTransferRouteArgs({this.code, this.key});

  final String? code;

  final Key? key;

  @override
  String toString() {
    return 'AcceptTransferRouteArgs{code: $code, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AcceptTransferRouteArgs) return false;
    return code == other.code && key == other.key;
  }

  @override
  int get hashCode => code.hashCode ^ key.hashCode;
}

/// generated route for
/// [AccountPage]
class AccountRoute extends PageRouteInfo<AccountRouteArgs> {
  AccountRoute({
    Key? key,
    AccountSection? scrollTo,
    List<PageRouteInfo>? children,
  }) : super(
          AccountRoute.name,
          args: AccountRouteArgs(key: key, scrollTo: scrollTo),
          initialChildren: children,
        );

  static const String name = 'AccountRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AccountRouteArgs>(
        orElse: () => const AccountRouteArgs(),
      );
      return AccountPage(key: args.key, scrollTo: args.scrollTo);
    },
  );
}

class AccountRouteArgs {
  const AccountRouteArgs({this.key, this.scrollTo});

  final Key? key;

  final AccountSection? scrollTo;

  @override
  String toString() {
    return 'AccountRouteArgs{key: $key, scrollTo: $scrollTo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AccountRouteArgs) return false;
    return key == other.key && scrollTo == other.scrollTo;
  }

  @override
  int get hashCode => key.hashCode ^ scrollTo.hashCode;
}

/// generated route for
/// [BackupListPage]
class BackupListRoute extends PageRouteInfo<void> {
  const BackupListRoute({List<PageRouteInfo>? children})
      : super(BackupListRoute.name, initialChildren: children);

  static const String name = 'BackupListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BackupListPage();
    },
  );
}

/// generated route for
/// [BirdComparePage]
class BirdCompareRoute extends PageRouteInfo<BirdCompareRouteArgs> {
  BirdCompareRoute({
    required List<String> birdIds,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          BirdCompareRoute.name,
          args: BirdCompareRouteArgs(birdIds: birdIds, key: key),
          initialChildren: children,
        );

  static const String name = 'BirdCompareRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BirdCompareRouteArgs>();
      return BirdComparePage(birdIds: args.birdIds, key: args.key);
    },
  );
}

class BirdCompareRouteArgs {
  const BirdCompareRouteArgs({required this.birdIds, this.key});

  final List<String> birdIds;

  final Key? key;

  @override
  String toString() {
    return 'BirdCompareRouteArgs{birdIds: $birdIds, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BirdCompareRouteArgs) return false;
    return const ListEquality<String>().equals(birdIds, other.birdIds) &&
        key == other.key;
  }

  @override
  int get hashCode => const ListEquality<String>().hash(birdIds) ^ key.hashCode;
}

/// generated route for
/// [BirdHealthPage]
class BirdHealthRoute extends PageRouteInfo<BirdHealthRouteArgs> {
  BirdHealthRoute({required Bird bird, Key? key, List<PageRouteInfo>? children})
      : super(
          BirdHealthRoute.name,
          args: BirdHealthRouteArgs(bird: bird, key: key),
          initialChildren: children,
        );

  static const String name = 'BirdHealthRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BirdHealthRouteArgs>();
      return BirdHealthPage(bird: args.bird, key: args.key);
    },
  );
}

class BirdHealthRouteArgs {
  const BirdHealthRouteArgs({required this.bird, this.key});

  final Bird bird;

  final Key? key;

  @override
  String toString() {
    return 'BirdHealthRouteArgs{bird: $bird, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BirdHealthRouteArgs) return false;
    return bird == other.bird && key == other.key;
  }

  @override
  int get hashCode => bird.hashCode ^ key.hashCode;
}

/// generated route for
/// [BirdPage]
class BirdRoute extends PageRouteInfo<BirdRouteArgs> {
  BirdRoute({required Bird? bird, Key? key, List<PageRouteInfo>? children})
      : super(
          BirdRoute.name,
          args: BirdRouteArgs(bird: bird, key: key),
          initialChildren: children,
        );

  static const String name = 'BirdRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BirdRouteArgs>();
      return BirdPage(bird: args.bird, key: args.key);
    },
  );
}

class BirdRouteArgs {
  const BirdRouteArgs({required this.bird, this.key});

  final Bird? bird;

  final Key? key;

  @override
  String toString() {
    return 'BirdRouteArgs{bird: $bird, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BirdRouteArgs) return false;
    return bird == other.bird && key == other.key;
  }

  @override
  int get hashCode => bird.hashCode ^ key.hashCode;
}

/// generated route for
/// [BirdPhotosPage]
class BirdPhotosRoute extends PageRouteInfo<BirdPhotosRouteArgs> {
  BirdPhotosRoute({required Bird bird, Key? key, List<PageRouteInfo>? children})
      : super(
          BirdPhotosRoute.name,
          args: BirdPhotosRouteArgs(bird: bird, key: key),
          initialChildren: children,
        );

  static const String name = 'BirdPhotosRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BirdPhotosRouteArgs>();
      return BirdPhotosPage(bird: args.bird, key: args.key);
    },
  );
}

class BirdPhotosRouteArgs {
  const BirdPhotosRouteArgs({required this.bird, this.key});

  final Bird bird;

  final Key? key;

  @override
  String toString() {
    return 'BirdPhotosRouteArgs{bird: $bird, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BirdPhotosRouteArgs) return false;
    return bird == other.bird && key == other.key;
  }

  @override
  int get hashCode => bird.hashCode ^ key.hashCode;
}

/// generated route for
/// [BirdsOverviewPage]
class BirdsOverviewRoute extends PageRouteInfo<void> {
  const BirdsOverviewRoute({List<PageRouteInfo>? children})
      : super(BirdsOverviewRoute.name, initialChildren: children);

  static const String name = 'BirdsOverviewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BirdsOverviewPage();
    },
  );
}

/// generated route for
/// [BreedingCalendarPage]
class BreedingCalendarRoute extends PageRouteInfo<void> {
  const BreedingCalendarRoute({List<PageRouteInfo>? children})
      : super(BreedingCalendarRoute.name, initialChildren: children);

  static const String name = 'BreedingCalendarRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BreedingCalendarPage();
    },
  );
}

/// generated route for
/// [BreedingPairDetailsPage]
class BreedingPairDetailsRoute
    extends PageRouteInfo<BreedingPairDetailsRouteArgs> {
  BreedingPairDetailsRoute({
    required String breedingPairId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          BreedingPairDetailsRoute.name,
          args: BreedingPairDetailsRouteArgs(
            breedingPairId: breedingPairId,
            key: key,
          ),
          initialChildren: children,
        );

  static const String name = 'BreedingPairDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BreedingPairDetailsRouteArgs>();
      return BreedingPairDetailsPage(
        breedingPairId: args.breedingPairId,
        key: args.key,
      );
    },
  );
}

class BreedingPairDetailsRouteArgs {
  const BreedingPairDetailsRouteArgs({required this.breedingPairId, this.key});

  final String breedingPairId;

  final Key? key;

  @override
  String toString() {
    return 'BreedingPairDetailsRouteArgs{breedingPairId: $breedingPairId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BreedingPairDetailsRouteArgs) return false;
    return breedingPairId == other.breedingPairId && key == other.key;
  }

  @override
  int get hashCode => breedingPairId.hashCode ^ key.hashCode;
}

/// generated route for
/// [BreedingPairsPage]
class BreedingPairsRoute extends PageRouteInfo<void> {
  const BreedingPairsRoute({List<PageRouteInfo>? children})
      : super(BreedingPairsRoute.name, initialChildren: children);

  static const String name = 'BreedingPairsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BreedingPairsPage();
    },
  );
}

/// generated route for
/// [BreedingPlannerPage]
class BreedingPlannerRoute extends PageRouteInfo<void> {
  const BreedingPlannerRoute({List<PageRouteInfo>? children})
      : super(BreedingPlannerRoute.name, initialChildren: children);

  static const String name = 'BreedingPlannerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BreedingPlannerPage();
    },
  );
}

/// generated route for
/// [BreedingStatsPage]
class BreedingStatsRoute extends PageRouteInfo<void> {
  const BreedingStatsRoute({List<PageRouteInfo>? children})
      : super(BreedingStatsRoute.name, initialChildren: children);

  static const String name = 'BreedingStatsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BreedingStatsPage();
    },
  );
}

/// generated route for
/// [CageDetailPage]
class CageDetailRoute extends PageRouteInfo<CageDetailRouteArgs> {
  CageDetailRoute({required Cage cage, Key? key, List<PageRouteInfo>? children})
      : super(
          CageDetailRoute.name,
          args: CageDetailRouteArgs(cage: cage, key: key),
          initialChildren: children,
        );

  static const String name = 'CageDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CageDetailRouteArgs>();
      return CageDetailPage(cage: args.cage, key: args.key);
    },
  );
}

class CageDetailRouteArgs {
  const CageDetailRouteArgs({required this.cage, this.key});

  final Cage cage;

  final Key? key;

  @override
  String toString() {
    return 'CageDetailRouteArgs{cage: $cage, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CageDetailRouteArgs) return false;
    return cage == other.cage && key == other.key;
  }

  @override
  int get hashCode => cage.hashCode ^ key.hashCode;
}

/// generated route for
/// [CagesPage]
class CagesTabRoute extends PageRouteInfo<void> {
  const CagesTabRoute({List<PageRouteInfo>? children})
      : super(CagesTabRoute.name, initialChildren: children);

  static const String name = 'CagesTabRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CagesPage();
    },
  );
}

/// generated route for
/// [CategoriesPage]
class CategoriesTabRoute extends PageRouteInfo<void> {
  const CategoriesTabRoute({List<PageRouteInfo>? children})
      : super(CategoriesTabRoute.name, initialChildren: children);

  static const String name = 'CategoriesTabRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CategoriesPage();
    },
  );
}

/// generated route for
/// [CategoryDetailPage]
class CategoryDetailRoute extends PageRouteInfo<CategoryDetailRouteArgs> {
  CategoryDetailRoute({
    required FinanceCategory category,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          CategoryDetailRoute.name,
          args: CategoryDetailRouteArgs(category: category, key: key),
          initialChildren: children,
        );

  static const String name = 'CategoryDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CategoryDetailRouteArgs>();
      return CategoryDetailPage(category: args.category, key: args.key);
    },
  );
}

class CategoryDetailRouteArgs {
  const CategoryDetailRouteArgs({required this.category, this.key});

  final FinanceCategory category;

  final Key? key;

  @override
  String toString() {
    return 'CategoryDetailRouteArgs{category: $category, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CategoryDetailRouteArgs) return false;
    return category == other.category && key == other.key;
  }

  @override
  int get hashCode => category.hashCode ^ key.hashCode;
}

/// generated route for
/// [ColorDetailPage]
class ColorDetailRoute extends PageRouteInfo<ColorDetailRouteArgs> {
  ColorDetailRoute({
    required BirdColor color,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          ColorDetailRoute.name,
          args: ColorDetailRouteArgs(color: color, key: key),
          initialChildren: children,
        );

  static const String name = 'ColorDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ColorDetailRouteArgs>();
      return ColorDetailPage(color: args.color, key: args.key);
    },
  );
}

class ColorDetailRouteArgs {
  const ColorDetailRouteArgs({required this.color, this.key});

  final BirdColor color;

  final Key? key;

  @override
  String toString() {
    return 'ColorDetailRouteArgs{color: $color, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ColorDetailRouteArgs) return false;
    return color == other.color && key == other.key;
  }

  @override
  int get hashCode => color.hashCode ^ key.hashCode;
}

/// generated route for
/// [ColorsPage]
class ColorsTabRoute extends PageRouteInfo<void> {
  const ColorsTabRoute({List<PageRouteInfo>? children})
      : super(ColorsTabRoute.name, initialChildren: children);

  static const String name = 'ColorsTabRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ColorsPage();
    },
  );
}

/// generated route for
/// [ContactDetailsPage]
class ContactDetailsRoute extends PageRouteInfo<ContactDetailsRouteArgs> {
  ContactDetailsRoute({
    Key? key,
    Contact? initialContact,
    List<PageRouteInfo>? children,
  }) : super(
          ContactDetailsRoute.name,
          args: ContactDetailsRouteArgs(
            key: key,
            initialContact: initialContact,
          ),
          initialChildren: children,
        );

  static const String name = 'ContactDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ContactDetailsRouteArgs>(
        orElse: () => const ContactDetailsRouteArgs(),
      );
      return ContactDetailsPage(
        key: args.key,
        initialContact: args.initialContact,
      );
    },
  );
}

class ContactDetailsRouteArgs {
  const ContactDetailsRouteArgs({this.key, this.initialContact});

  final Key? key;

  final Contact? initialContact;

  @override
  String toString() {
    return 'ContactDetailsRouteArgs{key: $key, initialContact: $initialContact}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ContactDetailsRouteArgs) return false;
    return key == other.key && initialContact == other.initialContact;
  }

  @override
  int get hashCode => key.hashCode ^ initialContact.hashCode;
}

/// generated route for
/// [ContactViewPage]
class ContactViewRoute extends PageRouteInfo<ContactViewRouteArgs> {
  ContactViewRoute({
    required Contact contact,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          ContactViewRoute.name,
          args: ContactViewRouteArgs(contact: contact, key: key),
          initialChildren: children,
        );

  static const String name = 'ContactViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ContactViewRouteArgs>();
      return ContactViewPage(contact: args.contact, key: args.key);
    },
  );
}

class ContactViewRouteArgs {
  const ContactViewRouteArgs({required this.contact, this.key});

  final Contact contact;

  final Key? key;

  @override
  String toString() {
    return 'ContactViewRouteArgs{contact: $contact, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ContactViewRouteArgs) return false;
    return contact == other.contact && key == other.key;
  }

  @override
  int get hashCode => contact.hashCode ^ key.hashCode;
}

/// generated route for
/// [ContactsPage]
class ContactsRoute extends PageRouteInfo<void> {
  const ContactsRoute({List<PageRouteInfo>? children})
      : super(ContactsRoute.name, initialChildren: children);

  static const String name = 'ContactsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ContactsPage();
    },
  );
}

/// generated route for
/// [CsvImportPage]
class CsvImportRoute extends PageRouteInfo<void> {
  const CsvImportRoute({List<PageRouteInfo>? children})
      : super(CsvImportRoute.name, initialChildren: children);

  static const String name = 'CsvImportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CsvImportPage();
    },
  );
}

/// generated route for
/// [DashboardPage]
class DashboardRoute extends PageRouteInfo<void> {
  const DashboardRoute({List<PageRouteInfo>? children})
      : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashboardPage();
    },
  );
}

/// generated route for
/// [DuplicatesPage]
class DuplicatesRoute extends PageRouteInfo<void> {
  const DuplicatesRoute({List<PageRouteInfo>? children})
      : super(DuplicatesRoute.name, initialChildren: children);

  static const String name = 'DuplicatesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DuplicatesPage();
    },
  );
}

/// generated route for
/// [EmptyRouterPage]
class EmptyRouterRoute extends PageRouteInfo<void> {
  const EmptyRouterRoute({List<PageRouteInfo>? children})
      : super(EmptyRouterRoute.name, initialChildren: children);

  static const String name = 'EmptyRouterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const EmptyRouterPage();
    },
  );
}

/// generated route for
/// [FinancesPage]
class FinancesRoute extends PageRouteInfo<void> {
  const FinancesRoute({List<PageRouteInfo>? children})
      : super(FinancesRoute.name, initialChildren: children);

  static const String name = 'FinancesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FinancesPage();
    },
  );
}

/// generated route for
/// [ForeignBirdsPage]
class ForeignBirdsRoute extends PageRouteInfo<ForeignBirdsRouteArgs> {
  ForeignBirdsRoute({
    Key? key,
    Set<String>? onlyIds,
    List<PageRouteInfo>? children,
  }) : super(
          ForeignBirdsRoute.name,
          args: ForeignBirdsRouteArgs(key: key, onlyIds: onlyIds),
          initialChildren: children,
        );

  static const String name = 'ForeignBirdsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ForeignBirdsRouteArgs>(
        orElse: () => const ForeignBirdsRouteArgs(),
      );
      return ForeignBirdsPage(key: args.key, onlyIds: args.onlyIds);
    },
  );
}

class ForeignBirdsRouteArgs {
  const ForeignBirdsRouteArgs({this.key, this.onlyIds});

  final Key? key;

  final Set<String>? onlyIds;

  @override
  String toString() {
    return 'ForeignBirdsRouteArgs{key: $key, onlyIds: $onlyIds}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ForeignBirdsRouteArgs) return false;
    return key == other.key &&
        const SetEquality<String>().equals(onlyIds, other.onlyIds);
  }

  @override
  int get hashCode => key.hashCode ^ const SetEquality<String>().hash(onlyIds);
}

/// generated route for
/// [HomePage]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
      : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomePage();
    },
  );
}

/// generated route for
/// [MasterDataPage]
class MasterDataRoute extends PageRouteInfo<void> {
  const MasterDataRoute({List<PageRouteInfo>? children})
      : super(MasterDataRoute.name, initialChildren: children);

  static const String name = 'MasterDataRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MasterDataPage();
    },
  );
}

/// generated route for
/// [MenuPage]
class MenuRoute extends PageRouteInfo<void> {
  const MenuRoute({List<PageRouteInfo>? children})
      : super(MenuRoute.name, initialChildren: children);

  static const String name = 'MenuRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MenuPage();
    },
  );
}

/// generated route for
/// [MorePage]
class MoreRoute extends PageRouteInfo<void> {
  const MoreRoute({List<PageRouteInfo>? children})
      : super(MoreRoute.name, initialChildren: children);

  static const String name = 'MoreRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MorePage();
    },
  );
}

/// generated route for
/// [MyTransfersPage]
class MyTransfersRoute extends PageRouteInfo<void> {
  const MyTransfersRoute({List<PageRouteInfo>? children})
      : super(MyTransfersRoute.name, initialChildren: children);

  static const String name = 'MyTransfersRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MyTransfersPage();
    },
  );
}

/// generated route for
/// [OnlineSignInPage]
class OnlineSignInRoute extends PageRouteInfo<OnlineSignInRouteArgs> {
  OnlineSignInRoute({
    VoidCallback? onSignedIn,
    bool register = false,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          OnlineSignInRoute.name,
          args: OnlineSignInRouteArgs(
            onSignedIn: onSignedIn,
            register: register,
            key: key,
          ),
          initialChildren: children,
        );

  static const String name = 'OnlineSignInRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OnlineSignInRouteArgs>(
        orElse: () => const OnlineSignInRouteArgs(),
      );
      return OnlineSignInPage(
        onSignedIn: args.onSignedIn,
        register: args.register,
        key: args.key,
      );
    },
  );
}

class OnlineSignInRouteArgs {
  const OnlineSignInRouteArgs({
    this.onSignedIn,
    this.register = false,
    this.key,
  });

  final VoidCallback? onSignedIn;

  final bool register;

  final Key? key;

  @override
  String toString() {
    return 'OnlineSignInRouteArgs{onSignedIn: $onSignedIn, register: $register, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OnlineSignInRouteArgs) return false;
    return onSignedIn == other.onSignedIn &&
        register == other.register &&
        key == other.key;
  }

  @override
  int get hashCode => onSignedIn.hashCode ^ register.hashCode ^ key.hashCode;
}

/// generated route for
/// [PassportImportPage]
class PassportImportRoute extends PageRouteInfo<PassportImportRouteArgs> {
  PassportImportRoute({
    Uint8List? package,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          PassportImportRoute.name,
          args: PassportImportRouteArgs(package: package, key: key),
          initialChildren: children,
        );

  static const String name = 'PassportImportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PassportImportRouteArgs>(
        orElse: () => const PassportImportRouteArgs(),
      );
      return PassportImportPage(package: args.package, key: args.key);
    },
  );
}

class PassportImportRouteArgs {
  const PassportImportRouteArgs({this.package, this.key});

  final Uint8List? package;

  final Key? key;

  @override
  String toString() {
    return 'PassportImportRouteArgs{package: $package, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PassportImportRouteArgs) return false;
    return package == other.package && key == other.key;
  }

  @override
  int get hashCode => package.hashCode ^ key.hashCode;
}

/// generated route for
/// [PdfHeaderEditPage]
class PdfHeaderEditRoute extends PageRouteInfo<PdfHeaderEditRouteArgs> {
  PdfHeaderEditRoute({
    PdfHeaderProfile? profile,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          PdfHeaderEditRoute.name,
          args: PdfHeaderEditRouteArgs(profile: profile, key: key),
          initialChildren: children,
        );

  static const String name = 'PdfHeaderEditRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PdfHeaderEditRouteArgs>(
        orElse: () => const PdfHeaderEditRouteArgs(),
      );
      return PdfHeaderEditPage(profile: args.profile, key: args.key);
    },
  );
}

class PdfHeaderEditRouteArgs {
  const PdfHeaderEditRouteArgs({this.profile, this.key});

  final PdfHeaderProfile? profile;

  final Key? key;

  @override
  String toString() {
    return 'PdfHeaderEditRouteArgs{profile: $profile, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PdfHeaderEditRouteArgs) return false;
    return profile == other.profile && key == other.key;
  }

  @override
  int get hashCode => profile.hashCode ^ key.hashCode;
}

/// generated route for
/// [PdfHeaderListPage]
class PdfHeaderListRoute extends PageRouteInfo<void> {
  const PdfHeaderListRoute({List<PageRouteInfo>? children})
      : super(PdfHeaderListRoute.name, initialChildren: children);

  static const String name = 'PdfHeaderListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PdfHeaderListPage();
    },
  );
}

/// generated route for
/// [PedigreePage]
class PedigreeRoute extends PageRouteInfo<PedigreeRouteArgs> {
  PedigreeRoute({required Bird bird, Key? key, List<PageRouteInfo>? children})
      : super(
          PedigreeRoute.name,
          args: PedigreeRouteArgs(bird: bird, key: key),
          initialChildren: children,
        );

  static const String name = 'PedigreeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PedigreeRouteArgs>();
      return PedigreePage(bird: args.bird, key: args.key);
    },
  );
}

class PedigreeRouteArgs {
  const PedigreeRouteArgs({required this.bird, this.key});

  final Bird bird;

  final Key? key;

  @override
  String toString() {
    return 'PedigreeRouteArgs{bird: $bird, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PedigreeRouteArgs) return false;
    return bird == other.bird && key == other.key;
  }

  @override
  int get hashCode => bird.hashCode ^ key.hashCode;
}

/// generated route for
/// [SharedBestandsPage]
class SharedBestandsRoute extends PageRouteInfo<void> {
  const SharedBestandsRoute({List<PageRouteInfo>? children})
      : super(SharedBestandsRoute.name, initialChildren: children);

  static const String name = 'SharedBestandsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SharedBestandsPage();
    },
  );
}

/// generated route for
/// [SpeciesDetailPage]
class SpeciesDetailRoute extends PageRouteInfo<SpeciesDetailRouteArgs> {
  SpeciesDetailRoute({
    required Species species,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          SpeciesDetailRoute.name,
          args: SpeciesDetailRouteArgs(species: species, key: key),
          initialChildren: children,
        );

  static const String name = 'SpeciesDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SpeciesDetailRouteArgs>();
      return SpeciesDetailPage(species: args.species, key: args.key);
    },
  );
}

class SpeciesDetailRouteArgs {
  const SpeciesDetailRouteArgs({required this.species, this.key});

  final Species species;

  final Key? key;

  @override
  String toString() {
    return 'SpeciesDetailRouteArgs{species: $species, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SpeciesDetailRouteArgs) return false;
    return species == other.species && key == other.key;
  }

  @override
  int get hashCode => species.hashCode ^ key.hashCode;
}

/// generated route for
/// [SpeciesPage]
class SpeciesTabRoute extends PageRouteInfo<void> {
  const SpeciesTabRoute({List<PageRouteInfo>? children})
      : super(SpeciesTabRoute.name, initialChildren: children);

  static const String name = 'SpeciesTabRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SpeciesPage();
    },
  );
}

/// generated route for
/// [SyncLinkPage]
class SyncLinkRoute extends PageRouteInfo<void> {
  const SyncLinkRoute({List<PageRouteInfo>? children})
      : super(SyncLinkRoute.name, initialChildren: children);

  static const String name = 'SyncLinkRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SyncLinkPage();
    },
  );
}

/// generated route for
/// [TransferCodeScannerPage]
class TransferCodeScannerRoute extends PageRouteInfo<void> {
  const TransferCodeScannerRoute({List<PageRouteInfo>? children})
      : super(TransferCodeScannerRoute.name, initialChildren: children);

  static const String name = 'TransferCodeScannerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TransferCodeScannerPage();
    },
  );
}

/// generated route for
/// [TransferSharePage]
class TransferShareRoute extends PageRouteInfo<TransferShareRouteArgs> {
  TransferShareRoute({
    required ServerTransfer transfer,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          TransferShareRoute.name,
          args: TransferShareRouteArgs(transfer: transfer, key: key),
          initialChildren: children,
        );

  static const String name = 'TransferShareRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TransferShareRouteArgs>();
      return TransferSharePage(transfer: args.transfer, key: args.key);
    },
  );
}

class TransferShareRouteArgs {
  const TransferShareRouteArgs({required this.transfer, this.key});

  final ServerTransfer transfer;

  final Key? key;

  @override
  String toString() {
    return 'TransferShareRouteArgs{transfer: $transfer, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TransferShareRouteArgs) return false;
    return transfer == other.transfer && key == other.key;
  }

  @override
  int get hashCode => transfer.hashCode ^ key.hashCode;
}

/// generated route for
/// [TrashPage]
class TrashRoute extends PageRouteInfo<void> {
  const TrashRoute({List<PageRouteInfo>? children})
      : super(TrashRoute.name, initialChildren: children);

  static const String name = 'TrashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TrashPage();
    },
  );
}
