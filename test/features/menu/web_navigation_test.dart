import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/features/menu/presentation/menu_layout.dart';
import 'package:birdbreeder/features/menu/presentation/widgets/navigation_side_rail.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpRail(
  WidgetTester tester, {
  required double width,
  bool extendable = true,
  double height = 900,
  ValueChanged<MenuPage>? onSelect,
}) async {
  tester.view
    ..physicalSize = Size(width, height)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    TranslationProvider(
      child: BlocProvider(
        create: (_) => MenuCubit(),
        child: MaterialApp(
          home: Scaffold(
            body: Row(
              children: [
                NavigationSideRail(
                  key: UniqueKey(),
                  destinations: MenuPage.directDestinations,
                  selected: MenuPage.home,
                  onSelect: onSelect ?? (_) {},
                  extendable: extendable,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

bool _extended(WidgetTester tester) =>
    tester.widget<NavigationRail>(find.byType(NavigationRail)).extended;

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('destinations', () {
    test('every page of the More hub is linked or under master data', () {
      for (final page in MenuPage.values) {
        if (page == MenuPage.more || page == MenuPage.csvImport) continue;
        expect(page.destinationIn(direct: true), isNotNull, reason: page.name);
      }
    });

    test('the way back leads to the hub of the layout', () {
      expect(MenuPage.cages.hubIn(direct: true), MenuPage.masterData);
      expect(MenuPage.cages.hubIn(direct: false), MenuPage.more);
      expect(MenuPage.contacts.hubIn(direct: true), isNull);
      expect(MenuPage.trash.hubIn(direct: true), isNull);
      expect(MenuPage.contacts.hubIn(direct: false), MenuPage.more);
    });
  });

  testWidgets('starts wide on a large window and remembers the choice',
      (tester) async {
    await _pumpRail(tester, width: 1400);
    expect(_extended(tester), isTrue);
    expect(find.text(t.menu.passport_import.title), findsOneWidget);

    await tester.tap(find.byIcon(AppIcons.navigationRail));
    await tester.pumpAndSettle();
    expect(_extended(tester), isFalse);
    expect(find.text(t.menu.passport_import.short), findsOneWidget);

    await _pumpRail(tester, width: 1400);
    expect(_extended(tester), isFalse);
  });

  testWidgets('starts narrow on a small window but can be widened',
      (tester) async {
    await _pumpRail(tester, width: 1000);
    expect(_extended(tester), isFalse);

    await tester.tap(find.byIcon(AppIcons.navigationRail));
    await tester.pumpAndSettle();
    expect(_extended(tester), isTrue);
  });

  testWidgets('has no switch where the wide rail would squeeze the page',
      (tester) async {
    await _pumpRail(tester, width: 700);
    expect(find.byIcon(AppIcons.navigationRail), findsNothing);
  });

  testWidgets('the native rail cannot be widened', (tester) async {
    await _pumpRail(tester, width: 1400, extendable: false);
    expect(_extended(tester), isFalse);
    expect(find.byIcon(AppIcons.navigationRail), findsNothing);
  });

  testWidgets('scrolls on a low window', (tester) async {
    MenuPage? opened;
    await _pumpRail(
      tester,
      width: 1000,
      height: 420,
      onSelect: (page) => opened = page,
    );
    expect(tester.takeException(), isNull);

    await tester.ensureVisible(find.text(t.menu.account.title));
    await tester.tap(find.text(t.menu.account.title));
    expect(opened, MenuPage.account);
  });

  testWidgets('a page under master data offers the way back there',
      (tester) async {
    final cubit = MenuCubit()..emitMenuState(MenuPage.cages);
    addTearDown(cubit.close);
    await tester.pumpWidget(
      TranslationProvider(
        child: BlocProvider.value(
          value: cubit,
          child: const MaterialApp(
            home: MenuLayout(
              direct: true,
              child: Scaffold(appBar: SharedAppBarWithDrawer(title: 'Cages')),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byIcon(AppIcons.arrowBack));
    expect(cubit.state.page, MenuPage.masterData);
  });
}
