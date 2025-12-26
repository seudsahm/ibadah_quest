import 'package:flutter/material.dart';
import 'package:ibadah_quest/core/themes/theme_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_provider.g.dart';

@riverpod
ThemeData currentTheme(CurrentThemeRef ref) {
  final appTheme = ref.watch(themeControllerProvider);
  return appTheme.themeData;
}
