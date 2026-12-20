import 'package:birdbreeder/features/reminders/domain/breeding_reminders.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_message.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_settings.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/services/notifications/notification_service.dart';

/// The stock of a Bestand and the name its reminders appear under.
typedef ReminderSource = ({String label, BirdBreederResources resources});

/// Turns the stock into the notifications to schedule on the device.
abstract final class ReminderSchedule {
  /// One notification per day with tasks, at the time of day in [settings].
  ///
  /// Today's notification is left out once its time has passed; the user
  /// has the app open anyway when this runs. Each day gets the id
  /// `yyyymmdd`, so rescheduling replaces rather than duplicates it.
  ///
  /// The tasks of the [others] Bestände on this device come into the same
  /// daily notification (B-93). As soon as a day has tasks from more than
  /// the shown Bestand, each Bestand's tasks stand under its label, the
  /// shown one's under [shownLabel].
  static List<PlannedNotification> build(
    BirdBreederResources resources,
    ReminderSettings settings,
    Translations tr, {
    required DateTime now,
    List<ReminderSource> others = const [],
    String shownLabel = '',
  }) {
    final sources = <ReminderSource>[
      (label: shownLabel, resources: resources),
      ...others,
    ];
    final byDay = <DateTime, List<ReminderSection>>{};
    for (final source in sources) {
      final digests =
          BreedingReminderPlanner.plan(source.resources, settings, now: now);
      for (final digest in digests) {
        (byDay[digest.date] ??= []).add(
          (label: source.label, digest: digest, resources: source.resources),
        );
      }
    }
    final days = byDay.keys.toList()..sort();
    return [
      for (final day in days)
        if (_at(day, settings) case final at when at.isAfter(now))
          _notification(day, at, byDay[day]!, resources, tr),
    ];
  }

  static DateTime _at(DateTime day, ReminderSettings settings) =>
      DateTime(day.year, day.month, day.day, settings.hour, settings.minute);

  static PlannedNotification _notification(
    DateTime day,
    DateTime at,
    List<ReminderSection> sections,
    BirdBreederResources shown,
    Translations tr,
  ) {
    final onlyShown =
        sections.length == 1 && identical(sections.single.resources, shown);
    final message = onlyShown
        ? ReminderMessages.of(sections.single.digest, tr, shown)
        : ReminderMessages.ofSections(sections, tr);
    return (
      id: day.year * 10000 + day.month * 100 + day.day,
      at: at,
      title: message.title,
      body: message.body,
    );
  }
}
