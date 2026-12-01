import 'package:birdbreeder/features/reminders/domain/breeding_reminders.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_message.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_settings.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/services/notifications/notification_service.dart';

/// Turns the stock into the notifications to schedule on the device.
abstract final class ReminderSchedule {
  /// One notification per day with tasks, at the time of day in [settings].
  ///
  /// Today's notification is left out once its time has passed; the user
  /// has the app open anyway when this runs. Each day gets the id
  /// `yyyymmdd`, so rescheduling replaces rather than duplicates it.
  static List<PlannedNotification> build(
    BirdBreederResources resources,
    ReminderSettings settings,
    Translations tr, {
    required DateTime now,
  }) {
    final digests = BreedingReminderPlanner.plan(resources, settings, now: now);
    return [
      for (final digest in digests)
        if (_at(digest.date, settings) case final at when at.isAfter(now))
          _notification(digest, at, tr, resources),
    ];
  }

  static DateTime _at(DateTime day, ReminderSettings settings) =>
      DateTime(day.year, day.month, day.day, settings.hour, settings.minute);

  static PlannedNotification _notification(
    ReminderDigest digest,
    DateTime at,
    Translations tr,
    BirdBreederResources resources,
  ) {
    final message = ReminderMessages.of(digest, tr, resources);
    final day = digest.date;
    return (
      id: day.year * 10000 + day.month * 100 + day.day,
      at: at,
      title: message.title,
      body: message.body,
    );
  }
}
