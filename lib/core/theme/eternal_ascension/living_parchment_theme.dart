import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'noor_palette.dart';

/// ThemeExtension for the "Living Parchment" text rendering system.
/// This allows us to inject specific "Illumi-Read" styles into the standard ThemeData.
@immutable
class LivingParchmentTheme extends ThemeExtension<LivingParchmentTheme> {
  final Color inkColor;
  final Color highlightColor;
  final Color marginColor;
  final Color rootWordColor;
  final TextStyle quranTextStyle;
  final TextStyle translationTextStyle;
  final TextStyle hadithTextStyle;

  // Aliases for component usage
  Color get baseColor => marginColor;
  Color get cardColor => marginColor; // For now, cards blend in.

  const LivingParchmentTheme({
    required this.inkColor,
    required this.highlightColor,
    required this.marginColor,
    required this.rootWordColor,
    required this.quranTextStyle,
    required this.translationTextStyle,
    required this.hadithTextStyle,
  });

  /// Factory for the DAY mode (Fajr/Dhuhr/Asr)
  /// Looks like ancient illuminated manuscript.
  factory LivingParchmentTheme.day() {
    return LivingParchmentTheme(
      inkColor: NoorPalette.emeraldInk,
      highlightColor: const Color(0x33FFD700), // Faint gold
      marginColor: const Color(0xFFEBE7D5), // Raw Papyrus
      rootWordColor: const Color(0xFFB45309), // Burnt earthy orange
      quranTextStyle: GoogleFonts.amiri(
        fontSize: 28,
        height: 2.2,
        color: NoorPalette.emeraldInk,
        fontWeight: FontWeight.bold,
      ),
      translationTextStyle: GoogleFonts.outfit(
        fontSize: 16,
        height: 1.6,
        color: NoorPalette.forestText,
      ),
      hadithTextStyle: GoogleFonts.amiri(
        fontSize: 22,
        height: 1.8,
        color: NoorPalette.emeraldInk,
      ),
    );
  }

  /// Factory for the NIGHT mode (Maghrib/Isha/Tahajjud)
  /// Looks like gold text floating in deep space.
  factory LivingParchmentTheme.night() {
    return LivingParchmentTheme(
      inkColor: NoorPalette.softGold,
      highlightColor: const Color(0x22FFFFFF), // Faint star glow
      marginColor: NoorPalette.deepSpace,
      rootWordColor: const Color(0xFF7DD3FC), // Starlight blue
      quranTextStyle: GoogleFonts.amiri(
        fontSize: 28,
        height: 2.2,
        color: NoorPalette.softGold,
        fontWeight: FontWeight.bold,
        shadows: [
          const Shadow(color: Color(0x66FFD700), blurRadius: 15),
        ],
      ),
      translationTextStyle: GoogleFonts.outfit(
        fontSize: 16,
        height: 1.6,
        color: const Color(0xFFCBD5E1), // Slate 300
      ),
      hadithTextStyle: GoogleFonts.amiri(
        fontSize: 22,
        height: 1.8,
        color: NoorPalette.softGold,
      ),
    );
  }

  @override
  ThemeExtension<LivingParchmentTheme> copyWith({
    Color? inkColor,
    Color? highlightColor,
    Color? marginColor,
    Color? rootWordColor,
    TextStyle? quranTextStyle,
    TextStyle? translationTextStyle,
    TextStyle? hadithTextStyle,
  }) {
    return LivingParchmentTheme(
      inkColor: inkColor ?? this.inkColor,
      highlightColor: highlightColor ?? this.highlightColor,
      marginColor: marginColor ?? this.marginColor,
      rootWordColor: rootWordColor ?? this.rootWordColor,
      quranTextStyle: quranTextStyle ?? this.quranTextStyle,
      translationTextStyle: translationTextStyle ?? this.translationTextStyle,
      hadithTextStyle: hadithTextStyle ?? this.hadithTextStyle,
    );
  }

  @override
  ThemeExtension<LivingParchmentTheme> lerp(
    ThemeExtension<LivingParchmentTheme>? other,
    double t,
  ) {
    if (other is! LivingParchmentTheme) return this;
    return LivingParchmentTheme(
      inkColor: Color.lerp(inkColor, other.inkColor, t)!,
      highlightColor: Color.lerp(highlightColor, other.highlightColor, t)!,
      marginColor: Color.lerp(marginColor, other.marginColor, t)!,
      rootWordColor: Color.lerp(rootWordColor, other.rootWordColor, t)!,
      quranTextStyle: TextStyle.lerp(quranTextStyle, other.quranTextStyle, t)!,
      translationTextStyle:
          TextStyle.lerp(translationTextStyle, other.translationTextStyle, t)!,
      hadithTextStyle:
          TextStyle.lerp(hadithTextStyle, other.hadithTextStyle, t)!,
    );
  }
}
