import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/core/themes/app_theme.dart';
import 'package:ibadah_quest/core/themes/theme_controller.dart';
import 'package:ibadah_quest/core/themes/theme_implementations.dart';

void main() {
  group('ThemeController', () {
    late ThemeController themeController;

    setUp(() {
      themeController = ThemeController();
    });

    test('should return DefaultTheme for season_default', () {
      final theme = themeController.getThemeForSeason(SeasonID.season_default);
      expect(theme, isA<DefaultTheme>());
      expect(theme.name, 'Default');
    });

    test('should return RamadanTheme for season_ramadan', () {
      final theme = themeController.getThemeForSeason(SeasonID.season_ramadan);
      expect(theme, isA<RamadanTheme>());
      expect(theme.name, 'Ramadan');
      expect(theme.assets.backgroundImage, contains('ramadan'));
    });

    test('should fallback to DefaultTheme for unknown seasons', () {
      // Assuming we haven't implemented Hajj yet, it might fall back or have a placeholder
      // For this test, let's say Hajj falls back to Default if not explicitly handled
      final theme = themeController.getThemeForSeason(SeasonID.season_hajj);
      expect(theme, isA<DefaultTheme>());
    });
  });
}
