import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/gamification/logic/badge_service.dart';
import 'package:intl/intl.dart';

class BadgeGalleryScreen extends ConsumerWidget {
  const BadgeGalleryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final badgesAsync = ref.watch(badgeServiceProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text('Badge Gallery',
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1E293B)),
      ),
      body: badgesAsync.when(
        data: (badges) {
          if (badges.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade100, shape: BoxShape.circle),
                    child: Icon(Icons.emoji_events,
                        size: 48, color: Colors.grey.shade400),
                  ),
                  const SizedBox(height: 16),
                  Text('No Badges Yet',
                      style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B))),
                  Text('Complete quests to unlock achievements!',
                      style: GoogleFonts.outfit(color: Colors.grey)),
                ],
              ),
            );
          }

          final unlockedBadges =
              badges.where((b) => b.unlockedAt != null).toList();
          final lockedBadges =
              badges.where((b) => b.unlockedAt == null).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Stats Header
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStat('Unlocked', '${unlockedBadges.length}',
                          NoorPalette.emeraldInk),
                      Container(
                          width: 1, height: 30, color: Colors.grey.shade300),
                      _buildStat(
                          'Locked', '${lockedBadges.length}', Colors.grey),
                      Container(
                          width: 1, height: 30, color: Colors.grey.shade300),
                      _buildStat(
                          'Total', '${badges.length}', NoorPalette.divineGold),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Unlocked Badges
                if (unlockedBadges.isNotEmpty) ...[
                  Text('Unlocked',
                      style: GoogleFonts.amiri(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: NoorPalette.emeraldInk)),
                  const SizedBox(height: 12),
                  ...unlockedBadges
                      .map((badge) => _buildBadgeCard(badge, true)),
                  const SizedBox(height: 24),
                ],

                // Locked Badges
                if (lockedBadges.isNotEmpty) ...[
                  Text('Locked',
                      style: GoogleFonts.amiri(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade600)),
                  const SizedBox(height: 12),
                  ...lockedBadges.map((badge) => _buildBadgeCard(badge, false)),
                ],
              ],
            ),
          );
        },
        loading: () => const Center(
            child: CircularProgressIndicator(color: NoorPalette.emeraldInk)),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }

  Widget _buildStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(value,
            style: GoogleFonts.outfit(
                fontSize: 24, fontWeight: FontWeight.bold, color: color)),
        Text(label,
            style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildBadgeCard(badge, bool isUnlocked) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: isUnlocked
                ? NoorPalette.emeraldInk.withOpacity(0.3)
                : Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 5))
        ],
      ),
      child: Row(
        children: [
          // Badge Icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: isUnlocked
                  ? NoorPalette.divineGold.withOpacity(0.1)
                  : Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                isUnlocked ? '🏆' : '🔒',
                style: const TextStyle(fontSize: 32),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Badge Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(badge.title,
                    style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isUnlocked
                            ? const Color(0xFF1E293B)
                            : Colors.grey.shade600)),
                const SizedBox(height: 4),
                Text(
                    isUnlocked && !badge.isSecret
                        ? badge.description
                        : (badge.isSecret && !isUnlocked
                            ? '???'
                            : badge.description),
                    style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: isUnlocked
                            ? Colors.grey.shade600
                            : Colors.grey.shade400)),
                if (isUnlocked && badge.unlockedAt != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.check_circle,
                          size: 14, color: NoorPalette.emeraldInk),
                      const SizedBox(width: 4),
                      Text(
                          'Unlocked ${DateFormat('MMM d, y').format(badge.unlockedAt!)}',
                          style: GoogleFonts.outfit(
                              fontSize: 10, color: NoorPalette.emeraldInk)),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
