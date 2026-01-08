import 'package:flutter/material.dart';

/// The Divine Palette of Ramadan
/// Inspired by the deep night sky (Laylatul Qadr) and the golden light of lanterns.
class NoorRamadanPalette {
  // Midnight Sky Gradients
  static const Color midnightStart = Color(0xFF0F0B1E); // Deepest Purple-Black
  static const Color midnightEnd = Color(0xFF2D1B4E); // Rich Royal Purple

  // The "Fanoos" Gold (Lantern Light)
  static const Color lanternGold = Color(0xFFFFD700);
  static const Color lanternGlow = Color(0xFFFFA500);

  // Moon Silver
  static const Color moonSilver = Color(0xFFE0E0E0);
  static const Color moonGlow = Color(0xFFFFFFFF); // with opacity

  // Accent Colors
  static const Color emeraldSajdah = Color(0xFF006400); // Deep prayer mat green
  static const Color rubyIftar = Color(0xFF8B0000); // Dates color

  // Text Colors
  static const Color primaryText = Color(0xFFF5F5F5);
  static const Color secondaryText = Color(0xFFB0B0C0);

  /// The main background gradient for Ramadan Mode
  static const LinearGradient coreGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [midnightStart, midnightEnd],
    stops: [0.2, 1.0],
  );

  /// Golden Gradient for Buttons/Highlights
  static const LinearGradient goldGradient = LinearGradient(
    colors: [lanternGold, lanternGlow],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
