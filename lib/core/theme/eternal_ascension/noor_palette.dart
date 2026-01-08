import 'package:flutter/material.dart';

/// The "Noor" (Light) Color System for Eternal Ascension
/// Defines the sacred palettes for Day (Living Parchment) and Night (Gold on Obsidian).
class NoorPalette {
  // --- The Night Palette (Tahajjud / Maghrib / Isha) ---
  // A deep, midnight blue that isn't quite black, representing the infinite sky.
  static const Color midnightObsidian = Color(0xFF0F172A);
  static const Color deepSpace = Color(0xFF1E293B);

  // The "Noor" Gold - Glowing, sacred text color
  static const Color divineGold = Color(0xFFFFD700);
  static const Color softGold = Color(0xFFFFE082);
  static const Color antiqueGold = Color(0xFFC5A059);

  // --- The Day Palette (Fajr / Dhuhr / Asr) ---
  // A textured, warm parchment feel
  static const Color warmParchment = Color(0xFFF7F5EB);
  static const Color rawPapyrus = Color(0xFFEBE7D5);

  // The "Ink" - Deep emerald green for text on parchment
  static const Color emeraldInk = Color(0xFF064E3B);
  static const Color forestText = Color(0xFF14532D);

  // --- Universal Accents ---
  static const Color cosmicBlue = Color(0xFF3B82F6); // For "Ummah" / Social
  static const Color spiritualPurple = Color(0xFF8B5CF6); // For "Ruh" / Soul
  static const Color gardenGreen = Color(0xFF10B981); // For "Jannah" / Garden
  static const Color crimsonWarning = Color(0xFFEF4444); // For "Nafs" alerts

  static const List<Color> accents = [
    cosmicBlue,
    spiritualPurple,
    gardenGreen,
    crimsonWarning,
  ];

  // --- Gradients ---
  static const LinearGradient tahajjudSky = LinearGradient(
    colors: [midnightObsidian, deepSpace],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  static const LinearGradient fajrDawn = LinearGradient(
    colors: [Color(0xFF3B0764), Color(0xFFBE185D), Color(0xFFFFCC33)],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    stops: [0.0, 0.4, 0.8],
  );

  static const LinearGradient dhuhrRadiance = LinearGradient(
    colors: [Color(0xFF0EA5E9), Color(0xFF7DD3FC), Color(0xFFE0F2FE)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
