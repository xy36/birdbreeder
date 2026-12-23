import 'dart:ui' show PointerDeviceKind;

import 'package:birdbreeder/app_config.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/account_gate/account_gate_actions.dart';
import 'package:birdbreeder/features/account_gate/account_gate_banner.dart';
import 'package:birdbreeder/features/account_gate/account_gate_cubit.dart';
import 'package:birdbreeder/features/account_gate/auto_link_page.dart';
import 'package:birdbreeder/features/account_gate/foreign_data_page.dart';
import 'package:birdbreeder/features/account_gate/welcome_page.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/cubit/birds_filter_cubit.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/cubit/birds_table_view_cubit.dart';
import 'package:birdbreeder/features/breedings/breeding_pairs/cubit/breeding_pairs_filter_cubit.dart';
import 'package:birdbreeder/features/export/presentation/cubit/export_cubit.dart';
import 'package:birdbreeder/features/export/presentation/cubit/export_listener.dart';
import 'package:birdbreeder/features/finances/cubit/finances_filter_cubit.dart';
import 'package:birdbreeder/features/onboarding/onboarding_screen.dart';
import 'package:birdbreeder/features/reminders/cubit/reminder_settings_cubit.dart';
import 'package:birdbreeder/features/reminders/widgets/reminder_scheduler.dart';
import 'package:birdbreeder/features/sync/outdated_banner.dart';
import 'package:birdbreeder/features/transfer/transfer_link_listener.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/authentication/i_authentication_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/notifications/notification_service.dart';
import 'package:birdbreeder/services/server/client_version.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/web_update/web_update_cubit.dart';
import 'package:birdbreeder/services/write_lock.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/cubits/currency_cubit/currency_cubit.dart';
import 'package:birdbreeder/shared/cubits/generic_search_cubit/generic_search_cubit.dart';
import 'package:birdbreeder/shared/cubits/locale_cubit/locale_cubit.dart';
import 'package:birdbreeder/shared/cubits/theme_cubit/theme_cubit.dart';
import 'package:birdbreeder/shared/widgets/bird_limit_listener.dart';
import 'package:birdbreeder/shared/widgets/web_update_banner.dart';
import 'package:birdbreeder/theme.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class App extends StatelessWidget {
  const App({
    super.key,
    this.builder,
    this.useInheritedMediaQuery = false,
    this.locale,
  });

  final Widget Function(BuildContext, Widget?)? builder;
  final bool useInheritedMediaQuery;
  final Locale? locale;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => LocaleCubit()),
        BlocProvider(create: (_) => CurrencyCubit()),
        BlocProvider(
          create: (_) => ReminderSettingsCubit(
            requestPermission: () =>
                s1<NotificationService>().requestPermission(),
          ),
        ),
      ],
      child: _AppShell(),
    );
  }
}

class _AppShell extends StatefulWidget {
  // Intentionally non-const: a const instance would be canonicalized and
  // App.build would skip rebuilding this subtree after runApp, so a fresh
  // router (e.g. after a backup restore resets DI) would never be picked up.
  // ignore: prefer_const_constructors_in_immutables
  _AppShell();

  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  final _appRouter = AppRouter();

  // Tracks whether the first load has ever completed. After that, transient
  // [BirdBreederLoading] states emitted by CRUD operations must NOT swap the
  // app back to the splash: doing so tears down [MaterialApp.router] and resets
  // the navigation stack to the initial route. Loading states preserve the
  // existing resources, so the router stays mounted and keeps its stack.
  bool _initialLoadComplete = false;

  /// Created once the data is loaded: it asks whether there is any.
  AccountGateCubit? _gate;

