import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:ibadah_quest/core/services/prayer_time_service.dart';
import 'package:ibadah_quest/core/services/location_service.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'qaylulah_service.g.dart';

@Riverpod(keepAlive: true)
class QaylulahService extends _$QaylulahService {
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  @override
  FutureOr<bool> build() async {
    tz.initializeTimeZones();
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings();
    await _notifications.initialize(
      const InitializationSettings(android: androidInit, iOS: iosInit),
    );

    final activeUser = ref.watch(familyServiceProvider).value;
    return activeUser?.isQaylulahAlarmEnabled ?? false;
  }

  Future<void> toggleAlarm(bool enabled) async {
    final activeUser = ref.read(familyServiceProvider).value;
    if (activeUser == null) return;

    activeUser.isQaylulahAlarmEnabled = enabled;
    final db = await ref.read(localDbProvider.future);
    await db.writeTxn(() => db.userEntitys.put(activeUser));
    state = AsyncData(enabled);

    if (enabled) {
      await scheduleQaylulah();
    } else {
      await _notifications.cancel(1001); // 1001 is the Qaylulah ID
    }
  }

  Future<void> scheduleQaylulah() async {
    final location =
        await ref.read(locationServiceProvider.notifier).determinePosition();
    final prayerService = ref.read(prayerTimeServiceProvider.notifier);
    final prayers = await prayerService.calculatePrayerTimes(location);

    final dhuhr = prayers.dhuhr;
    // Qaylulah is typically 30-45 mins after Dhuhr
    final qaylulahTime = dhuhr.add(const Duration(minutes: 30));

    if (qaylulahTime.isBefore(DateTime.now())) {
      // If it's already past for today, don't schedule or schedule for tomorrow
      // For MVP: simply return or schedule for next day dhuhr + 30
      return;
    }

    final scheduledDate = tz.TZDateTime.from(qaylulahTime, tz.local);

    const androidDetails = AndroidNotificationDetails(
      'qaylulah_channel',
      'Qaylulah Alarms',
      importance: Importance.high,
      priority: Priority.high,
    );
    const iosDetails = DarwinNotificationDetails();

    await _notifications.zonedSchedule(
      1001,
      'Time for Qaylulah',
      'Renew your energy following the Sunnah.',
      scheduledDate,
      const NotificationDetails(android: androidDetails, iOS: iosDetails),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }
}
