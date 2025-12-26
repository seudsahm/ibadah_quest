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
  Color get accentColor => const Color(0xFFFFD700); // Amber Accent
  @override
  String get fontFamily => 'TraditionalArabic';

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

class EidFitrTheme implements AppTheme {
  @override
  String get name => 'Eid al-Fitr';
  @override
  Color get primaryColor => const Color(0xFF1B5E20); // Deep Green
  @override
  Color get accentColor => const Color(0xFFFFD700); // Gold
  @override
  String get fontFamily => 'Roboto';

  @override
  ThemeAssets get assets => const ThemeAssets(
        backgroundImage: 'assets/images/eid_fitr_bg.png',
        logo: 'assets/images/eid_logo.png',
      );

  @override
  ThemeSounds get sounds => const ThemeSounds(
        ambientLoop: 'assets/audio/takbir_eid.mp3',
        completionSound: 'assets/audio/happiness_chime.mp3',
      );

  @override
  ThemeData get themeData => ThemeData(
        brightness: Brightness.light,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: const Color(0xFFE8F5E9), // Light Green
        colorScheme: ColorScheme.light(
          primary: primaryColor,
          secondary: accentColor,
          surface: Colors.white,
        ),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
        ),
      );
}

class EidAdhaTheme implements AppTheme {
  @override
  String get name => 'Eid al-Adha';
  @override
  Color get primaryColor => const Color(0xFF004D40); // Deep Teal
  @override
  Color get accentColor => const Color(0xFFFF6F00); // Amber Dark
  @override
  String get fontFamily => 'Roboto';

  @override
  ThemeAssets get assets => const ThemeAssets(
        backgroundImage: 'assets/images/eid_adha_bg.png',
        logo: 'assets/images/eid_logo.png',
      );

  @override
  ThemeSounds get sounds => const ThemeSounds(
        ambientLoop: 'assets/audio/takbir_eid.mp3',
        completionSound: 'assets/audio/sheep_bleat.mp3',
      );

  @override
  ThemeData get themeData => ThemeData(
        brightness: Brightness.dark,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: const Color(0xFF00251A), // Very Dark Teal
        colorScheme: ColorScheme.dark(
          primary: primaryColor,
          secondary: accentColor,
        ),
        useMaterial3: true,
      );
}

class SunnahDayTheme implements AppTheme {
  @override
  String get name => 'Sunnah Day';
  @override
  Color get primaryColor => const Color(0xFF43A047); // Lighter Green
  @override
  Color get accentColor => const Color(0xFFFFAB40); // Orange Accent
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
        brightness: Brightness.light,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: const Color(0xFFF1F8E9), // Very Light Green
        colorScheme: ColorScheme.light(
          primary: primaryColor,
          secondary: accentColor,
          surface: Colors.white,
        ),
        useMaterial3: true,
      );
}

class ShabanTheme implements AppTheme {
  @override
  String get name => 'Sha\'ban (Preparation)';

  @override
  Color get primaryColor => const Color(0xFF4A148C); // Purple/Indigo

  @override
  Color get accentColor => const Color(0xFFBA68C8); // Light Purple

  @override
  String get fontFamily => 'Roboto';

  @override
  ThemeAssets get assets => const ThemeAssets(
        backgroundImage: 'assets/images/shaban_bg.png',
        logo: 'assets/images/logo_default.png',
      );

  @override
  ThemeSounds get sounds => const ThemeSounds(
        ambientLoop: 'assets/audio/nature_loop.mp3',
        completionSound: 'assets/audio/soft_chime.mp3',
      );

  @override
  ThemeData get themeData => ThemeData(
        brightness: Brightness.dark,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: const Color(0xFF311B92), // Deep Indigo
        colorScheme: ColorScheme.dark(
          primary: primaryColor,
          secondary: accentColor,
        ),
        useMaterial3: true,
      );
}

class AshuraTheme implements AppTheme {
  @override
  String get name => 'Ashura (Atonement)';

  @override
  Color get primaryColor => const Color(0xFF455A64); // Blue Grey

  @override
  Color get accentColor => const Color(0xFF26C6DA); // Cyan Accent

  @override
  String get fontFamily => 'Roboto';

  @override
  ThemeAssets get assets => const ThemeAssets(
        backgroundImage: 'assets/images/sea_bg.png', // Sea parting
        logo: 'assets/images/logo_bw.png',
      );

  @override
  ThemeSounds get sounds => const ThemeSounds(
        ambientLoop: 'assets/audio/ocean_waves.mp3', // Sea waves
        completionSound: 'assets/audio/ding.mp3',
      );

  @override
  ThemeData get themeData => ThemeData(
        brightness: Brightness.dark,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: const Color(0xFF263238), // Dark Blue Grey
        colorScheme: ColorScheme.dark(
          primary: primaryColor,
          secondary: accentColor,
        ),
        useMaterial3: true,
      );
}
