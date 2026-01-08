import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/gamification/logic/noor_energy_service.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';
import 'package:ibadah_quest/core/theme/ramadan/noor_ramadan_palette.dart';

class MihrabHeader extends ConsumerWidget {
  const MihrabHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userStreamProvider);
    final season = ref.watch(seasonManagerProvider);
    final isRamadan = season == SeasonID.season_ramadan;

    // Ornate Theme Colors
    final accentColor =
        isRamadan ? NoorRamadanPalette.lanternGold : NoorPalette.divineGold;
    final textColor = isRamadan ? Colors.white : const Color(0xFF1E293B);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 1. Ornate Sidebar Trigger
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => Scaffold.of(context).openDrawer(),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: accentColor.withOpacity(0.5), width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                  // Subtle gradient fill
                  gradient: isRamadan
                      ? LinearGradient(colors: [
                          accentColor.withOpacity(0.1),
                          Colors.transparent
                        ], begin: Alignment.topLeft, end: Alignment.bottomRight)
                      : null,
                ),
                child:
                    Icon(Icons.grid_view_rounded, color: accentColor, size: 26),
              ),
            ),
          ),

          // 2. User Stats (Floating aesthetic)
          userAsync.when(
            data: (user) {
              final level = user?.level ?? 1;
              final coins = user?.coins ?? 0;

              return Row(
                children: [
                  // Coins Badge
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: accentColor.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.monetization_on_outlined,
                            color: accentColor, size: 18),
                        const SizedBox(width: 8),
                        Text("$coins",
                            style: GoogleFonts.outfit(
                                fontWeight: FontWeight.bold,
                                color: textColor,
                                fontSize: 14)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Profile with Level Hexagon
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Outer Glow
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                  color: accentColor.withOpacity(0.4),
                                  blurRadius: 10)
                            ],
                            border: Border.all(color: accentColor, width: 2)),
                        child: CircleAvatar(
                          backgroundColor: NoorPalette.emeraldInk,
                          child: Text(
                            user?.name.substring(0, 1).toUpperCase() ?? "M",
                            style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      // Level Badge (Absolute Positioned)
                      Positioned(
                        bottom: -6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: accentColor,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: const [
                              BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 2,
                                  offset: Offset(0, 2))
                            ],
                          ),
                          child: Text(
                            "LVL $level",
                            style: GoogleFonts.outfit(
                                color: Colors.black87,
                                fontSize: 10,
                                fontWeight: FontWeight.w900),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              );
            },
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
