import 'package:jhijri/jhijri.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'season_manager.g.dart';

enum SeasonID {
  season_default,
  season_ramadan,
  season_eid_fitr,
  season_eid_adha,
  season_hajj, // Dhul-Hijjah 1-9
  season_ashura, // Muharram 10
  season_shaban, // Month 8
  season_sunnah, // Weekly Mon/Thu
}

@riverpod
class SeasonManager extends _$SeasonManager {
  @override
  SeasonID build() {
    return getSeason(JHijri.now());
  }

  SeasonID getSeason(JHijri date) {
    // 1. Ramadan (Month 9)
    if (date.month == 9) {
      return SeasonID.season_ramadan;
    }

    // 2. Eid al-Fitr (Shawwal 1)
    if (date.month == 10 && date.day == 1) {
      return SeasonID.season_eid_fitr;
    }

    // 3. Eid al-Adha (Dhul-Hijjah 10-13)
    if (date.month == 12 && date.day >= 10 && date.day <= 13) {
      return SeasonID.season_eid_adha;
    }

    // 4. Hajj / Ten Days of Dhul-Hijjah (Month 12, days 1-9)
    if (date.month == 12 && date.day >= 1 && date.day <= 9) {
      return SeasonID.season_hajj;
    }

    // 5. Ashura (Muharram 10)
    if (date.month == 1 && date.day == 10) {
      return SeasonID.season_ashura;
    }

    // 6. Sha'ban (Month 8)
    if (date.month == 8) {
      return SeasonID.season_shaban;
    }

    // 7. Weekly Sunnah check (lowest priority, override default)
    if (isWeeklySunnah()) {
      return SeasonID.season_sunnah;
    }

    return SeasonID.season_default;
  }

  bool isWeeklySunnah() {
    final now = DateTime.now();
    // Monday = 1, Thursday = 4
    return now.weekday == DateTime.monday || now.weekday == DateTime.thursday;
  }

  void setSeason(SeasonID season) {
    state = season;
  }

  void resetToCalendar() {
    state = getSeason(JHijri.now());
  }

  /// Updates the current season state based on the Hijri calendar.
  void refresh() {
    state = getSeason(JHijri.now());
  }
}
