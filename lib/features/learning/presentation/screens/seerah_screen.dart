import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';

/// Seerah Screen - Redesigned to match Siraat/Mihrab theme
/// Phase 9: F38 Seerah Adventure Path, F39 Journey Map
class SeerahScreen extends StatelessWidget {
  const SeerahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder Data for Seerah Milestones (F38)
    final milestones = [
      _SeerahMilestone("The Year of the Elephant", "570 CE", true,
          "Abrahah's army approaches Mecca...", Icons.brightness_high),
      _SeerahMilestone("Birth of the Prophet ﷺ", "570 CE", true,
          "A light shone from Mecca...", Icons.child_care),
      _SeerahMilestone("Marriage to Khadijah (RA)", "595 CE", false,
          "The trustworthy merchant...", Icons.favorite),
      _SeerahMilestone("The First Revelation", "610 CE", false,
          "Read in the name of your Lord...", Icons.menu_book),
      _SeerahMilestone("Public Preaching", "613 CE", false,
          "Warn your closest kin...", Icons.record_voice_over),
      _SeerahMilestone("Migration to Abyssinia", "615 CE", false,
          "A just king who wrongs no one...", Icons.flight_takeoff),
      _SeerahMilestone("Year of Sorrow", "619 CE", false,
          "Loss of Khadijah and Abu Talib...", Icons.sentiment_dissatisfied),
      _SeerahMilestone("Isra and Mi'raj", "620 CE", false,
          "The night journey and ascension...", Icons.nights_stay),
      _SeerahMilestone("The Hijrah (Migration)", "622 CE", false,
          "The journey to Madinah...", Icons.map),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Dark slate
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: Text(
          "The Seerah Path",
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.map_rounded),
            tooltip: "Interactive Map (F39)",
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Interactive Map coming soon!")),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Top Stats / Hero
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [NoorPalette.emeraldInk, const Color(0xFF047857)],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.history_edu,
                        color: NoorPalette.divineGold, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Journey so far",
                          style: GoogleFonts.outfit(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          "2 / 9 Chapters Unlocked",
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // F40/F41 Entry Points
            Row(
              children: [
                Expanded(
                  child: _buildMiniCard(
                    context,
                    "Companions",
                    Icons.people_rounded,
                    const Color(0xFF8B5CF6), // Purple
                    () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Companion Bios coming soon!")),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMiniCard(
                    context,
                    "Timeline",
                    Icons.timeline_rounded,
                    Colors.blue,
                    () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("3D Timeline coming soon!")),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),

            // The Path (Timeline)
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: milestones.length,
              itemBuilder: (context, index) {
                final milestone = milestones[index];
                final isLast = index == milestones.length - 1;

                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Timeline Line & Dot
                      SizedBox(
                        width: 40,
                        child: Column(
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: milestone.isUnlocked
                                    ? NoorPalette.emeraldInk
                                    : const Color(0xFF1E293B),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: milestone.isUnlocked
                                      ? NoorPalette.emeraldInk
                                      : Colors.white24,
                                  width: 2,
                                ),
                                boxShadow: milestone.isUnlocked
                                    ? [
                                        BoxShadow(
                                            color: NoorPalette.emeraldInk
                                                .withOpacity(0.5),
                                            blurRadius: 8)
                                      ]
                                    : [],
                              ),
                              child: Center(
                                child: Icon(
                                  milestone.isUnlocked
                                      ? Icons.check
                                      : Icons.lock_outline,
                                  size: 14,
                                  color: milestone.isUnlocked
                                      ? Colors.white
                                      : Colors.white24,
                                ),
                              ),
                            ),
                            if (!isLast)
                              Expanded(
                                child: Container(
                                  width: 2,
                                  color: milestone.isUnlocked
                                      ? NoorPalette.emeraldInk.withOpacity(0.5)
                                      : Colors.white10,
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Content Card
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 24.0),
                          child: GestureDetector(
                            onTap: milestone.isUnlocked
                                ? () {
                                    HapticFeedback.lightImpact();
                                    // Navigate to details
                                  }
                                : null,
                            child: Opacity(
                              opacity: milestone.isUnlocked ? 1.0 : 0.5,
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: milestone.isUnlocked
                                        ? NoorPalette.emeraldInk
                                            .withOpacity(0.3)
                                        : Colors.transparent,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: milestone.isUnlocked
                                                ? NoorPalette.divineGold
                                                    .withOpacity(0.2)
                                                : Colors.white10,
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            milestone.year,
                                            style: GoogleFonts.outfit(
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                              color: milestone.isUnlocked
                                                  ? NoorPalette.divineGold
                                                  : Colors.white54,
                                            ),
                                          ),
                                        ),
                                        Icon(milestone.icon,
                                            color: Colors.white24, size: 16),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      milestone.title,
                                      style: GoogleFonts.outfit(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      milestone.description,
                                      style: GoogleFonts.outfit(
                                        fontSize: 12,
                                        color: Colors.white54,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    if (milestone.isUnlocked)
                                      Row(
                                        children: [
                                          Text(
                                            "Tap to explore",
                                            style: GoogleFonts.outfit(
                                                fontSize: 11,
                                                color: NoorPalette.emeraldInk,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          const SizedBox(width: 4),
                                          Icon(Icons.arrow_forward,
                                              size: 12,
                                              color: NoorPalette.emeraldInk),
                                        ],
                                      )
                                    else
                                      Row(
                                        children: [
                                          Icon(Icons.lock,
                                              size: 12, color: Colors.white24),
                                          const SizedBox(width: 4),
                                          Text(
                                            "Locked",
                                            style: GoogleFonts.outfit(
                                              fontSize: 11,
                                              color: Colors.white24,
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniCard(BuildContext context, String title, IconData icon,
      Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeerahMilestone {
  final String title;
  final String year;
  final bool isUnlocked;
  final String description;
  final IconData icon;

  _SeerahMilestone(
      this.title, this.year, this.isUnlocked, this.description, this.icon);
}
