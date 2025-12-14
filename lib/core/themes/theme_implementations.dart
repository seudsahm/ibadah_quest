import 'package:flutter/material.dart';
import 'package:ibadah_quest/core/themes/app_theme.dart';

class DefaultTheme implements AppTheme {
  @override
  String get name => 'Default';

  @override
  Color get primaryColor => const Color(0xFF2E7D32); // Green

  @override
  Color get accentColor => const Color(0xFFFFD54F); // Gold

  @override
  String get fontFamily => 'Roboto';

  @override
  ThemeAssets get assets => const ThemeAssets(
        backgroundImage: 'assets/images/bg_nature.png',
        logo: 'assets/images/logo_default.png',
      );

  @override
  ThemeSounds get sounds => const ThemeSounds(
        ambientLoop: 'assets/audio/nature_loop.mp3',
        completionSound: 'assets/audio/ding.mp3',
      );
  @override
  ThemeData get themeData => ThemeData(
        brightness: Brightness.dark,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: const Color(0xFF1E1E2C), // Dark Blue Grey
        colorScheme: ColorScheme.dark(
          primary: primaryColor,
          secondary: accentColor,
        ),
        useMaterial3: true,
      );
}

class RamadanTheme implements AppTheme {
  @override
  String get name => 'Ramadan';
  @override
  Color get primaryColor => const Color(0xFF00695C); // Teal
  @override
  Color get accentColor => const Color(0xFFFFD740); // Amber Accent
  @override
  String get fontFamily => 'TraditionalArabic'; // Placeholder

  @override
  ThemeAssets get assets => const ThemeAssets(
        backgroundImage: 'assets/images/ramadan_bg.png',
        logo: 'assets/images/ramadan_logo.png',
      );

  @override
  ThemeSounds get sounds => const ThemeSounds(
        ambientLoop: 'assets/audio/night_ambience.mp3',
        completionSound: 'assets/audio/soft_chime.mp3',
      );

  @override
  ThemeData get themeData => ThemeData(
        brightness: Brightness.dark,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: const Color(0xFF004D40), // Darker Teal
        colorScheme: ColorScheme.dark(
          primary: primaryColor,
          secondary: accentColor,
        ),
        useMaterial3: true,
      );
}
