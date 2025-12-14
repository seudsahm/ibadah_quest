import 'package:flutter/material.dart';
import 'package:ibadah_quest/core/providers/season_provider.dart';
import 'package:ibadah_quest/core/themes/theme_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_provider.g.dart';

@riverpod
ThemeData currentTheme(CurrentThemeRef ref) {
  final season = ref.watch(seasonProvider);
  final appTheme = ThemeController().getThemeForSeason(season);
  return appTheme.themeData;
}
