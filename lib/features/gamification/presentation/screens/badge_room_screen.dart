import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/gamification/logic/badge_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/badge_entity.dart';

class BadgeRoomScreen extends ConsumerWidget {
  const BadgeRoomScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final badgesAsync = ref.watch(badgeServiceProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        title: Text("Achievement Shrine",
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: badgesAsync.when(
        data: (badges) {
          final earnedBadges =
              badges.where((b) => b.unlockedAt != null).toList();
          final lockedBadges =
              badges.where((b) => b.unlockedAt == null).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHero(earnedBadges.length, badges.length),
                const SizedBox(height: 28),
                if (earnedBadges.isNotEmpty) ...[
                  Text("Unlocked Achievements",
                      style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 16),
                  _buildGrid(earnedBadges, true),
                  const SizedBox(height: 28),
                ],
                if (lockedBadges.isNotEmpty) ...[
                  Text("Still Locked",
                      style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 16),
                  _buildGrid(lockedBadges, false),
                ],
              ],
            ),
          );
        },
        loading: () => Center(
            child: CircularProgressIndicator(color: NoorPalette.divineGold)),
        error: (err, _) => Center(
            child:
                Text('Error: $err', style: const TextStyle(color: Colors.red))),
      ),
    );
  }

  Widget _buildHero(int unlocked, int total) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: [Colors.purple.shade900, Colors.purple.shade600]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.purple.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8))
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.military_tech_rounded,
              size: 48, color: NoorPalette.divineGold),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Your Trophies",
                  style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              Text("$unlocked / $total Unlocked",
                  style:
                      GoogleFonts.outfit(fontSize: 14, color: Colors.white70)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(List<BadgeEntity> badges, bool isUnlocked) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isUnlocked ? 2 : 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: isUnlocked ? 0.9 : 0.8,
      ),
      itemCount: badges.length,
      itemBuilder: (context, index) =>
          _buildBadgeCard(context, badges[index], isUnlocked),
    );
  }

  Widget _buildBadgeCard(
      BuildContext context, BadgeEntity badge, bool isUnlocked) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: const Color(0xFF1E293B),
            title: Text(badge.title,
                style: GoogleFonts.outfit(color: Colors.white)),
            content: Text(badge.description,
                style: GoogleFonts.outfit(color: Colors.white70)),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text("Close",
                      style: TextStyle(color: NoorPalette.divineGold)))
            ],
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: isUnlocked
                  ? NoorPalette.divineGold.withOpacity(0.5)
                  : Colors.white10,
              width: isUnlocked ? 2 : 1),
          boxShadow: isUnlocked
              ? [
                  BoxShadow(
                      color: NoorPalette.divineGold.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4))
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(_getBadgeIcon(badge.iconPath),
                size: isUnlocked ? 40 : 32,
                color: isUnlocked ? NoorPalette.divineGold : Colors.white24),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                badge.title,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                    fontSize: isUnlocked ? 14 : 12,
                    fontWeight: FontWeight.bold,
                    color: isUnlocked ? Colors.white : Colors.white38),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (!isUnlocked) Icon(Icons.lock, size: 12, color: Colors.white24),
          ],
        ),
      ),
    );
  }

  IconData _getBadgeIcon(String iconPath) {
    if (iconPath.contains('quran')) return Icons.menu_book;
    if (iconPath.contains('dhikr')) return Icons.mosque;
    if (iconPath.contains('season')) return Icons.local_fire_department;
    return Icons.star;
  }
}
