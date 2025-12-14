import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'season_provider.g.dart';

@Riverpod(keepAlive: true)
class Season extends _$Season {
  @override
  SeasonID build() {
    // Default to strict calendar season on startup
    return SeasonManager().getCurrentSeason();
  }

  void setSeason(SeasonID season) {
    state = season;
  }

  void resetToCalendar() {
    state = SeasonManager().getCurrentSeason();
  }
}
