import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/features/menu/presentation/menu_screen.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

/// A page route paints a modal barrier, which hides everything painted
/// before it from screen readers unless the page sits in its own container.
void main() {
  testWidgets('the rail stays readable beside a page route', (tester) async {
    final semantics = tester.ensureSemantics();
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      TranslationProvider(
        child: BlocProvider(
          create: (_) => MenuCubit(),
          child: MaterialApp(
            home: MenuScreen(
              child: Navigator(
                onGenerateRoute: (_) => MaterialPageRoute<void>(
                  builder: (_) => const Scaffold(body: Text('page')),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('page'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp(t.menu.birds.title)),
      findsOneWidget,
    );
    semantics.dispose();
  });
}