  /// Days pass while the app is in the background.
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => _gate?.recordsChanged(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _gate?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const theme = MaterialTheme();

    return BlocProvider.value(
      value: s1.get<BirdBreederCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return BlocConsumer<BirdBreederCubit, BirdBreederState>(
            listener: (context, state) {
              if (state is BirdBreederLoaded && !_initialLoadComplete) {
                setState(() => _initialLoadComplete = true);
              }
              _gate?.recordsChanged();
            },
            builder: (context, state) {
              // Until the first load completes we can't tell whether an app-user
              // contact exists; show a splash to avoid flashing the onboarding.
              if (!_initialLoadComplete && state is! BirdBreederLoaded) {
                return _LoadingApp(theme: theme, themeMode: themeMode);
              }

              return BlocProvider.value(
                value: _gate ??= createAccountGate(),
                child: BlocBuilder<AccountGateCubit, AccountGateState>(
                  builder: (context, gate) =>
                      _gated(gate, state, theme, themeMode),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _gated(
    AccountGateState gate,
    BirdBreederState state,
    MaterialTheme theme,
    ThemeMode themeMode,
  ) {
    final home = switch (gate) {
      AccountGateWelcome() => const WelcomePage(),
      AccountGateLinking(:final userId) => AutoLinkPage(userId: userId),
      AccountGateForeignData() => ForeignDataPage(
          signOut: s1<AccountService>().signOut,
          removeData: removeForeignData,
        ),
      // No contact flagged as the app user: block on onboarding until one is
      // created. The shell re-evaluates once the contact is saved.
      AccountGateOpen(demo: false)
          when state.birdBreederResources.contacts.appUser == null =>
        const OnboardingScreen(),
      AccountGateOpen() => null,
    };
    if (home != null) {
      return _GateApp(
        key: ValueKey('app-gate-${gate.runtimeType}'),
        theme: theme,
        themeMode: themeMode,
        home: home,
      );
    }
    return _RouterApp(
      theme: theme,
      themeMode: themeMode,
      appRouter: _appRouter,
      gate: gate is AccountGateOpen ? gate : const AccountGateOpen(),
    );
  }
}

class _LoadingApp extends StatelessWidget {
  const _LoadingApp({required this.theme, required this.themeMode});

  final MaterialTheme theme;
  final ThemeMode themeMode;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      key: const ValueKey('app-loading'),
      title: _title,
      theme: theme.light(context),
      darkTheme: theme.dark(context),
      themeMode: themeMode,
      locale: TranslationProvider.of(context).flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: _localizationsDelegates,
      home: const Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}

/// Shows one screen in front of the app: welcome, connecting or onboarding.
class _GateApp extends StatelessWidget {
  const _GateApp({
    required this.theme,
    required this.themeMode,
    required this.home,
    super.key,
  });

  final Widget home;

  final MaterialTheme theme;
  final ThemeMode themeMode;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: _title,
      scaffoldMessengerKey: s1.get<SnackbarService>().messengerKey,
      theme: theme.light(context),
      darkTheme: theme.dark(context),
      themeMode: themeMode,
      locale: TranslationProvider.of(context).flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: _localizationsDelegates,
      builder: (context, child) => WebUpdateBanner(
        updates: _registered<WebUpdateCubit>(),
        child: child ?? const SizedBox.shrink(),
      ),
      home: home,
    );
  }
}

class _RouterApp extends StatelessWidget {
  const _RouterApp({
    required this.theme,
    required this.themeMode,
    required this.appRouter,
    required this.gate,
  });

  /// Whether the demo or data without an account is shown.
  final AccountGateOpen gate;

  final MaterialTheme theme;
  final ThemeMode themeMode;
  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ContactSearchCubit()),
        BlocProvider(create: (context) => BirdSearchCubit()),
        BlocProvider(create: (context) => BirdsTableViewCubit()),
        BlocProvider(create: (context) => FinanceSearchCubit()),
        BlocProvider(create: (context) => FinancesFilterCubit()),
        BlocProvider(create: (context) => BreedingPairSearchCubit()),
        BlocProvider(create: (context) => BreedingPairsFilterCubit()),
        BlocProvider(create: (context) => ExportCubit()),
        BlocProvider(
          create: (context) => BirdsFilterCubit(
            currentUserContactId: s1
                .get<BirdBreederCubit>()
                .state
                .birdBreederResources
                .contacts
                .appUser
                ?.id,
          ),
        ),
      ],
      child: MaterialApp.router(
        key: const ValueKey('app-router'),
        title: _title,
        scaffoldMessengerKey: s1.get<SnackbarService>().messengerKey,
        routerConfig: appRouter.config(
          reevaluateListenable:
              s1.get<IAuthenticationService>().authenticationStatus,
        ),
        theme: theme.light(context),
        darkTheme: theme.dark(context),
        themeMode: themeMode,
        // Rows of chips scroll sideways; with a mouse they can then be
        // dragged as with a finger, not only with shift and the wheel.
        scrollBehavior: const MaterialScrollBehavior().copyWith(
          dragDevices: PointerDeviceKind.values.toSet(),
        ),
        builder: (context, child) => WebUpdateBanner(
          updates: _registered<WebUpdateCubit>(),
          child: PopScope(
            canPop: false,
            child: ExportListener(
              child: BirdLimitListener(
                child: ReminderScheduler(
                  appRouter: appRouter,
                  child: TransferLinkListener(
                    appRouter: appRouter,
                    child: AccountGateBanner(
                      gate: gate,
                      lock: s1<WriteLock>(),
                      onLeaveDemo: leaveDemo,
                      onRegister: () =>
                          appRouter.push(OnlineSignInRoute(register: true)),
                      child: OutdatedBanner(
                        sync: _registered<SyncCubit>(),
                        storeUrl: _registered<ClientVersion>()?.storeUrl,
                        child: child ?? const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        locale: TranslationProvider.of(context).flutterLocale,
        supportedLocales: AppLocaleUtils.supportedLocales,
        localizationsDelegates: _localizationsDelegates,
      ),
    );
  }
}

/// Material strings plus the messages of `form_builder_validators`, which
/// otherwise fall back to English whatever the app language is.
const _localizationsDelegates = <LocalizationsDelegate<Object?>>[
  ...GlobalMaterialLocalizations.delegates,
  FormBuilderLocalizations.delegate,
];

/// The app's name, which the browser shows on the tab; without it Flutter
/// clears the page title.
String get _title => s1.get<AppConfig>().appTitle;

/// The service [T], or `null` where this build has none, such as the sync
/// without a server or the update check outside the browser.
T? _registered<T extends Object>() => s1.isRegistered<T>() ? s1<T>() : null;
