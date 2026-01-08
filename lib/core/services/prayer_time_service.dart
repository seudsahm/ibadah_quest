import 'package:adhan/adhan.dart';
import 'package:geolocator/geolocator.dart';
import 'package:ibadah_quest/core/services/location_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'prayer_time_service.g.dart';

@riverpod
class PrayerTimeService extends _$PrayerTimeService {
  @override
  FutureOr<PrayerTimes?> build() {
    return null;
  }

  Future<PrayerTimes> calculatePrayerTimes(Position position,
      {DateTime? date}) async {
    final coordinates = Coordinates(position.latitude, position.longitude);
    final params = CalculationMethod.muslim_world_league.getParameters();
    params.madhab = Madhab.shafi;

    final dateComponents = DateComponents.from(date ?? DateTime.now());
    return PrayerTimes(coordinates, dateComponents, params);
  }

  String getPrayerName(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return 'Fajr';
      case Prayer.sunrise:
        return 'Sunrise';
      case Prayer.dhuhr:
        return 'Dhuhr';
      case Prayer.asr:
        return 'Asr';
      case Prayer.maghrib:
        return 'Maghrib';
      case Prayer.isha:
        return 'Isha';
      case Prayer.none:
        return 'Tahajjud / Rest';
    }
  }
}

@riverpod
Future<NextPrayerInfo?> nextPrayerInfo(NextPrayerInfoRef ref) async {
  final location =
      await ref.read(locationServiceProvider.notifier).determinePosition();
  final service = ref.read(prayerTimeServiceProvider.notifier);

  final today = await service.calculatePrayerTimes(location);
  var next = today.nextPrayer();

  if (next == Prayer.none) {
    // Today's prayers are finished, get tomorrow's Fajr
    final tomorrowDate = DateTime.now().add(const Duration(days: 1));
    final tomorrow =
        await service.calculatePrayerTimes(location, date: tomorrowDate);
    return NextPrayerInfo(
      current: today.currentPrayer(),
      next: Prayer.fajr,
      nextTime: tomorrow.fajr,
      isTomorrow: true,
      allTimes: tomorrow,
    );
  }

  return NextPrayerInfo(
    current: today.currentPrayer(),
    next: next,
    nextTime: today.timeForPrayer(next),
    isTomorrow: false,
    allTimes: today,
  );
}

class NextPrayerInfo {
  final Prayer current;
  final Prayer next;
  final DateTime? nextTime;
  final bool isTomorrow;
  // Expose full times for advanced widgets (like Fasting Tracker)
  final PrayerTimes? allTimes;

  NextPrayerInfo({
    required this.current,
    required this.next,
    this.nextTime,
    required this.isTomorrow,
    this.allTimes,
  });
}

/// Individual prayer time data
class PrayerTimeData {
  final String name;
  final Prayer prayer;
  final DateTime time;
  final bool isCurrent;
  final bool isPassed;

  PrayerTimeData({
    required this.name,
    required this.prayer,
    required this.time,
    required this.isCurrent,
    required this.isPassed,
  });
}

/// Provider for all prayer times with status
@riverpod
Future<List<PrayerTimeData>> allPrayerTimes(AllPrayerTimesRef ref) async {
  final location =
      await ref.read(locationServiceProvider.notifier).determinePosition();
  final service = ref.read(prayerTimeServiceProvider.notifier);
  final times = await service.calculatePrayerTimes(location);
  final now = DateTime.now();
  final current = times.currentPrayer();

  final prayers = [
    (Prayer.fajr, 'Fajr', times.fajr),
    (Prayer.dhuhr, 'Dhuhr', times.dhuhr),
    (Prayer.asr, 'Asr', times.asr),
    (Prayer.maghrib, 'Maghrib', times.maghrib),
    (Prayer.isha, 'Isha', times.isha),
  ];

  return prayers.map((p) {
    return PrayerTimeData(
      name: p.$2,
      prayer: p.$1,
      time: p.$3,
      isCurrent: p.$1 == current,
      isPassed: p.$3.isBefore(now) && p.$1 != current,
    );
  }).toList();
}
