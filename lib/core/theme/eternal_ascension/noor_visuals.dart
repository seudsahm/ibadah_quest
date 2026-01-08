import 'package:flutter/material.dart';
import 'package:adhan/adhan.dart';
import 'noor_palette.dart';
import 'package:ibadah_quest/core/services/prayer_time_service.dart';

/// The Visual Engine for "Noor" (Light).
/// Determines the atmospheric state based on the current prayer/time.
class NoorVisuals {
  /// Returns the background gradient for the "Living Sky".
  static LinearGradient getSkyGradient(Prayer currentPrayer) {
    switch (currentPrayer) {
      case Prayer.fajr:
        return NoorPalette.fajrDawn;
      case Prayer.sunrise:
        // Bright morning blue/gold
        return const LinearGradient(
          colors: [Color(0xFF38BDF8), Color(0xFFBAE6FD), Color(0xFFFEF08A)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case Prayer.dhuhr:
        // High noon radiance
        return NoorPalette.dhuhrRadiance;
      case Prayer.asr:
        // Late afternoon, golden softens into orange
        return const LinearGradient(
          colors: [Color(0xFF0EA5E9), Color(0xFFFDBA74)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case Prayer.maghrib:
        // Sunset: Purple, indigo, deep orange
        return const LinearGradient(
          colors: [Color(0xFF4C1D95), Color(0xFFC2410C)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case Prayer.isha:
        // Night: Deep indigo
        return const LinearGradient(
          colors: [NoorPalette.midnightObsidian, Color(0xFF1E1B4B)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case Prayer.none:
        // Tahajjud time (Midnight)
        return NoorPalette.tahajjudSky;
    }
  }

  /// Returns the "Dust of Deeds" particle color for the specific time.
  static Color getParticleColor(Prayer currentPrayer) {
    if (currentPrayer == Prayer.dhuhr || currentPrayer == Prayer.asr) {
      return Colors.white.withOpacity(0.6); // Sunlight dust
    }
    return NoorPalette.divineGold.withOpacity(0.5); // Golden noor
  }
}
