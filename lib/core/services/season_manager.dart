import 'package:jhijri/jhijri.dart';

enum SeasonID {
  season_default,
  season_ramadan,
  season_eid,
  season_hajj,
  season_dhul_hijjah,
}

class SeasonManager {
  SeasonID getSeason(JHijri date) {
    if (date.month == 9) {
      return SeasonID.season_ramadan;
    }
    // TODO: Add other seasons (Eid, Hajj logic)
    return SeasonID.season_default;
  }

  SeasonID getCurrentSeason() {
    return getSeason(JHijri.now());
  }
}
