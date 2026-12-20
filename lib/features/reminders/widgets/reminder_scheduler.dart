import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/reminders/cubit/reminder_settings_cubit.dart';
import 'package:birdbreeder/features/reminders/data/bestand_reminder_sources.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_schedule.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_settings.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/notifications/notification_service.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';

/// Keeps the scheduled breeding reminders in step with the stock, the
/// reminder settings and the app language, and opens the breeding calendar
/// when a reminder is tapped.
class ReminderScheduler extends StatefulWidget {
  /// Wraps [child], usually the whole routed app.
  const ReminderScheduler({
    required this.appRouter,
    required this.child,
    super.key,
  });

  /// Router used to open the calendar from a tapped reminder.
  final AppRouter appRouter;

  /// The app below.
  final Widget child;

  @override
  State<ReminderScheduler> createState() => _ReminderSchedulerState();
}

class _ReminderSchedulerState extends State<ReminderScheduler> {
  final NotificationService _notifications = s1<NotificationService>();
  StreamSubscription<void>? _taps;
  Timer? _debounce;

  /// The Bestände on this device that are not shown; read once, as they
  /// change only while shown (B-93).
  late final Future<List<OtherBestand>> _others = _readOthers();

  @override
  void initState() {
    super.initState();
    _taps = _notifications.calendarTaps.listen(
      (_) => widget.appRouter.push(const BreedingCalendarRoute()),
    );
    unawaited(_notifications.warmUp());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Depends on the translations, so a language switch lands here too.
    _scheduleSoon();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    unawaited(_taps?.cancel());
    super.dispose();
  }

  /// Saving one egg changes the stock several times in a row; the debounce
  /// reschedules once after the last change.
  void _scheduleSoon() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), _schedule);
  }

  Future<void> _schedule() async {
    if (!mounted) return;
    final others = await _others;
    if (!mounted) return;
    final tr = context.tr;
    final settings = context.read<ReminderSettingsCubit>().state;
    final resources =
        context.read<BirdBreederCubit>().state.birdBreederResources;
    final shared =
        s1.isRegistered<ActiveBestand>() && s1<ActiveBestand>().isShared;
    final planned = ReminderSchedule.build(
      resources,
      settings,
      tr,
      now: DateTime.now(),
      shownLabel: shared
          ? _ownerLabel(_appUserName(resources.contacts), tr)
          : tr.bestands.own,
      others: [
        for (final other in others)
          (
            label: other.sharedId == null
                ? tr.bestands.own
                : _ownerLabel(other.ownerName, tr),
            resources: other.resources,
          ),
      ],
    );
    await _notifications.replaceAll(
      planned,
      channelName: tr.reminders.channel_name,
      channelDescription: tr.reminders.channel_description,
    );
  }

  static Future<List<OtherBestand>> _readOthers() async {
    if (!s1.isRegistered<ActiveBestand>()) return const [];
    return BestandReminderSources(
      active: s1<ActiveBestand>(),
      logging: s1<LoggingService>(),
    ).read();
  }

  static String _ownerLabel(String? name, Translations tr) =>
      tr.bestands.of_owner(Name: name ?? tr.bestands.someone);

  static String? _appUserName(List<Contact> contacts) {
    final me = contacts.where((c) => c.isAppUser).firstOrNull;
    final name = [me?.firstName, me?.lastName]
        .whereType<String>()
        .where((part) => part.trim().isNotEmpty)
        .join(' ');
    return name.isEmpty ? null : name;
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<BirdBreederCubit, BirdBreederState>(
          listenWhen: (previous, current) =>
              previous.birdBreederResources != current.birdBreederResources,
          listener: (_, __) => _scheduleSoon(),
        ),
        BlocListener<ReminderSettingsCubit, ReminderSettings>(
          listener: (_, __) => _scheduleSoon(),
        ),
      ],
      child: widget.child,
    );
  }
}
