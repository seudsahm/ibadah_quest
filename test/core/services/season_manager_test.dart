import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:jhijri/jhijri.dart';

void main() {
  group('SeasonManager', () {
    late SeasonManager seasonManager;

    setUp(() {
      seasonManager = SeasonManager();
    });

    test('should return season_default when no special event', () {
      // Create a date that is NOT Ramadan (e.g., Muharram 15)
      final normalDate = JHijri(fYear: 1445, fMonth: 1, fDay: 15);
      expect(seasonManager.getSeason(normalDate), SeasonID.season_default);
    });

    test('should return season_ramadan during Ramadan', () {
      // Ramadan 1st
      final ramadanStart = JHijri(fYear: 1445, fMonth: 9, fDay: 1);
      expect(seasonManager.getSeason(ramadanStart), SeasonID.season_ramadan);

      // Ramadan 30th
      final ramadanEnd = JHijri(fYear: 1445, fMonth: 9, fDay: 30);
      expect(seasonManager.getSeason(ramadanEnd), SeasonID.season_ramadan);
    });
  });
}
