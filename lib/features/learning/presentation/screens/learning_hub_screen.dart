import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/learning/presentation/screens/story_screen.dart';
import 'package:ibadah_quest/features/learning/presentation/screens/quiz_screen.dart';
import 'package:ibadah_quest/features/learning/presentation/screens/scrapbook_screen.dart';
import 'package:ibadah_quest/features/visuals/presentation/screens/sacred_locations_screen.dart';

class LearningHubScreen extends ConsumerWidget {
  const LearningHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Learning Hub", style: AppStyles.h2),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const GlassCard(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  Icon(Icons.school, color: Colors.amber, size: 40),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Grow Your Knowledge", style: AppStyles.h3),
                        SizedBox(height: 4),
                        Text(
                          "Stories, Quizzes, and more to enhance your faith journey.",
                          style: AppStyles.caption,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Feature Cards
            const Text("Learn & Explore", style: AppStyles.h3),
            const SizedBox(height: 12),

            // Stories (F34)
            _buildFeatureCard(
              context,
              title: "Islamic Stories",
              subtitle: "Read inspiring stories and earn XP",
              icon: Icons.auto_stories,
              color: Colors.orange,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StoryScreen()),
              ),
            ),
            const SizedBox(height: 12),

            // Knowledge Quiz (F35)
            _buildFeatureCard(
              context,
              title: "Knowledge Quiz",
              subtitle: "Test your Islamic knowledge",
              icon: Icons.quiz,
              color: Colors.blue,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuizScreen()),
              ),
            ),
            const SizedBox(height: 12),

            // Spiritual Scrapbook (F36)
            _buildFeatureCard(
              context,
              title: "Spiritual Scrapbook",
              subtitle: "Generate your season journey report",
              icon: Icons.auto_fix_high,
              color: Colors.purple,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ScrapbookScreen()),
              ),
            ),
            const SizedBox(height: 12),

            // Sacred Locations (F37)
            _buildFeatureCard(
              context,
              title: "Sacred Locations",
              subtitle: "Explore Mecca, Medina, and Al-Aqsa themes",
              icon: Icons.mosque,
              color: Colors.teal,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const SacredLocationsScreen()),
              ),
            ),
            const SizedBox(height: 24),

            // Daily Sunnah Section (F33)
            const Text("Daily Sunnah", style: AppStyles.h3),
            const SizedBox(height: 12),
            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.wb_sunny,
                            color: Colors.green, size: 24),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Morning Adhkār", style: AppStyles.body),
                            Text("Sunnah for today", style: AppStyles.caption),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text("+10 XP",
                            style:
                                TextStyle(color: Colors.green, fontSize: 11)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Column(
                      children: [
                        Text(
                          "أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ",
                          style: TextStyle(
                              fontFamily: 'Amiri',
                              fontSize: 18,
                              color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 8),
                        Text(
                          "We have reached the morning and at this time all sovereignty belongs to Allah.",
                          style: AppStyles.caption,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppStyles.body),
                  Text(subtitle, style: AppStyles.caption),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
          ],
        ),
      ),
    );
  }
}
