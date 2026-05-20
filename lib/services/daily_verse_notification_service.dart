import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

import '../services/verse_of_day_service.dart';

class DailyVerseNotificationService {
  static final _notifications = FlutterLocalNotificationsPlugin();

  static Future init() async {
    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const settings = InitializationSettings(android: androidSettings);

    await _notifications.initialize(settings);
  }

  static Future scheduleDaily() async {
    final verse = VerseOfDayService.getTodayVerse();

    await _notifications.periodicallyShow(
      0,

      "आजचा वचन ✨",

      "${verse['text']}  ${verse['bookName']} ${verse['chapter']}:${verse['verse']}",

      RepeatInterval.daily,

      const NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_verse',

          'Daily Verse',

          importance: Importance.max,

          priority: Priority.high,
        ),
      ),

      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  static tz.TZDateTime _nextInstanceOf7AM() {
    final now = tz.TZDateTime.now(tz.local);

    var scheduled = tz.TZDateTime(tz.local, now.year, now.month, now.day, 14);

    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    return scheduled;
  }


}

