import 'dart:async';
import 'dart:developer' as developer;

import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// A notification to show at a fixed local time.
typedef PlannedNotification = ({
  int id,
  DateTime at,
  String title,
  String body,
});

/// Shows the breeding reminders as local notifications.
///
/// Everything is scheduled on the device: reminders arrive without a
/// network connection and without the app running.
class NotificationService {
  static const _payloadCalendar = 'calendar';

  final _plugin = FlutterLocalNotificationsPlugin();
  final _calendarTaps = StreamController<void>.broadcast();
  Future<bool>? _ready;

  /// Fires when the user taps a reminder, also for the tap that launched
  /// the app.
  Stream<void> get calendarTaps => _calendarTaps.stream;

  /// Whether this platform can schedule notifications at all.
  static bool get isSupported => AppPlatform.isAndroid || AppPlatform.isIOS;

  Future<bool> _init() => _ready ??= _initialize();

  Future<bool> _initialize() async {
    if (!isSupported) return false;
    try {
      tz_data.initializeTimeZones();
      final zone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(zone.identifier));
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('ic_launcher_monochrome'),
          // Asked for explicitly when the user switches reminders on.
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
        onDidReceiveNotificationResponse: _onTap,
      );
      final launch = await _plugin.getNotificationAppLaunchDetails();
      final response = launch?.notificationResponse;
      if ((launch?.didNotificationLaunchApp ?? false) && response != null) {
        // Delivered after listeners had a chance to subscribe.
        scheduleMicrotask(() => _onTap(response));
      }
      return true;
    } on Object catch (error, stackTrace) {
      developer.log(
        'Notifications unavailable',
        name: 'birdbreeder.notifications',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  void _onTap(NotificationResponse response) {
    if (response.payload == _payloadCalendar) _calendarTaps.add(null);
  }

  /// Sets the plugin up early so a tap that launched the app is not lost.
  Future<void> warmUp() => _init();

  /// Asks the system for permission to notify; true when granted.
  Future<bool> requestPermission() async {
    if (!await _init()) return false;
    if (AppPlatform.isAndroid) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      return await android?.requestNotificationsPermission() ?? false;
    }
    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    return await ios?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        ) ??
        false;
  }

  /// Replaces every pending reminder with [notifications].
  ///
  /// Uses inexact alarms: a reminder a few minutes late is fine, and exact
  /// alarms need a separate permission on Android 14 and later.
  Future<void> replaceAll(
    List<PlannedNotification> notifications, {
    required String channelName,
    required String channelDescription,
  }) async {
    if (!await _init()) return;
    await _plugin.cancelAllPendingNotifications();
    for (final notification in notifications) {
      await _plugin.zonedSchedule(
        id: notification.id,
        scheduledDate: tz.TZDateTime.from(notification.at, tz.local),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            'breeding_reminders',
            channelName,
            channelDescription: channelDescription,
            // Expanded, the notification lists every task of the day.
            styleInformation: BigTextStyleInformation(notification.body),
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: notification.title,
        body: notification.body,
        payload: _payloadCalendar,
      );
    }
  }
}
