import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/learning/presentation/screens/story_screen.dart';
import 'package:ibadah_quest/features/learning/presentation/screens/quiz_screen.dart';
import 'package:ibadah_quest/features/learning/presentation/screens/scrapbook_screen.dart';
import 'package:ibadah_quest/features/visuals/presentation/screens/sacred_locations_screen.dart';
import 'package:ibadah_quest/features/knowledge/presentation/screens/seerah_screen.dart';
import 'package:ibadah_quest/features/learning/presentation/screens/fiqh_screen.dart';

/// Learning Hub Screen - Redesigned to match Siraat/Mihrab theme
/// Integrating Phases 7, 9 & 10
class LearningHubScreen extends ConsumerWidget {
  const LearningHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Dark slate - matches Iqra
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: Text(
          "Learning Hub",
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Banner
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    NoorPalette.emeraldInk,
                    const Color(0xFF065F46),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: NoorPalette.emeraldInk.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      Icons.school_rounded,
                      size: 40,
                      color: NoorPalette.divineGold,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Grow Your Knowledge",
                          style: GoogleFonts.outfit(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Stories, fiqh, history, and more to enhance your faith journey",
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // SECTION: Learn & Explore (Phase 7)
            Text(
              "Learn & Explore",
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // Knowledge Quizzes (F28)
            _buildFeatureCard(
              context,
              title: "Knowledge Quiz",
              subtitle: "Test your Islamic knowledge",
              description: "Du'ā, Hadith, Quran & Fiqh",
              icon: Icons.quiz_rounded,
              baseColor: const Color(0xFF3B82F6), // Blue
              xpReward: 25,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuizScreen()),
              ),
            ),
            const SizedBox(height: 14),

            // Islamic Stories (F31)
            _buildFeatureCard(
              context,
              title: "Islamic Stories",
              subtitle: "Read and earn XP",
              description: "Inspiring stories from Islamic history",
              icon: Icons.auto_stories_rounded,
              baseColor: const Color(0xFFF59E0B), // Amber
              xpReward: 15,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StoryScreen()),
              ),
            ),
            const SizedBox(height: 14),

            // Tawhid Foundations (F32)
            _buildFeatureCard(
              context,
              title: "Tawhid Foundations",
              subtitle: "Pillars of Iman Course",
              description: "Gamified lessons with Guardian Quizzes",
              icon: Icons.star_rounded,
              baseColor: NoorPalette.emeraldInk,
              xpReward: 50,
              isNew: true,
              onTap: () => _showTawhidCourse(context),
            ),
            const SizedBox(height: 28),

            // SECTION: Seerah & History (Phase 9)
            Text(
              "Seerah & History",
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // F38: Seerah Adventure Path
            _buildFeatureCard(
              context,
              title: "The Seerah Path",
              subtitle: "Timeline Adventure",
              description: "Interactive journey of the Prophet ﷺ",
              icon: Icons.timeline_rounded,
              baseColor: const Color(0xFF10B981), // Emerald
              xpReward: 30,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SeerahScreen()),
              ),
            ),
            const SizedBox(height: 14),

            // SECTION: Fiqh & Rulings (Phase 10)
            Text(
              "Fiqh & Rulings",
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // F43: Fiqh Hub
            _buildFeatureCard(
              context,
              title: "Fiqh & Rulings",
              subtitle: "Interactive Learning",
              description: "Flowcharts, Simulator & Ethics",
              icon: Icons.balance_rounded,
              baseColor: const Color(0xFF8B5CF6), // Purple
              xpReward: 40,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FiqhScreen()),
              ),
            ),
            const SizedBox(height: 28),

            // SECTION: Explore the World
            Text(
              "Explore the World",
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // Sacred Locations
            _buildFeatureCard(
              context,
              title: "Sacred Locations",
              subtitle: "Virtual pilgrimage",
              description: "Explore Mecca, Medina & Al-Aqsa",
              icon: Icons.mosque_rounded,
              baseColor: const Color(0xFF14B8A6), // Teal
              xpReward: 10,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const SacredLocationsScreen()),
              ),
            ),
            const SizedBox(height: 14),

            // Spiritual Scrapbook
            _buildFeatureCard(
              context,
              title: "Spiritual Scrapbook",
              subtitle: "Season journey report",
              description: "Generate your personalized report",
              icon: Icons.auto_fix_high_rounded,
              baseColor: const Color(0xFFEC4899), // Pink
              xpReward: 0,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ScrapbookScreen()),
              ),
            ),
            const SizedBox(height: 28),

            // SECTION: Daily Sunnah
            Text(
              "Daily Sunnah",
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // Daily Sunnah Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: NoorPalette.emeraldInk.withOpacity(0.3),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: NoorPalette.emeraldInk.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.wb_sunny,
                          color: NoorPalette.divineGold,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Morning Adhkār",
                              style: GoogleFonts.outfit(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "Sunnah for today",
                              style: GoogleFonts.outfit(
                                fontSize: 12,
                                color: Colors.white54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: NoorPalette.emeraldInk.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "+10 XP",
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: NoorPalette.emeraldInk,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Text(
                          "أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ",
                          style: GoogleFonts.amiri(
                            fontSize: 22,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "We have reached the morning and at this time all sovereignty belongs to Allah.",
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100), // Bottom padding for navigation
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String description,
    required IconData icon,
    required Color baseColor,
    required int xpReward,
    bool isNew = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: baseColor.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: baseColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: baseColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      if (isNew) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: NoorPalette.divineGold,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "NEW",
                            style: GoogleFonts.outfit(
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      color: Colors.white38,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                if (xpReward > 0)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: baseColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "+$xpReward XP",
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: baseColor,
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                Icon(Icons.arrow_forward_ios, color: Colors.white38, size: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showTawhidCourse(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Color(0xFF1E293B),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.star_rounded,
                    color: NoorPalette.divineGold, size: 28),
                const SizedBox(width: 12),
                Text(
                  "Tawhid Foundations",
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              "A gamified course on the Pillars of Iman. Each lesson ends with a Guardian Quiz.",
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 24),
            // Course modules
            _buildCourseModule("1. Belief in Allah", true, 100),
            _buildCourseModule("2. Belief in Angels", false, 0),
            _buildCourseModule("3. Belief in Books", false, 0),
            _buildCourseModule("4. Belief in Prophets", false, 0),
            _buildCourseModule("5. Belief in Day of Judgment", false, 0),
            _buildCourseModule("6. Belief in Qadr", false, 0),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Starting Lesson 1...'),
                      backgroundColor: NoorPalette.emeraldInk,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: NoorPalette.emeraldInk,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Start Learning",
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseModule(String title, bool isUnlocked, int xpEarned) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isUnlocked
            ? NoorPalette.emeraldInk.withOpacity(0.15)
            : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUnlocked
              ? NoorPalette.emeraldInk.withOpacity(0.5)
              : Colors.transparent,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isUnlocked ? Icons.check_circle : Icons.lock_outline,
            color: isUnlocked ? NoorPalette.emeraldInk : Colors.white38,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: isUnlocked ? Colors.white : Colors.white54,
              ),
            ),
          ),
          if (xpEarned > 0)
            Text(
              "+$xpEarned XP",
              style: GoogleFonts.outfit(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: NoorPalette.divineGold,
              ),
            ),
        ],
      ),
    );
  }
}
