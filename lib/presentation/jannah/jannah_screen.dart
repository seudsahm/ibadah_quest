import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/presentation/screens/badge_room_screen.dart';
import 'package:ibadah_quest/features/gamification/presentation/screens/cosmetic_shop_screen.dart';
import 'dart:math' as math;

/// Jannah Screen (The Garden) - Phase 15
/// F65: Dynamic Garden, F62: Scholar Rank, F64: Shrine Link, F63: Shop Link
class JannahScreen extends ConsumerWidget {
  const JannahScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(familyServiceProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: userAsync.when(
        data: (user) {
          if (user == null) return const Center(child: Text("Load User Error"));

          final xp = user.xp;
          // Calculate growth stage based on XP (0-1000+)
          final growthStage = (xp / 200).clamp(0, 5).toInt();

          return Stack(
            children: [
              // 1. Dynamic Background (Sky)
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF0F172A), // Dark Sky
                      const Color(0xFF1E293B), // Horizon
                      const Color(0xFF064E3B), // Ground (Dark Emerald)
                    ],
                    stops: const [0.0, 0.6, 0.6],
                  ),
                ),
              ),

              // 2. Dynamic Garden Elements (Trees/Flowers)
              // We simulate procedurally placed trees based on XP
              ...List.generate(growthStage * 3, (index) {
                final randomX = (index * 80.0) % 300 + 20;
                final randomScale = 0.5 + ((index % 3) * 0.2);
                return Positioned(
                  bottom: 100 + (index % 2) * 40,
                  left: randomX,
                  child: Transform.scale(
                    scale: randomScale,
                    child: _buildTree(),
                  ),
                );
              }),

              // 3. UI Overlay
              SafeArea(
                child: Column(
                  children: [
                    // Top Header
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Your Garden",
                                style: GoogleFonts.outfit(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "Scholar Rank: ${user.scholarRank}", // F62
                                style: GoogleFonts.outfit(
                                  fontSize: 14,
                                  color: NoorPalette.divineGold,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.black45,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.star,
                                    color: NoorPalette.divineGold, size: 16),
                                const SizedBox(width: 8),
                                Text(
                                  "$xp XP",
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),

                    // Action Buttons (Shrine & Shop)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 40),
                      child: Row(
                        children: [
                          Expanded(
                            child: _buildActionButton(
                              context,
                              "Achievement Shrine",
                              Icons.military_tech_rounded,
                              Colors.purple,
                              () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const BadgeRoomScreen())),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildActionButton(
                              context,
                              "Bazaar of Barakah",
                              Icons.storefront_rounded,
                              Colors.orange,
                              () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const CosmeticShopScreen())),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text("Error: $err")),
      ),
    );
  }

  Widget _buildTree() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: NoorPalette.emeraldInk,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: NoorPalette.divineGold.withOpacity(0.2),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ],
          ),
          child: Icon(Icons.spa,
              color: NoorPalette.divineGold.withOpacity(0.8), size: 30),
        ),
        Container(
          width: 8,
          height: 40,
          color: Colors.brown,
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, String label, IconData icon,
      Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        height: 120,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
