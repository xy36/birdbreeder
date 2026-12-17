import 'package:birdbreeder/app_config.dart';
import 'package:birdbreeder/core/extensions/build_context_extensions.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/platform/tabs/active_tab.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// The whole app of a browser tab that does not run BirdBreeder, because
/// another tab does (see [claimActiveTab]).
///
/// It opens no database, so it can wait here as long as the user likes.
class TabInUseApp extends StatelessWidget {
  /// Shows why this tab is idle; [yielded] tells a tab that gave the app
  /// away from one that never had it.
  const TabInUseApp({required this.yielded, super.key});

  /// Whether another tab took the app over from this one.
  final bool yielded;

  @override
  Widget build(BuildContext context) {
    const theme = MaterialTheme();
    return MaterialApp(
      title: s1.isRegistered<AppConfig>() ? s1.get<AppConfig>().appTitle : '',
      debugShowCheckedModeBanner: false,
      theme: theme.light(context),
      darkTheme: theme.dark(context),
      locale: TranslationProvider.of(context).flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: _TabInUseScreen(yielded: yielded),
    );
  }
}

class _TabInUseScreen extends StatelessWidget {
  const _TabInUseScreen({required this.yielded});

  final bool yielded;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.web_tabs;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  AppIcons.browserTabs,
                  size: 56,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 20),
                Text(
                  yielded ? tr.yielded_title : tr.in_use_title,
                  style: textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  yielded ? tr.yielded_body : tr.in_use_body,
                  style: textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),
                const _UseHereButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Takes the app over; the page reloads once the other tab stepped back.
class _UseHereButton extends StatefulWidget {
  const _UseHereButton();

  @override
  State<_UseHereButton> createState() => _UseHereButtonState();
}

class _UseHereButtonState extends State<_UseHereButton> {
  bool _waiting = false;

  void _takeOver() {
    setState(() => _waiting = true);
    takeOverActiveTab();
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      style: FilledButton.styleFrom(minimumSize: const Size(220, 48)),
      icon: _waiting
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(AppIcons.open, size: 18),
      label: Text(context.tr.web_tabs.use_here),
      onPressed: _waiting ? null : _takeOver,
    );
  }
}
