import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/core/services/prayer_time_service.dart';
import 'package:adhan/adhan.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

@GenerateMocks([Position])
void main() {
  late PrayerTimeService service;

  setUp(() {
    service = PrayerTimeService();
  });

  group('PrayerTimeService Tests', () {
    test('calculatePrayerTimes returns valid PrayerTimes for given coordinates',
        () async {
      final position = Position(
        latitude: 21.4225, // Mecca
        longitude: 39.8262,
        timestamp: DateTime.now(),
        accuracy: 0,
        altitude: 0,
        heading: 0,
        speed: 0,
        speedAccuracy: 0,
        altitudeAccuracy: 0,
        headingAccuracy: 0,
      );

      final result = await service.calculatePrayerTimes(position);

      expect(result, isNotNull);
      expect(result.fajr, isNotNull);
      expect(result.dhuhr, isNotNull);
    });

    test('getPrayerName returns correct strings', () {
      expect(service.getPrayerName(Prayer.fajr), 'Fajr');
      expect(service.getPrayerName(Prayer.asr), 'Asr');
      expect(service.getPrayerName(Prayer.none), 'Tahajjud / Rest');
    });
  });
}
