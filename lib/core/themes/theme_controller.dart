import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/core/themes/app_theme.dart';
import 'package:ibadah_quest/core/themes/theme_implementations.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_controller.g.dart';

@riverpod
class ThemeController extends _$ThemeController {
  @override
  AppTheme build() {
    final season = ref.watch(seasonManagerProvider);
    return getThemeForSeason(season);
  }

  AppTheme getThemeForSeason(SeasonID season) {
    switch (season) {
      case SeasonID.season_ramadan:
        return RamadanTheme();
      case SeasonID.season_eid_fitr:
        return EidFitrTheme();
      case SeasonID.season_eid_adha:
        return EidAdhaTheme();
      case SeasonID.season_hajj:
        // TODO: Implement Sha'ban Theme
        return DefaultTheme();
      case SeasonID.season_shaban:
        return ShabanTheme();
      case SeasonID.season_ashura:
        return AshuraTheme();
      case SeasonID.season_sunnah:
        return SunnahDayTheme();
      case SeasonID.season_default:
        return DefaultTheme();
    }
  }
}
