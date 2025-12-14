import 'package:flutter/material.dart';

abstract class AppTheme {
  String get name;
  Color get primaryColor;
  Color get accentColor;
  String get fontFamily;
  ThemeAssets get assets;
  ThemeSounds get sounds;
  ThemeData get themeData;
}

class ThemeAssets {
  final String backgroundImage;
  final String logo;

  const ThemeAssets({required this.backgroundImage, required this.logo});
}

class ThemeSounds {
  final String ambientLoop;
  final String completionSound;

  const ThemeSounds({required this.ambientLoop, required this.completionSound});
}
