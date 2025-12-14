import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/core/themes/app_theme.dart';
import 'package:ibadah_quest/core/themes/theme_implementations.dart';

class ThemeController {
  AppTheme getThemeForSeason(SeasonID season) {
    switch (season) {
      case SeasonID.season_ramadan:
        return RamadanTheme();
      case SeasonID.season_default:
      default:
        // Fallback for Hajj, Eid, etc. until implemented
        return DefaultTheme();
    }
  }
}
